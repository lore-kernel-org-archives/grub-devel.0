Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZPyS8-0000G1-U0
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2015 15:46:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35749)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dud225@hotmail.com>) id 1ZPxp7-0002Sx-7P
	for grub-devel@gnu.org; Thu, 13 Aug 2015 15:05:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dud225@hotmail.com>) id 1ZPxp6-0004F1-9g
	for grub-devel@gnu.org; Thu, 13 Aug 2015 15:05:57 -0400
Received: from dub004-omc1s15.hotmail.com ([157.55.0.214]:56818)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dud225@hotmail.com>)
	id 1ZPxoy-0004Dm-Pi; Thu, 13 Aug 2015 15:05:48 -0400
Received: from DUB128-W76 ([157.55.0.237]) by DUB004-OMC1S15.hotmail.com over
	TLS secured channel with Microsoft SMTPSVC(7.5.7601.23008); 
	Thu, 13 Aug 2015 12:05:48 -0700
X-TMN: [yFyZJimxo/eBYfkVFbCaiqVOF1xS5XSj]
X-Originating-Email: [dud225@hotmail.com]
Message-ID: <DUB128-W76281B16F97C7016184AD58F7D0@phx.gbl>
Content-Type: multipart/mixed;
	boundary="_1696b87d-83a8-469f-88b8-596cbe0a14c9_"
From: =?iso-8859-1?B?SGVydukgV2VybmVy?= <dud225@hotmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: RE: Changing default keyboard layout
Date: Thu, 13 Aug 2015 21:05:48 +0200
Importance: Normal
In-Reply-To: <55CCD4CE.4030708@gmail.com>
References: <DUB128-W9390937FD593A87315BBB28F720@phx.gbl>,
	<20150809161907.62cbad27@opensuse.site>
	<DUB128-W71F6855D659F76AA094F7E8F7E0@phx.gbl>,
	<55CCD4CE.4030708@gmail.com>
MIME-Version: 1.0
X-OriginalArrivalTime: 13 Aug 2015 19:05:48.0023 (UTC)
	FILETIME=[10455070:01D0D5FB]
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 157.55.0.214
X-Mailman-Approved-At: Thu, 13 Aug 2015 15:46:15 -0400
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
X-List-Received-Date: Thu, 13 Aug 2015 19:05:58 -0000

--_1696b87d-83a8-469f-88b8-596cbe0a14c9_
Content-Type: multipart/alternative;
	boundary="_03b82bfb-bda3-4647-a064-d014e153f86f_"

--_03b82bfb-bda3-4647-a064-d014e153f86f_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable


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

--_03b82bfb-bda3-4647-a064-d014e153f86f_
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
<body class=3D'hmmessage'><div dir=3D'ltr'><br><div>&gt=3B To be sure - doe=
s it hang without at_keyboard as well? <br><br>No it doesn't with only the =
keymap line (but the layout is still us).<br><br><br>&gt=3B First try to re=
produce it without GUI  - it is rather hard to see <br>&gt=3B anything in t=
his case. Just boot grub without any grub.cfg - you will be <br>&gt=3B left=
 in plain CLI. Now try<br>&gt=3B <br>&gt=3B insmod at_keyboard<br>&gt=3B te=
rminal_input at_keyboard<br><br>Hangs right after this last command.<br><br=
>&gt=3B <br>&gt=3B does it still work? If yes=2C try keymap /grub/layout.gk=
b=3B does it still work?<br>&gt=3B <br>&gt=3B and to be sure - could you se=
nd me your gkb file for test?<br><br>Sure you'll find it enclosed. Please a=
lso note that grub-kbdcomp is displaying the following warnings when creati=
ng the file :<br><blockquote>Unknown keyboard scan code 0x54<br>Unknown key=
board scan code 0x65<br>Unknown keyboard scan code 0x7f<br></blockquote><br=
><br>Thanks for your help.<br><br>dud<br></div> 		 	   		  </div></body>
</html>=

--_03b82bfb-bda3-4647-a064-d014e153f86f_--

--_1696b87d-83a8-469f-88b8-596cbe0a14c9_
Content-Type: application/octet-stream
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="layout.gkb.xz"

/Td6WFoAAATm1rRGAgAhARYAAAB0L+Wj4AoLAa5dACOUhuC/Gu/BMI0cHULGBL+YXW1mSqGjapmc
BTKwxG/c+NdQU1H4RlM8AKzWA3aDos8xzrl5VQiYJOoWfzE41dXYFsmCn/RXQ8lSMizdMPHfsREy
7aU8TNPrJ0/tg4xzgAI4X5CrHhXerUQ0uK4D2ltyTKPASoaWxAjUp4IUNEVOon9l7KcWqTc+tL8x
3UHVUgszQ3YaYigfAouFRnVTq8MbLdmX1tJTIgOp/+73GRX9jBpexz8EEvZcwu0Ht9UDR0EF0R0v
9nlLtI6hJxDnp0XLkFXpCE3naW5ZJFG+n1E5UKdhR0La/gqbbEHhYde7qoBMMoOvHPKNMrZ89J8a
fo+zPv7nTl90M6scJQODYWNkZ9uBM7hxoa32k5BG8UgshxchMzEiV9CaT8RM3ZBvlkm4OIKxM/rl
dPg52h+xx8b5Qhy4xuBo9Ppahh9tpi+Q8Mhva8DH+GNOzHc3ivePiLbbk+FhsEWvLGiCQc5m6XVW
V5sQqetuLm2+j8O9WosYF8V6O8wYWTbUsc9Prs5sJgWIcwNm8fBhgKnlgoBfssHnS6IgBGC21o2/
EtnNggAAAACYG/JOFKF8nwABygOMFAAA8JEmiLHEZ/sCAAAAAARZWg==

--_1696b87d-83a8-469f-88b8-596cbe0a14c9_--

