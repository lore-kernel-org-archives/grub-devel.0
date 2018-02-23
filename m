Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1epLTj-0005rY-L9
	for mharc-grub-devel@gnu.org; Fri, 23 Feb 2018 17:06:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33377)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1epLTh-0005rK-54
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:06:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1epLTe-000752-06
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:06:05 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:50851)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1epLTd-00073P-LS
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:06:01 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1828764AbeBWWF6 (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 23 Feb 2018 23:05:58 +0100
Date: Fri, 23 Feb 2018 23:05:58 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: pushbx@38.de
Subject: Re: [PATCH v2] chainloader: Fix wrong break condition (must be AND
	not, OR)
Message-ID: <20180223220558.GJ29566@router-fw-old.local.net-space.pl>
References: <988affe0-639c-de2c-67be-0d3f5cff7509@38.de>
	<20180220170119.GC29532@router-fw-old.local.net-space.pl>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180220170119.GC29532@router-fw-old.local.net-space.pl>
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
X-List-Received-Date: Fri, 23 Feb 2018 22:06:06 -0000

On Tue, Feb 20, 2018 at 06:01:19PM +0100, Daniel Kiper wrote:
> On Mon, Feb 19, 2018 at 03:26:35PM +0100, C. Masloch wrote:
> > The definition of bpb's num_total_sectors_16 and num_total_sectors_32
> > is that either the 16-bit field is non-zero and is used (in which case
> > eg mkfs.fat sets the 32-bit field to zero), or it is zero and the
> > 32-bit field is used. Therefore, a BPB is invalid only if *both*
> > fields are zero; having one field as zero and the other as non-zero is
> > the case to be expected. (Indeed, according to Microsoft's specification
> > one of the fields *must* be zero, and the other non-zero.)
> >
> > This affects all users of grub_chainloader_patch_bpb which are in
> > chainloader.c, freedos.c, and ntldr.c
> >
> > Some descriptions of the semantics of these two fields:
> >
> > https://www.win.tue.nl/~aeb/linux/fs/fat/fat-1.html
> >
> > > The old 2-byte fields "total number of sectors" and "number of
> > > sectors per FAT" are now zero; this information is now found in
> > > the new 4-byte fields.
> >
> > (Here given in the FAT32 EBPB section but the total sectors 16/32 bit
> > fields semantic is true of FAT12 and FAT16 too.)
> >
> > https://wiki.osdev.org/FAT#BPB_.28BIOS_Parameter_Block.29
> >
> > > 19 | 2 | The total sectors in the logical volume. If this value is 0,
> > > it means there are more than 65535 sectors in the volume, and the actual
> > > count is stored in "Large Sectors (bytes 32-35).
> >
> > > 32 | 4 | Large amount of sector on media. This field is set if there
> > > are more than 65535 sectors in the volume.
> >
> > (Doesn't specify what the "large" field is set to when unused, but as
> > mentioned mkfs.fat sets it to zero then.)
> >
> > https://technet.microsoft.com/en-us/library/cc976796.aspx
> >
> > > 0x13 | WORD | 0x0000 |
> > > Small Sectors . The number of sectors on the volume represented in 16
> > > bits (< 65,536). For volumes larger than 65,536 sectors, this field
> > > has a value of zero and the Large Sectors field is used instead.
> >
> > > 0x20 | DWORD | 0x01F03E00 |
> > > Large Sectors . If the value of the Small Sectors field is zero, this
> > > field contains the total number of sectors in the FAT16 volume. If the
> > > value of the Small Sectors field is not zero, the value of this field
> > > is zero.
> >
> > https://staff.washington.edu/dittrich/misc/fatgen103.pdf page 10
> >
> > > BPB_TotSec16 | 19 | 2 |
> > > This field is the old 16-bit total count of sectors on the volume.
> > > This count includes the count of all sectors in all four regions of the
> > > volume. This field can be 0; if it is 0, then BPB_TotSec32 must be
> > > non-zero. For FAT32 volumes, this field must be 0. For FAT12 and
> > > FAT16 volumes, this field contains the sector count, and
> > > BPB_TotSec32 is 0 if the total sector count ???fits??? (is less than
> > > 0x10000).
> >
> > > BPB_TotSec32 | 32 | 4 |
> > > This field is the new 32-bit total count of sectors on the volume.
> > > This count includes the count of all sectors in all four regions of the
> > > volume. This field can be 0; if it is 0, then BPB_TotSec16 must be
> > > non-zero. For FAT32 volumes, this field must be non-zero. For
> > > FAT12/FAT16 volumes, this field contains the sector count if
> > > BPB_TotSec16 is 0 (count is greater than or equal to 0x10000).
> >
> > (This specifies that an unused BPB_TotSec32 field is set to zero.)
> >
> > Tested with lDebug booted in qemu via grub2's
> > FreeDOS direct loading support, refer to
> > https://bitbucket.org/ecm/ldosboot + https://bitbucket.org/ecm/ldebug
> >
> > Signed-off-by: C. Masloch <pushbx@38.de>
>
> I will add to the commit message that by the way you are fixing comments in include/grub/fat.h.
>
> Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Applied!

FYI, this is last time when I sent commit confirmation.
If I send one in the future then this will be rather
exception than rule. So, if you receive my reviewed-by
and patch is not committed in a week or two then it means
that it fallen into abyss and you have to ping me.

Have a nice weekend,

Daniel

