Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lFicN-0003AC-8T
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2021 14:17:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:36726)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lFicL-00038K-HZ
 for grub-devel@gnu.org; Fri, 26 Feb 2021 14:17:37 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43068)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lFicJ-0005k9-4o
 for grub-devel@gnu.org; Fri, 26 Feb 2021 14:17:37 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58934 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2093625AbhBZTRW (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 26 Feb 2021 20:17:22 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 26 Feb 2021 20:17:20 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 Leif Lindholm <leif@nuviainc.com>
Subject: Re: [RESEND PATCH 1/1] efi: device-tree must be in
 EfiACPIReclaimMemory
Message-ID: <20210226191720.rfq5uaugdj37yoee@tomti.i.net-space.pl>
References: <20210129153229.843-1-xypron.glpk@gmx.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210129153229.843-1-xypron.glpk@gmx.de>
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
X-List-Received-Date: Fri, 26 Feb 2021 19:17:37 -0000

On Fri, Jan 29, 2021 at 04:32:29PM +0100, Heinrich Schuchardt wrote:
> According to the Embedded Base Boot Requirements (EBBR) specification the
> device-tree passed to Linux as a configuration table must reside in
> EfiACPIReclaimMemory.
>
> Signed-off-by: Heinrich Schuchardt <xypron.glpk@gmx.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

> ---
> Resend due to Leif's changed email address
> ---
>  grub-core/loader/efi/fdt.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c
> index ee9c5592c..57ee81686 100644
> --- a/grub-core/loader/efi/fdt.c
> +++ b/grub-core/loader/efi/fdt.c
> @@ -25,6 +25,7 @@
>  #include <grub/efi/efi.h>
>  #include <grub/efi/fdtload.h>
>  #include <grub/efi/memory.h>
> +#include <grub/cpu/efi/memory.h>
>
>  static void *loaded_fdt;
>  static void *fdt;
> @@ -60,7 +61,10 @@ grub_fdt_load (grub_size_t additional_size)
>    size += additional_size;
>
>    grub_dprintf ("linux", "allocating %d bytes for fdt\n", size);
> -  fdt = grub_efi_allocate_any_pages (GRUB_EFI_BYTES_TO_PAGES (size));
> +  fdt = grub_efi_allocate_pages_real (GRUB_EFI_MAX_USABLE_ADDRESS,
> +				      GRUB_EFI_BYTES_TO_PAGES (size),
> +				      GRUB_EFI_ALLOCATE_MAX_ADDRESS,
> +				      GRUB_EFI_ACPI_RECLAIM_MEMORY);
>    if (!fdt)
>      return NULL;
>
> --
> 2.29.2

