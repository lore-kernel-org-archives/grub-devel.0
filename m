Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dcVuZ-00009b-Qv
	for mharc-grub-devel@gnu.org; Tue, 01 Aug 2017 08:04:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53651)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dcVuX-00009J-M4
	for grub-devel@gnu.org; Tue, 01 Aug 2017 08:04:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dcVuR-0007Hr-I8
	for grub-devel@gnu.org; Tue, 01 Aug 2017 08:04:29 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:33317)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dcVuR-0007HC-5n
	for grub-devel@gnu.org; Tue, 01 Aug 2017 08:04:23 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1799842AbdHAMEU (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 1 Aug 2017 14:04:20 +0200
Date: Tue, 1 Aug 2017 14:04:20 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, phcoder@gmail.com,
	grub-devel@gnu.org, lersek@redhat.com, kraxel@redhat.com,
	agraf@suse.de, ard.biesheuvel@linaro.org
Subject: Re: [PATCH 6/7] efi: restrict arm/arm64 linux loader initrd placement
Message-ID: <20170801120420.GD1549@router-fw-old.local.net-space.pl>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-7-leif.lindholm@linaro.org>
	<20170727151604.GH25491@router-fw-old.local.net-space.pl>
	<CAEaD8JOiuQyeTcmPrwvHsh0UMSCBVSrjUp=NWm+w+KfuKBP2GQ@mail.gmail.com>
	<20170727154019.GK25491@router-fw-old.local.net-space.pl>
	<CAEaD8JOF79iuRitCmQ9nMHRPpVf-3ZBuMbwh=kYVzsZObaA2Ng@mail.gmail.com>
	<20170727161242.GN25491@router-fw-old.local.net-space.pl>
	<20170728184415.GX1501@bivouac.eciton.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170728184415.GX1501@bivouac.eciton.net>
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
X-List-Received-Date: Tue, 01 Aug 2017 12:04:31 -0000

On Fri, Jul 28, 2017 at 07:44:15PM +0100, Leif Lindholm wrote:
> On Thu, Jul 27, 2017 at 06:12:42PM +0200, Daniel Kiper wrote:
> > On Thu, Jul 27, 2017 at 03:41:25PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> > > On Thu, Jul 27, 2017, 17:40 Daniel Kiper <dkiper@net-space.pl> wrote:
> > > > On Thu, Jul 27, 2017 at 03:18:16PM +0000, Vladimir 'phcoder' Serbinenko
> > > > wrote:
> > > > > On Thu, Jul 27, 2017, 17:16 Daniel Kiper <dkiper@net-space.pl> wrote:
> > > > > > On Mon, Jun 12, 2017 at 03:53:40PM +0100, Leif Lindholm wrote:
> > > > > > > The 32-bit arm Linux kernel is built as a zImage, which
> > > > self-decompresses
> > > > > > > down to near start of RAM. In order for an initrd/initramfs to be
> > > > > > > accessible, it needs to be placed within the first ~768MB of RAM.
> > > > > > > The initrd loader built into the kernel EFI stub restricts this down
> > > > to
> > > > > > > 512MB for simplicity - so enable the same restriction in grub.
> > > > > > >
> > > > > > > For arm64, the requirement is within a 1GB aligned 32GB window also
> > > > > > > covering the (runtime) kernel image. Since the EFI stub loader itself
> > > > > > > will attempt to relocate to near start of RAM, force initrd to be
> > > > loaded
> > > > > > > completely within the first 32GB of RAM.
> > > > > > >
> > > > > > > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > > > > > > ---
> > > > > > >  grub-core/loader/arm64/linux.c | 39
> > > > > > ++++++++++++++++++++++++++++++++++++++-
> > > > > > >  1 file changed, 38 insertions(+), 1 deletion(-)
> > > > > > >
> > > > > > > diff --git a/grub-core/loader/arm64/linux.c
> > > > > > b/grub-core/loader/arm64/linux.c
> > > > > > > index 8cd44230d..7e989c2b9 100644
> > > > > > > --- a/grub-core/loader/arm64/linux.c
> > > > > > > +++ b/grub-core/loader/arm64/linux.c
> > > > > > > @@ -35,6 +35,23 @@
> > > > > > >
> > > > > > >  GRUB_MOD_LICENSE ("GPLv3+");
> > > > > > >
> > > > > > > +/*
> > > > > > > + * As per linux/Documentation/arm/Booting
> > > > > > > + * ARM initrd needs to be covered by kernel linear mapping,
> > > > > > > + * so place it in the first 512MB of DRAM.
> > > > > > > + *
> > > > > > > + * As per linux/Documentation/arm64/booting.txt
> > > > > > > + * ARM64 initrd needs to be contained entirely within a 1GB aligned
> > > > > > window
> > > > > > > + * of up to 32GB of size that covers the kernel image as well.
> > > > > > > + * Since the EFI stub loader will attempt to load the kernel near
> > > > start
> > > > > > of
> > > > > > > + * RAM, place the buffer in the first 32GB of RAM.
> > > > > > > + */
> > > > > > > +#ifdef __arm__
> > > > > > > +#define INITRD_MAX_ADDRESS_OFFSET (512U * 1024 * 1024)
> > > > > > > +#else /* __aarch64__ */
> > > > > > > +#define INITRD_MAX_ADDRESS_OFFSET (32ULL * 1024 * 1024 * 1024)
> > > > > > > +#endif
> > > > > > > +
> > > > > > >  static grub_dl_t my_mod;
> > > > > > >  static int loaded;
> > > > > > >
> > > > > > > @@ -194,6 +211,25 @@ grub_linux_unload (void)
> > > > > > >    return GRUB_ERR_NONE;
> > > > > > >  }
> > > > > > >
> > > > > > > +/*
> > > > > > > + * This function returns a pointer to a legally allocated initrd
> > > > buffer,
> > > > > > > + * or NULL if unsuccessful
> > > > > > > + */
> > > > > > > +static void *
> > > > > > > +allocate_initrd_mem (int initrd_pages)
> > > > > > > +{
> > > > > > > +  grub_addr_t max_addr;
> > > > > > > +
> > > > > > > +  if (grub_efi_get_dram_base (&max_addr) != GRUB_ERR_NONE)
> > > > > > > +    return NULL;
> > > > > > > +
> > > > > > > +  max_addr += INITRD_MAX_ADDRESS_OFFSET - 1;
> > > > > >
> > > > > > I do not understand this. Why do not pass simply
> > > > INITRD_MAX_ADDRESS_OFFSET
> > > > > > instead of max_addr to grub_efi_allocate_pages_real()?
> > > > > >
> > > > > On ARM it's common for RAM to start at address different from 0
> > > >
> > > > OK, but, AIUI we have to load initrd no higher than
> > > > INITRD_MAX_ADDRESS_OFFSET.
> > > > So, we do not care where the region starts. We care where region ends.
> > > > Am I missing something?
> > > >
> > > The limit is relative to the start of RAM.
> >
> > OK, then it make sense. Thanks for clarification. I would just
> > ask for a comment to avoid reader confusion.
>
> Would moving this function next to the comment block this patch adds
> to the top of the file be sufficient?

What if somebody adds another function before that one? So, please
add a comment into the function body.

Daniel

