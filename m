Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dcVYc-0003nQ-RD
	for mharc-grub-devel@gnu.org; Tue, 01 Aug 2017 07:41:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46694)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dcVYW-0003iL-5D
	for grub-devel@gnu.org; Tue, 01 Aug 2017 07:41:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dcVYR-0003EF-D6
	for grub-devel@gnu.org; Tue, 01 Aug 2017 07:41:44 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:33255)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dcVYR-0003DD-0O
	for grub-devel@gnu.org; Tue, 01 Aug 2017 07:41:39 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1799824AbdHALld (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 1 Aug 2017 13:41:33 +0200
Date: Tue, 1 Aug 2017 13:41:33 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org,
	ard.biesheuvel@linaro.org, lersek@redhat.com, agraf@suse.de,
	kraxel@redhat.com
Subject: Re: [PATCH 1/7] efi: add grub_efi_get_dram_base() function for arm*
Message-ID: <20170801114133.GA1549@router-fw-old.local.net-space.pl>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-2-leif.lindholm@linaro.org>
	<20170727142726.GC25491@router-fw-old.local.net-space.pl>
	<20170728173822.GS1501@bivouac.eciton.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170728173822.GS1501@bivouac.eciton.net>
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
X-List-Received-Date: Tue, 01 Aug 2017 11:41:50 -0000

On Fri, Jul 28, 2017 at 06:38:22PM +0100, Leif Lindholm wrote:
> On Thu, Jul 27, 2017 at 04:27:26PM +0200, Daniel Kiper wrote:
> > On Mon, Jun 12, 2017 at 03:53:35PM +0100, Leif Lindholm wrote:
> > > Since ARM platforms do not have a common memory map, add a helper
> > > function that finds the lowest address region with the EFI_MEMORY_WB
> > > attribute set in the UEFI memory map.
> > >
> > > Required for the arm/arm64 linux loader to restrict the initrd
> > > location to where it will be accessible by the kernel at runtime.
> > >
> > > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > > ---
> > >  grub-core/kern/efi/mm.c | 42 ++++++++++++++++++++++++++++++++++++++++++
> > >  include/grub/efi/efi.h  |  1 +
> > >  2 files changed, 43 insertions(+)
> > >
> > > diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> > > index 20a47aaf5..460a4b763 100644
> > > --- a/grub-core/kern/efi/mm.c
> > > +++ b/grub-core/kern/efi/mm.c
> > > @@ -525,3 +525,45 @@ grub_efi_mm_init (void)
> > >    grub_efi_free_pages ((grub_addr_t) memory_map,
> > >  		       2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
> > >  }
> > > +
> > > +#if defined (__arm__) || defined (__aarch64__)
> > > +grub_err_t
> > > +grub_efi_get_dram_base(grub_addr_t *base_addr)
> >
> > Please make this function more generic and get
> > attribute as an argument.
>
> While I am normally a huge fan of making everything as generic as
> possible, this really is a very special case - and as far as I know,
> it is really only relevant to ARM/AArch64. I would expect other
> architectures to just have a static inline, return 0 in efi/memory.h,
> if we ended up merging even more Linux EFI stub loaders together.
>
> Or are you looking for some more multidimensional memory map lookup
> thing? If so, could you give me an example invocation to work
> against?

OK, let's leave it as is. Just change function name to grub_efi_get_ram_base().

Daniel

