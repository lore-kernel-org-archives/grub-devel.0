Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kXW3B-0006R0-Km
	for mharc-grub-devel@gnu.org; Tue, 27 Oct 2020 16:58:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41040)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kXW3A-0006Oz-3v
 for grub-devel@gnu.org; Tue, 27 Oct 2020 16:58:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58150)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kXW37-0000cC-MV
 for grub-devel@gnu.org; Tue, 27 Oct 2020 16:58:35 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57912 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1966007AbgJ0U6a (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 27 Oct 2020 21:58:30 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 27 Oct 2020 21:58:25 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tpm: Add debug information for device protocol and
 eventlog
Message-ID: <20201027205825.hvporq7q7rkew4jz@tomti.i.net-space.pl>
References: <20200729133327.53814-1-tianjia.zhang@linux.alibaba.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200729133327.53814-1-tianjia.zhang@linux.alibaba.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/10/27 14:03:44
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Tue, 27 Oct 2020 20:58:36 -0000

Hi,

First of all, sorry for late reply...

On Wed, Jul 29, 2020 at 09:33:27PM +0800, Tianjia Zhang wrote:
> Add a number of debug logs to the tpm module. The condition tag
> for opening debugging is `tpm`. On TPM machines, this will bring
> great convenience to diagnosis and debugging.
>
> Signed-off-by: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
> ---
>  grub-core/commands/efi/tpm.c | 21 +++++++++++++++++----
>  1 file changed, 17 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/commands/efi/tpm.c b/grub-core/commands/efi/tpm.c
> index b03b6b296..9b2cd43f1 100644
> --- a/grub-core/commands/efi/tpm.c
> +++ b/grub-core/commands/efi/tpm.c
> @@ -56,9 +56,12 @@ grub_tpm1_present (grub_efi_tpm_protocol_t *tpm)
>
>    if (status != GRUB_EFI_SUCCESS || caps.TPMDeactivatedFlag
>        || !caps.TPMPresentFlag)
> -    return tpm1_present = 0;
> +    tpm1_present = 0;
>
> -  return tpm1_present = 1;
> +  tpm1_present = 1;
> +
> +  grub_dprintf ("tpm", "tpm1 %s present\n", tpm1_present ? "" : "NOT");
> +  return (grub_efi_boolean_t) tpm1_present;

This does not work as you expect. tpm1 will be always reported as present.

>  }
>
>  static grub_efi_boolean_t
> @@ -75,9 +78,12 @@ grub_tpm2_present (grub_efi_tpm2_protocol_t *tpm)
>    status = efi_call_2 (tpm->get_capability, tpm, &caps);
>
>    if (status != GRUB_EFI_SUCCESS || !caps.TPMPresentFlag)
> -    return tpm2_present = 0;
> +    tpm2_present = 0;
> +
> +  tpm2_present = 1;
>
> -  return tpm2_present = 1;
> +  grub_dprintf ("tpm", "tpm2 %s present\n", tpm2_present ? "" : "NOT");
> +  return (grub_efi_boolean_t) tpm2_present;
>  }

Ditto except WRT tpm2.

>  static grub_efi_boolean_t
> @@ -102,6 +108,7 @@ grub_tpm_handle_find (grub_efi_handle_t *tpm_handle,
>        *tpm_handle = handles[0];
>        grub_tpm_version = 1;
>        *protocol_version = 1;
> +      grub_dprintf ("tpm", "TPM handle Found, version: 1\n");
>        return 1;
>      }
>
> @@ -113,9 +120,11 @@ grub_tpm_handle_find (grub_efi_handle_t *tpm_handle,
>        *tpm_handle = handles[0];
>        grub_tpm_version = 2;
>        *protocol_version = 2;
> +      grub_dprintf ("tpm", "TPM handle Found, version: 2\n");
>        return 1;
>      }
>
> +  grub_dprintf ("tpm", "NO TPM handle Found\n");
>    return 0;
>  }
>
> @@ -147,6 +156,8 @@ grub_tpm1_log_event (grub_efi_handle_t tpm_handle, unsigned char *buf,
>    event->EventSize = grub_strlen (description) + 1;
>    grub_memcpy (event->Event, description, event->EventSize);
>
> +  grub_dprintf ("tpm", "tpm1 log_extend_event, pcr = %d, size = %d, %s\n",
> +                pcr, (int)size, description);

Could you use PRIxGRUB_* macro from include/grub/types.h instead of "%d" for size here?

>    algorithm = TCG_ALG_SHA;
>    status = efi_call_7 (tpm->log_extend_event, tpm, (grub_addr_t) buf, (grub_uint64_t) size,
>  		       algorithm, event, &eventnum, &lastevent);
> @@ -199,6 +210,8 @@ grub_tpm2_log_event (grub_efi_handle_t tpm_handle, unsigned char *buf,
>      sizeof (*event) - sizeof (event->Event) + grub_strlen (description) + 1;
>    grub_memcpy (event->Event, description, grub_strlen (description) + 1);
>
> +  grub_dprintf ("tpm", "tpm2 log_extend_event, pcr = %d, size = %d, %s\n",
> +                pcr, (int)size, description);

Ditto.

However, I would prefer if you print this only from grub_tpm_measure()
function without tpm1/tpm2 prefix.

Daniel

