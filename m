Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZWvxN-0005zz-Fi
	for mharc-grub-devel@gnu.org; Tue, 01 Sep 2015 20:31:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51447)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dud225@hotmail.com>) id 1ZWvxL-0005ya-LU
	for grub-devel@gnu.org; Tue, 01 Sep 2015 20:31:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dud225@hotmail.com>) id 1ZWvxK-00024W-GN
	for grub-devel@gnu.org; Tue, 01 Sep 2015 20:31:15 -0400
Received: from dub004-omc1s35.hotmail.com ([157.55.0.234]:52013)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dud225@hotmail.com>)
	id 1ZWvxE-000217-7Q; Tue, 01 Sep 2015 20:31:08 -0400
Received: from DUB128-W42 ([157.55.0.239]) by DUB004-OMC1S35.hotmail.com over
	TLS secured channel with Microsoft SMTPSVC(7.5.7601.23008); 
	Tue, 1 Sep 2015 17:31:07 -0700
X-TMN: [kch+PLjBWH7OeoIq/888uNlIf3ajLVnd]
X-Originating-Email: [dud225@hotmail.com]
Message-ID: <DUB128-W42BB7728AB9EEA70EF3EF08F690@phx.gbl>
Content-Type: multipart/alternative;
	boundary="_cf195a12-92e9-44ef-92e6-83af10052991_"
From: =?iso-8859-1?B?SGVydukgV2VybmVy?= <dud225@hotmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: RE: Changing default keyboard layout
Date: Wed, 2 Sep 2015 02:31:06 +0200
Importance: Normal
In-Reply-To: <DUB128-W76281B16F97C7016184AD58F7D0@phx.gbl>
References: <DUB128-W9390937FD593A87315BBB28F720@phx.gbl>,
	<20150809161907.62cbad27@opensuse.site>,
	<DUB128-W71F6855D659F76AA094F7E8F7E0@phx.gbl>,
	<55CCD4CE.4030708@gmail.com>,
	<DUB128-W76281B16F97C7016184AD58F7D0@phx.gbl>
MIME-Version: 1.0
X-OriginalArrivalTime: 02 Sep 2015 00:31:07.0182 (UTC)
	FILETIME=[A871DCE0:01D0E516]
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 157.55.0.234
Cc: "bug-grub@gnu.org" <bug-grub@gnu.org>,
	Marco Gamberoni <gamberoni@libero.it>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 02 Sep 2015 00:31:16 -0000

--_cf195a12-92e9-44ef-92e6-83af10052991_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hello

After some tests on different boxes I found out that terminal_input at_keyb=
oard does work well on some hardware :
- Dell laptop & tower : OK. Some keys doesn't respond (such as escape)=2C b=
ut this may correspond to the "Unknown keyboard scan code" message
- Acer laptop : fails
- HP laptop : fails

So it may confirm a bios issue (please note that firmware is up-to-date on =
every box).

However I've also lost interest in this feature as my main usage was to be =
able to enter a LUKS password in my native language and unfortunately I fou=
nd out despites that keymap works as intended on Dell computers=2C Grub2 st=
ill asks for password in us layout. AFAIU disk decryption is executed even =
before grub.cfg is read=2C so this might mean that the layout stuff has to =
be installed at early disk place.

dud

From: dud225@hotmail.com
To: arvidjaar@gmail.com
CC: bug-grub@gnu.org=3B grub-devel@gnu.org=3B gamberoni@libero.it
Subject: RE: Changing default keyboard layout
Date: Thu=2C 13 Aug 2015 21:05:48 +0200

=0A=
=0A=
=0A=

> To be sure - does it hang without at_keyboard as well?=20

No it doesn't with only the keymap line (but the layout is still us).


> First try to reproduce it without GUI  - it is rather hard to see=20
> anything in this case. Just boot grub without any grub.cfg - you will be=
=20
> left in plain CLI. Now try
>=20
> insmod at_keyboard
> terminal_input at_keyboard

Hangs right after this last command.

>=20
> does it still work? If yes=2C try keymap /grub/layout.gkb=3B does it stil=
l work?
>=20
> and to be sure - could you send me your gkb file for test?

Sure you'll find it enclosed. Please also note that grub-kbdcomp is display=
ing the following warnings when creating the file :
Unknown keyboard scan code 0x54
Unknown keyboard scan code 0x65
Unknown keyboard scan code 0x7f


Thanks for your help.

dud
 		 	   		   		 	   		  =

--_cf195a12-92e9-44ef-92e6-83af10052991_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<style><!--
.hmmessage P
{
margin:0px=3B
padding:0px
}
body.hmmessage
{
font-size: 12pt=3B
font-family:Calibri
}
--></style></head>
<body class=3D'hmmessage'><div dir=3D'ltr'>Hello<br><br>After some tests on=
 different boxes I found out that terminal_input at_keyboard does work well=
 on some hardware :<br>- Dell laptop &amp=3B tower : OK. Some keys doesn't =
respond (such as escape)=2C but this may correspond to the "Unknown keyboar=
d scan code" message<br>- Acer laptop : fails<br>- HP laptop : fails<br><br=
>So it may confirm a bios issue (please note that firmware is up-to-date on=
 every box).<br><br>However I've also lost interest in this feature as my m=
ain usage was to be able to enter a LUKS password in my native language and=
 unfortunately I found out despites that keymap works as intended on Dell c=
omputers=2C Grub2 still asks for password in us layout. AFAIU disk decrypti=
on is executed even before grub.cfg is read=2C so this might mean that the =
layout stuff has to be installed at early disk place.<br><br>dud<br><br><di=
v><hr id=3D"stopSpelling">From: dud225@hotmail.com<br>To: arvidjaar@gmail.c=
om<br>CC: bug-grub@gnu.org=3B grub-devel@gnu.org=3B gamberoni@libero.it<br>=
Subject: RE: Changing default keyboard layout<br>Date: Thu=2C 13 Aug 2015 2=
1:05:48 +0200<br><br>=0A=
=0A=
<style><!--=0A=
.ExternalClass .ecxhmmessage P {=0A=
padding:0px=3B=0A=
}=0A=
=0A=
.ExternalClass body.ecxhmmessage {=0A=
font-size:12pt=3B=0A=
font-family:Calibri=3B=0A=
}=0A=
=0A=
--></style>=0A=
<div dir=3D"ltr"><br><div>&gt=3B To be sure - does it hang without at_keybo=
ard as well? <br><br>No it doesn't with only the keymap line (but the layou=
t is still us).<br><br><br>&gt=3B First try to reproduce it without GUI  - =
it is rather hard to see <br>&gt=3B anything in this case. Just boot grub w=
ithout any grub.cfg - you will be <br>&gt=3B left in plain CLI. Now try<br>=
&gt=3B <br>&gt=3B insmod at_keyboard<br>&gt=3B terminal_input at_keyboard<b=
r><br>Hangs right after this last command.<br><br>&gt=3B <br>&gt=3B does it=
 still work? If yes=2C try keymap /grub/layout.gkb=3B does it still work?<b=
r>&gt=3B <br>&gt=3B and to be sure - could you send me your gkb file for te=
st?<br><br>Sure you'll find it enclosed. Please also note that grub-kbdcomp=
 is displaying the following warnings when creating the file :<br><blockquo=
te>Unknown keyboard scan code 0x54<br>Unknown keyboard scan code 0x65<br>Un=
known keyboard scan code 0x7f<br></blockquote><br><br>Thanks for your help.=
<br><br>dud<br></div> 		 	   		  </div></div> 		 	   		  </div></body>
</html>=

--_cf195a12-92e9-44ef-92e6-83af10052991_--

