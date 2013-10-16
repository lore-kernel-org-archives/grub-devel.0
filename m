Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VWHvZ-0000bm-Fz
	for mharc-grub-devel@gnu.org; Tue, 15 Oct 2013 23:37:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58163)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VWHvS-0000am-QI
	for grub-devel@gnu.org; Tue, 15 Oct 2013 23:37:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VWHvM-0002wY-K2
	for grub-devel@gnu.org; Tue, 15 Oct 2013 23:37:34 -0400
Received: from [50.115.112.57] (port=2903 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VWHvM-0002wS-Be
	for grub-devel@gnu.org; Tue, 15 Oct 2013 23:37:28 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:63898
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <lists@colorremedies.com>)
	id 1VWHvK-002zRK-7w
	for grub-devel@gnu.org; Tue, 15 Oct 2013 21:37:26 -0600
Content-Type: text/plain; charset=koi8-r
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20131016065045.51027e72@opensuse.site>
Date: Tue, 15 Oct 2013 21:37:23 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <CD46B769-CB60-4513-A082-54325A140E1E@colorremedies.com>
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<525AF8CD.7050100@gmail.com>
	<F443F299-87EC-4862-8662-A95989134A67@colorremedies.com>
	<525B2D55.8060502@gmail.com>
	<339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>
	<20131014092807.6917958c@opensuse.site>
	<3D77CF50-285F-42C2-9325-47AC5ACF5FDC@colorremedies.com>
	<525C4615.5080803@gmail.com>
	<4B3D9706-740B-49A2-8314-FF3893071A12@colorremedies.com>
	<20131016065045.51027e72@opensuse.site>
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
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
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
X-List-Received-Date: Wed, 16 Oct 2013 03:37:41 -0000


On Oct 15, 2013, at 8:50 PM, Andrey Borzenkov <arvidjaar@gmail.com> =
wrote:

> =F7 Mon, 14 Oct 2013 14:20:14 -0600
> Chris Murphy <lists@colorremedies.com> =D0=C9=DB=C5=D4:
>=20
>>=20
>>> Is there a way to detect that mountinfo gives garbage and somehow =
get
>>> where the real root points?
>>=20
>> I don't know. I've asked on linux-btrfs@. Instead of rebooting, I =
merely tried mounting without options after changing the default =
subvolume to a nested subvolume (one attempt subvolume in a subvolume, =
another a subvolume in a directory): in both cases /proc/self/mountinfo =
reports / as the root, not the full path or ID of the subvolume actually =
mounted.
>>=20
>> Somehow it seems like the mountinfo root field should return a block =
device and full path to the mounted subvolume or its ID. Currently it =
seems like a problem.
>>=20
>=20
> To quote one of btrfs developer (I had unrelated discussion on =
openSUSE
> list):
>=20
> --><--
> This is a known problem, on my todo list, with a few non-working
> solutions.
>=20
> If you mount via subvol=3D/subvol then /proc/self/mountinfo will show
> 'subvol' as the mounted subvolume (4th column)
>=20
> 4 19 0:17 /subvol /mnt/ rw,relatime - btrfs /dev/sda15 rw,space_cache
>=20
> but if the subvolume is set-default and then implicitly mounted,
> mountinfo will not show that (that's the bug).

If mounted with subvolid=3D the same thing happens. Mountinfo doesn't =
show the subvolume name, it's just /. It's also a problem understanding =
from mountinfo all of the devices that make up a btrfs volume. This can =
be learned from btrfsprogs.
> --><--
>=20
> That said, information can be obtained also using different means
> (btrfs utility or directly btrfs IOCTL). The question is to which
> extent we want to depend on existence of btrfsprogs.

Yeah at the moment if I use subvolid=3D to mount, I then have no idea =
how to find out what subvolume is mounted. As far as I know btrfsprogs =
doesn't a way to determine what subvols are mounted. It must be inferred =
(by mountpoint or by contents of the mountpoint).

Anyway, as for support for subvolid in GRUB, I still think it would be =
nice as it's shorter than full paths. But this is not an enhancement =
hill I'm willing to die on by any means.


Chris Murphy=

