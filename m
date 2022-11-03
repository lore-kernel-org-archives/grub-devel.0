Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oqcuL-0000db-06
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2022 12:17:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oqcuA-0000a4-OQ
 for grub-devel@gnu.org; Thu, 03 Nov 2022 12:17:27 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oqcu8-00083f-1h
 for grub-devel@gnu.org; Thu, 03 Nov 2022 12:17:22 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42444 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2152252AbiKCQRJ (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 3 Nov 2022 17:17:09 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 3 Nov 2022 17:17:01 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, James.Bottomley@HansenPartnership.com,
 mathieu.trudel-lapierre@canonical.com, mtottenh@akamai.com,
 mathieu.tl@gmail.com, Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: [PATCH v3 1/1] tpm: Don't propagate measurement failures to the
 verifiers layer
Message-ID: <20221103161701.xi3vom6zeemgni6t@tomti.i.net-space.pl>
References: <20221031213140.175237-1-rharwood@redhat.com>
 <20221031213140.175237-2-rharwood@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221031213140.175237-2-rharwood@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 03 Nov 2022 16:17:29 -0000

On Mon, Oct 31, 2022 at 05:31:40PM -0400, Robbie Harwood wrote:
> Currently if an EFI firmware fails to do a TPM measurement for a file,
> the error will be propagated to the verifiers framework which will
> prevent it to be opened.  This mean that buggy firmwares will lead to
> the system not booting because files won't be allowed to be loaded. But
> a failure to do a TPM measurement isn't expected to be a fatal error
> that causes the system to be unbootable.
>
> To avoid this, don't return errors from .write and .verify_string
> callbacks and just print a debug message in the case of a TPM
> measurement failure.  Add an environment variable (tpm_fail_fatal) to
> restore the previous behavior.
>
> Also-authored-by: Javier Martinez Canillas <javierm@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> ---
>  docs/grub.texi           |  9 +++++++++
>  grub-core/commands/tpm.c | 29 ++++++++++++++++++++++++++---
>  2 files changed, 35 insertions(+), 3 deletions(-)
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 2d6cd83580..eb43d8970d 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -3318,6 +3318,7 @@ These variables have special meaning to GRUB.
>  * theme::
>  * timeout::
>  * timeout_style::
> +* tpm_fail_fatal::
>  @end menu
>
>
> @@ -3825,6 +3826,14 @@ displaying the menu.  See the documentation of @samp{GRUB_TIMEOUT_STYLE}
>  (@pxref{Simple configuration}) for details.
>
>
> +@node tpm_fail_fatal
> +@subsection tpm_fail_fatal
> +
> +If this variable is enabled, TPM measurements that fail will be treated

What do you mean by enabled? Please align description in doc with the
code below.

> +as fatal.  Otherwise, they will merely be debug-logged and boot will
> +continue.
> +
> +
>  @node Environment block
>  @section The GRUB environment block
>
> diff --git a/grub-core/commands/tpm.c b/grub-core/commands/tpm.c
> index 2052c36eab..ca088055dd 100644
> --- a/grub-core/commands/tpm.c
> +++ b/grub-core/commands/tpm.c
> @@ -18,6 +18,7 @@
>   *  Core TPM support code.
>   */
>
> +#include <grub/env.h>
>  #include <grub/err.h>
>  #include <grub/i18n.h>
>  #include <grub/misc.h>
> @@ -26,6 +27,7 @@
>  #include <grub/term.h>
>  #include <grub/verify.h>
>  #include <grub/dl.h>
> +#include <stdbool.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -39,10 +41,27 @@ grub_tpm_verify_init (grub_file_t io,
>    return GRUB_ERR_NONE;
>  }
>
> +static inline bool
> +is_tpm_fail_fatal (void)
> +{
> +  const char *val = grub_env_get ("tpm_fail_fatal");
> +
> +  if (val == NULL || grub_strlen (val) < 1 || grub_strcmp (val, "0") == 0 ||
> +      grub_strcmp (val, "false") == 0)

I would add "disable" and "no" to the list.

> +    return false;
> +  return true;
> +}
> +
>  static grub_err_t
>  grub_tpm_verify_write (void *context, void *buf, grub_size_t size)
>  {
> -  return grub_tpm_measure (buf, size, GRUB_BINARY_PCR, context);
> +  grub_err_t status = grub_tpm_measure (buf, size, GRUB_BINARY_PCR, context);
> +
> +  if (status == GRUB_ERR_NONE)
> +    return GRUB_ERR_NONE;
> +
> +  grub_dprintf ("tpm", "Measuring buffer failed: %d\n", status);
> +  return is_tpm_fail_fatal () ? status : GRUB_ERR_NONE;
>  }
>
>  static grub_err_t
> @@ -66,7 +85,7 @@ grub_tpm_verify_string (char *str, enum grub_verify_string_type type)
>      }
>    description = grub_malloc (grub_strlen (str) + grub_strlen (prefix) + 1);
>    if (!description)
> -    return grub_errno;
> +    return GRUB_ERR_NONE;

This change seems wrong to me. I think it should be dropped.

Daniel

