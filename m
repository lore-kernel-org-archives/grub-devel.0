Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1db9h1-0004G1-Hy
	for mharc-grub-devel@gnu.org; Fri, 28 Jul 2017 14:08:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41952)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1db9gy-0004Eg-M8
	for grub-devel@gnu.org; Fri, 28 Jul 2017 14:08:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1db9gv-0007Rz-5e
	for grub-devel@gnu.org; Fri, 28 Jul 2017 14:08:50 -0400
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:38570)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1db9gu-0007QO-Rk
	for grub-devel@gnu.org; Fri, 28 Jul 2017 14:08:49 -0400
Received: by mail-wm0-x22e.google.com with SMTP id m85so123510210wma.1
	for <grub-devel@gnu.org>; Fri, 28 Jul 2017 11:08:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=9Me8QEhWlriO029vgMQhCa5ynKYnXxUSBIvbARlDNNU=;
	b=Ii6NiIglrlft8Y0zfNpfGeOYmq03OawTKQPsu5Ha6x27sAZPPWSw9o/Pbir70cdoWv
	IO/ROAeMDsEV2ukrcQ78RjD0w8gfh/di7gTzcOsspWOqs+KO21406uA3e69jl534T7Pb
	AnVTmgrOiJqp6AFDGwqSgo8evJ5OyAsC1geEs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=9Me8QEhWlriO029vgMQhCa5ynKYnXxUSBIvbARlDNNU=;
	b=PHoAthGA0AFVSjvQ9hgxuOfSwguHR5cYChY4HQUg0TNWb3oHDWVjjpDF1kPP8ePby4
	m5r82OTLaIl4u/jyY2AtvWnxcPtXWt/KdUVicTldS/StWg3MFIwf5EUNxObYfSOF9Y26
	5CK9Q9eD9gH9vsoIGEUoK7+A2K/7oHevC0vLTFFaED/C5bD+ktQ5BWnpm2kimnk1LRUx
	Kp8UDFr11MiY/6fHj32sdULe/H1zwf7ltg89sKEtYRAE8O9QlKFj7mNxcv17nYL1z32f
	KiIwDPohHurxpaWPcJj+K1WuvZDhrqAuIKmJRmgAt0tC2INhFVINNdnWKmTo19aGIcOt
	Zrgw==
X-Gm-Message-State: AIVw113/+TVM5R2wCW8SxqJfFM2ZCoaf8bpOQEUBLimieRRylFX3BZbA
	XR9MfAL+j5/W10oI
X-Received: by 10.28.238.85 with SMTP id m82mr6504348wmh.107.1501265325103;
	Fri, 28 Jul 2017 11:08:45 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	c2sm23103449wre.22.2017.07.28.11.08.44
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 28 Jul 2017 11:08:44 -0700 (PDT)
Date: Fri, 28 Jul 2017 19:08:42 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, ard.biesheuvel@linaro.org, lersek@redhat.com,
	agraf@suse.de, kraxel@redhat.com
Subject: Re: [PATCH 3/7] efi: move fdt helper library
Message-ID: <20170728180842.GU1501@bivouac.eciton.net>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-4-leif.lindholm@linaro.org>
	<20170727145419.GE25491@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170727145419.GE25491@router-fw-old.local.net-space.pl>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::22e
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
X-List-Received-Date: Fri, 28 Jul 2017 18:08:54 -0000

On Thu, Jul 27, 2017 at 04:54:19PM +0200, Daniel Kiper wrote:
> On Mon, Jun 12, 2017 at 03:53:37PM +0100, Leif Lindholm wrote:
> > There is nothing ARM64 (or even ARM) specific about the efi fdt helper
> > library, which is used for locating or overriding a firmware-provided
> > devicetree in a UEFI system - so move it to loader/efi for reuse.
> 
> OK.
> 
> > Move the fdtload.h include file to grub/efi
> 
> This begs one patch...

Sure.

> > and move the EFI page size
> > definitions to grub/efi/memory.h. (These definitions refer strictly to
> > allocation operations, as opposed to translation granules.)
> 
> Great! This is what I requested earlier. However, please put this in separate patch.

Sure.

> > ---
> >  grub-core/Makefile.core.def           | 2 +-
> >  grub-core/loader/arm64/linux.c        | 3 ++-
> >  grub-core/loader/arm64/xen_boot.c     | 3 ++-
> >  grub-core/loader/{arm64 => efi}/fdt.c | 3 ++-
> >  include/grub/{arm64 => efi}/fdtload.h | 3 ---
> >  include/grub/efi/memory.h             | 3 +++
> >  6 files changed, 10 insertions(+), 7 deletions(-)
> >  rename grub-core/loader/{arm64 => efi}/fdt.c (98%)
> >  rename include/grub/{arm64 => efi}/fdtload.h (89%)
> >
> > diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> > index 1d86bd22e..a65c27f7f 100644
> > --- a/grub-core/Makefile.core.def
> > +++ b/grub-core/Makefile.core.def
> > @@ -1707,7 +1707,7 @@ module = {
> >
> >  module = {
> >    name = fdt;
> > -  arm64 = loader/arm64/fdt.c;
> > +  arm64 = loader/efi/fdt.c;
> >    common = lib/fdt.c;
> >    enable = fdt;
> >  };
> > diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
> > index 9519d2e4d..cac94d53d 100644
> > --- a/grub-core/loader/arm64/linux.c
> > +++ b/grub-core/loader/arm64/linux.c
> > @@ -26,8 +26,9 @@
> >  #include <grub/mm.h>
> >  #include <grub/types.h>
> >  #include <grub/cpu/linux.h>
> > -#include <grub/cpu/fdtload.h>
> >  #include <grub/efi/efi.h>
> > +#include <grub/efi/fdtload.h>
> > +#include <grub/efi/memory.h>
> 
> Why do you shuffle and add headers?

The shuffling is to fit alphabetically sorted when moving from
cpu/fdtload.h to efi/fdtload.h.

The addition is because the EFI_PAGE_SHIFT & co moves from
cpu/fdtload.h into efi/memory.h.

> >  #include <grub/efi/pe32.h>
> >  #include <grub/i18n.h>
> >  #include <grub/lib/cmdline.h>
> > diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/xen_boot.c
> > index 27ede46ca..d092a53ed 100644
> > --- a/grub-core/loader/arm64/xen_boot.c
> > +++ b/grub-core/loader/arm64/xen_boot.c
> > @@ -27,9 +27,10 @@
> >  #include <grub/misc.h>
> >  #include <grub/mm.h>
> >  #include <grub/types.h>
> > -#include <grub/cpu/fdtload.h>
> >  #include <grub/cpu/linux.h>
> >  #include <grub/efi/efi.h>
> > +#include <grub/efi/fdtload.h>
> > +#include <grub/efi/memory.h>
> 
> Ditto?

Ditto.

> >  #include <grub/efi/pe32.h>	/* required by struct xen_hypervisor_header */
> >  #include <grub/i18n.h>
> >  #include <grub/lib/cmdline.h>
> > diff --git a/grub-core/loader/arm64/fdt.c b/grub-core/loader/efi/fdt.c
> > similarity index 98%
> > rename from grub-core/loader/arm64/fdt.c
> > rename to grub-core/loader/efi/fdt.c
> > index db49cf649..be369fd9d 100644
> > --- a/grub-core/loader/arm64/fdt.c
> > +++ b/grub-core/loader/efi/fdt.c
> > @@ -18,12 +18,13 @@
> >
> >  #include <grub/fdt.h>
> >  #include <grub/mm.h>
> > -#include <grub/cpu/fdtload.h>
> >  #include <grub/err.h>
> >  #include <grub/dl.h>
> >  #include <grub/command.h>
> >  #include <grub/file.h>
> >  #include <grub/efi/efi.h>
> > +#include <grub/efi/fdtload.h>
> > +#include <grub/machine/memory.h>
> 
> Ditto?

Ditto.

> >  static void *loaded_fdt;
> >  static void *fdt;
> > diff --git a/include/grub/arm64/fdtload.h b/include/grub/efi/fdtload.h
> > similarity index 89%
> > rename from include/grub/arm64/fdtload.h
> > rename to include/grub/efi/fdtload.h
> > index 7b9ddba91..713c9424d 100644
> > --- a/include/grub/arm64/fdtload.h
> > +++ b/include/grub/efi/fdtload.h
> > @@ -29,7 +29,4 @@ grub_fdt_unload (void);
> >  grub_err_t
> >  grub_fdt_install (void);
> >
> > -#define GRUB_EFI_PAGE_SHIFT	12
> > -#define GRUB_EFI_BYTES_TO_PAGES(bytes)   (((bytes) + 0xfff) >> GRUB_EFI_PAGE_SHIFT)
> > -
> >  #endif
> > diff --git a/include/grub/efi/memory.h b/include/grub/efi/memory.h
> > index 20526b146..0eb0b70b6 100644
> > --- a/include/grub/efi/memory.h
> > +++ b/include/grub/efi/memory.h
> > @@ -22,6 +22,9 @@
> >  #include <grub/err.h>
> >  #include <grub/types.h>
> >
> > +#define GRUB_EFI_PAGE_SHIFT	12
> > +#define GRUB_EFI_BYTES_TO_PAGES(bytes)   (((bytes) + 0xfff) >> GRUB_EFI_PAGE_SHIFT)
> 
> If you move this then fix the aligment. I mean more or less this:
> 
> #define GRUB_EFI_PAGE_SHIFT              12
> #define GRUB_EFI_BYTES_TO_PAGES(bytes)   (((bytes) + 0xfff) >> GRUB_EFI_PAGE_SHIFT)
> 
> #define GRUB_MMAP_REGISTER_BY_FIRMWARE   1

Will do.

/
    Leif


