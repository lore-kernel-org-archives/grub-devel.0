Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dalIy-0005mq-9J
	for mharc-grub-devel@gnu.org; Thu, 27 Jul 2017 12:06:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53702)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dalIv-0005ii-2N
	for grub-devel@gnu.org; Thu, 27 Jul 2017 12:06:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dalIs-0008SD-E3
	for grub-devel@gnu.org; Thu, 27 Jul 2017 12:06:25 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:45690)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dalIs-0008Qt-0p
	for grub-devel@gnu.org; Thu, 27 Jul 2017 12:06:22 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1799347AbdG0QGT (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 27 Jul 2017 18:06:19 +0200
Date: Thu, 27 Jul 2017 18:06:18 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: phcoder@gmail.com, grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, lersek@redhat.com,
	kraxel@redhat.com, agraf@suse.de, leif.lindholm@linaro.org,
	ard.biesheuvel@linaro.org
Subject: Re: [PATCH 7/7] efi: change heap allocation type to
	GRUB_EFI_LOADER_CODE
Message-ID: <20170727160618.GM25491@router-fw-old.local.net-space.pl>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-8-leif.lindholm@linaro.org>
	<20170727152936.GI25491@router-fw-old.local.net-space.pl>
	<CAEaD8JP3G-P0oEmJJTcdD=xWSvZ0goURujqTDVaNvEAjNhpDnQ@mail.gmail.com>
	<20170727154427.GL25491@router-fw-old.local.net-space.pl>
	<CAEaD8JOzuf2J6m8=q5xLU-S+ik06wjsWXY0ZTKTftv4WmH7JEA@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JOzuf2J6m8=q5xLU-S+ik06wjsWXY0ZTKTftv4WmH7JEA@mail.gmail.com>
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
X-List-Received-Date: Thu, 27 Jul 2017 16:06:26 -0000

On Thu, Jul 27, 2017 at 03:45:48PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> On Thu, Jul 27, 2017, 17:44 Daniel Kiper <dkiper@net-space.pl> wrote:
> > On Thu, Jul 27, 2017 at 03:33:06PM +0000, Vladimir 'phcoder' Serbinenko
> > wrote:
> > > On Thu, Jul 27, 2017, 17:30 Daniel Kiper <dkiper@net-space.pl> wrote:
> > > > On Mon, Jun 12, 2017 at 03:53:41PM +0100, Leif Lindholm wrote:
> > > > > With upcoming changes to EDK2, allocations of type EFI_LOADER_DATA
> > may
> > > > > not return regions with execute ability. Since modules are loaded
> > onto
> > > > > the heap, change the heap allocation type to GRUB_EFI_LOADER_CODE in
> > > > > order to permit execution on systems with this feature enabled.
> > > > >
> > > > > Closes: 50420
> > > > >
> > > > > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > > > > ---
> > > > >  grub-core/kern/efi/mm.c | 4 +++-
> > > > >  1 file changed, 3 insertions(+), 1 deletion(-)
> > > > >
> > > > > diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> > > > > index 7b1763bc5..f27a48e68 100644
> > > > > --- a/grub-core/kern/efi/mm.c
> > > > > +++ b/grub-core/kern/efi/mm.c
> > > > > @@ -404,7 +404,9 @@ add_memory_regions (grub_efi_memory_descriptor_t
> > > > *memory_map,
> > > > >         pages = required_pages;
> > > > >       }
> > > > >
> > > > > -      addr = grub_efi_allocate_pages (start, pages);
> > > > > +      addr = grub_efi_allocate_pages_real (start, pages,
> > > > > +                                        GRUB_EFI_ALLOCATE_ADDRESS,
> > > > > +                                        GRUB_EFI_LOADER_CODE);
> > > >
> > > > Is it really needed? Is any module exectued in place or does it contain
> > > > code ready to run out of the box?
> > > >
> > > All the modules are loaded to heap
> >
> > I do not see why modules have to be loaded into memory region with
> > GRUB_EFI_LOADER_CODE type.
>
> He means grub modules not initrd or multiboot modules

Ahhh... Right, then it should be correct. Though I would double
check it applies to GRUB2 modules only.

Daniel

