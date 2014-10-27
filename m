Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xipbl-0006Uo-EL
	for mharc-grub-devel@gnu.org; Mon, 27 Oct 2014 15:05:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49735)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Xipbc-0006Sz-Ti
	for grub-devel@gnu.org; Mon, 27 Oct 2014 15:05:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XipbW-0001k7-Qi
	for grub-devel@gnu.org; Mon, 27 Oct 2014 15:05:28 -0400
Received: from [50.115.112.57] (port=36538 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XipbW-0001k2-I5
	for grub-devel@gnu.org; Mon, 27 Oct 2014 15:05:22 -0400
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:51466
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1XipbV-001iin-1H; Mon, 27 Oct 2014 13:05:21 -0600
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: GRUB booting Mac OS X (xnu)
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20141027210146.04df5e4d@opensuse.site>
Date: Mon, 27 Oct 2014 13:05:19 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <494EA8A6-476A-4429-B724-33AF0311E1D4@colorremedies.com>
References: <23F75FF8-A1AA-4BE0-9CB6-1AC8C7F78CD3@colorremedies.com>
	<CAKCeAn80Td8z4jCaCYVei9GX0OgChfkKSO3eg6VpRA1-OzCC4w@mail.gmail.com>
	<B84E13ED-CAA6-42B3-97D1-E3A68A65CCC9@colorremedies.com>
	<20141026095305.6a6adea9@opensuse.site>
	<A86CFE4B-B909-4C7F-A85B-A844C5844BC8@colorremedies.com>
	<316FFE5F-DCA3-49F3-BE9F-82E57514DA55@colorremedies.com>
	<CAA91j0XWDG2c8_fCTe6Y-91fz1SwVfsiighNqapcCNmryr1K=Q@mail.gmail.com>
	<E0B6F436-7DFE-4659-9E8D-345D8D65386C@colorremedies.com>
	<20141027210146.04df5e4d@opensuse.site>
To: Andrei Borzenkov <arvidjaar@gmail.com>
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
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 27 Oct 2014 19:05:35 -0000


On Oct 27, 2014, at 12:01 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:

> =D0=92 Mon, 27 Oct 2014 10:30:31 -0600
> Chris Murphy <lists@colorremedies.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>>=20
>> On Oct 27, 2014, at 1:39 AM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>>=20
>>=20
>>=20
>>> It does not look like anything needs to
>>> be changed in grub2 though. You will need to modify os-prober to
>>> return efi loader type in this case; grub2 already supports
>>> chainloading EFI binary in 30_os-prober.
>>=20
>> 30_os-prober creates this entry for EFI systems:
>> 284		  chainloader /EFI/${DEVICE}
>>=20
>=20
> No, it does not. It creates
>=20
>      prepare_grub_to_access_device ${DEVICE} | sed -e "s/^/\t/"
>=20
>      cat <<EOF
>        chainloader ${EFIPATH}
>=20
>=20
> where DEVICE and EFIPATH are whatever is returned by os-prober.

"EFIPATH" doesn't appear in the copy of 30_os-prober I have, from git. =
There's only

   148		chainloader +1

and

   284		  chainloader /EFI/${DEVICE}





>=20
>> This won't work on Macs, because the OS X bootloader isn't a.) on the =
ESP and b.) isn't in an \EFI directory.
>>=20
>=20
> Fine. So write or extend os-prober script that returns correct path.

That's out of scope for my expertise. I'm reporting the present =
grub-mkconfig method of creating OS X entries isn't working, describing =
why, and a possible work around to make it work in the future. I can =
test a modification of the script, should it appear.


>=20
>> So it looks like os-prober needs to look for the Apple Boot =
partitiontypeGUID, pass that device to 30_os-prober which can then do:
>> 		chainloader /System/Library/CoreServices/boot.efi
>>=20
>> Currently 30_os-prober lines 44 to 103 appear obsolete and should be =
removed. That's what creates the OS X entries right now using the =
various xnu modules.
>>=20
>>=20
>>>=20
>>> You still need to keep current xnu loader (and macosx os-prober =
type)
>>> for the case of CSM boot though.
>>=20
>> What's the use case for this?
>=20
> If you do not use it does not mean nobody is using it. It still works
> just fine if you want it.

I'll only work on unencrypted OS X volumes with OS X versions 10.9 and =
older.=20


>=20
>> Something like linux BIOS installation with i386 version of GRUB, and
> it uses the xnu modules to EFI boot OS X? OK, but that's still broken
> today=20
>=20
> No, it is not. Please test it.

Either with encryption (available for 3+ years) or OS X 10.10 it doesn't =
work, because in both cases Core Storage support is mandatory. The user =
isn't given a choice.

Does it even make sense for GRUB to have OS X menu entries? For over a =
decade Apple's firmware contains a graphical boot manager that =
dynamically locates and displays any available OS X installation - =
activated at the boot chime with option key. I'm not sure it's even =
necessary to go to the effort to change anything in GRUB EFI except to =
inhibit the creation of (non-working) OS X entries.


Chris Murphy


