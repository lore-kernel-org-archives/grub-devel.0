Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VvHkL-0006IY-Of
	for mharc-grub-devel@gnu.org; Mon, 23 Dec 2013 21:29:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54493)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VvHkI-0006F9-UQ
	for grub-devel@gnu.org; Mon, 23 Dec 2013 21:29:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VvHkH-0003E5-6e
	for grub-devel@gnu.org; Mon, 23 Dec 2013 21:29:22 -0500
Received: from mail-ie0-x234.google.com ([2607:f8b0:4001:c03::234]:60022)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VvHkH-0003Dy-08
	for grub-devel@gnu.org; Mon, 23 Dec 2013 21:29:21 -0500
Received: by mail-ie0-f180.google.com with SMTP id tp5so6657039ieb.11
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 18:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=YgzGIZ8+RqY4jTrgbCd5ogh/w5asx0uq13P+VA0LWqA=;
	b=dXvkmiPOGjTkTs1FrzdokfgldqLg+FiozcEzeFopcwc91sTjrRBzFgUS+7oUouyCsM
	OMxJwPr2qDzMy/lSMIeyruC/0AR5uxnePWiy9zCx6R5SmVf8ZjcSMbsqkRmRHwddIxXo
	wD2xd52NYouHOpwrlyKufzRiHa2Y9RbXaZt58/DpW+HDJC+X/kbd5w/NsdoB68Hmik1b
	Q6X4B4oaQM8+N5lqvkaHoh7h/cmx8dVxFcbdKJ6PqItog2ZLPar/Jo1MLpH2UtKX3dVc
	RnKTI9YFQAHcpYhNkhsADhChC62tU8gGmIPaQ+IqoVcOjdLJxGm6nnk1KOuEqyR35J4a
	KHzQ==
MIME-Version: 1.0
X-Received: by 10.50.49.11 with SMTP id q11mr24052852ign.1.1387852160454; Mon,
	23 Dec 2013 18:29:20 -0800 (PST)
Sender: mchang.novell@gmail.com
Received: by 10.64.57.199 with HTTP; Mon, 23 Dec 2013 18:29:20 -0800 (PST)
In-Reply-To: <20131221111833.41fca8f3@opensuse.site>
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
Date: Tue, 24 Dec 2013 10:29:20 +0800
X-Google-Sender-Auth: auaiFebkRRx_YkcyOrr3_LbxY5s
Message-ID: <CAOx4COV-9CEQpWQjGEFuj=dJwzeU9vHP1wyJS140xsvXw4sy7A@mail.gmail.com>
Subject: Re: booting btrfs
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::234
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
X-List-Received-Date: Tue, 24 Dec 2013 02:29:24 -0000

2013/12/21 Andrey Borzenkov <arvidjaar@gmail.com>:
> =D0=92 Fri, 20 Dec 2013 21:38:47 -0700
> Chris Murphy <lists@colorremedies.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
>>
>> On Dec 20, 2013, at 7:54 AM, Michael Chang <mchang@suse.com> wrote:
>>
>> >> Every volume has a name, even if you don't know it. Use grub-mkrelpat=
h
>> >> to find out.
>> >
>> > That means we need to modify the grub,cfg in snapshot to make files
>> > used by config refer to new path output by grub-mkrelpath (relative to
>> > real root), right ? That could be difficult to manage especially if
>> > you have a lot of snapshots and the update takes time to finish.
>>
>> This isn't just a problem for core.img looking for the wrong grub.cfg fo=
r a /boot on Btrfs subvolume snapshot. It's a problem for that grub.cfg poi=
nting to the wrong root snapshot. And it's a problem for the /etc/fstab on =
that root snapshot, which is likewise incorrect and will be asking for the =
wrong subvolumes to be mounted.
>>
>> I really don't think snapshot management is GRUB's job. I think all of t=
his snapshot management is a userspace tool, and it's going to have to figu=
re out a way to deal with this.
>
> Yes I completely agree here. Expecting to be able to boot from pure
> btrfs snapshot is na=C3=AFve. Michael, here is what openSUSE does by defa=
ult
> when you tell it to use btrfs:
>
> linux-dwhw:~ # btrfs subvolume list /
> ID 256 gen 47 top level 5 path boot/grub2/i386-pc
> ID 258 gen 18 top level 5 path home
> ID 259 gen 18 top level 5 path opt
> ID 260 gen 18 top level 5 path srv
> ID 261 gen 65 top level 5 path tmp
> ID 262 gen 52 top level 5 path usr/local
> ID 263 gen 18 top level 5 path var/crash
> ID 264 gen 67 top level 5 path var/log
> ID 265 gen 18 top level 5 path var/opt
> ID 266 gen 62 top level 5 path var/spool
> ID 267 gen 57 top level 5 path var/tmp
> ID 269 gen 59 top level 5 path .snapshots
> ID 270 gen 58 top level 5 path .snapshots/1/snapshot
> ID 271 gen 78 top level 5 path test
> linux-dwhw:~ # grep btrfs /proc/self/mountinfo
> 21 1 0:17 / / rw,relatime shared:1 - btrfs /dev/sda2 rw,space_cache
>
> "test" is snapshot of / which I set as default and am currently booted
> with it.
>
> linux-dwhw:~ # btrfs subvolume get-default /
> ID 271 gen 78 top level 5 path test
>
> And if I now try to access any other subvolumes ...
>
> linux-dwhw:~ # ls -l /boot/grub2/i386-pc/
> total 0
> linux-dwhw:~ # touch /boot/grub2/i386-pc/x
> touch: cannot touch =E2=80=98/boot/grub2/i386-pc/x=E2=80=99: Permission d=
enied
> linux-dwhw:~ # ls -l /var/spool
> total 0
> linux-dwhw:~ # touch /var/spool/x
> touch: cannot touch =E2=80=98/var/spool/x=E2=80=99: Permission denied
> linux-dwhw:~ # ls -l /var/log
> total 0
> linux-dwhw:~ # touch /var/log/x
> touch: cannot touch =E2=80=98/var/log/x=E2=80=99: Permission denied
>
> So booting from this snapshot is rather useless.
>
> The point here is - creating of fully functional alternate boot
> environment involves a bit more than single "btrfs subvolume snapshot"
> invocation. Adding "grub-mkconfig" (or even grub-mkimage to record
> correct prefix) is really just the minor part of it.

Well .. yes, I've agreed on that system has to work to support it, not
just bootloader.

>
>> And probably the simplest solution in the short term is for this user
>> space tool to rename the subvolumes. So e.g. subvolumes:
>>
>> boot
>> root
>> home
>>
>> And their read only snapshots:
>>
>> boot_ro.1
>> boot_ro.2
>> root_ro.1
>> root_ro.2
>> home_ro.1
>> home_ro.2
>>
>> The user uses a tool to indicate they now want to boot "the most recent =
snapshot", and the tool does:
>>
>> mv boot boot_ro.0
>> mv root root_ro.0
>> mv home home_ro.0
>> btrfs subvol snapshot boot_ro.1 boot
>> btrfs subvol snapshot root_ro.1 root
>> btrfs subvol snapshot home_ro.1 root
>>
>
> Do you need to reinvent the wheel?
>
> /Boot-Environments
>   /Boot_Environment_1
>     /root
>     /boot
>     ...
>   /Boot_Environment_2
>     ...
>
> The only thing you need to do to switch is equivalent of "btrfs
> set-default /Boot-Environments/Boot_Envirnment_2 ... except it is
> not that straightforward in current btrfs because path names are
> resolved relative to current root :)
>
>> The lack of -r makes the snapshots rw, the file system metadata contains=
 relationship information: each snapshot has a uuid, and a parent uuid. And=
 the parent contains information about each snapshot made of it. But all of=
 this is domain of the snapshot tool. That's a lot easier than having to go=
 find fstab, grub.cfg, and figure out how to get core.img to know what boot=
 subvolume was intended, etc.
>>
>>
>> > Compare to use path relative to snapshot's fs root, we can leave the
>> > grub.cfg in snapshot unmodified and by setting snapshot id or name in
>> > a master config to switch the snapshot we want to boot. That will make
>> > things a lot easier.
>>
>
> Michael, snapshot of *what*?

Only the toplevel subvolume 5 (os installation's /) and all other
subvolume mount points should be defined in /etc/fstab for those
whatever wont be snapshotted.

> Whatever means you will use (set-default,
> environment variable, mount options) can set only one single property
> - root of filesystem.

Not use set default, but use rootflags=3Dsubvol=3D<SNAPSHOT_NAME> (or
rootflags=3Dsuvolid=3D<SNAPSHOT_NAME>...) kernel command line options to
set root of file system.

> You *STILL* need to describe relationships
> between different (snapshots of) multiple subvolumes. I.e. *which*
> snapshot of /boot/grub2/i386-pc are you going to access?

/boot/grub2/i386-pc shouldn't be snapshotted and is a subvolume
mounted by /etc/fstab. It's for the reason that we have to keep
(embedded) grub2 image and module's version in sync.

>
> Having grub to always use full pathnames makes it unambiguous. Otherwise
> it is unmanageable on grub level (*any* directory you access may
> potentially have multiple versions). This must really be solved on OS
> level by either
>
> - mandating single subvolume for your snapshottable OS, or
> - adding support to grafting individual subvolumes inside of btrfs.
>   Normal mount will not solve this on bootloader level

Single subvolume is already horrible enough. :) We should mandate it.

Thanks for your suggestions and feedback,

Regards,
Michael

>
>
>> That sounds something like the Bootloaderspec, which I like in principle=
 in that it recognizes how hostile the distributions are at breaking the bo=
ot behavior of the prior OS, in multiboot contexts. But there's some other =
things that just don't seem workable, and it's also not even adopted upstre=
am yet by GRUB and I don't know what the status of this whole idea is.
>>
>> I think the idea of snapshots in the domain of a boot manager/boot loade=
r is really overly complicated. For another thing, it's not really appropri=
ate to do a rollback and then immediately start modifying it by booting fro=
m it. What you'd want to do is snapshot the rollback, and then use that "cl=
oned" copy of the rollback, leaving the original rollback in place. Otherwi=
se the provenance of that <inserttime> snapshot is obliterated.
>>
>> And with all of these snapshots being created, something to clean up all=
 these bouquets is necessary. Do we really want GRUB doing that also? I jus=
t this this is out of scope for GRUB.
>>
>> An FHS for Btrfs installation locations and shapshot behaviors is possib=
ly needed, so the distributions aren't stepping all over each other in an e=
ven worse way that booting already is.
>>
>> Chris Murphy
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

