Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VczW6-00012Q-76
	for mharc-grub-devel@gnu.org; Sun, 03 Nov 2013 10:23:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46964)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1VczVy-0000uR-Tx
	for grub-devel@gnu.org; Sun, 03 Nov 2013 10:23:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1VczVs-0007xg-Iv
	for grub-devel@gnu.org; Sun, 03 Nov 2013 10:22:58 -0500
Received: from mout.gmx.net ([212.227.17.22]:64453)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1VczVs-0007xa-0w
	for grub-devel@gnu.org; Sun, 03 Nov 2013 10:22:52 -0500
Received: from scdbackup.webframe.org ([87.167.182.96]) by mail.gmx.com
	(mrgmx103) with ESMTP (Nemesis) id 0MGip3-1VQ3EB4A0f-00DWAz for
	<grub-devel@gnu.org>; Sun, 03 Nov 2013 16:22:51 +0100
Date: Sun, 03 Nov 2013 16:21:55 +0100
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: How important is the MBR partition offset of grub-mkrescue ?
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
References: <52764A2E.5050701@gmail.com>
In-Reply-To: <52764A2E.5050701@gmail.com>
Message-Id: <27179651378991409308@scdbackup.webframe.org>
X-Provags-ID: V03:K0:Gd+sch9gKxmX4nDEY42Ihl8m0CF0CRGeosvBy2jrUyQSfvndK1C
	bhKHz6Z5LyHFBtejE+v4OmJzncVCCEQ9cb9LCUPm3q0Zep/lCVom/lhE3h72whcfYZVJrGB
	oovo7eMaLcg4fhC/ZsPJCxZ0CIH6hRJIeGVAyPAPn5ryQIoKVct5eP5hGEgy2FpPMOIRgYE
	NF0NVcFuBrKWQxPW3T91Q==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 212.227.17.22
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
X-List-Received-Date: Sun, 03 Nov 2013 15:23:05 -0000

Hi,

> Isn't this HFS+ catalog sufficient for the problem at hand?

I see the misleading link to /dev/sdb1 with Debian 6
and with a Debian 7 based distro. Dunno which udev rule
first looks at /dev/sdb for an ISO PVD and then links
./by-label to the first partition of that device.

The filesystem itself is not necessarily mounted.
Actually, the /dev/sdb1 with start at LBA 1 cannot be mounted.
Neither as ISO nor as HFS+ (if that was present). An offset
of 512 bytes would spoil any address that works in an ISO image.


> Can we detect presence of this bug?

It is a bug of the perceiving system. Linux specific. Lifetime
at least for Debian 6 and 7, i'd say. 

Put a grub-mkrescue generated ISO on a USB stick (e.g. /dev/sdb),
replug, and see what your Linux has in /dev/disk/by-label.
(If it has such a directory, at all.)


> Additional problem you don't mention: consumption of space by additional
> headers. We use xorriso for making floppies as well (and it works).

The feature is easy to add by user arguments of grub-mkrescue
anyway. No need for action inside grub-mkrescue.
I am mainly fishing for experience with pure GRUB2 boot setups
and Linux. Most distros let BIOS boot ISOLINUX.

Is there a distro which produces its ISO images with grub-mkrescue
and uses all or most of the BIOS, UEFI, and Apple features ?

As soon as i have a working ISO image, i can play with it.
I never learned to build operating systems or boot loaders myself.
It would be helpful to have a copy of the grub-mkrescue script
which was used for image production. I understand it evolves.


> Another solution is to have a hybrid ISO + FAT or ISO + HFS+ + FAT layouts.

But will this help against udev madness ?

Whatever. If i remember correctly, we still have open plans
about adding FAT to the super-hybrid layout.
See the very end of
  http://bazaar.launchpad.net/~libburnia-team/libisofs/scdbackup/view/head:/doc/boot_sectors.txt

(I see that i did not yet document the --grub2-boot-info
patching.)


Have a nice day :)

Thomas


