Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W1LIG-0006Pp-OZ
	for mharc-grub-devel@gnu.org; Thu, 09 Jan 2014 14:29:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40726)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1W1LI8-0006OS-NV
	for grub-devel@gnu.org; Thu, 09 Jan 2014 14:29:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1W1LI3-00023q-9a
	for grub-devel@gnu.org; Thu, 09 Jan 2014 14:29:20 -0500
Received: from [50.115.112.57] (port=48526 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1W1LI3-00023H-0w
	for grub-devel@gnu.org; Thu, 09 Jan 2014 14:29:15 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:50672
	helo=[192.168.1.145])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1W1LHw-003vVf-Cl
	for grub-devel@gnu.org; Thu, 09 Jan 2014 12:29:08 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <CAOx4COW75-p-6VSkFjwyywX9vZVnKgbYrqirgFKGWzTVMNbj3g@mail.gmail.com>
Date: Thu, 9 Jan 2014 12:29:10 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <CE9CEF37-37BA-42FB-8454-E96060DA899D@colorremedies.com>
References: <52B3376A.7030301@gmail.com>
	<CAOx4COVPq906xv0WyG1+XFXv+nUP-KnR+TZ2_Eu19O4gV94MMA@mail.gmail.com>
	<52B4364F.9020900@gmail.com>
	<CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
	<946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>
	<CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>
	<2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
	<20131230101816.GA12355@linux-dsax.tai.apac.novell.com>
	<52C158EC.1030508@gmail.com>
	<CAA91j0VfXta+pQGDgOmBEBG=VO0qre--XnfsikY=gBO47eGSXw@mail.gmail.com>
	<20131231075048.GA16706@linux-dsax.tai.apac.novell.com>
	<A9A83CCB-3F53-4C15-90D4-6F7B9AD5435B@colorremedies.com>
	<CAOx4COWjCAWbGyq3=miMArgfq67CF_kAJhbzj_80gB1XWZ1FxA@mail.gmail.com>
	<39363BA7-BC57-4731-AD1D-3BD659109E77@colorremedies.com>
	<BDDEE0D8-FBFD-486F-92CB-3D5CC20A11CF@colorremedies.com>
	<CAOx4COW75-p-6VSkFjwyywX9vZVnKgbYrqirgFKGWzTVMNbj3g@mail.gmail.com>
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
X-List-Received-Date: Thu, 09 Jan 2014 19:29:26 -0000


On Jan 9, 2014, at 3:03 AM, Michael Chang <mchang@suse.com> wrote:

> 2014/1/9 Chris Murphy <lists@colorremedies.com>:
>>=20
>> On Jan 7, 2014, at 10:55 AM, Chris Murphy <lists@colorremedies.com> =
wrote:
>>=20
>>>=20
>>> On Jan 1, 2014, at 10:17 PM, Michael Chang <mchang@suse.com> wrote:
>>>>=20
>>>> We snapshot /boot for kernel and initrd, otherwise the rollback =
would
>>>> encounter problem of incompatible userland and kernel/kernel =
modules.
>>>> And we need the ability to rollback them in terms of usefulness.
>>>=20
>>> Of course, understood.
>>>=20
>>> core.img is only going to point to one /boot, which may not be the =
/boot snapshot needed for the kernel and initrd. This will be really =
confusing for mortal users. They'd be unlikely to figure it out and =
understand it, without documentation.
>>>=20
>>> If core.img points to the "current" /boot, which it should, that =
boot has the accumulated knowledge of all snapshots, and any recently =
updated grub modules. Choosing to boot a snapshot means using a =
different /boot for kernel/initramfs than what grub is using for its =
root. I don't off hand see a problem with this because it's literally =
just two files that grub loads from a different boot subvolume, found =
with an absolute path to that snapshot. And it also uses =
rootflags=3Dsubvol=3D to use the matching root snapshot.
>>>=20
>>> A separate issue that's not grub's problem is how to deal with the =
(now wrong) fstab entries. systemd looks at fstab and generates mount =
jobs from that; if taught to understand it's booting a snapshot it could =
second guess parts of the fstab. Based on the name of the currently =
booting root snapshot, which systemd definitely knows, it could mount =
that subvol=3D instead of what's in fstab. It can use name substitution =
to do the same thing with the other subvolume-snapshots that match the =
root one. Meaning all of the snapshots for a system have the same base =
(re)naming convention.
>>=20
>> Another hiccup. Maybe it's a silly use case. Consider /boot on Btrfs, =
multiple-device, raid1 data/metadata profile, UEFI Secure Boot. A drive =
dies, and the system needs to be rebooted before a rebuild occurs.
>>=20
>> This works today with /boot on raid1/10 Btrfs. Yes, I manually have =
to add a degraded mount option as this isn't automatically done by Btrfs =
yet. But the GRUB boot part works. Even degraded, the path to grub.cfg =
is valid. And the file system itself keeps multiple copies so there's no =
work keeping it current.
>>=20
>> With Secure Boot it's a problem. The signed grubx64.efi has a fixed =
prefix location, valid on any computer, to search for grub.cfg, which is =
on the ESP. So now we need to have multiple copies of grub.cfg, somehow =
synced, on each ESP. Or another solution. If we had a Btrfs =
subvolumetypeGUID, analogous to the GPT partitiontypeGUID, and specify =
that as the baked in partuuid for a signed grubx64.efi to search for =
/boot/grub/grub.cfg.
>=20
> Isn't search --fs-uuid sufficient for this task? Or I'm afraid that I
> didn't understand your problem enough.
>=20
>  cat <<EOF > /boot/efi/EFI/<DISTRIBUTION>/grub.cfg
>  search --fs-uuid --set=3Droot `grub-probe --target=3Dfs_uuid =
/boot/grub`
>  set prefix=3D(\$root)/boot/grub
>  configfile \$prefix/grub.cfg
>  EOF
>=20
>  grub-mkconfig -o /boot/grub/grub.cfg
>=20
> This way we can avoid calling "grub-mkconfig -o
> /boot/efi/EFI/<DISTRIBUTION>/grub.cfg" and hopefully can get rid of
> the problem you have.

Yes I think that will work. Do you agree that a GUI installer =
permitting, e.g. /boot on Btrfs raid1, should implement this? Or should =
it be a future feature of grub-mkconfig to figure out, that two =
grub.cfgs are needed?


Chris Murphy=

