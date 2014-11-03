Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XlNrr-0001gG-Cc
	for mharc-grub-devel@gnu.org; Mon, 03 Nov 2014 15:04:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45774)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XlNrj-0001P1-4Y
	for grub-devel@gnu.org; Mon, 03 Nov 2014 15:04:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XlNrd-0002kg-Kr
	for grub-devel@gnu.org; Mon, 03 Nov 2014 15:04:39 -0500
Received: from [50.115.112.57] (port=43932 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XlNrd-0002kU-D7
	for grub-devel@gnu.org; Mon, 03 Nov 2014 15:04:33 -0500
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:56447
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1XlNrc-0041wD-5G
	for grub-devel@gnu.org; Mon, 03 Nov 2014 13:04:32 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: workaround install boot on btrfs with windows partition scheme
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20141103041713.GB7083@linux-dsax.tai.apac.novell.com>
Date: Mon, 3 Nov 2014 13:04:33 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <5FCF50EB-DB19-4864-A876-718A04131FC2@colorremedies.com>
References: <20141030083243.GA7083@linux-dsax.tai.apac.novell.com>
	<CAA91j0UzByopA2oimUwba=bcuOcU47XHq1Leb8+CvbYTvWK5Fg@mail.gmail.com>
	<20141103041713.GB7083@linux-dsax.tai.apac.novell.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1510)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Mon, 03 Nov 2014 20:04:44 -0000


On Nov 2, 2014, at 9:17 PM, Michael Chang <mchang@suse.com> wrote:

> On Thu, Oct 30, 2014 at 03:42:29PM +0300, Andrei Borzenkov wrote:
>> On Thu, Oct 30, 2014 at 11:32 AM, Michael Chang <mchang@suse.com> =
wrote:
>>> Many shipped Windows created it's first partition aligned in 63
>>> (cylinder) and therefore can't offer enough room for core.img. Even
>>> worse the partitions has been created as logical.
>>>=20
>>>> sudo /sbin/fdisk -l
>>> Disk /dev/sda: 64.4 GB, 64424509440 bytes, 125829120 sectors
>>> Units =3D sectors of 1 * 512 =3D 512 bytes
>>> Sector size (logical/physical): 512 bytes / 512 bytes
>>> I/O size (minimum/optimal): 512 bytes / 512 bytes
>>> Disk label type: dos
>>> Disk identifier: 0x0001c622
>>>=20
>>>   Device Boot      Start         End      Blocks   Id  System
>>>   /dev/sda1              63     2056319     1028128+   b  W95 FAT32
>>>   /dev/sda2   *     2058240   125829119    61885440    f  W95 Ext'd
>>>   (LBA)
>>>   /dev/sda5         2060288     5302271     1620992   82  Linux swap =
/
>>>   Solaris
>>>   /dev/sda6         5304320    47247359    20971520   83  Linux
>>>   /dev/sda7        47249408   125804543    39277568   83  Linux
>>>=20
>>> This leaves us currently no option to succeed in installation if =
boot is
>>> on btrfs, or any other filesystems that block lists can't be used =
and
>>> core.img must be embedded in order to be reliably addressed.
>>>=20
>>> The attached patch try to workaround this scenario by placing the =
core.img
>>> in filesystem's (btrfs) bootloader embedding area if available to =
overcome
>>> the too small MBR gap which gets loaded by boot.img placed in MBR.
>>>=20
>>> Please kindly review the patch or suggests for how to fix this =
scenario
>>> sanely.
>>>=20
>>=20
>> Well, I suggested something similar a way back
>>=20
>> http://marc.info/?t=3D139175229300004&r=3D1&w=3D2
>=20
> Thanks.
>=20
>>=20
>> I still believe this is more flexible; in particular, /boot/grub on
>> btrfs has problems with unwritable grubenv (quite a few people are =
hit
>> by this now, when openSUSE defaults to single btrfs partition) so
>> having separate /boot as ext2 makes sense.
>=20
> But we can't constrain people from creating this setup if it makes =
sense
> to them. For example they want to manage important kernel updates via
> btrfs snapshots, etc.

Well, Btrfs raid1 might make sense for some of them but opensuse will =
constrain people from multiple device btrfs. So you can just disallow =
them from /boot on Btrfs by default, and make /boot on ext bigger than =
500MB so it can accumulate more kernels.

When it comes to booting multiple tree OS's, I prefer the design and =
capabilities of OStree, even though it's not particularly Btrfs aware or =
optimized yet. At least it's very aware of both the tree states, and =
totally manages the bootloader configuration when changing trees (e.g. =
rollback) via bootloaderspec drop in scripts.

>=20
>>=20
>> Your approach looks too special cased for default (open)SUSE =
configuration.
>=20
> The idea is basically treating the filesystem bootloader location as a
> fallback install to the (preferred) mbr gaps, just like the blocklist
> install will be used when embedding is not possible and core.img is
> placed on filesystem.

OK fine, but this just adds to the already complicated matrix of GRUB =
MBR installations, to have yet another fallback for yet another special =
case. This proves the primary case is broken that so many fallback =
methods are even necessary. Already the ESP and BIOSboot workflows are =
vastly more reliable, and completely consistent regardless of the =
filesystems being used. It's the MBR gap workflow that's busted. If the =
primary use case is fixed, most use cases will inherit the benefit with =
no additional work or testing.


Chris Murphy


