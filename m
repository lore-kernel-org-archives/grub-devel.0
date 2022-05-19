Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nrko1-0001Os-VR
	for mharc-grub-devel@gnu.org; Thu, 19 May 2022 14:23:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39398)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nrko0-0001Oi-51
 for grub-devel@gnu.org; Thu, 19 May 2022 14:23:24 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35409)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nrkny-0007Xf-A8
 for grub-devel@gnu.org; Thu, 19 May 2022 14:23:23 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53042 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2110077AbiESSXP (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 19 May 2022 20:23:15 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 19 May 2022 20:23:12 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>
Subject: Re: [PATCH v2 3/5] cryptodisk: Add options to cryptomount to support
 keyfiles
Message-ID: <20220519182312.6msrduuubx77hcur@tomti.i.net-space.pl>
References: <cover.1652461132.git.development@efficientek.com>
 <34816c2654236ea667ad7e6a29ff08c40050ce2e.1652461132.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <34816c2654236ea667ad7e6a29ff08c40050ce2e.1652461132.git.development@efficientek.com>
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
X-List-Received-Date: Thu, 19 May 2022 18:23:24 -0000

On Fri, May 13, 2022 at 12:00:49PM -0500, Glenn Washburn wrote:
> From: John Lane <john@lane.uk.net>
>
> Add the options --key-file, --keyfile-offset, and --keyfile-size to
> cryptomount and code to put read the requested key file data and pass
> via the cargs struct. Note, key file data is for all intents and purposes
> equivalent to a password given to cryptomount. So there is no need to
> enable support for key files in the various crypto backends (eg. LUKS1)
> because the key data is passed just as if it were a password.
>
> Signed-off-by: John Lane <john@lane.uk.net>
> GNUtoo@cyberdimension.org: rebase, patch split, small fixes, commit message
> Signed-off-by: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
> development@efficientek.com: rebase and rework to use cryptomount arg passing,
>   minor fixes, improve commit message
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  grub-core/disk/cryptodisk.c | 104 +++++++++++++++++++++++++++++++++++-
>  include/grub/cryptodisk.h   |   2 +
>  include/grub/file.h         |   2 +
>  3 files changed, 107 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> index 9f5dc7acb..94640b502 100644
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -42,6 +42,9 @@ static const struct grub_arg_option options[] =
>      {"all", 'a', 0, N_("Mount all."), 0, 0},
>      {"boot", 'b', 0, N_("Mount all volumes with `boot' flag set."), 0, 0},
>      {"password", 'p', 0, N_("Password to open volumes."), 0, ARG_TYPE_STRING},
> +    {"key-file", 'k', 0, N_("Key file"), 0, ARG_TYPE_STRING},
> +    {"keyfile-offset", 'O', 0, N_("Key file offset (bytes)"), 0, ARG_TYPE_INT},
> +    {"keyfile-size", 'S', 0, N_("Key file data size (bytes)"), 0, ARG_TYPE_INT},
>      {0, 0, 0, 0, 0, 0}
>    };
>
> @@ -1172,6 +1175,103 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
>        cargs.key_len = grub_strlen (state[3].arg);
>      }
>
> +  if (state[4].set) /* keyfile */
> +    {
> +      char tmp_errmsg[GRUB_MAX_ERRMSG];
> +      const char *p = NULL;
> +      grub_file_t keyfile;
> +      unsigned long long keyfile_offset = 0, keyfile_size = 0;
> +
> +      if (state[5].set) /* keyfile-offset */
> +	{
> +	  grub_errno = GRUB_ERR_NONE;
> +	  keyfile_offset = grub_strtoull (state[5].arg, &p, 0);
> +
> +	  if (state[5].arg[0] == '\0' || *p != '\0')
> +	    {
> +	      if (grub_errno != GRUB_ERR_NONE)
> +		{
> +		  grub_strncpy (tmp_errmsg, grub_errmsg, GRUB_MAX_ERRMSG);
> +		  return grub_error (grub_errno,
> +				     N_("non-numeric or invalid keyfile offset `%s': %s"),
> +				     state[5].arg, tmp_errmsg);
> +		}
> +	      else
> +		return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +				   N_("invalid keyfile offset `%s': non-numeric"
> +				      " characters at end of number"),
> +				   state[5].arg);

I think this does not give us a lot of value. I would just do

   if (state[5].arg[0] == '\0' || *p != '\0')
     return grub_error (GRUB_ERR_BAD_NUMBER, ...

> +	    }
> +	}
> +
> +      if (state[6].set) /* keyfile-size */
> +	{
> +	  grub_errno = GRUB_ERR_NONE;
> +	  keyfile_size = grub_strtoull (state[6].arg, &p, 0);
> +
> +	  if (state[6].arg[0] == '\0' || *p != '\0')
> +	    {
> +	      if (grub_errno != GRUB_ERR_NONE)
> +		{
> +		  grub_strncpy (tmp_errmsg, grub_errmsg, GRUB_MAX_ERRMSG);
> +		  return grub_error (grub_errno,
> +				     N_("non-numeric or invalid keyfile offset `%s': %s"),
> +				     state[5].arg, tmp_errmsg);
> +		}
> +	      else
> +		return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +				   N_("invalid keyfile offset `%s': non-numeric"
> +				      " characters at end of number"),
> +				   state[6].arg);

Ditto.

> +	    }
> +
> +	  if (keyfile_size > GRUB_CRYPTODISK_MAX_KEYFILE_SIZE)
> +	    return grub_error (GRUB_ERR_OUT_OF_RANGE,
> +			       N_("key file size exceeds maximum (%d)"),
> +			       GRUB_CRYPTODISK_MAX_KEYFILE_SIZE);
> +
> +	  if (keyfile_size == 0)
> +	    return grub_error (GRUB_ERR_OUT_OF_RANGE, N_("key file size is 0"));

Nit, I would move this before the "if (keyfile_size > ...". This would
be more natural.

Daniel

