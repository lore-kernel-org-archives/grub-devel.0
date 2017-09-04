Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dosPS-0002pj-7P
	for mharc-grub-devel@gnu.org; Mon, 04 Sep 2017 10:31:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58739)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dosPK-0002mE-VP
	for grub-devel@gnu.org; Mon, 04 Sep 2017 10:31:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dosPE-0006uS-Sc
	for grub-devel@gnu.org; Mon, 04 Sep 2017 10:31:21 -0400
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:38881)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dosPE-0006tl-MR
	for grub-devel@gnu.org; Mon, 04 Sep 2017 10:31:16 -0400
Received: by mail-wm0-x229.google.com with SMTP id 187so4422504wmn.1
	for <grub-devel@gnu.org>; Mon, 04 Sep 2017 07:31:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=NArjYibK7YF+y2y7KYnedyHcofBg8N+uGlWgD+ARTz4=;
	b=Ujhl64rmEyZkw1RrT3ZldkbI/H0wQsBiebZJCwMxokkWjhJug4h+PGmZUo39jG4MWT
	I9vlfCmAL60tHVd5Vv6WjJR74myoGkdM9oFOPIN6drdrgPkmA533/cQBvGuBmDzEZzEg
	AipAdu/C/Q/outJliZXmokecLtSrQt8ImaUY0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=NArjYibK7YF+y2y7KYnedyHcofBg8N+uGlWgD+ARTz4=;
	b=UfBLM6qfmPAbBN3HSWDd29qQLB3LxiJlcSBRbdcrOklpjUCM6MluiTq5cNIiCyyTdb
	kNsiSi+AzCyAWomBsVJqSAMpH2hi4dllPlWfLsGdhPkD/VLuUb+L8QJQPWF7IU47qD6V
	PRptr3BGeL15Zh0y8IKCQrIuUn9goKDtjC/55SSoOZVaeNP6UrIU2GaYt92R903N5GW3
	/Qr0oMyLd8qX0dts4F8UZj8OuOLD0NvB36Mnef0R4brB+Deqy2bw8G3/81wlB68accop
	HBXVSti+Zap1IIJ3GFNUEPzk6PeW3HdT/210JUqP5JGx6dokBAC2XfwG3Ipt5aWgecqJ
	pEIA==
X-Gm-Message-State: AHPjjUhq53tDcAzJ+LNUvPVtAqW4j39t93jgrVB5mbjMdsuMQoKC6eKl
	m6Hjy2Zz1u1DUFASDfILmA==
X-Google-Smtp-Source: ADKCNb7jRObCXc0m3JmIrgn796gRWFVjAULP8K/fA9jN6u4wqRV01T0a9s7cvE7seu+pvfYMrEZmnA==
X-Received: by 10.28.155.11 with SMTP id d11mr650981wme.4.1504535475303;
	Mon, 04 Sep 2017 07:31:15 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by smtp.gmail.com with ESMTPSA id 1sm674302wml.31.2017.09.04.07.31.14
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Mon, 04 Sep 2017 07:31:14 -0700 (PDT)
Date: Mon, 4 Sep 2017 15:31:12 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: [PATCH v2 10/14] loader: switch arm/linux to
	grub_linux_kernel_header struct
Message-ID: <20170904143112.757ohoxxpugoruhi@bivouac.eciton.net>
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-11-leif.lindholm@linaro.org>
	<CAEaD8JN6SLMwaGMMZuNiB+A+8ZhBCNGOFDkSiP8RAkd_8ugyGQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEaD8JN6SLMwaGMMZuNiB+A+8ZhBCNGOFDkSiP8RAkd_8ugyGQ@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::229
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
X-List-Received-Date: Mon, 04 Sep 2017 14:31:29 -0000

On Mon, Aug 07, 2017 at 02:07:19PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> Le Thu, Aug 3, 2017 à 12:15 PM, Leif Lindholm <leif.lindholm@linaro.org> a
> écrit :
> 
> > Use kernel header struct and generic magic definition to align with
> > arm64/linux loader.
> >
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/loader/arm/linux.c | 11 +++++------
> >  include/grub/arm/linux.h     | 15 ++++++++++++---
> >  2 files changed, 17 insertions(+), 9 deletions(-)
> >
> > diff --git a/grub-core/loader/arm/linux.c b/grub-core/loader/arm/linux.c
> > index e64c79a95..067f69894 100644
> > --- a/grub-core/loader/arm/linux.c
> > +++ b/grub-core/loader/arm/linux.c
> > @@ -46,9 +46,6 @@ static const void *current_fdt;
> >
> >  typedef void (*kernel_entry_t) (int, unsigned long, void *);
> >
> > -#define LINUX_ZIMAGE_OFFSET    0x24
> > -#define LINUX_ZIMAGE_MAGIC     0x016f2818
> > -
> >  #define LINUX_PHYS_OFFSET        (0x00008000)
> >  #define LINUX_INITRD_PHYS_OFFSET (LINUX_PHYS_OFFSET + 0x02000000)
> >  #define LINUX_FDT_PHYS_OFFSET    (LINUX_INITRD_PHYS_OFFSET - 0x10000)
> > @@ -315,6 +312,7 @@ linux_boot (void)
> >  static grub_err_t
> >  linux_load (const char *filename, grub_file_t file)
> >  {
> > +  struct grub_linux_kernel_header *lh;
> >    int size;
> >
> >    size = grub_file_size (file);
> > @@ -337,9 +335,10 @@ linux_load (const char *filename, grub_file_t file)
> >        return grub_errno;
> >      }
> >
> > -  if (size > LINUX_ZIMAGE_OFFSET + 4
> > -      && *(grub_uint32_t *) (linux_addr + LINUX_ZIMAGE_OFFSET)
> > -      == LINUX_ZIMAGE_MAGIC)
> > +  lh = (void *) linux_addr;
> > +
> > +  if ((grub_size_t) size > sizeof (*lh) &&
> > +      lh->magic == GRUB_LINUX_MAGIC_SIGNATURE)
> >      ;
> >    else if (size > 0x8000 && *(grub_uint32_t *) (linux_addr) == 0xea000006
> >            && machine_type == GRUB_ARM_MACHINE_TYPE_RASPBERRY_PI)
> > diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
> > index f217f8281..802090239 100644
> > --- a/include/grub/arm/linux.h
> > +++ b/include/grub/arm/linux.h
> > @@ -20,11 +20,20 @@
> >  #ifndef GRUB_LINUX_CPU_HEADER
> >  #define GRUB_LINUX_CPU_HEADER 1
> >
> > -#define LINUX_ZIMAGE_OFFSET 0x24
> > -#define LINUX_ZIMAGE_MAGIC  0x016f2818
> > -
> >  #include "system.h"
> >
> > +#define GRUB_LINUX_MAGIC_SIGNATURE 0x016f2818
> > +
> > +struct grub_linux_kernel_header {
> >
> This maz clash with other architectures preventing including several
> architecture files in the same file. We need it to create tools like
> grub-file .

Right, then I do need to inject some patches renaming this struct and
signature on x86 too.

/
    Leif

> > +  grub_uint32_t code0;
> > +  grub_uint32_t reserved1[8];
> > +  grub_uint32_t magic;
> > +  grub_uint32_t start; /* _start */
> > +  grub_uint32_t end;   /* _edata */
> > +  grub_uint32_t reserved2[4];
> > +  grub_uint32_t hdr_offset;
> > +};
> > +
> >  #if defined GRUB_MACHINE_UBOOT
> >  # include <grub/uboot/uboot.h>
> >  # define LINUX_ADDRESS        (start_of_ram + 0x8000)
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


