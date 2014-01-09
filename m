Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W1CSt-0004Av-Sp
	for mharc-grub-devel@gnu.org; Thu, 09 Jan 2014 05:03:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58621)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1W1CSq-0004Ai-J5
	for grub-devel@gnu.org; Thu, 09 Jan 2014 05:03:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1W1CSp-0005sR-2J
	for grub-devel@gnu.org; Thu, 09 Jan 2014 05:03:48 -0500
Received: from mail-ie0-x236.google.com ([2607:f8b0:4001:c03::236]:52844)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1W1CSo-0005sI-SI
	for grub-devel@gnu.org; Thu, 09 Jan 2014 05:03:46 -0500
Received: by mail-ie0-f182.google.com with SMTP id as1so3354399iec.13
	for <grub-devel@gnu.org>; Thu, 09 Jan 2014 02:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=fHj6jgcNih5cOxJDGHVft/7tdWkulMIgOaJaDEZAwRs=;
	b=CDHWeJJW887pDiBvxlL9xi21wpLExxdlRKKW73oUCOjZzJ/Vlntxnel6olwiuMVY9Z
	F75gOmsPxTJyHtaiReb0vMDJ0eSu0fouJf1+Ohpr1x7jjBcVRmRM1mNfZpolf9qmPlE7
	M3iDgzYjCYaNaJOENww8pW1RxzFnbTlpwoiSF+5kFeviCKOQx2s1+TBfygoeLd/qSvNl
	hjUTfxJS1rhea/fClgmzFeBI3OtTyjV7LtuZi7Y9kUMPDzGCC9IW5/obPwcQyp9vri7K
	GpcQPFoZSUR7qKb4XMWzV8soKD7mDrEZtfYKynTS1u9wsB0mCw5nZCO7eT9dYNDVbKbD
	E7mQ==
MIME-Version: 1.0
X-Received: by 10.50.136.165 with SMTP id qb5mr37450613igb.2.1389261825644;
	Thu, 09 Jan 2014 02:03:45 -0800 (PST)
Sender: mchang.novell@gmail.com
Received: by 10.64.57.199 with HTTP; Thu, 9 Jan 2014 02:03:45 -0800 (PST)
In-Reply-To: <BDDEE0D8-FBFD-486F-92CB-3D5CC20A11CF@colorremedies.com>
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
Date: Thu, 9 Jan 2014 18:03:45 +0800
X-Google-Sender-Auth: 2yhpro1mxoyd863Nbw3mqv3ryY0
Message-ID: <CAOx4COW75-p-6VSkFjwyywX9vZVnKgbYrqirgFKGWzTVMNbj3g@mail.gmail.com>
Subject: Re: booting btrfs
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::236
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
X-List-Received-Date: Thu, 09 Jan 2014 10:03:50 -0000

2014/1/9 Chris Murphy <lists@colorremedies.com>:
>
> On Jan 7, 2014, at 10:55 AM, Chris Murphy <lists@colorremedies.com> wrote=
:
>
>>
>> On Jan 1, 2014, at 10:17 PM, Michael Chang <mchang@suse.com> wrote:
>>>
>>> We snapshot /boot for kernel and initrd, otherwise the rollback would
>>> encounter problem of incompatible userland and kernel/kernel modules.
>>> And we need the ability to rollback them in terms of usefulness.
>>
>> Of course, understood.
>>
>> core.img is only going to point to one /boot, which may not be the /boot=
 snapshot needed for the kernel and initrd. This will be really confusing f=
or mortal users. They'd be unlikely to figure it out and understand it, wit=
hout documentation.
>>
>> If core.img points to the "current" /boot, which it should, that boot ha=
s the accumulated knowledge of all snapshots, and any recently updated grub=
 modules. Choosing to boot a snapshot means using a different /boot for ker=
nel/initramfs than what grub is using for its root. I don't off hand see a =
problem with this because it's literally just two files that grub loads fro=
m a different boot subvolume, found with an absolute path to that snapshot.=
 And it also uses rootflags=3Dsubvol=3D to use the matching root snapshot.
>>
>> A separate issue that's not grub's problem is how to deal with the (now =
wrong) fstab entries. systemd looks at fstab and generates mount jobs from =
that; if taught to understand it's booting a snapshot it could second guess=
 parts of the fstab. Based on the name of the currently booting root snapsh=
ot, which systemd definitely knows, it could mount that subvol=3D instead o=
f what's in fstab. It can use name substitution to do the same thing with t=
he other subvolume-snapshots that match the root one. Meaning all of the sn=
apshots for a system have the same base (re)naming convention.
>
> Another hiccup. Maybe it's a silly use case. Consider /boot on Btrfs, mul=
tiple-device, raid1 data/metadata profile, UEFI Secure Boot. A drive dies, =
and the system needs to be rebooted before a rebuild occurs.
>
> This works today with /boot on raid1/10 Btrfs. Yes, I manually have to ad=
d a degraded mount option as this isn't automatically done by Btrfs yet. Bu=
t the GRUB boot part works. Even degraded, the path to grub.cfg is valid. A=
nd the file system itself keeps multiple copies so there's no work keeping =
it current.
>
> With Secure Boot it's a problem. The signed grubx64.efi has a fixed prefi=
x location, valid on any computer, to search for grub.cfg, which is on the =
ESP. So now we need to have multiple copies of grub.cfg, somehow synced, on=
 each ESP. Or another solution. If we had a Btrfs subvolumetypeGUID, analog=
ous to the GPT partitiontypeGUID, and specify that as the baked in partuuid=
 for a signed grubx64.efi to search for /boot/grub/grub.cfg.

Isn't search --fs-uuid sufficient for this task? Or I'm afraid that I
didn't understand your problem enough.

  cat <<EOF > /boot/efi/EFI/<DISTRIBUTION>/grub.cfg
  search --fs-uuid --set=3Droot `grub-probe --target=3Dfs_uuid /boot/grub`
  set prefix=3D(\$root)/boot/grub
  configfile \$prefix/grub.cfg
  EOF

  grub-mkconfig -o /boot/grub/grub.cfg

This way we can avoid calling "grub-mkconfig -o
/boot/efi/EFI/<DISTRIBUTION>/grub.cfg" and hopefully can get rid of
the problem you have.

Regards,
Michael

>
> What do you think? Total edge case?
>
>
> Chris Murphy
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

