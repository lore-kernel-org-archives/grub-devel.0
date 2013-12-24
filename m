Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VvLEf-0007Ld-PJ
	for mharc-grub-devel@gnu.org; Tue, 24 Dec 2013 01:12:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47350)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VvLEW-0007KB-VK
	for grub-devel@gnu.org; Tue, 24 Dec 2013 01:12:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VvLEP-0005QI-Jr
	for grub-devel@gnu.org; Tue, 24 Dec 2013 01:12:48 -0500
Received: from [50.115.112.57] (port=50385 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VvLEP-0005Q9-BF
	for grub-devel@gnu.org; Tue, 24 Dec 2013 01:12:41 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:51711
	helo=ming.hsd1.co.comcast.net)
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1VvLEK-002BSs-7K
	for grub-devel@gnu.org; Mon, 23 Dec 2013 23:12:36 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <52B90B83.3090104@gmail.com>
Date: Mon, 23 Dec 2013 23:12:34 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <089F5D53-DF80-44BD-A163-2FB5D489C969@colorremedies.com>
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
	<CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>
	<2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
	<52B90B83.3090104@gmail.com>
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
X-List-Received-Date: Tue, 24 Dec 2013 06:12:56 -0000


On Dec 23, 2013, at 9:20 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

> On 24.12.2013 04:43, Chris Murphy wrote:
>> d point. Your snapshot tool could first create a read only snapshot, =
then for no space
>> cost also create a rw snapshot of the read only one, then add the rw =
snapshot to the grub.cfg.
>> The tool could give the user the option to always "revert" the =
changes caused by booting a snapshot
>> - this would cause the rw snapshot being deleted and a new rw =
snapshot created from the read only one.
> I don't like the idea of constantly modifying grub.cfg.

OK. But in any case, is it valid that we want grub-mkconfig to still be =
able to produce complete and valid grub.cfgs? We don't want it to revert =
to a snapshot incapable grub.cfg. If the grub.cfg is corrupt or =
accidentally deleted, or /boot must be restored, we'd probably want =
grub-mkconfig to produce a fully correct and capable grub.cfg, yes?

> Points to consider:
> - core of GRUB be it in embedding area or efi executable isn't =
snapshottable
> - core and modules version have to match.
> - translations should match originating strings.
> Three together imply that snapshotting $prefix/$cpu-$platform is =
useless
> if not outright harmful. modules should reside either in .efi
> (mkstandalone way) or in a separate volume, never to be snapshotted.
> The path to this volume would be baked in core, so default volume
> changes won't create core/module mismatch.

Yeah I agree. There's a possible work around if someone can think of why =
/boot should be snapshotable: /boot is a subvolume and /boot/grub is =
also a subvolume; if a snapshot is made of /boot it will not contain =
/boot/grub at all (the creation of a snapshot does not recursively =
create snapshots of subvolumes within a subvolume). So in effect if =
/boot/grub is a subvolume that will make it immune to being dragged =
along in a snapshot unintentionally. *shrug* But I'm still not imagining =
a significant advantage to snapshotting /boot.


> The configuration of master GRUB could have a list of all
> snapshots/distros/w/e (alternatively they could be listed at runtime)
> and source a grub.cfg from this snapshot (either directly or after =
user
> has chosen the submenu) setting some variable to indicate the path to
> snapshot. This slave grub.cfg would contain only entries.
>=20
> Configuration like themes and timeouts would be set on master level.
> In case of submenu it's possible to change resolution/theme/font and =
so
> on but it seems like only waste of time.
>=20
> Init scripts will take care of creating rw clone of snapshot if =
necessarry.

The user space tool that manages these snapshots, and whatever =
modifications need to be made to make them bootable, should be able to =
give grub whatever it needs to boot these snapshots. If it's possible =
that grub, via a module or grub.cfg, can dynamically adjust the menu to =
show available snapshots to boot from, without constantly modifying =
grub.cfg, I think that sounds much more stable.


>=20
> In this scenario you don't care what the default volume is, and that's
> the way it should be as single btrfs may contain several distributions
> but only one can own the default.

Yes, I'm strongly leaning toward the user alone should own the default =
subvolume. Consider that the user can still change the default =
subvolume, and this can't be taken away from them. If a distro uses it, =
and successful boot depends on the correct subvolume being set as =
default, the user can inadvertently break boot by changing the =
set-default. It doesn't sound OK to put the user in that situation.


Chris Murphy=

