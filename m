Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VuxOp-0000q5-4i
	for mharc-grub-devel@gnu.org; Sun, 22 Dec 2013 23:45:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51871)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VuxOg-0000ps-FY
	for grub-devel@gnu.org; Sun, 22 Dec 2013 23:45:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VuxOZ-0001ZA-5i
	for grub-devel@gnu.org; Sun, 22 Dec 2013 23:45:42 -0500
Received: from [50.115.112.57] (port=41561 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VuxOY-0001Yk-T2
	for grub-devel@gnu.org; Sun, 22 Dec 2013 23:45:35 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:65227
	helo=ming.hsd1.co.comcast.net)
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1VuxOU-001uVz-Ce; Sun, 22 Dec 2013 21:45:30 -0700
Content-Type: text/plain; charset=windows-1252
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20131221111833.41fca8f3@opensuse.site>
Date: Sun, 22 Dec 2013 21:45:28 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <7F3426BB-5DD2-4EFA-811C-980BAB633797@colorremedies.com>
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
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Andrey Borzenkov <arvidjaar@gmail.com>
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
X-List-Received-Date: Mon, 23 Dec 2013 04:45:49 -0000


On Dec 21, 2013, at 12:18 AM, Andrey Borzenkov <arvidjaar@gmail.com> =
wrote:
>=20
> Do you need to reinvent the wheel?
>=20
> /Boot-Environments
>  /Boot_Environment_1
>    /root
>    /boot
>    ...
>  /Boot_Environment_2
>    ...
>=20
> The only thing you need to do to switch is equivalent of "btrfs
> set-default /Boot-Environments/Boot_Envirnment_2 =85

I don't need to, but distros do reinvent wheels. If they will cooperate =
on the usage of set-default then sure, that's preferred. But =
historically they put next to no effort in preserving the bootability of =
a previously working distro install.

So I'd only be in favor of opening up the set-default can of worms if =
distros can agree on some parameters for multiboot on Btrfs and how to =
share the set-default state. Otherwise I feel like this becomes yet =
another way for them to step on each other.

As for grub's part in the solution, it seems like it would need to =
understand absolute paths to subvol 5, as well as relative paths to the =
default subvol (set with the 'btrfs subvol set-default' command). I =
think syntax wise it's simplest to use / for absolute and no-/ for =
relative to default. What do you think?

I still don't think it needs syntax of subvolids.=20


> except it is
> not that straightforward in current btrfs because path names are
> resolved relative to current root :)

Navigation of a currently mounted subvolume, yes, I can only navigate =
below that point. It's no different than being in chroot, or mounting a =
partition and being unable to navigate into other partitions. 'btrfs =
subvol set-default' requires both <subvolid> and a <mountpoint>.


Chris Murphy=

