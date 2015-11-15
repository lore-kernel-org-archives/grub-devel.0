Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZyQUh-0001Dv-Ui
	for mharc-grub-devel@gnu.org; Mon, 16 Nov 2015 15:35:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48723)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mcheung63@hotmail.com>) id 1ZxsEc-0008Jb-3G
	for grub-devel@gnu.org; Sun, 15 Nov 2015 03:00:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mcheung63@hotmail.com>) id 1ZxsEY-0006D0-SM
	for grub-devel@gnu.org; Sun, 15 Nov 2015 03:00:26 -0500
Received: from bay004-omc1s13.hotmail.com ([65.54.190.24]:55040)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mcheung63@hotmail.com>)
	id 1ZxsEY-0006Cv-J9; Sun, 15 Nov 2015 03:00:22 -0500
Received: from BAY178-W40 ([65.54.190.60]) by BAY004-OMC1S13.hotmail.com over
	TLS secured channel with Microsoft SMTPSVC(7.5.7601.23008); 
	Sun, 15 Nov 2015 00:00:22 -0800
X-TMN: [HJBwRwvXiOh18CiSinPSRZ63KPEne11BSZR/09Wv6bU=]
X-Originating-Email: [mcheung63@hotmail.com]
Message-ID: <BAY178-W407B73D03DAC88431BD185B51F0@phx.gbl>
Content-Type: multipart/alternative;
	boundary="_a96fc1f4-c457-4dfa-8a3b-89d3ef251860_"
From: Peter Cheung <mcheung63@hotmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>, "grub-devel@gnu.org"
	<grub-devel@gnu.org>, "help-grub@gnu.org" <help-grub@gnu.org>
Subject: RE: flex version
Date: Sun, 15 Nov 2015 16:00:21 +0800
Importance: Normal
In-Reply-To: <56482583.9050908@gmail.com>
References: <BLU436-SMTP79119ED68DBE5E0870412DB5100@phx.gbl>,
	<56482583.9050908@gmail.com>
MIME-Version: 1.0
X-OriginalArrivalTime: 15 Nov 2015 08:00:22.0127 (UTC)
	FILETIME=[AD698FF0:01D11F7B]
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 65.54.190.24
X-Mailman-Approved-At: Mon, 16 Nov 2015 09:05:52 -0500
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
X-List-Received-Date: Sun, 15 Nov 2015 08:00:27 -0000

--_a96fc1f4-c457-4dfa-8a3b-89d3ef251860_
Content-Type: text/plain; charset="windows-1251"
Content-Transfer-Encoding: quoted-printable

One side question=2C only mac need this patch. If we do it this way:
flex --version | egrep -o '[0-9]+\.[0-9]+\.[0-9]+'
Then linux flex also works fine.
thanksfrom Peter
> Subject: Re: flex version
> To: mcheung63@hotmail.com=3B grub-devel@gnu.org=3B help-grub@gnu.org
> From: arvidjaar@gmail.com
> Date: Sun=2C 15 Nov 2015 09:26:11 +0300
>=20
> 14.11.2015 19:22=2C Peter Cheung =EF=E8=F8=E5=F2:
> > hi
> >     my flex in mac is installed using macports.
> >
> > $flex --version
> > flex 2.5.35 Apple(flex-31)
> >
> > And the line in configure fail
> >
> > version=3D`$LEX --version | $AWK '{ split($NF=2Cx=2C".")=3B print x[1]*=
10000+x[2]*100+x[3]=3B }=92`
> >
> > Better to change it to:
> >
> > version=3D`$LEX --version | sed 's/flex //'|sed 's/ .*//'| $AWK '{ spli=
t($NF=2Cx=2C".")=3B print x[1]*10000+x[2]*100+x[3]=3B }=92`
> >
>=20
> Does attached patch help?
 		 	   		  =

--_a96fc1f4-c457-4dfa-8a3b-89d3ef251860_
Content-Type: text/html; charset="windows-1251"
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
<body class=3D'hmmessage'><div dir=3D'ltr'>One side question=2C only mac ne=
ed this patch. If we do it this way:<div><br></div><div><p style=3D"font-si=
ze: 14px=3B line-height: normal=3B font-family: Menlo=3B">flex --version | =
egrep -o '[0-9]+\.[0-9]+\.[0-9]+'</p><p style=3D"font-size: 14px=3B line-he=
ight: normal=3B font-family: Menlo=3B"><br></p><p style=3D"line-height: nor=
mal=3B"><font face=3D"Arial=2C sans-serif" size=3D"2">Then linux flex also =
works fine.</font></p><p style=3D"line-height: normal=3B"><font size=3D"2" =
face=3D"Arial=2C sans-serif"><br></font></p><p style=3D"line-height: normal=
=3B"><font size=3D"2" face=3D"Arial=2C sans-serif">thanks</font></p><p styl=
e=3D"line-height: normal=3B"><font size=3D"2" face=3D"Arial=2C sans-serif">=
from Peter</font></p><br><div>&gt=3B Subject: Re: flex version<br>&gt=3B To=
: mcheung63@hotmail.com=3B grub-devel@gnu.org=3B help-grub@gnu.org<br>&gt=
=3B From: arvidjaar@gmail.com<br>&gt=3B Date: Sun=2C 15 Nov 2015 09:26:11 +=
0300<br>&gt=3B <br>&gt=3B 14.11.2015 19:22=2C Peter Cheung =EF=E8=F8=E5=F2:=
<br>&gt=3B &gt=3B hi<br>&gt=3B &gt=3B     my flex in mac is installed using=
 macports.<br>&gt=3B &gt=3B<br>&gt=3B &gt=3B $flex --version<br>&gt=3B &gt=
=3B flex 2.5.35 Apple(flex-31)<br>&gt=3B &gt=3B<br>&gt=3B &gt=3B And the li=
ne in configure fail<br>&gt=3B &gt=3B<br>&gt=3B &gt=3B version=3D`$LEX --ve=
rsion | $AWK '{ split($NF=2Cx=2C".")=3B print x[1]*10000+x[2]*100+x[3]=3B }=
=92`<br>&gt=3B &gt=3B<br>&gt=3B &gt=3B Better to change it to:<br>&gt=3B &g=
t=3B<br>&gt=3B &gt=3B version=3D`$LEX --version | sed 's/flex //'|sed 's/ .=
*//'| $AWK '{ split($NF=2Cx=2C".")=3B print x[1]*10000+x[2]*100+x[3]=3B }=
=92`<br>&gt=3B &gt=3B<br>&gt=3B <br>&gt=3B Does attached patch help?<br></d=
iv></div> 		 	   		  </div></body>
</html>=

--_a96fc1f4-c457-4dfa-8a3b-89d3ef251860_--

