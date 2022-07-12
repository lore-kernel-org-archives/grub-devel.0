Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oBG6s-0006j4-RG
	for mharc-grub-devel@gnu.org; Tue, 12 Jul 2022 09:39:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40664)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oBG6k-0006fF-6H
 for grub-devel@gnu.org; Tue, 12 Jul 2022 09:39:23 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42215)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oBG6i-0003Nl-Bu
 for grub-devel@gnu.org; Tue, 12 Jul 2022 09:39:21 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44550 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2145843AbiGLNjP (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 12 Jul 2022 15:39:15 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 12 Jul 2022 15:39:13 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: ps@pks.im
Cc: grub-devel@gnu.org, Nicholas Vinson <nvinson234@gmail.com>
Subject: Re: [PATCH v5 1/2] json: Add function to unescape JSON-encoded strings
Message-ID: <20220712133913.ze6dkcbrlp5q5hkq@tomti.i.net-space.pl>
References: <cover.1657536104.git.ps@pks.im>
 <ebab6b092c923d41b573b9c35ca0244a550225a1.1657536104.git.ps@pks.im>
 <a062b089-f51b-3a21-16ce-06d63bce6fbd@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a062b089-f51b-3a21-16ce-06d63bce6fbd@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 12 Jul 2022 13:39:29 -0000

On Mon, Jul 11, 2022 at 09:08:09AM -0400, Nicholas Vinson wrote:
> On 7/11/22 06:44, Patrick Steinhardt wrote:
> > JSON strings require certain characters to be encoded, either by using a
> > single reverse solidus character "\" for a set of popular characters, or
> > by using a Unicode representation of "\uXXXXX". The jsmn library doesn't
> > handle unescaping for us, so we must implement this functionality for
> > ourselves.
> >
> > Add a new function `grub_json_unescape ()` that takes a potentially
> > escaped JSON string as input and returns a new unescaped string.
> >
> > Signed-off-by: Patrick Steinhardt <ps@pks.im>
> > ---
> >   grub-core/lib/json/json.c | 118 ++++++++++++++++++++++++++++++++++++++
> >   grub-core/lib/json/json.h |  12 ++++
> >   2 files changed, 130 insertions(+)
> >
> > diff --git a/grub-core/lib/json/json.c b/grub-core/lib/json/json.c
> > index 1c20c75ea..1eadd1ce9 100644
> > --- a/grub-core/lib/json/json.c
> > +++ b/grub-core/lib/json/json.c
> > @@ -262,3 +262,121 @@ grub_json_getint64 (grub_int64_t *out, const grub_json_t *parent, const char *ke
> >     return GRUB_ERR_NONE;
> >   }
> > +
> > +grub_err_t
> > +grub_json_unescape (char **out, grub_size_t *outlen, const char *in, grub_size_t inlen)
> > +{
> > +  grub_err_t ret = GRUB_ERR_NONE;
> > +  grub_size_t inpos, resultpos;
> > +  char *result;
> > +
> > +  if (out == NULL || outlen == NULL)
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("output parameters are not set"));
> > +
> > +  result = grub_calloc (1, inlen + 1);
> > +  if (result == NULL)
> > +    return GRUB_ERR_OUT_OF_MEMORY;
> > +
> > +  for (inpos = resultpos = 0; inpos < inlen; inpos++)
> > +    {
> > +      if (in[inpos] == '\\')
> > +	{
> > +	  inpos++;
> > +	  if (inpos >= inlen)
> > +	    {
> > +	      ret = grub_error (GRUB_ERR_BAD_ARGUMENT, N_("expected escaped character"));
> > +	      goto err;
> > +	    }
> > +
> > +	  switch (in[inpos])
> > +	    {
> > +	      case '"':
> > +		result[resultpos++] = '"';
> > +		break;
> > +
> > +	      case '/':
> > +		result[resultpos++] = '/';
> > +		break;
> > +
> > +	      case '\\':
> > +		result[resultpos++] = '\\';
> > +		break;
> > +
> > +	      case 'b':
> > +		result[resultpos++] = '\b';
> > +		break;
> > +
> > +	      case 'f':
> > +		result[resultpos++] = '\f';
> > +		break;
> > +
> > +	      case 'r':
> > +		result[resultpos++] = '\r';
> > +		break;
> > +
> > +	      case 'n':
> > +		result[resultpos++] = '\n';
> > +		break;
> > +
> > +	      case 't':
> > +		result[resultpos++] = '\t';
> > +		break;
> > +
> > +	      case 'u':
> > +		{
> > +		  char values[4] = {0};
> > +		  unsigned i;
> > +
> > +		  inpos++;
> > +		  if (inpos + ARRAY_SIZE(values) > inlen)
> > +		    {
> > +		      ret = grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unicode sequence too short"));
> > +		      goto err;
> > +		    }
>
> I recommend relaxing these errors a little bit. While technically
> correct, I'm thinking it might serve GRUB better to be a bit more
> forgiving.
>
> Perhaps something like:
>
> if the input is '\u????' where ? is not a hex digit, set the value to
> 'u', and process ???? separately.
>
> if ???? is less than ARRAY_SIZE chars, left-pad ???? with 0s* until it's
> the correct length then convert the value.
>
> (* I don't mean to literally pad. I mean to treat the short number as if
> it was left-padded with 0s)
>
> > +
> > +		  for (i = 0; i < ARRAY_SIZE(values); i++)
> > +		    {
> > +		      char c = in[inpos++];
> > +
> > +		      if (c >= '0' && c <= '9')
> > +			values[i] = c - '0';
> > +		      else if (c >= 'A' && c <= 'F')
> > +			values[i] = c - 'A' + 10;
> > +		      else if (c >= 'a' && c <= 'f')
> > +			values[i] = c - 'a' + 10;
> > +		      else
> > +			{
>
> With a similar argument here. Treat the short ???? as suggested above
> and resume normal processing at the non-hex digit position.
>
> > +			  ret = grub_error (GRUB_ERR_BAD_ARGUMENT,
> > +					    N_("unicode sequence with invalid character '%c'"), c);
> > +			  goto err;
> > +			}
> > +		    }
> > +
> > +		  if (values[0] != 0 || values[1] != 0)
> > +		    result[resultpos++] = values[0] << 4 | values[1];
> > +		  result[resultpos++] = values[2] << 4 | values[3];
> > +
> > +		  /* Offset the increment that's coming in via the loop increment. */
> > +		  inpos--;
> > +
> > +		  break;
> > +		}
> > +
> > +	      default:
> > +		ret = grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unrecognized escaped character '%c'"), in[inpos]);
> > +		goto err;
>
> And the final prong of the suggestion would be here. Treat the improper
> escape as if it had not been escaped at all or as '\\?' where '?' is the
> escaped character.

Nicholas comments make sense for me.

Patrick?

Daniel

