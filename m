Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YEgy7-0001uN-3F
	for mharc-grub-devel@gnu.org; Fri, 23 Jan 2015 11:20:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39666)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1YEgy3-0001oY-0F
	for grub-devel@gnu.org; Fri, 23 Jan 2015 11:20:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1YEgxy-0004Ta-0M
	for grub-devel@gnu.org; Fri, 23 Jan 2015 11:20:18 -0500
Received: from mout.gmx.net ([212.227.15.19]:64011)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1YEgxx-0004TD-O0
	for grub-devel@gnu.org; Fri, 23 Jan 2015 11:20:13 -0500
Received: from scdbackup.webframe.org ([91.63.102.157]) by mail.gmx.com
	(mrgmx003) with ESMTPSA (Nemesis) id 0Md3li-1XwTcs3Ag6-00IEHq for
	<grub-devel@gnu.org>; Fri, 23 Jan 2015 17:20:12 +0100
Date: Fri, 23 Jan 2015 17:18:21 +0100
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: Does grub-mkrescue support UEFI hybrid USB/DVD images?
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
References: <54C25D70.3040103@pcbsd.org>
In-Reply-To: <54C25D70.3040103@pcbsd.org>
Message-Id: <3077543645553757186@scdbackup.webframe.org>
X-Provags-ID: V03:K0:yqaghW1xP/IAtH8HB/QDbqEVeEnnw/dfaLt78ZslBy/pKmQOY+C
	RQPKH14j3UfxJc3ZV+3fgVr17uxA68axkJSmYQ8efT+MJaOQXFHqzzMhd8kK4MDBJbFdGFl
	r/AcCe3r7RzENhgEqRp7dLspJ2nxf/n7TeRJapBAAYreURnUYDqVc87tqjKd0e8Ns0b+RvK
	VOmF9RFsW/yS5kTT9mu0w==
X-UI-Out-Filterresults: notjunk:1;
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 212.227.15.19
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 23 Jan 2015 16:20:20 -0000

Hi,

i inspect the image by

  xorriso-1.3.8 -indev test-efigrub.iso \
                -report_el_torito plain \
                -report_system_area plain

and get

  Boot record  : El Torito , MBR protective-msdos-label cyl-align-off GPT APM
  ...
  Volume id    : 'PCBSD_INSTALL'
  El Torito catalog  : 1763  1
  El Torito cat path : /boot.catalog
  El Torito images   :   N  Pltf  B   Emul  Ld_seg  Hdpt  Ldsiz         LBA
  El Torito boot img :   1  UEFI  y   none  0x0000  0x00   5760         140
  El Torito img path :   1  /efi.img
  System area options: 0x00000201
  System area summary: MBR protective-msdos-label cyl-align-off GPT APM
  ISO image size/512 : 81552
  Partition offset   : 0
  MBR heads per cyl  : 64
  MBR secs per head  : 32
  MBR partition table:   N Status  Type        Start       Blocks
  MBR partition      :   1   0x00  0xee            1        81551
  GPT                :   N  Info
  GPT disk GUID      :      70e9427b66c1b744b42113c17b268b07
  GPT entry array    :      20  176  separated
  GPT lba range      :      64  81506  81551
  GPT partition name :   1  4700610070003000
  GPT partname local :   1  Gap0
  GPT partition GUID :   1  70e9427b66c1b744b42213c17b268b07
  GPT type GUID      :   1  a2a0d0ebe5b9334487c068b6b72699c7
  GPT partition flags:   1  0x1000000000000001
  GPT start and size :   1  64  496
  GPT partition name :   2  450046004900200062006f006f007400200070006100720074006900740069006f006e00
  GPT partname local :   2  EFI boot partition
  GPT partition GUID :   2  70e9427b66c1b744b42313c17b268b07
  GPT type GUID      :   2  28732ac11ff8d211ba4b00a0c93ec93b
  GPT partition flags:   2  0x1000000000000001
  GPT start and size :   2  560  5760
  GPT partition path :   2  /efi.img
  GPT partition name :   3  4700610070003100
  GPT partname local :   3  Gap1
  GPT partition GUID :   3  70e9427b66c1b744b42013c17b268b07
  GPT type GUID      :   3  a2a0d0ebe5b9334487c068b6b72699c7
  GPT partition flags:   3  0x1000000000000001
  GPT start and size :   3  6320  75184
  APM                :   N  Info
  APM block size     :      2048
  APM gap fillers    :      2
  APM partition name :   1  Gap0
  APM partition type :   1  ISO9660_data
  APM start and size :   1  16  1564
  APM partition name :   2  HFSPLUS_Hybrid
  APM partition type :   2  Apple_HFS
  APM start and size :   2  1580  18646
  APM partition name :   3  Gap1
  APM partition type :   3  ISO9660_data
  APM start and size :   3  20226  162

So we have no entry points for BIOS but only for EFI.
Those, nevertheless, are plenty. :))

--------------------------------------------------------------------
Experiment 1: Remove MBR, GPT, APM, and backup GPT.
(by zeroizing the whole ISO System Area and the last 512-block)

  cp test-efigrub.iso test.iso
  dd if=/dev/zero conv=notrunc bs=512 count=64 of=test.iso
  dd if=/dev/zero conv=notrunc bs=512 seek=81551 count=1 of=test.iso

Inspection shows:

  El Torito catalog  : 1763  1
  El Torito cat path : /boot.catalog
  El Torito images   :   N  Pltf  B   Emul  Ld_seg  Hdpt  Ldsiz         LBA
  El Torito boot img :   1  UEFI  y   none  0x0000  0x00   5760         140
  El Torito img path :   1  /efi.img
  xorriso : NOTE : No System Area was loaded

So if this boots, the firmware either really used El Torito,
or it recognizes /efi.img as boot image by some naming rule.

--------------------------------------------------------------------
Experiment 2: Remove El Torito too.
(by moving the Volume Descriptor Set Terminator to the position of
 the Boot Record)

  # using test.iso as emerged from experiment 1
  dd if=test-efigrub.iso bs=2048 count=1 skip=18 | \
    dd conv=notrunc bs=2048 count=1 seek=17 of=test.iso

Inspection shows:

  Volume id    : 'PCBSD_INSTALL'
  xorriso : NOTE : No El Torito information was loaded
  xorriso : NOTE : No System Area was loaded

If this still boots, then EFI finds /efi.img by miracle.

--------------------------------------------------------------------
Experiment 3: Remove El Torito but keep MBR, GPT, APM.
(by moving the Volume Descriptor Set Terminator to the position of
 the Boot Record)

  cp test-efigrub.iso test.iso
  dd if=test-efigrub.iso bs=2048 count=1 skip=18 | \
    dd conv=notrunc bs=2048 count=1 seek=17 of=test.iso

Inspection:

  Boot record  : (system area only) , MBR protective-msdos-label cyl-align-off GPT APM
  ...
  Volume id    : 'PCBSD_INSTALL'
  xorriso : NOTE : No El Torito information was loaded
  System area options: 0x00000201
  System area summary: MBR protective-msdos-label cyl-align-off GPT APM
  ISO image size/512 : 81552
  Partition offset   : 0
  MBR heads per cyl  : 64
  MBR secs per head  : 32
  MBR partition table:   N Status  Type        Start       Blocks
  MBR partition      :   1   0x00  0xee            1        81551
  GPT                :   N  Info
  GPT disk GUID      :      70e9427b66c1b744b42113c17b268b07
  GPT entry array    :      20  176  separated
  GPT lba range      :      64  81506  81551
  GPT partition name :   1  4700610070003000
  GPT partname local :   1  Gap0
  GPT partition GUID :   1  70e9427b66c1b744b42213c17b268b07
  GPT type GUID      :   1  a2a0d0ebe5b9334487c068b6b72699c7
  GPT partition flags:   1  0x1000000000000001
  GPT start and size :   1  64  496
  GPT partition name :   2  450046004900200062006f006f007400200070006100720074006900740069006f006e00
  GPT partname local :   2  EFI boot partition
  GPT partition GUID :   2  70e9427b66c1b744b42313c17b268b07
  GPT type GUID      :   2  28732ac11ff8d211ba4b00a0c93ec93b
  GPT partition flags:   2  0x1000000000000001
  GPT start and size :   2  560  5760
  GPT partition path :   2  /efi.img
  GPT partition name :   3  4700610070003100
  GPT partname local :   3  Gap1
  GPT partition GUID :   3  70e9427b66c1b744b42013c17b268b07
  GPT type GUID      :   3  a2a0d0ebe5b9334487c068b6b72699c7
  GPT partition flags:   3  0x1000000000000001
  GPT start and size :   3  6320  75184
  APM                :   N  Info
  APM block size     :      2048
  APM gap fillers    :      2
  APM partition name :   1  Gap0
  APM partition type :   1  ISO9660_data
  APM start and size :   1  16  1564
  APM partition name :   2  HFSPLUS_Hybrid
  APM partition type :   2  Apple_HFS
  APM start and size :   2  1580  18646
  APM partition name :   3  Gap1
  APM partition type :   3  ISO9660_data
  APM start and size :   3  20226  162
  
So if this does not boot, then El Torito is indeed needed
even on USB stick.

--------------------------------------------------------------------

One could also remove APM and/or GPT to lure EFI into GPT or MBR.
All in all 16 combinations of El Torito, MBR, GPT, and APM are
possible. We'd need to zeroize the System Area more selectively
to zapp particular table types.


Have a nice day :)

Thomas


