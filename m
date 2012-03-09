Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S64jf-0008AI-1i
	for mharc-grub-devel@gnu.org; Fri, 09 Mar 2012 13:40:15 -0500
Received: from eggs.gnu.org ([208.118.235.92]:33118)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S64jG-00083m-2A
	for grub-devel@gnu.org; Fri, 09 Mar 2012 13:40:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S64jE-00042t-5H
	for grub-devel@gnu.org; Fri, 09 Mar 2012 13:39:49 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:55013)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S64jE-00042c-0x
	for grub-devel@gnu.org; Fri, 09 Mar 2012 13:39:48 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 43050482; Fri,  9 Mar 2012 13:39:46 -0500 (EST)
Date: Fri, 9 Mar 2012 13:39:46 -0500
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: grub-probe seems to be having problems
Message-ID: <20120309183946.GB14853@caffeine.csclub.uwaterloo.ca>
References: <4F58F082.1090504@gmail.com>
	<20120308190102.GT14853@caffeine.csclub.uwaterloo.ca>
	<4F590500.3040101@gmail.com>
	<20120308201506.GU14853@caffeine.csclub.uwaterloo.ca>
	<4F594A95.9060103@gmail.com>
	<20120309153907.GX14853@caffeine.csclub.uwaterloo.ca>
	<20120309154342.GY14853@caffeine.csclub.uwaterloo.ca>
	<4F5A2667.1000908@gmail.com>
	<20120309160538.GA14853@caffeine.csclub.uwaterloo.ca>
	<4F5A48CF.50607@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F5A48CF.50607@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: The development of GRUB 2 <grub-devel@gnu.org>, Marco d'Itri <md@Linux.IT>,
	Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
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
X-List-Received-Date: Fri, 09 Mar 2012 18:40:14 -0000

On Fri, Mar 09, 2012 at 07:15:43PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> The thing is: raid_disks =3D 2 in your metadata. I don't know how this
> could be correct or how you could land with such a config.
> @md: The problem is following: Lennart has a raid 1 on 3 disks, however
> raid_disks in sdd2 is 2 and dev_roles contains only [0, 1, -1, -1, ...]=
,
> dev_number is 0
> sda2 and sdb2 contain proper raid_disks=3D3, dev_roles=3D[0,1,2,-1,-1,.=
.]
> and dev_number=3D 0 respectively 1. It looks to me as a seriously damag=
ed
> metadata but apparently mdadm has no problem
> @Lennart: did you dd one disk to another or done something like this?

No.  I did 'dd if=3D/dev/sda of=3D/dev/sdd bs=3D512 count=3D1' to copy th=
e
partition table, then I did 'hdparm -z /dev/sdd' to reread the partition
table.  I then did 'mdadm --add /dev/md1 /dev/sdd3' to add the final
device to md1 so that it could get raid running fully (I created it with
2/3 devices in degraded mode).  For md0 I added a third raid1 device
just to have all 3 disks able to serve as root even if a disk fails,
and to ensure I could boot no matter what disk failed.

For completeness sake I did actually add /dev/sdc which was an external
USB drive to the raid5 (/dev/md1) first, just to keep the raid safe
until the final internal drive arived.  I then added /dev/sdd3, which
became a hot spare, and then marked sdc3 as faulty, which got the raid
to resync onto the new drive.

> root@rceng03new:~# mdadm --detail /dev/md0
> /dev/md0:
>         Version : 1.2
>   Creation Time : Wed Feb  8 14:39:24 2012
>      Raid Level : raid1
>      Array Size : 976884 (954.15 MiB 1000.33 MB)
>   Used Dev Size : 976884 (954.15 MiB 1000.33 MB)
>    Raid Devices : 3
>   Total Devices : 3
>     Persistence : Superblock is persistent
>=20
>     Update Time : Thu Mar  1 15:02:06 2012
>           State : clean
>  Active Devices : 3
> Working Devices : 3
>  Failed Devices : 0
>   Spare Devices : 0
>=20
>            Name : rceng03new:0  (local to host rceng03new)
>            UUID : 88d43dc8:2888fece:34c1486f:49caa398
>          Events : 74
>=20
>     Number   Major   Minor   RaidDevice State
>        0       8        2        0      active sync   /dev/sda2
>        1       8       18        1      active sync   /dev/sdb2
>        2       8       50        2      active sync   /dev/sdd2

--=20
Len Sorensen

