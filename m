Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iSK3L-0003Hb-Rh
	for mharc-grub-devel@gnu.org; Wed, 06 Nov 2019 07:04:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:48131)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iSK3J-0003DG-1u
 for grub-devel@gnu.org; Wed, 06 Nov 2019 07:04:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iSK3D-000256-P0
 for grub-devel@gnu.org; Wed, 06 Nov 2019 07:04:44 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:54765)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iSK3D-00024Z-D0
 for grub-devel@gnu.org; Wed, 06 Nov 2019 07:04:39 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52262 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1930813AbfKFLxW (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 6 Nov 2019 12:53:22 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 6 Nov 2019 12:53:19 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Max Tottenham <mtottenh@akamai.com>
Subject: Re: [PATCH v2 2/6] json: Implement wrapping interface
Message-ID: <20191106115319.wx2qowxk22xo4zot@tomti.i.net-space.pl>
References: <20191105125438.GA20442@lon-lp55b.london.corp.akamai.com>
 <20191105131213.GA177916@ncase>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191105131213.GA177916@ncase>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 06 Nov 2019 12:04:47 -0000

On Tue, Nov 05, 2019 at 02:12:13PM +0100, Patrick Steinhardt wrote:
> On Tue, Nov 05, 2019 at 12:54:38PM +0000, Max Tottenham via Grub-devel wrote:
> > On 11/05, Patrick Steinhardt wrote:
> > > +grub_err_t
> > > +grub_json_parse (grub_json_t **out, const char *string, grub_size_t string_len)
> > > +{
> > > +  grub_size_t ntokens = 128;
> > > +  grub_json_t *json = NULL;
> > > +  jsmn_parser parser;
> > > +  grub_err_t err;
> > > +  int jsmn_err;
> > > +
> > > +  json = grub_zalloc (sizeof (*json));
> > > +  if (!json)
> > > +    return GRUB_ERR_OUT_OF_MEMORY;
> > > +  json->idx = 0;
> > > +  json->string = grub_strndup (string, string_len);
> >
> > I'm assuming the idea here is to ensure that the lifetime of the
> > returned grub_json_t doesn't depend on the lifetime of the input string?
> >
> > This concerns me a little bit, from a quick scan - given your usage of
> > grub_json_parse in the luks2 module it appears that json_header (the
> > underlying input string) will always outlive the json object.
> >
> > In which case, as there are no other existing users, we may want to make
> > the API contract "The lifetime/validity of the returned object is bound
> > by that of the input string", if we can comment/document that clearly
> > then there is no need for this extra allocation and we can simply do:
> >
> >     json->string = string;
> >
> >
> > Thoughts?
>
> Thing is that the parser needs to modify the string. This is kind
> of an optimization in order to avoid the need for calling
> `strdup` when returning a string, e.g. in `grub_json_getstring`.
> We just modify the underlying string to have a '\0' in the right
> place and then return it directly. It might feel weird to callers
> that the parsed string is getting modified under their hands,
> which is why I decided to just `strdup` it.
>
> That being said, I don't have any hard feelings about this. I'm
> fine with avoiding the `grub_strndup`, and if it's documented so
> that callers know that it's getting modified then it should be
> safe enough.
>
> > > +  if (!json->string)
> > > +    {
> > > +      err = GRUB_ERR_OUT_OF_MEMORY;
> > > +      goto out;
> > > +    }
> > > +
> > > +  jsmn_init(&parser);
> > > +
> > > +  while (1)
> > > +    {
> > > +      json->tokens = grub_realloc (json->tokens, sizeof (jsmntok_t) * ntokens);
> >
> > According to the docs, calling jsmn_parse with tokens = NULL will return
> > the number of tokens required to properly parse the JSON, without trying
> > to 'allocate' them in the token buffer (with the 'ntokens' parameter
> > being ignored)
>
> jsmn's examples curiously have the same realloc-loop that I do.
> I'll check again and definitely convert to what you propose if
> supported.

In general if allocation functions are not called thousands times and
do not alloc tons of memory then I think that data duplication gives
us more flexibility here.

> > > +      if (!json->tokens)
> > > +	{
> > > +	  err = GRUB_ERR_OUT_OF_MEMORY;
> > > +	  goto out;
> > > +	}
> > > +
> > > +      jsmn_err = jsmn_parse (&parser, string, string_len, json->tokens, ntokens);
> > > +      if (jsmn_err >= 0)
> > > +	break;
> > > +      if (jsmn_err != JSMN_ERROR_NOMEM)
> > > +	{
> > > +	  err = GRUB_ERR_BAD_ARGUMENT;
> > > +	  goto out;
> > > +	}
> > > +
> > > +      ntokens <<= 1;
> > > +    }
> > > +
> > > +  err = GRUB_ERR_NONE;
> > > +  *out = json;
> > > +out:
> > > +  if (err && json)
> > > +    {
> > > +      grub_free (json->string);
> > > +      grub_free (json->tokens);
> >
> > Irrespective of the above - these two free's on
> > json->string/json->tokens could be called on a NULL agrgment (e.g. if
> > their initial allocation fails), I don't know whether it's common
> > practice to allow grub_free (NULL), but I would encourage checking
> > whether these are actually allocated before attempting to free them.
>
> free(3P) explicitly mandates that it may be called with a `NULL`
> pointer as argument, in which case it will just do nothing.
> `grub_free` is in fact doing the same, so we should be good here.

Yeah, that is correct/acceptable free()/grub_free() usage.

Daniel

