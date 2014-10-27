Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XinBx-0004oY-9J
	for mharc-grub-devel@gnu.org; Mon, 27 Oct 2014 12:30:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43697)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XinBo-0004fX-Od
	for grub-devel@gnu.org; Mon, 27 Oct 2014 12:30:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XinBg-00052N-NF
	for grub-devel@gnu.org; Mon, 27 Oct 2014 12:30:40 -0400
Received: from [50.115.112.57] (port=51746 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XinBg-00051t-Dg
	for grub-devel@gnu.org; Mon, 27 Oct 2014 12:30:32 -0400
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:49751
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1XinBe-000FWq-O2
	for grub-devel@gnu.org; Mon, 27 Oct 2014 10:30:30 -0600
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: GRUB booting Mac OS X (xnu)
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <CAA91j0XWDG2c8_fCTe6Y-91fz1SwVfsiighNqapcCNmryr1K=Q@mail.gmail.com>
Date: Mon, 27 Oct 2014 10:30:31 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <E0B6F436-7DFE-4659-9E8D-345D8D65386C@colorremedies.com>
References: <23F75FF8-A1AA-4BE0-9CB6-1AC8C7F78CD3@colorremedies.com>
	<CAKCeAn80Td8z4jCaCYVei9GX0OgChfkKSO3eg6VpRA1-OzCC4w@mail.gmail.com>
	<B84E13ED-CAA6-42B3-97D1-E3A68A65CCC9@colorremedies.com>
	<20141026095305.6a6adea9@opensuse.site>
	<A86CFE4B-B909-4C7F-A85B-A844C5844BC8@colorremedies.com>
	<316FFE5F-DCA3-49F3-BE9F-82E57514DA55@colorremedies.com>
	<CAA91j0XWDG2c8_fCTe6Y-91fz1SwVfsiighNqapcCNmryr1K=Q@mail.gmail.com>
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
X-List-Received-Date: Mon, 27 Oct 2014 16:30:48 -0000


On Oct 27, 2014, at 1:39 AM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:



> It does not look like anything needs to
> be changed in grub2 though. You will need to modify os-prober to
> return efi loader type in this case; grub2 already supports
> chainloading EFI binary in 30_os-prober.

30_os-prober creates this entry for EFI systems:
 284		  chainloader /EFI/${DEVICE}

This won't work on Macs, because the OS X bootloader isn't a.) on the =
ESP and b.) isn't in an \EFI directory.

So it looks like os-prober needs to look for the Apple Boot =
partitiontypeGUID, pass that device to 30_os-prober which can then do:
		chainloader /System/Library/CoreServices/boot.efi

Currently 30_os-prober lines 44 to 103 appear obsolete and should be =
removed. That's what creates the OS X entries right now using the =
various xnu modules.


>=20
> You still need to keep current xnu loader (and macosx os-prober type)
> for the case of CSM boot though.

What's the use case for this? Something like linux BIOS installation =
with i386 version of GRUB, and it uses the xnu modules to EFI boot OS X? =
OK, but that's still broken today and going forward because neither GRUB =
nor linux can read Core Storage, which is where the xnu kernel and its =
initramfs are found. And anyone using any version of OS X for the past =
three years with full disk encryption likewise can't use GRUB xnu =
modules to EFI boot OS X from CSM mode either. This seems like a very =
legacy use case.

If it's possible to have an i386 30_os-prober that keeps the current osx =
xnu module boot entries intact; but on x86_64 the 30_os-prober makes the =
grub.cfg with chainloader, then I'm fine with that.

>=20
>> The Apple Boot [1] is used by OS X 10.7 through 10.10, so it's a good =
start point to search for OS X since it won't be anywhere else.
>>=20
>=20
> give grub device name; it is file system and has UUID right? So it is
> going to find it during boot just fine.

Yes, I mean for grub-mkconfig to create the entry via os-prober it's =
going to need to know to only look for OS X's bootloader that has the =
Apple Boot partitiontype GUID because it's not going to find it anywhere =
else. And if it does, it's not really an OS X bootloader, it's likely a =
renamed grubx64.efi masquerading as an OS X bootloader, so that the =
built-in firmware boot manager displays it as a boot option at start up =
time (which it doesn't do if the EFI binary is on the EFI System =
partition).


Chris Murphy


