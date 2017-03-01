Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cj1Xe-0004jr-NU
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2017 05:31:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58341)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1cj1Xb-0004ik-MJ
	for grub-devel@gnu.org; Wed, 01 Mar 2017 05:31:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1cj1Xa-0003Di-BL
	for grub-devel@gnu.org; Wed, 01 Mar 2017 05:31:27 -0500
Received: from mail-wr0-x233.google.com ([2a00:1450:400c:c0c::233]:34548)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1cj1Xa-0003DM-1y
	for grub-devel@gnu.org; Wed, 01 Mar 2017 05:31:26 -0500
Received: by mail-wr0-x233.google.com with SMTP id l37so26914820wrc.1
	for <grub-devel@gnu.org>; Wed, 01 Mar 2017 02:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=9GexsAmmNys1xGYIWnr7WjR9nWivpToE34Zn9dNBAVs=;
	b=QpnCbr0sXglNGZ17hH/bsqmVU2I/IxKaep7dRFsOEtXwpUBJxbfjcPym2DmuR9lJd9
	cdKS7B3CKUp0kr+19DnzZ6Gx8Ol09FvIcV+bCYsteLiFOJp1PV3TjUj52/g9a/B4UB3Q
	UZpsarMz0TzCehZjpntBsWr6WW5F5S41i1yNw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=9GexsAmmNys1xGYIWnr7WjR9nWivpToE34Zn9dNBAVs=;
	b=PTLfk72JevghtFlm5aX40Jk+LUId18kZZEGd9fWVngF1k6+iuuVBHTG3XbiRTar/bz
	d2Ska47I7q0hkQ40evo1uPaQ7XUYrxBHtylVV7yro01ZHWHXgPCgmgmYQ4D2cacgxrek
	Q5l+IAp+5yH2TtINCQpmp1Y3TUipTSiAxwA5cq3NRT26io1UsEEQZEdr2T8DiT7+Negz
	mQNeh1a84Lx/94A5u3HlDmuVxpjY6JHe5ihDThkPPBDLZGCVEdbWzaaC5ONaf/dPL5Jr
	AFP1wZMOhNB3KvLfwwPW6r7rCi8oepmcwS8AJ12iaQhYmRu/u/mrdvBiMGP7Gw0VPprH
	sPxg==
X-Gm-Message-State: AMke39kttjf48TP1XstR0IQ/NneAt1fL9Wzhj2KSyaf387d9GTm0lzvrpuDuCo1LrNehXNZo
X-Received: by 10.223.153.225 with SMTP id y88mr6296820wrb.81.1488364284773;
	Wed, 01 Mar 2017 02:31:24 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by smtp.gmail.com with ESMTPSA id 35sm5941986wrj.4.2017.03.01.02.31.23
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 01 Mar 2017 02:31:23 -0800 (PST)
Date: Wed, 1 Mar 2017 10:31:22 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ard.biesheuvel@linaro.org, Laszlo Ersek <lersek@redhat.com>,
	Alexander Graf <agraf@suse.de>, Gerd Hoffmann <kraxel@redhat.com>
Subject: Re: [PATCH 0/7] efi: improved correctness, arm unification, and
	cleanup
Message-ID: <20170301103122.GJ16034@bivouac.eciton.net>
References: <20170228223537.9685-1-leif.lindholm@linaro.org>
	<CAEaD8JNY1nhbGJjjiNfwbyoDZ1dHLutcRgr7KNcWfp3kxHJDtA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JNY1nhbGJjjiNfwbyoDZ1dHLutcRgr7KNcWfp3kxHJDtA@mail.gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::233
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
X-List-Received-Date: Wed, 01 Mar 2017 10:31:29 -0000

On Tue, Feb 28, 2017 at 10:51:51PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> I will review your patches later. There might be some overlap with my "arm"
> branch. Can you have a look whether it diverges a lot?

Not a lot.
2, 4, 6 and 7 apply cleanly if I merge the others manually.

1 fails on efi.h because 0d23457 isn't in your branch, and I think
that's the reason 3 fails too.

5 fails partly due to some of your fdt changes, but again not a hard
manual fix.

There is effectively no functional overlap.

/
    Leif

> On Tue, Feb 28, 2017, 14:48 Leif Lindholm <leif.lindholm@linaro.org> wrote:
> 
> > This patch series is really three different ones, but they unite around
> > the need for (and the implementation) of more flexible control of memory
> > allocation on UEFI systems.
> >
> > 1: Adding new interfaces
> > - A function for detecting the start address of RAM
> >   Since ARM platforms have no standardised memory map, implement a
> >   function that picks the lowest-address region supporting the
> >   write-back cache atribute from the UEFI memory map.
> > - Implement and expose a new memory allocation function giving access to
> >   the allocation type and memory type arguments to the AllocatePages
> >   boot service.
> >
> > 2: ARM unificatios
> > - The fdt helper library for arm64/efi is really an efi/fdt function.
> >   So move it to neutral ground in loader/efi.
> > - The arm64 efi linux loader was written for arm64 only, so clean it up a
> >   bit with regards to 32/64-bit portability, and abstract out some
> >   definitions and function prototypes.
> > - Move the arm efi port to use the arm64 linux loader instead of the one
> >   shared with the u-boot port. Clean up the u-boot loder by deleting the
> >   efi-specific bits and other code only used by that.
> >
> > 3: Correctness improvements
> > - There are some restrictions on the placement of initrd images in
> >   relation to the runtime kernel images, for both arm and arm64 - but the
> >   arm64 one did not use to be explicitly documented (and only triggerable
> >   on systems with > 40GB of RAM), and the u-boot loader always placed the
> >   images nearly adjacent. Use the new interfaces to place the initrd as
> >   approrpiate for each architecture.
> > - The allocation of memory for the grub heap is done of memory type
> >   GRUB_EFI_LOADER_DATA. Since UEFI can return memory with non-executable
> >   mappings for this request, and modules are loaded onto the heap, change
> >   this allocation GRUB_EFI_LOADER_CODE instead.
> >
> > Leif Lindholm (7):
> >   efi: add grub_efi_get_dram_base() function for arm*
> >   efi: refactor grub_efi_allocate_pages
> >   efi: move fdt helper library
> >   arm64: make efi linux loader more generic
> >   arm: reuse arm64 linux loader on efi systems
> >   efi: restrict arm/arm64 linux loader initrd placement
> >   efi: change heap allocation type to GRUB_EFI_LOADER_CODE
> >
> >  grub-core/Makefile.am                 |   1 -
> >  grub-core/Makefile.core.def           |   6 +-
> >  grub-core/kern/arm/efi/misc.c         | 202
> > ----------------------------------
> >  grub-core/kern/efi/mm.c               |  92 ++++++++++++----
> >  grub-core/loader/arm/linux.c          |  48 +-------
> >  grub-core/loader/arm64/linux.c        |  73 ++++++++----
> >  grub-core/loader/arm64/xen_boot.c     |  15 +--
> >  grub-core/loader/{arm64 => efi}/fdt.c |  11 +-
> >  include/grub/arm/efi/loader.h         |  26 -----
> >  include/grub/arm/efi/memory.h         |   3 +
> >  include/grub/arm/linux.h              |  30 ++---
> >  include/grub/arm64/efi/memory.h       |   3 +
> >  include/grub/arm64/linux.h            |  13 +--
> >  include/grub/efi/efi.h                |  10 ++
> >  include/grub/{arm64 => efi}/fdtload.h |   3 -
> >  include/grub/efi/pe32.h               |   2 +
> >  16 files changed, 176 insertions(+), 362 deletions(-)
> >  delete mode 100644 grub-core/kern/arm/efi/misc.c
> >  rename grub-core/loader/{arm64 => efi}/fdt.c (93%)
> >  delete mode 100644 include/grub/arm/efi/loader.h
> >  rename include/grub/{arm64 => efi}/fdtload.h (89%)
> >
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


