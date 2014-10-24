Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XhkY4-00014b-NL
	for mharc-grub-devel@gnu.org; Fri, 24 Oct 2014 15:29:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46831)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XhkXx-00014D-SM
	for grub-devel@gnu.org; Fri, 24 Oct 2014 15:29:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XhkXp-0007P3-9o
	for grub-devel@gnu.org; Fri, 24 Oct 2014 15:29:13 -0400
Received: from [50.115.112.57] (port=37995 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XhkXo-0007Oo-Up
	for grub-devel@gnu.org; Fri, 24 Oct 2014 15:29:05 -0400
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:53606
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1XhkXn-000Uww-3r
	for grub-devel@gnu.org; Fri, 24 Oct 2014 13:29:03 -0600
From: Chris Murphy <lists@colorremedies.com>
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_2F25D6E0-B562-4036-9DD2-3A0D642B61C5"
Message-Id: <B84E13ED-CAA6-42B3-97D1-E3A68A65CCC9@colorremedies.com>
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: GRUB booting Mac OS X (xnu)
Date: Fri, 24 Oct 2014 13:29:01 -0600
References: <23F75FF8-A1AA-4BE0-9CB6-1AC8C7F78CD3@colorremedies.com>
	<CAKCeAn80Td8z4jCaCYVei9GX0OgChfkKSO3eg6VpRA1-OzCC4w@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <CAKCeAn80Td8z4jCaCYVei9GX0OgChfkKSO3eg6VpRA1-OzCC4w@mail.gmail.com>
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
X-List-Received-Date: Fri, 24 Oct 2014 19:29:19 -0000


--Apple-Mail=_2F25D6E0-B562-4036-9DD2-3A0D642B61C5
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=windows-1252


On Oct 24, 2014, at 12:50 PM, SevenBits <sevenbitstech@gmail.com> wrote:

> On Friday, October 24, 2014, Chris Murphy <lists@colorremedies.com> =
wrote:
> We need to re-evaluate how GRUB will boot OS X for the following =
reasons:
>=20
> 1. Apple OS X 10.10 (just released) now by default converts for =
existing, and new installs, the partition to use their "LVM-like" =
technology, called Core Storage. Neither GRUB nor Linux can read this =
format.
>=20
> I believe there wasn't more published on this. Why would Apple do =
this? It makes resizing disks 10x harder=85

Apple doesn't explain much of anything except in glittering =
generalities. It's possible they have some future plan as yet =
unrealized. But the resizing shouldn't be much different, the disktuil =
command has always done fs resize and partition resize in one step. They =
can do fs resize and LV resize in one step also. But I don't have 10.10 =
installed yet so I don't know if it shrinks the PV as well, and leaves =
some free space or like before if it just adds a FAT32 volume where =
there would have been free space.


> =20
>  So the xnu module can't locate xnu to directly boot it, nor do =
grub-mkconfig+os-prober even find that there's an OS X installation =
available, to know to create boot entries for it. This is probably the =
biggest show stopper problem; as a majority of OS X users are expected =
to be using 10.10 by the end of the year, if historical upgrade behavior =
applies.
>=20
> 2. Increasingly, users are using OS X's full disk encryption =
(FileVault 2), which likewise uses Core Storage. GRUB xnu modules can't =
boot this either, even if the user hasn't upgraded to OS X 10.10 =
(applies to 10.7 released 4 years ago, and newer OS versions).
>=20
> 3. The existing GRUB xnu modules don't support signature verification, =
so it's a problem for distributions that create a prebaked grubx64.efi =
that's signed, because potentially arbitrary code can be executed by =
including the xnu module in the prebaked binary. So distributions aren't =
doing this, meaning it's not available, and thus xnu based boot entries =
for OS X fail (and have been failing for a couple years).
>=20
> 4. Since OS X 10.8 there's no longer a 32-bit kernel, so the 32-bit =
kernel boot option is obsolete.
>=20
> My suggestion is that GRUB chainload the Apple bootloader, which is =
found on an unencrypted HFS+ formatted volume, with a unique partition =
type GUID: 426F6F74-0000-11AA-AA11-00306543ECAC (Apple Boot partition), =
colloquially called "Recovery HD". This used to work with GRUB2 of some =
version (?) but isn't anymore and I'm not sure why.
> https://savannah.gnu.org/bugs/?42954
> https://bugzilla.redhat.com/show_bug.cgi?id=3D1128374
>=20
> Once the Apple bootloader is chainloaded, it can of course read Core =
Storage volumes, encrypted or not, and properly ask for user =
authentication if the volume is encrypted. So it seems like the simplest =
solution.
>=20
> Apologies for my ignorance, but isn't how OS X has traditionally been =
booted with GRUB to begin with?

Maybe I don't understand the question. For years now, GRUB uses two or =
three xnu modules to directly bootload xnu, not chainload the Apple =
bootloader. The grub.cfg also contains a lot of script text doing things =
like checking for a hibernation/sleep image, and maybe some other =
things. It's a lot more complicated than a linux menu entry.

>=20
> I don't see how this will work. My understanding is that the Recovery =
HD contains an install of OS X that is specifically designed to recovery =
the OS X copy on the main user partition. Wouldn't chain loading the =
boot loader in this partition just boot the Recovery software, and not =
the actual OS X system that the user actually intends to use?


Apple's firmware can read HFS+ directly, it cannot read Core Storage =
volumes. So in the case of encrypted installations, the firmware loads =
/System/Library/CoreServices/boot.efi from the Recovery HD partition and =
presumably the unencrypted kernel and kextcache (initramfs). Any =
unencrypted implementation of the main volume as a Core Storage volume =
would still work this way. Once the kernel+kextcache are running, it of =
course understands Core Storage and the rest of boot completes normally.

To boot recovery mode requires an additional flag. Typically this is =
done by the user with command-r or explicitly choosing Recovery HD icon =
from  the firmware boot manager UI.

Like I said, I used to be able to use GRUB to chainload boot.efi on =
Recovery HD, and I'd immediately get a screen to enter the password to =
unlock the encrypted volume. But now I get errors with GRUB 2.02, I =
haven't done much regression testing to see when this broke; it's also =
possible something on Apple's end changed which broke things. Afterall =
they do annual releases these days.


Chris Murphy=

--Apple-Mail=_2F25D6E0-B562-4036-9DD2-3A0D642B61C5
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=windows-1252

<html><head><meta http-equiv=3D"Content-Type" content=3D"text/html =
charset=3Dwindows-1252"></head><body style=3D"word-wrap: break-word; =
-webkit-nbsp-mode: space; -webkit-line-break: after-white-space; =
"><br><div><div>On Oct 24, 2014, at 12:50 PM, SevenBits &lt;<a =
href=3D"mailto:sevenbitstech@gmail.com">sevenbitstech@gmail.com</a>&gt; =
wrote:</div><br class=3D"Apple-interchange-newline"><blockquote =
type=3D"cite">On Friday, October 24, 2014, Chris Murphy &lt;<a =
href=3D"mailto:lists@colorremedies.com">lists@colorremedies.com</a>&gt; =
wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">We need to re-evaluate =
how GRUB will boot OS X for the following reasons:<br>
<br>
1. Apple OS X 10.10 (just released) now by default converts for =
existing, and new installs, the partition to use their "LVM-like" =
technology, called Core Storage. Neither GRUB nor Linux can read this =
format.</blockquote><blockquote class=3D"gmail_quote" style=3D"margin:0 =
0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex"></blockquote><div><br></div><div>I believe there =
wasn't more published on this. Why would Apple do this? It makes =
resizing disks 10x harder=85</div></blockquote><div><br></div><div>Apple =
doesn't explain much of anything except in glittering generalities. It's =
possible they have some future plan as yet unrealized. But the resizing =
shouldn't be much different, the disktuil command has always done fs =
resize and partition resize in one step. They can do fs resize and LV =
resize in one step also. But I don't have 10.10 installed yet so I don't =
know if it shrinks the PV as well, and leaves some free space or like =
before if it just adds a FAT32 volume where there would have been free =
space.</div><div><br></div><br><blockquote =
type=3D"cite"><div>&nbsp;</div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">&nbsp;So the xnu module can't locate xnu to =
directly boot it, nor do grub-mkconfig+os-prober even find that there's =
an OS X installation available, to know to create boot entries for it. =
This is probably the biggest show stopper problem; as a majority of OS X =
users are expected to be using 10.10 by the end of the year, if =
historical upgrade behavior applies.<br>
<br>
2. Increasingly, users are using OS X's full disk encryption (FileVault =
2), which likewise uses Core Storage. GRUB xnu modules can't boot this =
either, even if the user hasn't upgraded to OS X 10.10 (applies to 10.7 =
released 4 years ago, and newer OS versions).<br>
<br>
3. The existing GRUB xnu modules don't support signature verification, =
so it's a problem for distributions that create a prebaked grubx64.efi =
that's signed, because potentially arbitrary code can be executed by =
including the xnu module in the prebaked binary. So distributions aren't =
doing this, meaning it's not available, and thus xnu based boot entries =
for OS X fail (and have been failing for a couple years).<br>
<br>
4. Since OS X 10.8 there's no longer a 32-bit kernel, so the 32-bit =
kernel boot option is obsolete.<br>
<br>
My suggestion is that GRUB chainload the Apple bootloader, which is =
found on an unencrypted HFS+ formatted volume, with a unique partition =
type GUID: 426F6F74-0000-11AA-AA11-00306543ECAC (Apple Boot partition), =
colloquially called "Recovery HD". This used to work with GRUB2 of some =
version (?) but isn't anymore and I'm not sure why.<br>
<a href=3D"https://savannah.gnu.org/bugs/?42954" =
target=3D"_blank">https://savannah.gnu.org/bugs/?42954</a><br>
<a href=3D"https://bugzilla.redhat.com/show_bug.cgi?id=3D1128374" =
target=3D"_blank">https://bugzilla.redhat.com/show_bug.cgi?id=3D1128374</a=
><br>
<br>
Once the Apple bootloader is chainloaded, it can of course read Core =
Storage volumes, encrypted or not, and properly ask for user =
authentication if the volume is encrypted. So it seems like the simplest =
solution.</blockquote><div><br></div><div>Apologies for my ignorance, =
but isn't how OS X has traditionally been booted with GRUB to begin =
with?</div></blockquote><div><br></div><div>Maybe I don't understand the =
question. For years now, GRUB uses two or three xnu modules to directly =
bootload xnu, not chainload the Apple bootloader. The grub.cfg also =
contains a lot of script text doing things like checking for a =
hibernation/sleep image, and maybe some other things. It's a lot more =
complicated than a linux menu entry.</div><br><blockquote =
type=3D"cite"><div><br></div><div>I don't see&nbsp;how this will work. =
My understanding is that the Recovery HD contains an install of OS X =
that is specifically designed to recovery the OS X copy on the main user =
partition. Wouldn't chain loading the boot loader in this partition just =
boot the Recovery software, and not the actual OS X system that the user =
actually intends to =
use?</div></blockquote></div><div><br></div><div>Apple's firmware can =
read HFS+ directly, it cannot read Core Storage volumes. So in the case =
of encrypted installations, the firmware loads =
/System/Library/CoreServices/boot.efi from the Recovery HD partition and =
presumably the unencrypted kernel and kextcache (initramfs). Any =
unencrypted implementation of the main volume as a Core Storage volume =
would still work this way. Once the kernel+kextcache are running, it of =
course understands Core Storage and the rest of boot completes =
normally.</div><div><br></div><div>To boot recovery mode requires an =
additional flag. Typically this is done by the user with command-r or =
explicitly choosing Recovery HD icon from &nbsp;the firmware boot =
manager UI.</div><div><br></div><div>Like I said, I used to be able to =
use GRUB to chainload boot.efi on Recovery HD, and I'd immediately get a =
screen to enter the password to unlock the encrypted volume. But now I =
get errors with GRUB 2.02, I haven't done much regression testing to see =
when this broke; it's also possible something on Apple's end changed =
which broke things. Afterall they do annual releases these =
days.</div><div><br></div><div><br></div><div>Chris =
Murphy</div></body></html>=

--Apple-Mail=_2F25D6E0-B562-4036-9DD2-3A0D642B61C5--

