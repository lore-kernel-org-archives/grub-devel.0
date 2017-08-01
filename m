Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dcVr7-0007qT-ON
	for mharc-grub-devel@gnu.org; Tue, 01 Aug 2017 08:00:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52453)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dcVr5-0007pW-0S
	for grub-devel@gnu.org; Tue, 01 Aug 2017 08:00:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dcVr0-0005av-Bq
	for grub-devel@gnu.org; Tue, 01 Aug 2017 08:00:55 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:33293)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dcVqz-0005Za-7K
	for grub-devel@gnu.org; Tue, 01 Aug 2017 08:00:50 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1799824AbdHAMAq (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 1 Aug 2017 14:00:46 +0200
Date: Tue, 1 Aug 2017 14:00:46 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org,
	ard.biesheuvel@linaro.org, lersek@redhat.com, agraf@suse.de,
	kraxel@redhat.com
Subject: Re: [PATCH 2/7] efi: refactor grub_efi_allocate_pages
Message-ID: <20170801120046.GB1549@router-fw-old.local.net-space.pl>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-3-leif.lindholm@linaro.org>
	<20170727144614.GD25491@router-fw-old.local.net-space.pl>
	<20170728175736.GT1501@bivouac.eciton.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170728175736.GT1501@bivouac.eciton.net>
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
X-List-Received-Date: Tue, 01 Aug 2017 12:00:56 -0000

On Fri, Jul 28, 2017 at 06:57:36PM +0100, Leif Lindholm wrote:
> On Thu, Jul 27, 2017 at 04:46:14PM +0200, Daniel Kiper wrote:
> > On Mon, Jun 12, 2017 at 03:53:36PM +0100, Leif Lindholm wrote:
> > > Expose a new function, grub_efi_allocate_pages_real(), making it possible
> > > to specify allocation type and memory type as supported by the UEFI
> > > AllocatePages boot service.
> > >
> > > Make grub_efi_allocate_pages() a consumer of the new function,
> > > maintaining its old functionality.
> > >
> > > Also delete some left-around #if 1/#else blocks in the affected
> > > functions.
> > >
> > > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > > ---
> > >  grub-core/kern/efi/mm.c | 46 ++++++++++++++++++++++++----------------------
> > >  include/grub/efi/efi.h  |  5 +++++
> > >  2 files changed, 29 insertions(+), 22 deletions(-)
> > >
> > > diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> > > index 460a4b763..7b1763bc5 100644
> > > --- a/grub-core/kern/efi/mm.c
> > > +++ b/grub-core/kern/efi/mm.c
> > > @@ -51,36 +51,20 @@ int grub_efi_is_finished = 0;
> > >
> > >  /* Allocate pages. Return the pointer to the first of allocated pages.  */
> > >  void *
> > > -grub_efi_allocate_pages (grub_efi_physical_address_t address,
> > > -			 grub_efi_uintn_t pages)
> > > +grub_efi_allocate_pages_real (grub_efi_physical_address_t address,
> >
> > Could not you just add an extra argument to grub_efi_allocate_pages()?
> > It is not called in many places. Do you really need separate
> > grub_efi_allocate_pages_real()?
>
> Need? No.
>
> It gave an excuse to break some of the implicit semantics of the
> existing function out separately from the bit that actually allocates
> memory.

OK.

> I also instinctively dislike functions with > 4 arguments due to
> 32-bit ARM ABI :)

But after the suggested change you will have exactly 4 args. So?

Daniel

