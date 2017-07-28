Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1db9sJ-0003hZ-V2
	for mharc-grub-devel@gnu.org; Fri, 28 Jul 2017 14:20:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47550)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1db9sH-0003hS-QK
	for grub-devel@gnu.org; Fri, 28 Jul 2017 14:20:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1db9sG-0006YS-MK
	for grub-devel@gnu.org; Fri, 28 Jul 2017 14:20:33 -0400
Received: from mail-wr0-x232.google.com ([2a00:1450:400c:c0c::232]:38730)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1db9sG-0006Xg-EC
	for grub-devel@gnu.org; Fri, 28 Jul 2017 14:20:32 -0400
Received: by mail-wr0-x232.google.com with SMTP id f21so101577686wrf.5
	for <grub-devel@gnu.org>; Fri, 28 Jul 2017 11:20:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=/91r9s57CSvJtwR/pnq3PTaSttd3EQoGP28p51UPjBA=;
	b=jFDGlMjUPP5fyK19yXhQVI9tDQXV5kxW9wIGpT/JhewGVQgrJNO4Df+emVBg9Bur+9
	AsOjhieUj7QjvMNlASafT78pFMr1xrx3QSD8J0/W8lA57pLQ3Qjjll4qI4CAgkFYJZtv
	JQ7y5mT6qLAxBSAOHWVNFXp7gNaLJEAlGAF54=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=/91r9s57CSvJtwR/pnq3PTaSttd3EQoGP28p51UPjBA=;
	b=rIsCvsiFBuPGfyDdM6CG2o+w42QTVLtII5ynRc2vxTBx74lv/2gcCYUFHAAPpZh3Nf
	1ypzUyQRyAFWc3P9MQpqR5ABTuC8hSQmuEtoHq7SWCng7UN1eZpoJ4x0nsF4//LGcAuy
	Mpr/O7msKlWluHg3Hxgw7szhN43Kiim9e8Zcegs24m+tJn5ulLCPH/WSVZXWnUylUFiU
	sD+T/KB1Jp54ZptL8f36WiZmSMT9vUv3+VYa+M0I2If91CSVUTJieKyRpqBLio0AOcBg
	xiXvuKFJz2HUv56jIVZ2sOeby7E3gR4upDW8E7mR8SSlzjiyL1Gs1b5APs8r5tYG7TyK
	/oQA==
X-Gm-Message-State: AIVw111mY6MA83Zmz/yftoywhcEKxGmNQfsg3fSlAkB9FMZ4X0liyCh0
	E8Qt9XhAYex8VzD0
X-Received: by 10.223.136.155 with SMTP id f27mr6740363wrf.291.1501266031070; 
	Fri, 28 Jul 2017 11:20:31 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	o76sm4969067wmg.43.2017.07.28.11.20.30
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 28 Jul 2017 11:20:30 -0700 (PDT)
Date: Fri, 28 Jul 2017 19:20:28 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, ard.biesheuvel@linaro.org, lersek@redhat.com,
	agraf@suse.de, kraxel@redhat.com
Subject: Re: [PATCH 5/7] arm: reuse arm64 linux loader on efi systems
Message-ID: <20170728182028.GW1501@bivouac.eciton.net>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-6-leif.lindholm@linaro.org>
	<20170727150625.GG25491@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170727150625.GG25491@router-fw-old.local.net-space.pl>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::232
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
X-List-Received-Date: Fri, 28 Jul 2017 18:20:35 -0000

On Thu, Jul 27, 2017 at 05:06:25PM +0200, Daniel Kiper wrote:
> On Mon, Jun 12, 2017 at 03:53:39PM +0100, Leif Lindholm wrote:
> > The original 32-bit arm EFI Linux loader reused the 32-bit Linux
> > loader for U-Boot. However, this meant it was acting in an
> > entirely not UEFI-compliant fashion.
> >
> > Since EFI stub loader support for arm went into upstream Linux
> > for 4.5, we can now reuse the same loader as is used on arm64.
> >
> > This results in some now-redundant code being dropped from the U-Boot
> > linux loader, and the arm efi port in general. This also drops the
> > ability to boot kernels without the efi stub support on 32-bit arm efi
> > grub.
> 
> I have a feeling that this patch does more than one thing. Please
> split it if possible.

If you're happy with keeping dead code temporarily, I can split into
at least two.

> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/Makefile.am         |   1 -
> >  grub-core/Makefile.core.def   |   6 +-
> >  grub-core/kern/arm/efi/misc.c | 202 ------------------------------------------
> >  grub-core/loader/arm/linux.c  |  39 ++------
> >  include/grub/arm/efi/loader.h |  26 ------
> >  include/grub/arm/efi/memory.h |   3 +
> >  include/grub/arm/linux.h      |  30 +++----
> >  7 files changed, 22 insertions(+), 285 deletions(-)
> >  delete mode 100644 grub-core/kern/arm/efi/misc.c
> >  delete mode 100644 include/grub/arm/efi/loader.h
> 
> [...]
> 
> > diff --git a/include/grub/arm/efi/memory.h b/include/grub/arm/efi/memory.h
> > index 2c64918e3..986f656d6 100644
> > --- a/include/grub/arm/efi/memory.h
> > +++ b/include/grub/arm/efi/memory.h
> > @@ -3,4 +3,7 @@
> >
> >  #define GRUB_EFI_MAX_USABLE_ADDRESS 0xffffffff
> >
> > +#define GRUB_EFI_PAGE_SHIFT	12
> > +#define GRUB_EFI_BYTES_TO_PAGES(bytes)   (((bytes) + 0xfff) >> GRUB_EFI_PAGE_SHIFT)
> 
> Hmmm... It looks familiar. Why do you duplicate this?

Sorry, rebase mess-up.

> > +
> >  #endif /* ! GRUB_MEMORY_CPU_HEADER */
> > diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
> > index f217f8281..98ff4c004 100644
> > --- a/include/grub/arm/linux.h
> > +++ b/include/grub/arm/linux.h
> > @@ -20,32 +20,26 @@
> >  #ifndef GRUB_LINUX_CPU_HEADER
> >  #define GRUB_LINUX_CPU_HEADER 1
> >
> > -#define LINUX_ZIMAGE_OFFSET 0x24
> > -#define LINUX_ZIMAGE_MAGIC  0x016f2818
> > +#define GRUB_LINUX_MAGIC_SIGNATURE 0x016f2818
> >
> > -#include "system.h"
> > +struct grub_linux_kernel_header {
> > +  grub_uint32_t code0;
> > +  grub_uint32_t reserved1[8];
> > +  grub_uint32_t magic;
> > +  grub_uint32_t start; /* _start */
> > +  grub_uint32_t end;   /* _edata */
> > +  grub_uint32_t reserved2[4];
> > +  grub_uint32_t hdr_offset;
> > +};
> 
> ???

A struct describing the start of the 32-bit ARM zImage for the sanity
check in grub_efi_linux_check_image.

/
    Leif

