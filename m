Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dcVsu-0008Ec-2o
	for mharc-grub-devel@gnu.org; Tue, 01 Aug 2017 08:02:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53125)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dcVsr-0008EF-FI
	for grub-devel@gnu.org; Tue, 01 Aug 2017 08:02:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dcVsl-0006Sf-Rf
	for grub-devel@gnu.org; Tue, 01 Aug 2017 08:02:45 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:33300)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dcVsl-0006RI-FC
	for grub-devel@gnu.org; Tue, 01 Aug 2017 08:02:39 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1799834AbdHAMCh (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 1 Aug 2017 14:02:37 +0200
Date: Tue, 1 Aug 2017 14:02:37 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org,
	ard.biesheuvel@linaro.org, lersek@redhat.com, agraf@suse.de,
	kraxel@redhat.com
Subject: Re: [PATCH 3/7] efi: move fdt helper library
Message-ID: <20170801120237.GC1549@router-fw-old.local.net-space.pl>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-4-leif.lindholm@linaro.org>
	<20170727145419.GE25491@router-fw-old.local.net-space.pl>
	<20170728180842.GU1501@bivouac.eciton.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170728180842.GU1501@bivouac.eciton.net>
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
X-List-Received-Date: Tue, 01 Aug 2017 12:02:46 -0000

On Fri, Jul 28, 2017 at 07:08:42PM +0100, Leif Lindholm wrote:
> On Thu, Jul 27, 2017 at 04:54:19PM +0200, Daniel Kiper wrote:
> > On Mon, Jun 12, 2017 at 03:53:37PM +0100, Leif Lindholm wrote:
> > > There is nothing ARM64 (or even ARM) specific about the efi fdt helper
> > > library, which is used for locating or overriding a firmware-provided
> > > devicetree in a UEFI system - so move it to loader/efi for reuse.
> >
> > OK.
> >
> > > Move the fdtload.h include file to grub/efi
> >
> > This begs one patch...
>
> Sure.
>
> > > and move the EFI page size
> > > definitions to grub/efi/memory.h. (These definitions refer strictly to
> > > allocation operations, as opposed to translation granules.)
> >
> > Great! This is what I requested earlier. However, please put this in separate patch.
>
> Sure.
>
> > > ---
> > >  grub-core/Makefile.core.def           | 2 +-
> > >  grub-core/loader/arm64/linux.c        | 3 ++-
> > >  grub-core/loader/arm64/xen_boot.c     | 3 ++-
> > >  grub-core/loader/{arm64 => efi}/fdt.c | 3 ++-
> > >  include/grub/{arm64 => efi}/fdtload.h | 3 ---
> > >  include/grub/efi/memory.h             | 3 +++
> > >  6 files changed, 10 insertions(+), 7 deletions(-)
> > >  rename grub-core/loader/{arm64 => efi}/fdt.c (98%)
> > >  rename include/grub/{arm64 => efi}/fdtload.h (89%)
> > >
> > > diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> > > index 1d86bd22e..a65c27f7f 100644
> > > --- a/grub-core/Makefile.core.def
> > > +++ b/grub-core/Makefile.core.def
> > > @@ -1707,7 +1707,7 @@ module = {
> > >
> > >  module = {
> > >    name = fdt;
> > > -  arm64 = loader/arm64/fdt.c;
> > > +  arm64 = loader/efi/fdt.c;
> > >    common = lib/fdt.c;
> > >    enable = fdt;
> > >  };
> > > diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
> > > index 9519d2e4d..cac94d53d 100644
> > > --- a/grub-core/loader/arm64/linux.c
> > > +++ b/grub-core/loader/arm64/linux.c
> > > @@ -26,8 +26,9 @@
> > >  #include <grub/mm.h>
> > >  #include <grub/types.h>
> > >  #include <grub/cpu/linux.h>
> > > -#include <grub/cpu/fdtload.h>
> > >  #include <grub/efi/efi.h>
> > > +#include <grub/efi/fdtload.h>
> > > +#include <grub/efi/memory.h>
> >
> > Why do you shuffle and add headers?
>
> The shuffling is to fit alphabetically sorted when moving from
> cpu/fdtload.h to efi/fdtload.h.
>
> The addition is because the EFI_PAGE_SHIFT & co moves from
> cpu/fdtload.h into efi/memory.h.

OK, but say about this in commit message please.

Daniel

