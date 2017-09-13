Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ds3IS-0001Ey-PD
	for mharc-grub-devel@gnu.org; Wed, 13 Sep 2017 04:45:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49671)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ds3IP-0001DA-Kd
	for grub-devel@gnu.org; Wed, 13 Sep 2017 04:45:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ds3IO-0004oN-LU
	for grub-devel@gnu.org; Wed, 13 Sep 2017 04:45:21 -0400
Received: from mail-wr0-x22d.google.com ([2a00:1450:400c:c0c::22d]:35354)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ds3IO-0004nR-Ep
	for grub-devel@gnu.org; Wed, 13 Sep 2017 04:45:20 -0400
Received: by mail-wr0-x22d.google.com with SMTP id m18so27215838wrm.2
	for <grub-devel@gnu.org>; Wed, 13 Sep 2017 01:45:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=7piU+45yDjS7oF7xrIC7AKXd+NTUcYT5po4MHMe7lq4=;
	b=KELRuVNyVho715Fzs2XgJ2DAyNoNncxzxaTm6GwkGViOXnQoaSxaDYU/cYSXdi5gcx
	4oY1NyZCirJvwoDUHWW8jA5jbbYqNKgl7H3bbBUfi6z1lGfsBZXweh7Z/GfeiC5a1d5S
	UMqqoaRWUbapxhzBFjV5EUl5n98M0ykZMI8q8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=7piU+45yDjS7oF7xrIC7AKXd+NTUcYT5po4MHMe7lq4=;
	b=H8oFsSEIOFzBberawabBL38xNEBDGaJ2rKtiK4KpZSqzVpOMaf0yMplPi5gLhX9kF+
	FL0kc3s3KAyBEwuwDZijciKuH4li4fa4YYm3s20hfS+zgCNhhzpu1Rqeu3MDmidYUwce
	J8Xo8Km/3bXsCw/NYDLV2ShaDLayKL3Q2pFOKljy/AeqcZj0kOPGN3fbmT+zsqXn0PfN
	kuOEPIRJORqWkHS+EVJlbJ5brq9B5BgNw9O1xnk+t6viUVBkji0PwdXH+/fd5ky6SYgP
	+Nfzl0CT1V0+ajZ9SmigZ+11M+Ipk5/NgO38ZxaeycC3LOVhD3DdVcS7+quNy2UUFfl9
	UkBg==
X-Gm-Message-State: AHPjjUgLTTkZSrqqe7gLEzLa0RuBgA7rC9+rryw6FQA84wY/774Nk7jG
	ySE5PQStXL7Jc3QL
X-Google-Smtp-Source: ADKCNb7lg3t+grCI24AnNppCP9FTimTPAWC0UOfqih6SwBcs/OXBbiqg5sj8k/MxSTKj8kVRkM/OSg==
X-Received: by 10.223.188.5 with SMTP id s5mr13370222wrg.94.1505292319344;
	Wed, 13 Sep 2017 01:45:19 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by smtp.gmail.com with ESMTPSA id d82sm591059wmd.14.2017.09.13.01.45.18
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Wed, 13 Sep 2017 01:45:18 -0700 (PDT)
Date: Wed, 13 Sep 2017 09:45:17 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH 2/4] arm64/efi: move EFI_PAGE definitions to efi/memory.h
Message-ID: <20170913084517.4yvewpklmk4rsjul@bivouac.eciton.net>
References: <20170905204114.9462-1-leif.lindholm@linaro.org>
	<20170905204114.9462-3-leif.lindholm@linaro.org>
	<20170913040021.GB17930@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170913040021.GB17930@router-fw-old.local.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::22d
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
X-List-Received-Date: Wed, 13 Sep 2017 08:45:23 -0000

On Wed, Sep 13, 2017 at 06:00:21AM +0200, Daniel Kiper wrote:
> On Tue, Sep 05, 2017 at 09:41:12PM +0100, Leif Lindholm wrote:
> > The EFI page definitions and macros are generic and should not be confined
> > to arm64 headers - so move to efi/memory.h.
> 
> I am OK with this.
> 
> > Also add EFI_PAGE_SIZE macro.
> 
> However, this should be added in 3rd patch.

Sure.

> > Update loader sources to reflect new header location.
> >
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/loader/arm64/linux.c    | 1 +
> >  grub-core/loader/arm64/xen_boot.c | 1 +
> >  grub-core/loader/efi/fdt.c        | 1 +
> >  include/grub/efi/fdtload.h        | 3 ---
> >  include/grub/efi/memory.h         | 7 +++++++
> >  5 files changed, 10 insertions(+), 3 deletions(-)
> >
> > diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
> > index 746edd104..ca01a2349 100644
> > --- a/grub-core/loader/arm64/linux.c
> > +++ b/grub-core/loader/arm64/linux.c
> > @@ -28,6 +28,7 @@
> >  #include <grub/cpu/linux.h>
> >  #include <grub/efi/efi.h>
> >  #include <grub/efi/fdtload.h>
> > +#include <grub/efi/memory.h>
> >  #include <grub/efi/pe32.h>
> >  #include <grub/i18n.h>
> >  #include <grub/lib/cmdline.h>
> > diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/xen_boot.c
> > index c95d6c5a8..67ada136b 100644
> > --- a/grub-core/loader/arm64/xen_boot.c
> > +++ b/grub-core/loader/arm64/xen_boot.c
> > @@ -30,6 +30,7 @@
> >  #include <grub/cpu/linux.h>
> >  #include <grub/efi/efi.h>
> >  #include <grub/efi/fdtload.h>
> > +#include <grub/efi/memory.h>
> >  #include <grub/efi/pe32.h>	/* required by struct xen_hypervisor_header */
> >  #include <grub/i18n.h>
> >  #include <grub/lib/cmdline.h>
> > diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c
> > index 17212c38d..c0c6800f7 100644
> > --- a/grub-core/loader/efi/fdt.c
> > +++ b/grub-core/loader/efi/fdt.c
> > @@ -24,6 +24,7 @@
> >  #include <grub/file.h>
> >  #include <grub/efi/efi.h>
> >  #include <grub/efi/fdtload.h>
> > +#include <grub/efi/memory.h>
> >
> >  static void *loaded_fdt;
> >  static void *fdt;
> > diff --git a/include/grub/efi/fdtload.h b/include/grub/efi/fdtload.h
> > index 7b9ddba91..713c9424d 100644
> > --- a/include/grub/efi/fdtload.h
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
> > index 20526b146..08fe62277 100644
> > --- a/include/grub/efi/memory.h
> > +++ b/include/grub/efi/memory.h
> > @@ -22,6 +22,13 @@
> >  #include <grub/err.h>
> >  #include <grub/types.h>
> >
> > +/* The term "page" in UEFI refers only to a 4 KiB-aligned 4 KiB size region of
> > +   memory. It is not concerned with underlying translation management concepts,
> > +   but only used as the granule for memory allocations. */
> > +#define GRUB_EFI_PAGE_SHIFT             12
> > +#define GRUB_EFI_PAGE_SIZE              (1 << GRUB_EFI_PAGE_SHIFT)
> > +#define GRUB_EFI_BYTES_TO_PAGES(bytes)  (((bytes) + 0xfff) >> GRUB_EFI_PAGE_SHIFT)
> 
> If you add GRUB_EFI_PAGE_SIZE why not change GRUB_EFI_BYTES_TO_PAGES() macro to
> 
> #define GRUB_EFI_BYTES_TO_PAGES(bytes) ALIGN_UP (bytes, GRUB_EFI_PAGE_SIZE)?
> 
> Of course in separate patch.

Sure.


