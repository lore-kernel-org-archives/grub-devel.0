Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gKItm-0006ui-9W
	for mharc-grub-devel@gnu.org; Wed, 07 Nov 2018 03:09:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37171)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gKItj-0006gi-6X
	for grub-devel@gnu.org; Wed, 07 Nov 2018 03:09:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gKIlY-0004Fm-Q6
	for grub-devel@gnu.org; Wed, 07 Nov 2018 03:00:54 -0500
Received: from mail-wm1-x342.google.com ([2a00:1450:4864:20::342]:39249)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gKIlX-0003jm-Pu
	for grub-devel@gnu.org; Wed, 07 Nov 2018 03:00:44 -0500
Received: by mail-wm1-x342.google.com with SMTP id u13-v6so14828714wmc.4
	for <grub-devel@gnu.org>; Wed, 07 Nov 2018 00:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=98NDrZ9vxC2ESGNXUe+UL/2tVJFy3gFhOJy3OXJe/hA=;
	b=g7xBh3pOJlKFJywcfQg2av9td5oyKI0mSqyw3/UOsHc3BhJHn98ag2mo/zfxc7kLYd
	BRogWwmsLpEVd9VxOlgX1mKpkXZBZJTH7jyqt92p59S+8ROfLKOhWzQM29eItIVCpv5Y
	Wu3DV+O7q+DmkHwuJ9hzwsYz6CdyposTjoxCc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=98NDrZ9vxC2ESGNXUe+UL/2tVJFy3gFhOJy3OXJe/hA=;
	b=WYc13IqpXopLDTP/gdf9UE3z0axk5KkzPvYWOeaIMmEw7Q6pfcKPqWHWkpV/i4kyQi
	BYum6NVO4om/dlImzfJbU1vDKoLJTuULf/hg7Fg0pB0Z/eTlMc1zz9K8p104G1xYdik/
	8ZPyDhGjE9blpv06oqdVEqaQSlwHXkAro9n0ApS+CjDLleIIieJVKR9xvf3b9HdwKbWf
	hrMajN204CWfy4ZVtYdcCNeb+IqwLY4Gcj4o7EU3dwHbNmRqnJspEQe9MTFf75q3tykp
	KOOicDerpTRqw5fmZXH9QaniVb8iB9WzazSXNTAKn6Bzu73Hse5ptd4wq49hzhAKFKPD
	ngOA==
X-Gm-Message-State: AGRZ1gIGXhg4cr1Xe/HHBIW+Zfk15gsUkJKf06Vuxi052ugGD1EAUv+d
	nsTTKlq/6GSfslNSQU4tQJkyNQ==
X-Google-Smtp-Source: AJdET5eSj/TMnUETuqTQjR+d1ejFMvtyUfOFKoYFOOLdYV+av2G0IWhj31KeO3ucvKqmb1yf74QljQ==
X-Received: by 2002:a1c:c46:: with SMTP id 67-v6mr1011590wmm.6.1541577629843; 
	Wed, 07 Nov 2018 00:00:29 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	e10-v6sm38063609wrp.56.2018.11.07.00.00.28
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Wed, 07 Nov 2018 00:00:29 -0800 (PST)
Date: Wed, 7 Nov 2018 08:00:27 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
	Paul Walmsley <paul.walmsley@sifive.com>,
	David Abdurachmanov <david.abdurachmanov@gmail.com>,
	atish.patra@wdc.com, schwab@suse.de, Michael Chang <mchang@suse.com>,
	Alistair Francis <Alistair.Francis@wdc.com>,
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	"greentime @ andestech . com" <greentime@andestech.com>,
	"rickchen36 @ gmail . com" <rickchen36@gmail.com>,
	Bin Meng <bmeng.cn@gmail.com>
Subject: Re: [PATCH 1/9] efi: Rename armxx to arch
Message-ID: <20181107080027.vgnhevsvpsm3v6je@bivouac.eciton.net>
References: <20181106175837.9083-1-agraf@suse.de>
	<20181106175837.9083-2-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181106175837.9083-2-agraf@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::342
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
X-List-Received-Date: Wed, 07 Nov 2018 08:09:12 -0000

On Tue, Nov 06, 2018 at 06:58:29PM +0100, Alexander Graf wrote:
> Some architectures want to boot Linux as plain UEFI binary. Today that
> really only encompasses ARM and AArch64, but going forward more
> architectures may adopt that model.
> 
> So rename our internal API accordingly.
> 
> Signed-off-by: Alexander Graf <agraf@suse.de>

Certainly no objection to this.
Only comment: if this is the way to go, perhaps linux.c should move to
loader/efi/linux-generic.c or something?

Anyway - Acked-by: Leif Lindholm <leif.lindholm@linaro.org>

> ---
>  grub-core/loader/arm64/linux.c    | 10 +++++-----
>  grub-core/loader/arm64/xen_boot.c |  6 +++---
>  include/grub/arm/linux.h          |  2 +-
>  include/grub/arm64/linux.h        |  2 +-
>  include/grub/efi/efi.h            |  4 ++--
>  5 files changed, 12 insertions(+), 12 deletions(-)
> 
> diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
> index 1f86229f8..bee9859aa 100644
> --- a/grub-core/loader/arm64/linux.c
> +++ b/grub-core/loader/arm64/linux.c
> @@ -48,7 +48,7 @@ static grub_addr_t initrd_start;
>  static grub_addr_t initrd_end;
>  
>  grub_err_t
> -grub_armxx_efi_linux_check_image (struct linux_armxx_kernel_header * lh)
> +grub_arch_efi_linux_check_image (struct linux_arch_kernel_header * lh)
>  {
>    if (lh->magic != GRUB_LINUX_ARMXX_MAGIC_SIGNATURE)
>      return grub_error(GRUB_ERR_BAD_OS, "invalid magic number");
> @@ -109,7 +109,7 @@ failure:
>  }
>  
>  grub_err_t
> -grub_armxx_efi_linux_boot_image (grub_addr_t addr, grub_size_t size, char *args)
> +grub_arch_efi_linux_boot_image (grub_addr_t addr, grub_size_t size, char *args)
>  {
>    grub_efi_memory_mapped_device_path_t *mempath;
>    grub_efi_handle_t image_handle;
> @@ -172,7 +172,7 @@ grub_linux_boot (void)
>    if (finalize_params_linux () != GRUB_ERR_NONE)
>      return grub_errno;
>  
> -  return (grub_armxx_efi_linux_boot_image((grub_addr_t)kernel_addr,
> +  return (grub_arch_efi_linux_boot_image((grub_addr_t)kernel_addr,
>                                            kernel_size, linux_args));
>  }
>  
> @@ -286,7 +286,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
>  		int argc, char *argv[])
>  {
>    grub_file_t file = 0;
> -  struct linux_armxx_kernel_header lh;
> +  struct linux_arch_kernel_header lh;
>  
>    grub_dl_ref (my_mod);
>  
> @@ -305,7 +305,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
>    if (grub_file_read (file, &lh, sizeof (lh)) < (long) sizeof (lh))
>      return grub_errno;
>  
> -  if (grub_armxx_efi_linux_check_image (&lh) != GRUB_ERR_NONE)
> +  if (grub_arch_efi_linux_check_image (&lh) != GRUB_ERR_NONE)
>      goto fail;
>  
>    grub_loader_unset();
> diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/xen_boot.c
> index 1003a0b99..fdf0a346a 100644
> --- a/grub-core/loader/arm64/xen_boot.c
> +++ b/grub-core/loader/arm64/xen_boot.c
> @@ -265,7 +265,7 @@ xen_boot (void)
>    if (err)
>      return err;
>  
> -  return grub_armxx_efi_linux_boot_image (xen_hypervisor->start,
> +  return grub_arch_efi_linux_boot_image (xen_hypervisor->start,
>  					  xen_hypervisor->size,
>  					  xen_hypervisor->cmdline);
>  }
> @@ -468,8 +468,8 @@ grub_cmd_xen_hypervisor (grub_command_t cmd __attribute__ ((unused)),
>  
>    if (grub_file_read (file, &sh, sizeof (sh)) != (long) sizeof (sh))
>      goto fail;
> -  if (grub_armxx_efi_linux_check_image
> -      ((struct linux_armxx_kernel_header *) &sh) != GRUB_ERR_NONE)
> +  if (grub_arch_efi_linux_check_image
> +      ((struct linux_arch_kernel_header *) &sh) != GRUB_ERR_NONE)
>      goto fail;
>    grub_file_seek (file, 0);
>  
> diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
> index 712ba17b9..995800126 100644
> --- a/include/grub/arm/linux.h
> +++ b/include/grub/arm/linux.h
> @@ -36,7 +36,7 @@ struct linux_arm_kernel_header {
>  
>  #if defined(__arm__)
>  # define GRUB_LINUX_ARMXX_MAGIC_SIGNATURE GRUB_LINUX_ARM_MAGIC_SIGNATURE
> -# define linux_armxx_kernel_header linux_arm_kernel_header
> +# define linux_arch_kernel_header linux_arm_kernel_header
>  #endif
>  
>  #if defined GRUB_MACHINE_UBOOT
> diff --git a/include/grub/arm64/linux.h b/include/grub/arm64/linux.h
> index 8655067e0..4269adc6d 100644
> --- a/include/grub/arm64/linux.h
> +++ b/include/grub/arm64/linux.h
> @@ -38,7 +38,7 @@ struct linux_arm64_kernel_header
>  
>  #if defined(__aarch64__)
>  # define GRUB_LINUX_ARMXX_MAGIC_SIGNATURE GRUB_LINUX_ARM64_MAGIC_SIGNATURE
> -# define linux_armxx_kernel_header linux_arm64_kernel_header
> +# define linux_arch_kernel_header linux_arm64_kernel_header
>  #endif
>  
>  #endif /* ! GRUB_ARM64_LINUX_HEADER */
> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> index 2c6648d46..ec44aef7e 100644
> --- a/include/grub/efi/efi.h
> +++ b/include/grub/efi/efi.h
> @@ -94,8 +94,8 @@ extern void (*EXPORT_VAR(grub_efi_net_config)) (grub_efi_handle_t hnd,
>  void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);
>  grub_err_t EXPORT_FUNC(grub_efi_get_ram_base)(grub_addr_t *);
>  #include <grub/cpu/linux.h>
> -grub_err_t grub_armxx_efi_linux_check_image(struct linux_armxx_kernel_header *lh);
> -grub_err_t grub_armxx_efi_linux_boot_image(grub_addr_t addr, grub_size_t size,
> +grub_err_t grub_arch_efi_linux_check_image(struct linux_arch_kernel_header *lh);
> +grub_err_t grub_arch_efi_linux_boot_image(grub_addr_t addr, grub_size_t size,
>                                             char *args);
>  #endif
>  
> -- 
> 2.12.3
> 

