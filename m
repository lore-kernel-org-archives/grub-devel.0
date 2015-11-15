Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZyQBK-0004OD-Tu
	for mharc-grub-devel@gnu.org; Mon, 16 Nov 2015 15:15:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50099)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mcheung63@hotmail.com>) id 1ZxsVV-0007MO-Jc
	for grub-devel@gnu.org; Sun, 15 Nov 2015 03:17:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mcheung63@hotmail.com>) id 1ZxsVS-00016r-Db
	for grub-devel@gnu.org; Sun, 15 Nov 2015 03:17:53 -0500
Received: from bay004-omc1s5.hotmail.com ([65.54.190.16]:61158)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mcheung63@hotmail.com>) id 1ZxsVS-00016n-5W
	for grub-devel@gnu.org; Sun, 15 Nov 2015 03:17:50 -0500
Received: from BAY178-W10 ([65.54.190.59]) by BAY004-OMC1S5.hotmail.com over
	TLS secured channel with Microsoft SMTPSVC(7.5.7601.23008); 
	Sat, 14 Nov 2015 23:57:47 -0800
X-TMN: [h2dbUSJccB65faiUjXB6lN84HZUFNMedUjYWe4xZnOA=]
X-Originating-Email: [mcheung63@hotmail.com]
Message-ID: <BAY178-W100E2B407884E2CCF46AB7B51F0@phx.gbl>
Content-Type: multipart/alternative;
	boundary="_7651f557-0007-475e-8f23-f19a8772d163_"
From: Peter Cheung <mcheung63@hotmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>, "grub-devel@gnu.org"
	<grub-devel@gnu.org>, "help-grub@gnu.org" <help-grub@gnu.org>
Subject: RE: flex version
Date: Sun, 15 Nov 2015 15:57:46 +0800
Importance: Normal
In-Reply-To: <56482583.9050908@gmail.com>
References: <BLU436-SMTP79119ED68DBE5E0870412DB5100@phx.gbl>,
	<56482583.9050908@gmail.com>
MIME-Version: 1.0
X-OriginalArrivalTime: 15 Nov 2015 07:57:47.0779 (UTC)
	FILETIME=[5169ED30:01D11F7B]
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 65.54.190.16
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
X-List-Received-Date: Sun, 15 Nov 2015 08:17:54 -0000

--_7651f557-0007-475e-8f23-f19a8772d163_
Content-Type: text/plain; charset="windows-1251"
Content-Transfer-Encoding: quoted-printable

Thanks=2C it works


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

--_7651f557-0007-475e-8f23-f19a8772d163_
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
<body class=3D'hmmessage'><div dir=3D'ltr'>Thanks=2C it works<br><div><div>=
<br></div><br><div>&gt=3B Subject: Re: flex version<br>&gt=3B To: mcheung63=
@hotmail.com=3B grub-devel@gnu.org=3B help-grub@gnu.org<br>&gt=3B From: arv=
idjaar@gmail.com<br>&gt=3B Date: Sun=2C 15 Nov 2015 09:26:11 +0300<br>&gt=
=3B <br>&gt=3B 14.11.2015 19:22=2C Peter Cheung =EF=E8=F8=E5=F2:<br>&gt=3B =
&gt=3B hi<br>&gt=3B &gt=3B     my flex in mac is installed using macports.<=
br>&gt=3B &gt=3B<br>&gt=3B &gt=3B $flex --version<br>&gt=3B &gt=3B flex 2.5=
.35 Apple(flex-31)<br>&gt=3B &gt=3B<br>&gt=3B &gt=3B And the line in config=
ure fail<br>&gt=3B &gt=3B<br>&gt=3B &gt=3B version=3D`$LEX --version | $AWK=
 '{ split($NF=2Cx=2C".")=3B print x[1]*10000+x[2]*100+x[3]=3B }=92`<br>&gt=
=3B &gt=3B<br>&gt=3B &gt=3B Better to change it to:<br>&gt=3B &gt=3B<br>&gt=
=3B &gt=3B version=3D`$LEX --version | sed 's/flex //'|sed 's/ .*//'| $AWK =
'{ split($NF=2Cx=2C".")=3B print x[1]*10000+x[2]*100+x[3]=3B }=92`<br>&gt=
=3B &gt=3B<br>&gt=3B <br>&gt=3B Does attached patch help?<br></div></div> 	=
	 	   		  </div></body>
</html>=

--_7651f557-0007-475e-8f23-f19a8772d163_--

