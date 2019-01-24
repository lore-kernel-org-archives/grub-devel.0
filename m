Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gmg0u-0007A7-7x
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2019 09:29:52 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45014)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gmg0q-00077g-Qb
	for grub-devel@gnu.org; Thu, 24 Jan 2019 09:29:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gmg0p-0004TW-Dd
	for grub-devel@gnu.org; Thu, 24 Jan 2019 09:29:48 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43531)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gmg0o-00048x-UD
	for grub-devel@gnu.org; Thu, 24 Jan 2019 09:29:47 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47474 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1819683AbfAXO3W (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 24 Jan 2019 15:29:22 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 24 Jan 2019 15:29:20 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Leif Lindholm <leif.lindholm@linaro.org>,
	Peter Jones <pjones@redhat.com>, Jon Masters <jcm@redhat.com>,
	Ard Biesheuvel <ard.biesheuvel@linaro.org>
Subject: Re: [PATCH v4 2/2] mkimage: Align efi sections on 4k boundary
Message-ID: <20190124142920.74inlbkto4zdmh4w@tomti.i.net-space.pl>
References: <20190123153458.35215-1-agraf@suse.de>
	<20190123153458.35215-3-agraf@suse.de>
	<20190124140809.5tszz4gpkxrj77j2@tomti.i.net-space.pl>
	<3cf3927c-af3e-b1d6-1f24-e0713fd490e8@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3cf3927c-af3e-b1d6-1f24-e0713fd490e8@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Thu, 24 Jan 2019 14:29:51 -0000

On Thu, Jan 24, 2019 at 03:10:58PM +0100, Alexander Graf wrote:
> On 24.01.19 15:08, Daniel Kiper wrote:
> > On Wed, Jan 23, 2019 at 04:34:58PM +0100, Alexander Graf wrote:
> >> There is UEFI firmware popping up in the wild now that implements stricter
> >> permission checks using NX and write protect page table entry bits.
> >>
> >> This means that firmware now may fail to load binaries if its individual
> >> sections are not page aligned, as otherwise it can not ensure permission
> >> boundaries.
> >>
> >> So let's bump all efi section alignments up to 4k (EFI page size). That way
> >> we will stay compatible going forward.
> >>
> >> Unfortunately our internals can't deal very well with a mismatch of alignment
> >> between the virtual and file offsets, so we have to also pad our target
> >> binary a bit.
> >>
> >> Signed-off-by: Alexander Graf <agraf@suse.de>
> >> ---
> >>  include/grub/efi/pe32.h | 9 +++++++--
> >>  1 file changed, 7 insertions(+), 2 deletions(-)
> >>
> >> diff --git a/include/grub/efi/pe32.h b/include/grub/efi/pe32.h
> >> index 7d44732d2..52ff208c0 100644
> >> --- a/include/grub/efi/pe32.h
> >> +++ b/include/grub/efi/pe32.h
> >> @@ -50,8 +50,13 @@
> >>  /* According to the spec, the minimal alignment is 512 bytes...
> >>     But some examples (such as EFI drivers in the Intel
> >>     Sample Implementation) use 32 bytes (0x20) instead, and it seems
> >> -   to be working. For now, GRUB uses 512 bytes for safety.  */
> >> -#define GRUB_PE32_SECTION_ALIGNMENT	0x200
> >> +   to be working.
> >> +
> >> +   However, there is firmware showing up in the field now with
> >> +   page alignment constraints to guarantee that page protection
> >> +   bits take effect. Because we can not easily distinguish between
> >> +   in-memory and in-file layout, let's bump all alignment to 4k. */
> >
> > s/4k/GRUB_EFI_PAGE_SIZE/
>
> Are you sure you want an
>
>   #include <efi/memory.h>
>
> in this file? I omitted it on purpose ;).

OK, probably this is not perfect but if nothing falls a part I would
include it in this file. If something breaks I would explain in the
comment why we hardcode this value here.

> >> +#define GRUB_PE32_SECTION_ALIGNMENT	0x1000
> >
> > I think that this should be:
> >
> > #define GRUB_PE32_SECTION_ALIGNMENT GRUB_EFI_PAGE_SIZE
> >
> > And I still miss two patches. One replacing GRUB_PE32_SECTION_ALIGNMENT
> > with GRUB_PE32_FILE_ALIGNMENT in EFI32_HEADER_SIZE and EFI64_HEADER_SIZE
> > macros.
> >
> > And another for some code in the util/mkimage.c...
> >
> >         reloc_addr = ALIGN_UP (header_size + core_size,
> >                                GRUB_PE32_FILE_ALIGNMENT);
> >
> >         pe_size = ALIGN_UP (reloc_addr + layout.reloc_size,
> >                             GRUB_PE32_FILE_ALIGNMENT);
> >
> > ...plus...
> >
> >         o->file_alignment = grub_host_to_target32 (GRUB_PE32_FILE_ALIGNMENT);
>
> As mentioned above, these *have* to be identical today, because
> otherwise all other assumptions in the code just fall apart. I see
> little point in playing that they may be unrelated.

GRUB_PE32_FILE_ALIGNMENT is equal to GRUB_PE32_SECTION_ALIGNMENT (well,
I think that it also makes sense to explain before GRUB_PE32_FILE_ALIGNMENT
definition why we should keep it equal to GRUB_PE32_SECTION_ALIGNMENT)
hence nothing breaks. However, IMO after these changes the code looks
more logical and is less confusing.

Daniel

