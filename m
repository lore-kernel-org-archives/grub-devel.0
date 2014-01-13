Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W2aT2-0007aj-SY
	for mharc-grub-devel@gnu.org; Mon, 13 Jan 2014 00:53:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35497)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1W2aSw-0007aa-3y
	for grub-devel@gnu.org; Mon, 13 Jan 2014 00:53:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1W2aSq-0000WL-MI
	for grub-devel@gnu.org; Mon, 13 Jan 2014 00:53:38 -0500
Received: from [50.115.112.57] (port=40145 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1W2aSq-0000V9-Dv
	for grub-devel@gnu.org; Mon, 13 Jan 2014 00:53:32 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:57729
	helo=[192.168.1.145])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1W2aSl-002RY5-FE
	for grub-devel@gnu.org; Sun, 12 Jan 2014 22:53:27 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <CAOx4COUOxD2cFiZDBpz0jhgvq-8UOGG770z-mRdHgzENwtVa3Q@mail.gmail.com>
Date: Sun, 12 Jan 2014 22:53:26 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <353AA2B0-395A-4B74-A716-3BB039B31F19@colorremedies.com>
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
	<CE9CEF37-37BA-42FB-8454-E96060DA899D@colorremedies.com>
	<CAOx4COUOxD2cFiZDBpz0jhgvq-8UOGG770z-mRdHgzENwtVa3Q@mail.gmail.com>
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
X-List-Received-Date: Mon, 13 Jan 2014 05:53:43 -0000


On Jan 12, 2014, at 10:13 PM, Michael Chang <mchang@suse.com> wrote:

> 2014/1/10 Chris Murphy <lists@colorremedies.com>:
>>=20
>> On Jan 9, 2014, at 3:03 AM, Michael Chang <mchang@suse.com> wrote:
>>>=20
>>> cat <<EOF > /boot/efi/EFI/<DISTRIBUTION>/grub.cfg
>>> search --fs-uuid --set=3Droot `grub-probe --target=3Dfs_uuid =
/boot/grub`
>>> set prefix=3D(\$root)/boot/grub
>>> configfile \$prefix/grub.cfg
>>> EOF
>>>=20
>>> grub-mkconfig -o /boot/grub/grub.cfg
>>>=20
>>> This way we can avoid calling "grub-mkconfig -o
>>> /boot/efi/EFI/<DISTRIBUTION>/grub.cfg" and hopefully can get rid of
>>> the problem you have.
>>=20
>> Yes I think that will work. Do you agree that a GUI installer =
permitting, e.g. /boot on Btrfs raid1, should implement this?
>=20
> Honestly I'm not clear about the benefit of it on your case (/boot on
> Btrfs) but it would be helpful if you want managing your config path
> more in common and general, so use it if you find it useful. :)

There are other problems with Fedora that prevent this from being usable =
now, including grubby which can't update grub.cfg during kernel updates, =
when /boot is on a Btrfs subvolume. So I have no present implementation, =
it's a question how to boot from Btrfs raid1 in the future, and have as =
little duplicative efforts as possible. Also, my argument is that if a =
GUI installer permits the user to create bootable raid1, that it should =
also properly configure all drives, and the static ESP grub.cfg, to make =
the system bootable. Otherwise the user has to do this manually which =
requires esoteric knowledge beyond most users. If the system really =
isn't bootable in the face of a disk failure, then I think a GUI =
installer shouldn't even offer bootable raid1 (Btrfs or otherwise) as an =
option.


Chris Murphy=

