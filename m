Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dosNa-0001me-56
	for mharc-grub-devel@gnu.org; Mon, 04 Sep 2017 10:29:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57959)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dosNS-0001iV-Rr
	for grub-devel@gnu.org; Mon, 04 Sep 2017 10:29:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dosNN-00059Y-M6
	for grub-devel@gnu.org; Mon, 04 Sep 2017 10:29:26 -0400
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:36996)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dosNN-00055F-9s
	for grub-devel@gnu.org; Mon, 04 Sep 2017 10:29:21 -0400
Received: by mail-wm0-x231.google.com with SMTP id u26so4451514wma.0
	for <grub-devel@gnu.org>; Mon, 04 Sep 2017 07:29:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=IfNjzBUtPmNlZwguXTYocSzj6IcRjJHMN6QMk1/QJBQ=;
	b=DeB7DGwUO6raMFwbq96z3Df4UTUNCOdqrXMFINzMNu0nyvSQPlGn43gi4uQfMmWqdU
	rG7cum2iHjwBMnzcFODFf2hBAgLy/6gLi1+SrsSitP8kxIjJB7F1/+0iKp316VaU6nk6
	zzURiiYNdymLeHLbB/yka/wUHc83Z5Y99TLIQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=IfNjzBUtPmNlZwguXTYocSzj6IcRjJHMN6QMk1/QJBQ=;
	b=rBadTiV0ELsX5D3HyeBX1wlgf7QHkxvY7uCdtYTyv0y5wzTIhIyThb8X4EtXCj+4RT
	wMTz3fPES9UbTC/HK/uo2KCGZC04QwRE2orDVwdj4/8yhaviadBUVKGK8ii1XaCUcXuQ
	xIN8OA+GoIWA/jAh+yem0If18i69G+UUBX8wOdmJIlsnsSwA1iZ7y33X4NaxhklXF4j1
	f1tE0yOmqztPQ683XkC3VWRESyB9/5cXOyd+XgxfJ8JqYaD2WhWuvDkjNo/tbqd86PE9
	Mq1GqH6wkj+25jjvY8LYr4s/JTOpM3m8Ux25Vgpmor9/dWdWDInwXfEsjOOctvzFtywi
	DHlg==
X-Gm-Message-State: AHPjjUgXsqM4BxmdCuw16acgfN6eFMxxIkWyzHJVQlTyc/hKLQfLoErs
	paUwBt4tPe4neIaxVLSB3A==
X-Google-Smtp-Source: ADKCNb7VUc8Ia4N984llJTOhU+iIcGkexCznJg0tJwTzWkyIBLh6yxBh0ZmbIBFf41nMs3034PHrSg==
X-Received: by 10.28.56.3 with SMTP id f3mr689473wma.16.1504535358587;
	Mon, 04 Sep 2017 07:29:18 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	u127sm642982wmd.27.2017.09.04.07.29.16
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Mon, 04 Sep 2017 07:29:16 -0700 (PDT)
Date: Mon, 4 Sep 2017 15:29:15 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: [PATCH v2 09/14] arm64 linux loader: rename functions and macros
	and move to common headers
Message-ID: <20170904142915.efht5twsjkylcpmh@bivouac.eciton.net>
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-10-leif.lindholm@linaro.org>
	<CAEaD8JPtg-aFp8sX51eT5jtbKEWphg6+5GgU9T_fFY87Z_PoHg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JPtg-aFp8sX51eT5jtbKEWphg6+5GgU9T_fFY87Z_PoHg@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::231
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
X-List-Received-Date: Mon, 04 Sep 2017 14:29:32 -0000

On Thu, Aug 03, 2017 at 04:44:28PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> On Thu, Aug 3, 2017, 12:14 Leif Lindholm <leif.lindholm@linaro.org> wrote:
> 
> > In preparation for using the linux loader for 32-bit and 64-bit platforms,
> > rename
> > grub_arm64*/GRUB_ARM64* to grub_efi*/GRUB_EFI*.
> >
> > Move prototypes for now-common functions to efi/efi.h.
> >
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/loader/arm64/linux.c    | 14 +++++++-------
> >  grub-core/loader/arm64/xen_boot.c | 12 ++++++------
> >  include/grub/arm64/linux.h        | 11 ++---------
> >  include/grub/efi/efi.h            |  4 ++++
> >  4 files changed, 19 insertions(+), 22 deletions(-)
> >
> > diff --git a/grub-core/loader/arm64/linux.c
> > b/grub-core/loader/arm64/linux.c
> > index c60469e53..8cd44230d 100644
> > --- a/grub-core/loader/arm64/linux.c
> > +++ b/grub-core/loader/arm64/linux.c
> > @@ -48,9 +48,9 @@ static grub_addr_t initrd_start;
> >  static grub_addr_t initrd_end;
> >
> >  grub_err_t
> > -grub_arm64_uefi_check_image (struct grub_arm64_linux_kernel_header * lh)
> > +grub_efi_linux_check_image (struct grub_linux_kernel_header * lh)
> >  {
> > -  if (lh->magic != GRUB_ARM64_LINUX_MAGIC)
> > +  if (lh->magic != GRUB_LINUX_MAGIC_SIGNATURE)
> >      return grub_error(GRUB_ERR_BAD_OS, "invalid magic number");
> >
> >    if ((lh->code0 & 0xffff) != GRUB_PE32_MAGIC)
> > @@ -109,7 +109,7 @@ failure:
> >  }
> >
> >  grub_err_t
> > -grub_arm64_uefi_boot_image (grub_addr_t addr, grub_size_t size, char
> > *args)
> > +grub_efi_linux_boot_image (grub_addr_t addr, grub_size_t size, char *args)
> >  {
> >    grub_efi_memory_mapped_device_path_t *mempath;
> >    grub_efi_handle_t image_handle;
> > @@ -173,8 +173,8 @@ grub_linux_boot (void)
> >    if (finalize_params_linux () != GRUB_ERR_NONE)
> >      return grub_errno;
> >
> > -  return (grub_arm64_uefi_boot_image((grub_addr_t)kernel_addr,
> > -                                     kernel_size, linux_args));
> > +  return (grub_efi_linux_boot_image((grub_addr_t)kernel_addr,
> > +                                    kernel_size, linux_args));
> >  }
> >
> >  static grub_err_t
> > @@ -250,7 +250,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__
> > ((unused)),
> >                 int argc, char *argv[])
> >  {
> >    grub_file_t file = 0;
> > -  struct grub_arm64_linux_kernel_header lh;
> > +  struct grub_linux_kernel_header lh;
> >
> >    grub_dl_ref (my_mod);
> >
> > @@ -269,7 +269,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__
> > ((unused)),
> >    if (grub_file_read (file, &lh, sizeof (lh)) < (long) sizeof (lh))
> >      return grub_errno;
> >
> > -  if (grub_arm64_uefi_check_image (&lh) != GRUB_ERR_NONE)
> > +  if (grub_efi_linux_check_image (&lh) != GRUB_ERR_NONE)
> >      goto fail;
> >
> >    grub_loader_unset();
> > diff --git a/grub-core/loader/arm64/xen_boot.c
> > b/grub-core/loader/arm64/xen_boot.c
> > index d092a53ed..e8720584b 100644
> > --- a/grub-core/loader/arm64/xen_boot.c
> > +++ b/grub-core/loader/arm64/xen_boot.c
> > @@ -67,7 +67,7 @@ typedef enum module_type module_type_t;
> >
> >  struct xen_hypervisor_header
> >  {
> > -  struct grub_arm64_linux_kernel_header efi_head;
> > +  struct grub_linux_kernel_header efi_head;
> >
> >    /* This is always PE\0\0.  */
> >    grub_uint8_t signature[GRUB_PE32_SIGNATURE_SIZE];
> > @@ -254,9 +254,9 @@ xen_boot (void)
> >    if (err)
> >      return err;
> >
> > -  return grub_arm64_uefi_boot_image (xen_hypervisor->start,
> > -                                    xen_hypervisor->size,
> > -                                    xen_hypervisor->cmdline);
> > +  return grub_efi_linux_boot_image (xen_hypervisor->start,
> > +                                   xen_hypervisor->size,
> > +                                   xen_hypervisor->cmdline);
> >  }
> >
> >  static void
> > @@ -458,8 +458,8 @@ grub_cmd_xen_hypervisor (grub_command_t cmd
> > __attribute__ ((unused)),
> >
> >    if (grub_file_read (file, &sh, sizeof (sh)) != (long) sizeof (sh))
> >      goto fail;
> > -  if (grub_arm64_uefi_check_image
> > -      ((struct grub_arm64_linux_kernel_header *) &sh) != GRUB_ERR_NONE)
> > +  if (grub_efi_linux_check_image
> > +      ((struct grub_linux_kernel_header *) &sh) != GRUB_ERR_NONE)
> >      goto fail;
> >    grub_file_seek (file, 0);
> >
> > diff --git a/include/grub/arm64/linux.h b/include/grub/arm64/linux.h
> > index a981df5d1..e53be83b1 100644
> > --- a/include/grub/arm64/linux.h
> > +++ b/include/grub/arm64/linux.h
> > @@ -19,12 +19,10 @@
> >  #ifndef GRUB_LINUX_CPU_HEADER
> >  #define GRUB_LINUX_CPU_HEADER 1
> >
> > -#include <grub/efi/efi.h>
> > -
> > -#define GRUB_ARM64_LINUX_MAGIC 0x644d5241 /* 'ARM\x64' */
> > +#define GRUB_LINUX_MAGIC_SIGNATURE 0x644d5241 /* 'ARM\x64' */
> >
> This doesn't sound arm64-independent.

No more then the x86 versions are?
The intent was to reuse a common name across architectures, with
architecture-specific content.

That was my interpretation of the i386 definition.
Are you suggesting that that too should be renamed?

> >
> >  /* From linux/Documentation/arm64/booting.txt */
> > -struct grub_arm64_linux_kernel_header
> > +struct grub_linux_kernel_header
> >  {
> >
> This makes it confusing with x86 counterpart.

If it is meant to be an x86-specific struct, why does it have an
architecture-independent sounding name?

/
    Leif

> >    grub_uint32_t code0;         /* Executable code */
> >    grub_uint32_t code1;         /* Executable code */
> > @@ -38,9 +36,4 @@ struct grub_arm64_linux_kernel_header
> >    grub_uint32_t hdr_offset;    /* Offset of PE/COFF header */
> >  };
> >
> > -grub_err_t grub_arm64_uefi_check_image (struct
> > grub_arm64_linux_kernel_header
> > -                                        *lh);
> > -grub_err_t grub_arm64_uefi_boot_image (grub_addr_t addr, grub_size_t size,
> > -                                       char *args);
> > -
> >  #endif /* ! GRUB_LINUX_CPU_HEADER */
> > diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> > index a58774efc..149969941 100644
> > --- a/include/grub/efi/efi.h
> > +++ b/include/grub/efi/efi.h
> > @@ -92,6 +92,10 @@ void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);
> >  #endif
> >  #if defined(__aarch64__)
> >  grub_err_t EXPORT_FUNC(grub_efi_get_ram_base)(grub_addr_t *);
> > +#include <grub/cpu/linux.h>
> > +grub_err_t grub_efi_linux_check_image(struct grub_linux_kernel_header
> > *lh);
> > +grub_err_t grub_efi_linux_boot_image(grub_addr_t addr, grub_size_t size,
> > +                                    char *args);
> >  #endif
> >
> >  grub_addr_t grub_efi_modules_addr (void);
> > --
> > 2.11.0
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


