Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1azYmq-0004rM-J5
	for mharc-grub-devel@gnu.org; Sun, 08 May 2016 20:11:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52945)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1azYmn-0004mI-HY
	for grub-devel@gnu.org; Sun, 08 May 2016 20:10:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1azYmh-0008Mh-EI
	for grub-devel@gnu.org; Sun, 08 May 2016 20:10:56 -0400
Received: from smtpgw.dds.nl ([91.142.252.201]:60668 helo=smtp1.dds.nl)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1azYmh-0008MY-3R
	for grub-devel@gnu.org; Sun, 08 May 2016 20:10:51 -0400
Received: from webmail.dds.nl (app1.dds.nl [81.21.136.61])
	by smtp1.dds.nl (Postfix) with ESMTP id 45A487FB53
	for <grub-devel@gnu.org>; Mon,  9 May 2016 02:10:49 +0200 (CEST)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
Date: Mon, 09 May 2016 02:10:49 +0200
From: Dryden Personalis <list@xenhideout.nl>
To: Grub devel <grub-devel@gnu.org>
Subject: Re: [PATCH] Install to LVM PVs
In-Reply-To: <bbd10e2a012e6ad571caabbc90f1098b@dds.nl>
References: <baeaa6d800c3efa6c1557cae48caa0f2@dds.nl>
	<572F0592.2010209@gmail.com> <bbd10e2a012e6ad571caabbc90f1098b@dds.nl>
Message-ID: <affaae46e979909eac0ef9614fadf0f4@dds.nl>
X-Sender: list@xenhideout.nl
User-Agent: Roundcube Webmail/1.1.5
X-Virus-Scanned: clamav-milter 0.99.1 at smtp1
X-Virus-Status: Clean
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 91.142.252.201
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
X-List-Received-Date: Mon, 09 May 2016 00:10:59 -0000

Andrei Borzenkov schreef op 08-05-2016 11:23:

> PV label may be in the first sector. In this case label will be
> overwritten later by boot image. This needs additional check.

Pardon my last mail.

ON OLD PV SIGNATURES
--------------------

If you have an old PV that had a boatloaderarea, then wiping and or 
recreating the PV doesn't actually clear or reset or reformat that thing 
so as to fail.

It is not necessary to have a VG in order to install grub to a PV.

However, if the VG code is not called (both grub_lvm_detect and 
grub_diskfilter_get_pv_from_disk) then the code will not know how big 
the bootloaderarea is going to be (or whether you have one) -- you still 
don't need a VG, you just need to call that function the way this patch 
is.

Having or not having a VG in the PV makes no difference as to the 
results of any operation.

My code currently pretends that having a PV header is enough, and it 
works out just fine. I have not exhaustively tested what happens if you 
create a VG after (successfully booting) but I doubt it is going to give 
issues.

So the most important thing for this checking code currently is that the 
PV is actually created on a clean disk, ie a simple:

dd if=/dev/zero of=/dev/sda bs=1M count=20

Will ensure correct behaviour.

So it is possible to create a PV without a bootloaderarea on top of an 
older PV that did have one, and the code will see the data structures of 
the old one, but the real PV and its VGs will be based on the new one 
(you can see the difference in that you lose an extent if you create or 
remove an area of 4M).

So the code is not entirely correct in that sense (And I do not 
understand it yet at all) but in most cases it functions correctly.


LOCATION OF SANITY CHECKING
---------------------------

Presently what I am doing is to let the code in setup.c only check the 
basics, if a PV header is present, fine, let's get on with it. The 
embedding code (in lvm.c) then checks whether everything is alright.

The annoying part is that if (and only if) you have placed your PV 
header in the first sector (the way we needed to prevent cq. check) it 
can mean that some info message is going to be output multiple times. 
Each time the checking function is called, it will see the header 
sitting in the first sector, and output some message.

Apart from that the error resolution is pretty outstanding currently.

So I propose to:

- not need any VG
- is_lvm will return true if only a header is present
- sanity checking is not done much in setup.c unless it is a call to 
lvm.c


If you really have zero sector PV header, currently the "info" message 
will be output at least twice, and possibly trice:

- in lvm_detect
- in lvm_embed
- in any checking function called from setup.c

I have put a parameter to get_lvh that supresses the verbosity if zero.

You will see.

At this point the whole VG initialisation system for embedding is only 
apparently needed to check the actual bootloaderarea.


CURRENT RESULTS:
----------------

First off, booting works fine from a non-partition setup. I assume there 
is no difference installing to a disk with a partition table and no LVM.

Personally I cannot get Grub to install on /dev/sda1:

error: cannot find a GRUB drive for /dev/sdal.  Check your device.map.


Presently, this is the output if you try to install on a first-sector PV 
without VG:

info: Scanning for lvm devices on disk hostdisk//dev/sda.
info: couldn't find ID
info: LVM signature in first sector.
warning: installing inside LVM PV, but its header is sitting in the 
first sector; cannot install there.
error: embedding is not possible, but this is required for LVM and RAID 
install.

Upon creating a volume group, LVM will actually restore the PV header to 
the 2nd sector, if you've botched it.

A zero sector (first sector) PV is just not reality.

They are not recognized.


Installing on a PV without bootloaderarea will result in:

info: Scanning for lvm devices on disk hostdisk//dev/sda.
info: Found array linux.
info: Inserting hostdisk//dev/sda (+0,976773168) into linux (lvm)
info: drive = 1.
info: the size of hostdisk//dev/sda is 976773168.
info: Scanning for DISKFILTER devices on disk hostdisk//dev/sda.
warning: you have chosen to install inside an LVM PV, but it doesn't 
have a bootloader area (check pvcreate --bootloaderareasize).
error: embedding is not possible, but this is required for LVM and RAID 
install.

When a VG is present.

I don't think it actually checks for the SIZE of the bootloaderarea but 
that could easily be added I think.

When you do the same without a VG:

info: Scanning for lvm devices on disk hostdisk//dev/sda.
info: couldn't find ID
warning: you have chosen to install inside an LVM PV, but it doesn't 
have a bootloader area (check pvcreate --bootloaderareasize).
error: embedding is not possible, but this is required for LVM and RAID 
install.

