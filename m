Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gpWLJ-0004hY-DG
	for mharc-grub-devel@gnu.org; Fri, 01 Feb 2019 05:46:41 -0500
Received: from eggs.gnu.org ([209.51.188.92]:42652)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gpWLH-0004hO-LL
	for grub-devel@gnu.org; Fri, 01 Feb 2019 05:46:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gpWLC-0005Dv-5n
	for grub-devel@gnu.org; Fri, 01 Feb 2019 05:46:36 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:35022)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gpWL2-00057h-1K
	for grub-devel@gnu.org; Fri, 01 Feb 2019 05:46:30 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:32796 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1894639AbfBAKqQ (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 1 Feb 2019 11:46:16 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 1 Feb 2019 11:46:14 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Guillaume GARDET <guillaume.gardet@free.fr>
Cc: grub-devel@gnu.org, agraf@suse.de, leif.lindholm@linaro.org
Subject: Re: [PATCH] arm: Move initrd upper to leave more space for kernel
Message-ID: <20190201104614.coyvv5imlcwbffwc@tomti.i.net-space.pl>
References: <20190129080945.3403-1-guillaume.gardet@free.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190129080945.3403-1-guillaume.gardet@free.fr>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 01 Feb 2019 10:46:40 -0000

On Tue, Jan 29, 2019 at 09:09:45AM +0100, Guillaume GARDET wrote:
> From: Guillaume GARDET <guillaume.gardet@arm.com>
>
> This patch allows to have bigger kernels.
> If the kernel grows, then it will overwrite the initrd when it is extracted.
>
> Signed-off-by: Guillaume GARDET <guillaume.gardet@arm.com>
>
> ---
>  grub-core/loader/arm/linux.c | 2 +-
>  include/grub/arm/linux.h     | 4 ++--
>  2 files changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/loader/arm/linux.c b/grub-core/loader/arm/linux.c
> index 67ed79359..51684914c 100644
> --- a/grub-core/loader/arm/linux.c
> +++ b/grub-core/loader/arm/linux.c
> @@ -48,7 +48,7 @@ static const void *current_fdt;
>  typedef void (*kernel_entry_t) (int, unsigned long, void *);
>
>  #define LINUX_PHYS_OFFSET        (0x00008000)
> -#define LINUX_INITRD_PHYS_OFFSET (LINUX_PHYS_OFFSET + 0x02000000)
> +#define LINUX_INITRD_PHYS_OFFSET (LINUX_PHYS_OFFSET + 0x03000000)
>  #define LINUX_FDT_PHYS_OFFSET    (LINUX_INITRD_PHYS_OFFSET - 0x10000)
>
>  static grub_size_t
> diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
> index 712ba17b9..d0b24d474 100644
> --- a/include/grub/arm/linux.h
> +++ b/include/grub/arm/linux.h
> @@ -42,7 +42,7 @@ struct linux_arm_kernel_header {
>  #if defined GRUB_MACHINE_UBOOT
>  # include <grub/uboot/uboot.h>
>  # define LINUX_ADDRESS        (start_of_ram + 0x8000)
> -# define LINUX_INITRD_ADDRESS (start_of_ram + 0x02000000)
> +# define LINUX_INITRD_ADDRESS (start_of_ram + 0x03000000)
>  # define LINUX_FDT_ADDRESS    (LINUX_INITRD_ADDRESS - 0x10000)
>  # define grub_arm_firmware_get_boot_data grub_uboot_get_boot_data
>  # define grub_arm_firmware_get_machine_type grub_uboot_get_machine_type
> @@ -50,7 +50,7 @@ struct linux_arm_kernel_header {
>  #include <grub/fdtbus.h>
>  #include <grub/arm/coreboot/kernel.h>
>  # define LINUX_ADDRESS        (start_of_ram + 0x8000)
> -# define LINUX_INITRD_ADDRESS (start_of_ram + 0x02000000)
> +# define LINUX_INITRD_ADDRESS (start_of_ram + 0x03000000)
>  # define LINUX_FDT_ADDRESS    (LINUX_INITRD_ADDRESS - 0x10000)
>  static inline const void *
>  grub_arm_firmware_get_boot_data (void)

LGTM, however, I would like to hear Alex's and/or Leif's (CC-ed) opinion
about theses changes.

Daniel

