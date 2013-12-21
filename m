Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VuELB-0001UU-Ew
	for mharc-grub-devel@gnu.org; Fri, 20 Dec 2013 23:39:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56537)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VuEL4-0001UI-To
	for grub-devel@gnu.org; Fri, 20 Dec 2013 23:39:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VuEKy-0001WU-Sc
	for grub-devel@gnu.org; Fri, 20 Dec 2013 23:38:58 -0500
Received: from [50.115.112.57] (port=33746 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VuEKy-0001Vt-K3
	for grub-devel@gnu.org; Fri, 20 Dec 2013 23:38:52 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:62400
	helo=ming.hsd1.co.comcast.net)
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1VuEKu-002Zwh-Mn; Fri, 20 Dec 2013 21:38:49 -0700
Content-Type: text/plain; charset=GB2312
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
Date: Fri, 20 Dec 2013 21:38:47 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>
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
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Michael Chang <mchang@suse.com>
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
X-List-Received-Date: Sat, 21 Dec 2013 04:39:05 -0000


On Dec 20, 2013, at 7:54 AM, Michael Chang <mchang@suse.com> wrote:

>> Every volume has a name, even if you don't know it. Use =
grub-mkrelpath
>> to find out.
>=20
> That means we need to modify the grub,cfg in snapshot to make files
> used by config refer to new path output by grub-mkrelpath (relative to
> real root), right ? That could be difficult to manage especially if
> you have a lot of snapshots and the update takes time to finish.

This isn't just a problem for core.img looking for the wrong grub.cfg =
for a /boot on Btrfs subvolume snapshot. It's a problem for that =
grub.cfg pointing to the wrong root snapshot. And it's a problem for the =
/etc/fstab on that root snapshot, which is likewise incorrect and will =
be asking for the wrong subvolumes to be mounted.

I really don't think snapshot management is GRUB's job. I think all of =
this snapshot management is a userspace tool, and it's going to have to =
figure out a way to deal with this. And probably the simplest solution =
in the short term is for this user space tool to rename the subvolumes. =
So e.g. subvolumes:

boot
root
home

And their read only snapshots:

boot_ro.1
boot_ro.2
root_ro.1
root_ro.2
home_ro.1
home_ro.2

The user uses a tool to indicate they now want to boot "the most recent =
snapshot", and the tool does:

mv boot boot_ro.0
mv root root_ro.0
mv home home_ro.0
btrfs subvol snapshot boot_ro.1 boot
btrfs subvol snapshot root_ro.1 root
btrfs subvol snapshot home_ro.1 root

The lack of -r makes the snapshots rw, the file system metadata contains =
relationship information: each snapshot has a uuid, and a parent uuid. =
And the parent contains information about each snapshot made of it. But =
all of this is domain of the snapshot tool. That's a lot easier than =
having to go find fstab, grub.cfg, and figure out how to get core.img to =
know what boot subvolume was intended, etc.


> Compare to use path relative to snapshot's fs root, we can leave the
> grub.cfg in snapshot unmodified and by setting snapshot id or name in
> a master config to switch the snapshot we want to boot. That will make
> things a lot easier.

That sounds something like the Bootloaderspec, which I like in principle =
in that it recognizes how hostile the distributions are at breaking the =
boot behavior of the prior OS, in multiboot contexts. But there's some =
other things that just don't seem workable, and it's also not even =
adopted upstream yet by GRUB and I don't know what the status of this =
whole idea is.

I think the idea of snapshots in the domain of a boot manager/boot =
loader is really overly complicated. For another thing, it's not really =
appropriate to do a rollback and then immediately start modifying it by =
booting from it. What you'd want to do is snapshot the rollback, and =
then use that "cloned" copy of the rollback, leaving the original =
rollback in place. Otherwise the provenance of that <inserttime> =
snapshot is obliterated.

And with all of these snapshots being created, something to clean up all =
these bouquets is necessary. Do we really want GRUB doing that also? I =
just this this is out of scope for GRUB.

An FHS for Btrfs installation locations and shapshot behaviors is =
possibly needed, so the distributions aren't stepping all over each =
other in an even worse way that booting already is.

Chris Murphy=

