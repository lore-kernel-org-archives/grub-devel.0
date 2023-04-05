Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pk56h-0002gn-3N
	for mharc-grub-devel@gnu.org; Wed, 05 Apr 2023 11:31:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pk56M-0002YG-Lc
 for grub-devel@gnu.org; Wed, 05 Apr 2023 11:31:20 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pk56J-0002KB-OG
 for grub-devel@gnu.org; Wed, 05 Apr 2023 11:31:09 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53058 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2155775AbjDEPa6 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 5 Apr 2023 17:30:58 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 5 Apr 2023 17:30:54 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: grub-devel@gnu.org, Gerd Hoffmann <kraxel@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH v5 6/8] kern/misc, kern/efi: Extract UTF-8 to UTF-16 code
Message-ID: <20230405153054.sp2yr56ytun6kq6q@tomti.i.net-space.pl>
References: <20230330111813.480628-1-osteffen@redhat.com>
 <20230330111813.480628-7-osteffen@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230330111813.480628-7-osteffen@redhat.com>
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
X-List-Received-Date: Wed, 05 Apr 2023 15:31:21 -0000

On Thu, Mar 30, 2023 at 01:18:11PM +0200, Oliver Steffen wrote:
> Create a new function for UTF-8 to UTF-16 conversion called
> grub_utf8_to_utf16_alloc() in the grub-code/kern/misc.c and replace
> charset conversion code used in some places in the EFI code. It is
> modeled after the grub_utf8_to_ucs4_alloc() like functions in charset.h.
> It can't live in charset.h, because it needs to be reachable from the
> kern/efi code.
>
> Add a check for integer overflow and remove redundant NUL-termination.
>
> Signed-off-by: Oliver Steffen <osteffen@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Except two nits below...

> ---
>  grub-core/kern/efi/efi.c | 21 ++++++---------------
>  grub-core/kern/misc.c    | 32 ++++++++++++++++++++++++++++++++
>  include/grub/misc.h      |  3 +++
>  3 files changed, 41 insertions(+), 15 deletions(-)
>
> diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> index 8df861a59..8fc3edfae 100644
> --- a/grub-core/kern/efi/efi.c
> +++ b/grub-core/kern/efi/efi.c
> @@ -207,15 +207,11 @@ grub_efi_set_variable_with_attributes (const char *var, const grub_guid_t *guid,
>    grub_efi_status_t status;
>    grub_efi_runtime_services_t *r;
>    grub_efi_char16_t *var16;
> -  grub_size_t len, len16;
>
> -  len = grub_strlen (var);
> -  len16 = len * GRUB_MAX_UTF16_PER_UTF8;
> -  var16 = grub_calloc (len16 + 1, sizeof (var16[0]));
> -  if (!var16)
> +  grub_utf8_to_utf16_alloc (var, &var16, NULL);
> +
> +  if (var16 == NULL)
>      return grub_errno;
> -  len16 = grub_utf8_to_utf16 (var16, len16, (grub_uint8_t *) var, len, NULL);
> -  var16[len16] = 0;
>
>    r = grub_efi_system_table->runtime_services;
>
> @@ -250,18 +246,13 @@ grub_efi_get_variable_with_attributes (const char *var,
>    grub_efi_runtime_services_t *r;
>    grub_efi_char16_t *var16;
>    void *data;
> -  grub_size_t len, len16;
>
>    *data_out = NULL;
>    *datasize_out = 0;
>
> -  len = grub_strlen (var);
> -  len16 = len * GRUB_MAX_UTF16_PER_UTF8;
> -  var16 = grub_calloc (len16 + 1, sizeof (var16[0]));
> -  if (!var16)
> -    return GRUB_EFI_OUT_OF_RESOURCES;
> -  len16 = grub_utf8_to_utf16 (var16, len16, (grub_uint8_t *) var, len, NULL);
> -  var16[len16] = 0;
> +  grub_utf8_to_utf16_alloc (var, &var16, NULL);
> +  if (var16 == NULL)
> +    return grub_errno;
>
>    r = grub_efi_system_table->runtime_services;
>
> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
> index 1a8aff543..b25a65863 100644
> --- a/grub-core/kern/misc.c
> +++ b/grub-core/kern/misc.c
> @@ -25,6 +25,7 @@
>  #include <grub/env.h>
>  #include <grub/i18n.h>
>  #include <grub/types.h>
> +#include <grub/charset.h>
>
>  union printf_arg
>  {
> @@ -1323,6 +1324,37 @@ grub_fatal (const char *fmt, ...)
>    grub_abort ();
>  }
>
> +grub_ssize_t
> +grub_utf8_to_utf16_alloc (const char *str8, grub_uint16_t **utf16_msg, grub_uint16_t **last_position)
> +{
> +  grub_size_t len;
> +  grub_size_t len16;
> +
> +  len = grub_strlen (str8);
> +
> +  /* Check for integer overflow */
> +  if (len > GRUB_SSIZE_MAX / GRUB_MAX_UTF16_PER_UTF8 - 1)
> +    {
> +      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("string too large"));

s/string too large/string too long/?

> +      *utf16_msg = NULL;
> +      return -1;
> +    }
> +
> +  len16 = len * GRUB_MAX_UTF16_PER_UTF8;
> +
> +  *utf16_msg = grub_calloc (len16 + 1, sizeof (*utf16_msg[0]));
> +  if (*utf16_msg == NULL)
> +    return -1;
> +
> +  len16 = grub_utf8_to_utf16 (*utf16_msg, len16, (grub_uint8_t *) str8, len, NULL);
> +
> +  if (last_position)

s/last_position/last_position != NULL/

Daniel

