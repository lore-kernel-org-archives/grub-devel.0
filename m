Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddYek-0005Gk-1R
	for mharc-grub-devel@gnu.org; Fri, 04 Aug 2017 05:12:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56844)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ddYeh-0005G3-9U
	for grub-devel@gnu.org; Fri, 04 Aug 2017 05:12:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ddYeg-0002zv-04
	for grub-devel@gnu.org; Fri, 04 Aug 2017 05:12:27 -0400
Received: from mail-wm0-x232.google.com ([2a00:1450:400c:c09::232]:37550)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ddYef-0002zL-Mf
	for grub-devel@gnu.org; Fri, 04 Aug 2017 05:12:25 -0400
Received: by mail-wm0-x232.google.com with SMTP id t201so14730750wmt.0
	for <grub-devel@gnu.org>; Fri, 04 Aug 2017 02:12:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=m3Tjyp0dDaB6qxGnX6yOHstTWslnr3UhjxpDhLD74G4=;
	b=cceUUtCKsHGPI7lpne7Tir8n+otieAkGh16I51xCgxKbBLSYnvhz933lh5U8sIQx9q
	pEFHnT2KOpb2nKS82vMqiGsOHNphJsHV8LozvjbWuWJ+yctX3zT/lYGpzh4FFL6PMYzF
	hJrfjTQ0H0Pj0pp3XcGrNxgdX0WL4UTz7Mlqw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=m3Tjyp0dDaB6qxGnX6yOHstTWslnr3UhjxpDhLD74G4=;
	b=iyKOOod0YLj0bdQw0/G+DTVZHov+3Fpn0lpvhb/l95Wr4Lu8opi9QGQCHu5a5ijl16
	ETF4U2Iw00GTSGm3vbQMjfE+/EAxQJvyUA21xCjnuPaTmjI3Om2X5BAh5Bnze04mftWH
	rol9tF3ZUIYoU0+46/jqKhttV3Ozwh+8YIODEqT0P7lu1X+IE4tG1HWs1x5ehQyBxjXb
	pJ52M0TcjPz75FOxIwM27mJpKaiYg/bEm4xSWX5AsvKm85Rpn9aI9ea2+ejnulKZoKBQ
	10JB0ccdRavZI8ANuf+OXZTCv6ar8AdN1rWhEt5Fa67JHnveajnhUnFe/AKl7kLjgvU7
	Tl2g==
X-Gm-Message-State: AHYfb5j9jMhZvubfOZ+GSdCkHt7PxbKOqwGJN1aCg3cirnjjgUD6twR5
	IbXMKV3GaCd9fM/JYOV7FQ==
X-Received: by 10.28.147.137 with SMTP id v131mr807796wmd.98.1501837944011;
	Fri, 04 Aug 2017 02:12:24 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by smtp.gmail.com with ESMTPSA id 2sm2414335wrp.63.2017.08.04.02.11.49
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 04 Aug 2017 02:11:49 -0700 (PDT)
Date: Fri, 4 Aug 2017 10:11:47 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v2 01/14] arm64/efi: move EFI_PAGE definitions to
	efi/memory.h
Message-ID: <20170804091147.GB17243@bivouac.eciton.net>
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-2-leif.lindholm@linaro.org>
	<CAEaD8JMhN1VY7x5tUhUfzdCLE3wsRSSzU480PMsUuy_r9D=0xg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEaD8JMhN1VY7x5tUhUfzdCLE3wsRSSzU480PMsUuy_r9D=0xg@mail.gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::232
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
X-List-Received-Date: Fri, 04 Aug 2017 09:12:28 -0000

On Thu, Aug 03, 2017 at 03:18:00PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> This assumes that all CPUs supporting EFI have 4K pages. What if some of
> CPUs have other page sizes?

No, but now you mention it, that used to confuse me too (which is why
I put it in an architecture-specific header originally).

UEFI does not take translation mechanisms into account; a page is
simply an allocation unit - 4kB in size and aligned to 4kB.

I should add a comment explaining this to efi/memory.h.

/
    Leif

> Le Thu, Aug 3, 2017 à 12:07 PM, Leif Lindholm <leif.lindholm@linaro.org> a
> écrit :
> 
> > The EFI page definitions and macros are generic and should not be confined
> > to atm64 headers - so move to efi/memory.h.
> > Also add EFI_PAGE_SIZE macro.
> >
> > Update loader sources to reflect new header location.
> >
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/loader/arm64/fdt.c      | 1 +
> >  grub-core/loader/arm64/linux.c    | 1 +
> >  grub-core/loader/arm64/xen_boot.c | 1 +
> >  include/grub/arm64/fdtload.h      | 3 ---
> >  include/grub/efi/memory.h         | 4 ++++
> >  5 files changed, 7 insertions(+), 3 deletions(-)
> >
> > diff --git a/grub-core/loader/arm64/fdt.c b/grub-core/loader/arm64/fdt.c
> > index db49cf649..bdc3a0c1f 100644
> > --- a/grub-core/loader/arm64/fdt.c
> > +++ b/grub-core/loader/arm64/fdt.c
> > @@ -24,6 +24,7 @@
> >  #include <grub/command.h>
> >  #include <grub/file.h>
> >  #include <grub/efi/efi.h>
> > +#include <grub/efi/memory.h>
> >
> >  static void *loaded_fdt;
> >  static void *fdt;
> > diff --git a/grub-core/loader/arm64/linux.c
> > b/grub-core/loader/arm64/linux.c
> > index 9519d2e4d..1960d18b5 100644
> > --- a/grub-core/loader/arm64/linux.c
> > +++ b/grub-core/loader/arm64/linux.c
> > @@ -28,6 +28,7 @@
> >  #include <grub/cpu/linux.h>
> >  #include <grub/cpu/fdtload.h>
> >  #include <grub/efi/efi.h>
> > +#include <grub/efi/memory.h>
> >  #include <grub/efi/pe32.h>
> >  #include <grub/i18n.h>
> >  #include <grub/lib/cmdline.h>
> > diff --git a/grub-core/loader/arm64/xen_boot.c
> > b/grub-core/loader/arm64/xen_boot.c
> > index 27ede46ca..b7a5b17c9 100644
> > --- a/grub-core/loader/arm64/xen_boot.c
> > +++ b/grub-core/loader/arm64/xen_boot.c
> > @@ -30,6 +30,7 @@
> >  #include <grub/cpu/fdtload.h>
> >  #include <grub/cpu/linux.h>
> >  #include <grub/efi/efi.h>
> > +#include <grub/efi/memory.h>
> >  #include <grub/efi/pe32.h>     /* required by struct
> > xen_hypervisor_header */
> >  #include <grub/i18n.h>
> >  #include <grub/lib/cmdline.h>
> > diff --git a/include/grub/arm64/fdtload.h b/include/grub/arm64/fdtload.h
> > index 7b9ddba91..713c9424d 100644
> > --- a/include/grub/arm64/fdtload.h
> > +++ b/include/grub/arm64/fdtload.h
> > @@ -29,7 +29,4 @@ grub_fdt_unload (void);
> >  grub_err_t
> >  grub_fdt_install (void);
> >
> > -#define GRUB_EFI_PAGE_SHIFT    12
> > -#define GRUB_EFI_BYTES_TO_PAGES(bytes)   (((bytes) + 0xfff) >>
> > GRUB_EFI_PAGE_SHIFT)
> > -
> >  #endif
> > diff --git a/include/grub/efi/memory.h b/include/grub/efi/memory.h
> > index 20526b146..a113348ca 100644
> > --- a/include/grub/efi/memory.h
> > +++ b/include/grub/efi/memory.h
> > @@ -22,6 +22,10 @@
> >  #include <grub/err.h>
> >  #include <grub/types.h>
> >
> > +#define GRUB_EFI_PAGE_SHIFT             12
> > +#define GRUB_EFI_PAGE_SIZE              (1 << GRUB_EFI_PAGE_SHIFT)
> > +#define GRUB_EFI_BYTES_TO_PAGES(bytes)  (((bytes) + 0xfff) >>
> > GRUB_EFI_PAGE_SHIFT)
> > +
> >  #define GRUB_MMAP_REGISTER_BY_FIRMWARE  1
> >
> >  grub_err_t grub_machine_mmap_register (grub_uint64_t start, grub_uint64_t
> > size,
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


