Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VvIU6-0004I9-LO
	for mharc-grub-devel@gnu.org; Mon, 23 Dec 2013 22:16:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41171)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VvITz-0004Hb-0t
	for grub-devel@gnu.org; Mon, 23 Dec 2013 22:16:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VvITs-0002vc-6D
	for grub-devel@gnu.org; Mon, 23 Dec 2013 22:16:34 -0500
Received: from [50.115.112.57] (port=43952 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VvITr-0002us-U6
	for grub-devel@gnu.org; Mon, 23 Dec 2013 22:16:28 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:51344
	helo=ming.hsd1.co.comcast.net)
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1VvITq-000Zmt-5D
	for grub-devel@gnu.org; Mon, 23 Dec 2013 20:16:26 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <ADD30AE9-6430-41B2-A6E2-8094D90EB4DD@colorremedies.com>
Date: Mon, 23 Dec 2013 20:16:24 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <F0CACD5E-5EFA-4EAD-9B17-FDE8EA2B5A38@colorremedies.com>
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
	<CD46B769-CB60-4513-A082-54325A140E1E@colorremedies.com>
	<526DB36A.7090201@gmail.com>
	<20131219201350.289470c7@opensuse.site>
	<52B3376A.7030301@gmail.com>
	<CAOx4COVPq906xv0WyG1+XFXv+nUP-KnR+TZ2_Eu19O4gV94MMA@mail.gmail.com>
	<52B4364F.9020900@gmail.com>
	<CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
	<946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>
	<20131221111833.41fca8f3@opensuse.site>
	<7F3426BB-5DD2-4EFA-811C-980BAB633797@colorremedies.com>
	<52B7C194.9030503@gmail.com>
	<ADD30AE9-6430-41B2-A6E2-8094D90EB4DD@colorremedies.com>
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
X-List-Received-Date: Tue, 24 Dec 2013 03:16:41 -0000


On Dec 22, 2013, at 10:32 PM, Chris Murphy <lists@colorremedies.com> =
wrote:
>=20
> If relative paths are used, neither core.img nor grub.cfg needs to be =
modified, because merely a user space program changing the default =
subvolume would cause the existing core.img and grub.cfg to boot the =
snapshot.

This seems wrong on second thought. The grub.cfg boot param =
rootflags=3Dsubvol=3D<path> is interpreted by the kernel, not grub. And =
for Btrfs subvolume paths are always absolute. Same as fstab.

In that case, getting grub to do paths relative to the default subvolume =
only helps core.img point to the desired snapshot where =
/boot/grub/grub.cfg is located. The alternative is to write out a new =
core.img. Another is to ensure /boot is not being snapshot. So we should =
be clear on the benefits of snapshotting /boot vs the added complexity.


Chris Murphy=

