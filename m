Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dcW3J-0002OR-RF
	for mharc-grub-devel@gnu.org; Tue, 01 Aug 2017 08:13:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56694)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dcW3H-0002N5-01
	for grub-devel@gnu.org; Tue, 01 Aug 2017 08:13:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dcW3D-0006Gu-QU
	for grub-devel@gnu.org; Tue, 01 Aug 2017 08:13:30 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:33334)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dcW3D-0006Db-Ds
	for grub-devel@gnu.org; Tue, 01 Aug 2017 08:13:27 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1799844AbdHAMNY (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 1 Aug 2017 14:13:24 +0200
Date: Tue, 1 Aug 2017 14:13:24 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, phcoder@gmail.com,
	grub-devel@gnu.org, lersek@redhat.com, kraxel@redhat.com,
	agraf@suse.de, ard.biesheuvel@linaro.org
Subject: Re: [PATCH 7/7] efi: change heap allocation type to
	GRUB_EFI_LOADER_CODE
Message-ID: <20170801121324.GE1549@router-fw-old.local.net-space.pl>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-8-leif.lindholm@linaro.org>
	<20170727152936.GI25491@router-fw-old.local.net-space.pl>
	<CAEaD8JP3G-P0oEmJJTcdD=xWSvZ0goURujqTDVaNvEAjNhpDnQ@mail.gmail.com>
	<20170727154427.GL25491@router-fw-old.local.net-space.pl>
	<CAEaD8JOzuf2J6m8=q5xLU-S+ik06wjsWXY0ZTKTftv4WmH7JEA@mail.gmail.com>
	<20170727160618.GM25491@router-fw-old.local.net-space.pl>
	<20170728213538.GY1501@bivouac.eciton.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170728213538.GY1501@bivouac.eciton.net>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Tue, 01 Aug 2017 12:13:31 -0000

On Fri, Jul 28, 2017 at 10:35:38PM +0100, Leif Lindholm wrote:
> On Thu, Jul 27, 2017 at 06:06:18PM +0200, Daniel Kiper wrote:
> > > > > > > diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> > > > > > > index 7b1763bc5..f27a48e68 100644
> > > > > > > --- a/grub-core/kern/efi/mm.c
> > > > > > > +++ b/grub-core/kern/efi/mm.c
> > > > > > > @@ -404,7 +404,9 @@ add_memory_regions (grub_efi_memory_descriptor_t
> > > > > > *memory_map,
> > > > > > >         pages = required_pages;
> > > > > > >       }
> > > > > > >
> > > > > > > -      addr = grub_efi_allocate_pages (start, pages);
> > > > > > > +      addr = grub_efi_allocate_pages_real (start, pages,
> > > > > > > +                                        GRUB_EFI_ALLOCATE_ADDRESS,
> > > > > > > +                                        GRUB_EFI_LOADER_CODE);
> > > > > >
> > > > > > Is it really needed? Is any module exectued in place or does it contain
> > > > > > code ready to run out of the box?
> > > > > >
> > > > > All the modules are loaded to heap
> > > >
> > > > I do not see why modules have to be loaded into memory region with
> > > > GRUB_EFI_LOADER_CODE type.
> > >
> > > He means grub modules not initrd or multiboot modules
> >
> > Ahhh... Right, then it should be correct. Though I would double
> > check it applies to GRUB2 modules only.
>
> It applies to any executable code running until an operating system
> takes over.

It looks that I was misunderstood. I hope that this change only influence
allocations for GRUB2 modules and does not change allocation behavior for
others, i.e. OS kernels, Multiboot proto, Multiboo2 proto, etc.

> Don't get me wrong - this is more of a workaround than a fix for the
> grub module loading. But properly separating code/data and ro/rw
> regions is a much more invasive change which deserves more discussion.

Yep, you are right. Added to TODO list.

Daniel

