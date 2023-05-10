Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pwhFZ-0005tp-B6
	for mharc-grub-devel@gnu.org; Wed, 10 May 2023 06:40:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1pwhFY-0005tf-0E
 for grub-devel@gnu.org; Wed, 10 May 2023 06:40:48 -0400
Received: from dfw.source.kernel.org ([139.178.84.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1pwhFW-0001W0-4u
 for grub-devel@gnu.org; Wed, 10 May 2023 06:40:47 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 615E4632C6
 for <grub-devel@gnu.org>; Wed, 10 May 2023 10:40:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F430C433EF
 for <grub-devel@gnu.org>; Wed, 10 May 2023 10:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1683715243;
 bh=/Xo0GaB+uvzPEBH4Vv03O/2/RDuC6yh0hgzYWSZoaPs=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=tikT38g5MnzmYNluuw3s8D3ZaaO+krHj6XFBFfvvJOK5L1CYMzKMcX+8ot7MSRtYp
 EYQbvAmW/jz+snpF4oak1inYfAFLZtSFXZwP7wzh/nGzezb0JYzVrVGta5rfDLw6co
 acBum2IizoQAz+/VqMAkofgxRk9bzDIRVvUUaMxCCt6WZcAN2gNER6CRA9IvO50e/J
 cOGKZTiE20jzAb3sdnMVzfkOMoFz1c7/hd8sFdARzQ+MRaT63LEpSTE7cy0WLlOAme
 X5YrJxFJKRpjPZWoI7yc2iLP5ZzK/myS1lJ+pdih3NuVe6lyJ6XtB583G/lm60yTdS
 /CuWZMg1a11QQ==
Received: by mail-lj1-f174.google.com with SMTP id
 38308e7fff4ca-2ac8cc8829fso60490391fa.3
 for <grub-devel@gnu.org>; Wed, 10 May 2023 03:40:43 -0700 (PDT)
X-Gm-Message-State: AC+VfDwyCzeulzwVkmDpUFR1xvDOCtvSC41nxTmjWAQtJRisA1UmP6XA
 8FVSo778BfjRAZgFG84VwV+TeKw9TnBdIu3NpKk=
X-Google-Smtp-Source: ACHHUZ5CdFRvXw6UUJW5qi/ExF54XkK20SOLWuCbS/VvDfYJqsvWKW2lPMeTd25P5ApaFkfWtvxkRYmFJDTolhhLpWw=
X-Received: by 2002:a2e:350f:0:b0:2ac:7472:5486 with SMTP id
 z15-20020a2e350f000000b002ac74725486mr1680891ljz.17.1683715241603; Wed, 10
 May 2023 03:40:41 -0700 (PDT)
MIME-Version: 1.0
References: <20230509165341.1609558-1-ardb@kernel.org>
 <20230509165341.1609558-6-ardb@kernel.org>
In-Reply-To: <20230509165341.1609558-6-ardb@kernel.org>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Wed, 10 May 2023 12:40:30 +0200
X-Gmail-Original-Message-ID: <CAMj1kXG5eW2ND8RQSnsjqNkBts=CWXN0bYr6+WqqPcUJ-Y+=Og@mail.gmail.com>
Message-ID: <CAMj1kXG5eW2ND8RQSnsjqNkBts=CWXN0bYr6+WqqPcUJ-Y+=Og@mail.gmail.com>
Subject: Re: [PATCH 5/5] efi: Use generic EFI loader for x86_64
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=139.178.84.217; envelope-from=ardb@kernel.org;
 helo=dfw.source.kernel.org
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 10 May 2023 10:40:48 -0000

On Tue, 9 May 2023 at 18:53, Ard Biesheuvel <ardb@kernel.org> wrote:
>
> Switch the x86_64 build to the generic EFI loader, which exposes the
> initrd via the LoadFile2 protocol instead of the x86-specific setup
> header. This will launch the Linux kernel via its EFI stub, which
> performs its own initialization in the EFI boot services context before
> calling ExitBootServices() and performing the bare metal Linux boot.
>
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
> ---
>  grub-core/Makefile.core.def  |  6 +-----
>  grub-core/kern/efi/mm.c      |  2 +-
>  grub-core/loader/efi/linux.c | 12 ++++++++++++
>  include/grub/efi/efi.h       |  2 ++
>  4 files changed, 16 insertions(+), 6 deletions(-)
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index c17d022195b3fdca..f9e89a0cc4389dd0 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -1822,7 +1822,6 @@ module = {
>
>  module = {
>    name = linux;
> -  x86 = loader/i386/linux.c;
>    i386_xen_pvh = loader/i386/linux.c;
>    xen = loader/i386/xen.c;
>    i386_pc = lib/i386/pc/vesa_modes_table.c;
> @@ -1832,11 +1831,8 @@ module = {
>    sparc64_ieee1275 = loader/sparc64/ieee1275/linux.c;
>    ia64_efi = loader/ia64/efi/linux.c;
>    arm_coreboot = loader/arm/linux.c;
> -  arm_efi = loader/efi/linux.c;
> +  efi = loader/efi/linux.c;

This change breaks the build for i386_efi. Any suggestions on how to
rephrase this?

>    arm_uboot = loader/arm/linux.c;
> -  arm64 = loader/efi/linux.c;
> -  riscv32 = loader/efi/linux.c;
> -  riscv64 = loader/efi/linux.c;
>    emu = loader/emu/linux.c;
>    common = loader/linux.c;
>    common = lib/cmdline.c;
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index 09225a7c08e4d066..9ba0b8814fe16cc9 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -653,7 +653,7 @@ grub_efi_mm_init (void)
>    grub_mm_add_region_fn = grub_efi_mm_add_regions;
>  }
>
> -#if defined (__aarch64__) || defined (__arm__) || defined (__riscv)
> +#if defined (__aarch64__) || defined (__arm__) || defined (__riscv) || defined(__x86_64__)
>  grub_err_t
>  grub_efi_get_ram_base(grub_addr_t *base_addr)
>  {
> diff --git a/grub-core/loader/efi/linux.c b/grub-core/loader/efi/linux.c
> index 15e0686549d7ecca..3cf596f56e8eac4f 100644
> --- a/grub-core/loader/efi/linux.c
> +++ b/grub-core/loader/efi/linux.c
> @@ -125,6 +125,7 @@ grub_arch_efi_linux_load_image_header (grub_file_t file,
>    return GRUB_ERR_NONE;
>  }
>
> +#ifndef __x86_64__
>  static grub_err_t
>  finalize_params_linux (void)
>  {
> @@ -169,6 +170,7 @@ failure:
>    grub_fdt_unload();
>    return grub_error(GRUB_ERR_BAD_OS, "failed to install/update FDT");
>  }
> +#endif
>
>  grub_err_t
>  grub_arch_efi_linux_boot_image (grub_addr_t addr, grub_size_t size, char *args)
> @@ -231,8 +233,10 @@ grub_arch_efi_linux_boot_image (grub_addr_t addr, grub_size_t size, char *args)
>  static grub_err_t
>  grub_linux_boot (void)
>  {
> +#ifndef __x86_64__
>    if (finalize_params_linux () != GRUB_ERR_NONE)
>      return grub_errno;
> +#endif
>
>    return (grub_arch_efi_linux_boot_image((grub_addr_t)kernel_addr,
>                                            kernel_size, linux_args));
> @@ -253,7 +257,9 @@ grub_linux_unload (void)
>    if (kernel_addr)
>      grub_efi_free_pages ((grub_addr_t) kernel_addr,
>                          GRUB_EFI_BYTES_TO_PAGES (kernel_size));
> +#ifndef __x86_64__
>    grub_fdt_unload ();
> +#endif
>
>    if (initrd_lf2_handle != NULL)
>      {
> @@ -391,6 +397,12 @@ grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),
>        return GRUB_ERR_NONE;
>      }
>
> +#ifdef __x86_64__
> +  grub_error (GRUB_ERR_INVALID_COMMAND,
> +              N_("selected Linux kernel does not support loadfile2 initrd loading"));
> +  goto fail;
> +#endif
> +
>    initrd_size = grub_get_initrd_size (&initrd_ctx);
>    grub_dprintf ("linux", "Loading initrd\n");
>
> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> index 444bf5b0b53e31fe..c56abfbd6ba45ab8 100644
> --- a/include/grub/efi/efi.h
> +++ b/include/grub/efi/efi.h
> @@ -112,6 +112,8 @@ extern void (*EXPORT_VAR(grub_efi_net_config)) (grub_efi_handle_t hnd,
>
>  #if defined(__arm__) || defined(__aarch64__) || defined(__riscv)
>  void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);
> +#endif
> +#if defined(__arm__) || defined(__aarch64__) || defined(__riscv) || defined(__x86_64__)
>  grub_err_t EXPORT_FUNC(grub_efi_get_ram_base)(grub_addr_t *);
>  #include <grub/file.h>
>  grub_err_t grub_arch_efi_linux_load_image_header(grub_file_t file,
> --
> 2.39.2
>

