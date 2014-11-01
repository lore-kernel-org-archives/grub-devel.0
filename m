Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XkfPA-0003dF-Vr
	for mharc-grub-devel@gnu.org; Sat, 01 Nov 2014 16:36:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38060)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XkfP4-0003VN-IR
	for grub-devel@gnu.org; Sat, 01 Nov 2014 16:36:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XkfOz-0007w1-3y
	for grub-devel@gnu.org; Sat, 01 Nov 2014 16:36:06 -0400
Received: from [50.115.112.57] (port=46268 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XkfOy-0007vX-Rb
	for grub-devel@gnu.org; Sat, 01 Nov 2014 16:36:01 -0400
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:63230
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1XkfOw-003l4a-2o
	for grub-devel@gnu.org; Sat, 01 Nov 2014 14:35:58 -0600
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: workaround install boot on btrfs with windows partition scheme
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20141030083243.GA7083@linux-dsax.tai.apac.novell.com>
Date: Sat, 1 Nov 2014 14:35:57 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <B21EE1B5-F8EC-4344-80B8-97DFD298DC5C@colorremedies.com>
References: <20141030083243.GA7083@linux-dsax.tai.apac.novell.com>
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
X-List-Received-Date: Sat, 01 Nov 2014 20:36:12 -0000


On Oct 30, 2014, at 2:32 AM, Michael Chang <mchang@suse.com> wrote:

> Many shipped Windows created it's first partition aligned in 63
> (cylinder) and therefore can't offer enough room for core.img. Even
> worse the partitions has been created as logical.
>=20
>> sudo /sbin/fdisk -l=20
> Disk /dev/sda: 64.4 GB, 64424509440 bytes, 125829120 sectors
> Units =3D sectors of 1 * 512 =3D 512 bytes
> Sector size (logical/physical): 512 bytes / 512 bytes
> I/O size (minimum/optimal): 512 bytes / 512 bytes
> Disk label type: dos
> Disk identifier: 0x0001c622
>=20
>   Device Boot      Start         End      Blocks   Id  System
>   /dev/sda1              63     2056319     1028128+   b  W95 FAT32
>   /dev/sda2   *     2058240   125829119    61885440    f  W95 Ext'd
>   (LBA)
>   /dev/sda5         2060288     5302271     1620992   82  Linux swap /
>   Solaris
>   /dev/sda6         5304320    47247359    20971520   83  Linux
>   /dev/sda7        47249408   125804543    39277568   83  Linux
>=20
> This leaves us currently no option to succeed in installation if boot =
is
> on btrfs, or any other filesystems that block lists can't be used and
> core.img must be embedded in order to be reliably addressed.
>=20
> The attached patch try to workaround this scenario by placing the =
core.img
> in filesystem's (btrfs) bootloader embedding area if available to =
overcome
> the too small MBR gap which gets loaded by boot.img placed in MBR.
>=20
> Please kindly review the patch or suggests for how to fix this =
scenario
> sanely.

Why not have a dedicated partition with MBR type code for core.img, =
equivalent to BIOSBoot currently used on GPT? freedesktop.org has a =
proposal to use type code 0xEA for this purpose (in part). The boot.img =
code in the MBR can arbitrarily jump to any LBA, so 0xEA doesn't need to =
be a primary partition does it?


Chris Murphy=

