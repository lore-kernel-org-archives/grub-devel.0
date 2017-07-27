Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dakxs-0002pt-Jl
	for mharc-grub-devel@gnu.org; Thu, 27 Jul 2017 11:44:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52344)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dakxl-0002m1-Ew
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:44:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dakxi-0001Qk-2i
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:44:33 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:45609)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dakxh-0001OH-Md
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:44:30 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1799347AbdG0Po1 (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 27 Jul 2017 17:44:27 +0200
Date: Thu, 27 Jul 2017 17:44:27 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: phcoder@gmail.com, grub-devel@gnu.org
Cc: leif.lindholm@linaro.org, lersek@redhat.com, kraxel@redhat.com,
	agraf@suse.de, ard.biesheuvel@linaro.org
Subject: Re: [PATCH 7/7] efi: change heap allocation type to
	GRUB_EFI_LOADER_CODE
Message-ID: <20170727154427.GL25491@router-fw-old.local.net-space.pl>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-8-leif.lindholm@linaro.org>
	<20170727152936.GI25491@router-fw-old.local.net-space.pl>
	<CAEaD8JP3G-P0oEmJJTcdD=xWSvZ0goURujqTDVaNvEAjNhpDnQ@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JP3G-P0oEmJJTcdD=xWSvZ0goURujqTDVaNvEAjNhpDnQ@mail.gmail.com>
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
X-List-Received-Date: Thu, 27 Jul 2017 15:44:39 -0000

On Thu, Jul 27, 2017 at 03:33:06PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> On Thu, Jul 27, 2017, 17:30 Daniel Kiper <dkiper@net-space.pl> wrote:
> > On Mon, Jun 12, 2017 at 03:53:41PM +0100, Leif Lindholm wrote:
> > > With upcoming changes to EDK2, allocations of type EFI_LOADER_DATA may
> > > not return regions with execute ability. Since modules are loaded onto
> > > the heap, change the heap allocation type to GRUB_EFI_LOADER_CODE in
> > > order to permit execution on systems with this feature enabled.
> > >
> > > Closes: 50420
> > >
> > > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > > ---
> > >  grub-core/kern/efi/mm.c | 4 +++-
> > >  1 file changed, 3 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> > > index 7b1763bc5..f27a48e68 100644
> > > --- a/grub-core/kern/efi/mm.c
> > > +++ b/grub-core/kern/efi/mm.c
> > > @@ -404,7 +404,9 @@ add_memory_regions (grub_efi_memory_descriptor_t
> > *memory_map,
> > >         pages = required_pages;
> > >       }
> > >
> > > -      addr = grub_efi_allocate_pages (start, pages);
> > > +      addr = grub_efi_allocate_pages_real (start, pages,
> > > +                                        GRUB_EFI_ALLOCATE_ADDRESS,
> > > +                                        GRUB_EFI_LOADER_CODE);
> >
> > Is it really needed? Is any module exectued in place or does it contain
> > code ready to run out of the box?
> >
> All the modules are loaded to heap

I do not see why modules have to be loaded into memory region with
GRUB_EFI_LOADER_CODE type. Kernels are different things and I can
agree that they should be loaded into GRUB_EFI_LOADER_CODE.

Daniel

