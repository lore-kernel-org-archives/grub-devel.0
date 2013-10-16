Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VWHoc-000677-Vn
	for mharc-grub-devel@gnu.org; Tue, 15 Oct 2013 23:30:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56663)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VWHoV-0005ty-0f
	for grub-devel@gnu.org; Tue, 15 Oct 2013 23:30:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VWHoO-0000qz-Sh
	for grub-devel@gnu.org; Tue, 15 Oct 2013 23:30:22 -0400
Received: from [50.115.112.57] (port=5954 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VWHoO-0000qg-JM
	for grub-devel@gnu.org; Tue, 15 Oct 2013 23:30:16 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:63897
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <lists@colorremedies.com>)
	id 1VWHoI-002woc-20
	for grub-devel@gnu.org; Tue, 15 Oct 2013 21:30:10 -0600
Content-Type: text/plain; charset=koi8-r
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20131016064522.46a5e739@opensuse.site>
Date: Tue, 15 Oct 2013 21:30:08 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <F513D169-D7A0-43C7-A72C-22E936514727@colorremedies.com>
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<525AF8CD.7050100@gmail.com>
	<F443F299-87EC-4862-8662-A95989134A67@colorremedies.com>
	<525B2D55.8060502@gmail.com>
	<339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>
	<20131014092807.6917958c@opensuse.site>
	<3D77CF50-285F-42C2-9325-47AC5ACF5FDC@colorremedies.com>
	<525C4615.5080803@gmail.com>
	<04468BB2-5F2D-47BA-8CFC-7C5604FBE315@colorremedies.com>
	<525C5902.3050104@gmail.com>
	<20131015063327.4f44ced2@opensuse.site>
	<F80C3F37-5BF7-4A23-B136-DA23413CFCEB@colorremedies.com>
	<20131015205844.661393b1@opensuse.site>
	<5DE05F7F-50B6-4726-9341-B8532A10FD56@colorremedies.com>
	<20131016064522.46a5e739@opensuse.site>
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
X-List-Received-Date: Wed, 16 Oct 2013 03:30:29 -0000


On Oct 15, 2013, at 8:45 PM, Andrey Borzenkov <arvidjaar@gmail.com> =
wrote:

> =F7 Tue, 15 Oct 2013 13:47:14 -0600
> Chris Murphy <lists@colorremedies.com> =D0=C9=DB=C5=D4:
>=20
>>=20
>>> I'm not sure when and how top level may become !=3D 5.
>>=20
>> starting where you left off with the sub2 subvolume mounted
>>=20
>> # btrfs subvol create /mnt/nested
>> # btrfs subvol list /mnt
>> ID 262 gen 135 top level 5 path dir1/sub1
>> ID 263 gen 140 top level 5 path dir2/sub2
>> ID 264 gen 140 top level 263 path nested
>>=20
>=20
> Now try to remount with subvolid=3D0 and you will see that all =
subvolumes
> have top level =3D=3D 5.

But the path is also different:

ID 264 gen 165 top level 5 path dir2/sub2/nested

So this is consistent behavior. =46rom the top level 5 the path is =
dir2/sub2/nested, whereas from top level 263 the path is nested. Means =
the same thing.


> Now "parent" is more interesting because it really tells us parent
> subvolume and it permanent on-disk property.

Yes I wish there were some metadata support so that it's possible for =
the application layer to understand the relationship between subvolumes =
better; e.g. so that all snapshots for an OS can be co-located in a =
listing, and sorted by recency. That way it's possible to do rollbacks =
at boot time to the next most recent "snapshot" of the system. It looks =
like right now this is up to naming and hierarchy strategy.

Presently, at least one OS installer becomes confused and lists, without =
distinction, every OS snapshot regardless of location as if it were a =
unique installation. So a file system with 50 snapshots of rootfs, looks =
in the installer as if there are 50 unique installations of the OS. =
Confusing.

However, an explicit "parent" concept might be difficult because a =
snapshot of a subvolume is a subvolume. I can delete either the original =
"parent" or the new snapshot and the other remains intact. The "parent" =
does not need to be retained as a backing for the snapshot. So really a =
snapshot is not as much a specific thing as it is an activity, and this =
same behavior applies to the new LVM thin provisioning snapshots as =
well.

Chris Murphy=

