Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UlDbO-0007Zg-5N
	for mharc-grub-devel@gnu.org; Sat, 08 Jun 2013 03:30:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57268)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <legendary_bibo@hotmail.com>) id 1UlDbL-0007ZN-Dk
	for grub-devel@gnu.org; Sat, 08 Jun 2013 03:30:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <legendary_bibo@hotmail.com>) id 1UlDbK-000854-0o
	for grub-devel@gnu.org; Sat, 08 Jun 2013 03:30:15 -0400
Received: from blu0-omc3-s20.blu0.hotmail.com ([65.55.116.95]:22881)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <legendary_bibo@hotmail.com>) id 1UlDbJ-000850-T7
	for grub-devel@gnu.org; Sat, 08 Jun 2013 03:30:13 -0400
Received: from BLU173-W47 ([65.55.116.73]) by blu0-omc3-s20.blu0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.4675); 
	Sat, 8 Jun 2013 00:30:12 -0700
X-TMN: [k8EdXn19dIFALowohkay0Yx1iFcOmvhn]
X-Originating-Email: [legendary_bibo@hotmail.com]
Message-ID: <BLU173-W47E68B3FDC46AF21055AA1FD9A0@phx.gbl>
Content-Type: multipart/alternative;
	boundary="_92f1b890-1f23-486a-9962-ee56dc600f0f_"
From: Gerard Butler <legendary_bibo@hotmail.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: RE: horizontal boot menu
Date: Sat, 8 Jun 2013 01:30:12 -0600
Importance: Normal
In-Reply-To: <51B20A95.8000403@gmail.com>
References: <CADqfLFooogwvBOHUTv=p+Fcsw0WzjwoNX9eW9is_TeDwDbobQA@mail.gmail.com>,
	<20130531144935.GP11182@csclub.uwaterloo.ca>,
	<CADqfLFpDDPcfGeNtf=ThCksiM5iFf=1CYAd4wMj3+313g+Za6w@mail.gmail.com>,
	<BLU173-W4506A98A41140E5BAB26E1FD930@phx.gbl>,
	<CADqfLFrrcrXfy77PmoV3xD0mb2f9=dJfaiuWq+3GRFD=pbCakQ@mail.gmail.com>,
	<51B20A95.8000403@gmail.com>
MIME-Version: 1.0
X-OriginalArrivalTime: 08 Jun 2013 07:30:12.0615 (UTC)
	FILETIME=[03367170:01CE641A]
X-detected-operating-system: by eggs.gnu.org: Windows XP
X-Received-From: 65.55.116.95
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
X-List-Received-Date: Sat, 08 Jun 2013 07:30:17 -0000

--_92f1b890-1f23-486a-9962-ee56dc600f0f_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

I've actually attempted to use this patch recently=2C it didn't work. You'l=
l have to make some changes to account for some of the changes in grub for =
the past couple of years.

Date: Fri=2C 7 Jun 2013 18:30:13 +0200
From: phcoder@gmail.com
To: grub-devel@gnu.org
Subject: Re: horizontal boot menu

On 07.06.2013 09:06=2C kiran ps wrote:
> how to apply these paches
>=20
Keep in mind that there are problems with those patches which prevented
them to land into trunk in te first place and that using them is
completely unsupported.
>=20
>=20
> On 2 June 2013 02:52=2C Gerard Butler <legendary_bibo@hotmail.com
> <mailto:legendary_bibo@hotmail.com>> wrote:
>=20
>     Here's the link
>     http://lists.gnu.org/archive/html/grub-devel/2011-04/msg00083.html
>=20
>     ---------------------------------------------------------------------=
---
>     Date: Fri=2C 31 May 2013 23:12:59 +0530
>     Subject: Re: horizontal boot menu
>     From: pskirann@gmail.com <mailto:pskirann@gmail.com>
>     To: grub-devel@gnu.org <mailto:grub-devel@gnu.org>
>=20
>     can someone post the patches
>=20
>=20
>=20
>     On 31 May 2013 20:19=2C Lennart Sorensen <lsorense@csclub.uwaterloo.c=
a
>     <mailto:lsorense@csclub.uwaterloo.ca>> wrote:
>=20
>         On Fri=2C May 31=2C 2013 at 12:32:56PM +0530=2C kiran ps wrote:
>         > is there any way to make horizontal boot menu
>=20
>         I remember someone working on it in the past with some patches
>         suggested=2C
>         but I don't think they were ever sufficiently done to get accepte=
d.
>=20
>         --
>         Len Sorensen
>=20
>         _______________________________________________
>         Grub-devel mailing list
>         Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>         https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
>=20
>     _______________________________________________ Grub-devel mailing
>     list Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>     _______________________________________________
>     Grub-devel mailing list
>     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
=20
=20

_______________________________________________=0A=
Grub-devel mailing list=0A=
Grub-devel@gnu.org=0A=
https://lists.gnu.org/mailman/listinfo/grub-devel 		 	   		  =

--_92f1b890-1f23-486a-9962-ee56dc600f0f_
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
<body class=3D'hmmessage'><div dir=3D'ltr'>I've actually attempted to use t=
his patch recently=2C it didn't work. You'll have to make some changes to a=
ccount for some of the changes in grub for the past couple of years.<br><br=
><div>Date: Fri=2C 7 Jun 2013 18:30:13 +0200<br>From: phcoder@gmail.com<br>=
To: grub-devel@gnu.org<br>Subject: Re: horizontal boot menu<br><br><pre>On =
07.06.2013 09:06=2C kiran ps wrote:<br>&gt=3B how to apply these paches<br>=
&gt=3B <br>Keep in mind that there are problems with those patches which pr=
evented<br>them to land into trunk in te first place and that using them is=
<br>completely unsupported.<br>&gt=3B <br>&gt=3B <br>&gt=3B On 2 June 2013 =
02:52=2C Gerard Butler &lt=3Blegendary_bibo@hotmail.com<br>&gt=3B &lt=3Bmai=
lto:legendary_bibo@hotmail.com&gt=3B&gt=3B wrote:<br>&gt=3B <br>&gt=3B     =
Here's the link<br>&gt=3B     <a href=3D"http://lists.gnu.org/archive/html/=
grub-devel/2011-04/msg00083.html" target=3D"_blank">http://lists.gnu.org/ar=
chive/html/grub-devel/2011-04/msg00083.html</a><br>&gt=3B <br>&gt=3B     --=
----------------------------------------------------------------------<br>&=
gt=3B     Date: Fri=2C 31 May 2013 23:12:59 +0530<br>&gt=3B     Subject: Re=
: horizontal boot menu<br>&gt=3B     From: pskirann@gmail.com &lt=3Bmailto:=
pskirann@gmail.com&gt=3B<br>&gt=3B     To: grub-devel@gnu.org &lt=3Bmailto:=
grub-devel@gnu.org&gt=3B<br>&gt=3B <br>&gt=3B     can someone post the patc=
hes<br>&gt=3B <br>&gt=3B <br>&gt=3B <br>&gt=3B     On 31 May 2013 20:19=2C =
Lennart Sorensen &lt=3Blsorense@csclub.uwaterloo.ca<br>&gt=3B     &lt=3Bmai=
lto:lsorense@csclub.uwaterloo.ca&gt=3B&gt=3B wrote:<br>&gt=3B <br>&gt=3B   =
      On Fri=2C May 31=2C 2013 at 12:32:56PM +0530=2C kiran ps wrote:<br>&g=
t=3B         &gt=3B is there any way to make horizontal boot menu<br>&gt=3B=
 <br>&gt=3B         I remember someone working on it in the past with some =
patches<br>&gt=3B         suggested=2C<br>&gt=3B         but I don't think =
they were ever sufficiently done to get accepted.<br>&gt=3B <br>&gt=3B     =
    --<br>&gt=3B         Len Sorensen<br>&gt=3B <br>&gt=3B         ________=
_______________________________________<br>&gt=3B         Grub-devel mailin=
g list<br>&gt=3B         Grub-devel@gnu.org &lt=3Bmailto:Grub-devel@gnu.org=
&gt=3B<br>&gt=3B         <a href=3D"https://lists.gnu.org/mailman/listinfo/=
grub-devel" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-d=
evel</a><br>&gt=3B <br>&gt=3B <br>&gt=3B <br>&gt=3B     ___________________=
____________________________ Grub-devel mailing<br>&gt=3B     list Grub-dev=
el@gnu.org &lt=3Bmailto:Grub-devel@gnu.org&gt=3B<br>&gt=3B     <a href=3D"h=
ttps://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_blank">https:/=
/lists.gnu.org/mailman/listinfo/grub-devel</a><br>&gt=3B <br>&gt=3B     ___=
____________________________________________<br>&gt=3B     Grub-devel maili=
ng list<br>&gt=3B     Grub-devel@gnu.org &lt=3Bmailto:Grub-devel@gnu.org&gt=
=3B<br>&gt=3B     <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-de=
vel" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a=
><br>&gt=3B <br>&gt=3B <br>&gt=3B <br>&gt=3B <br>&gt=3B ___________________=
____________________________<br>&gt=3B Grub-devel mailing list<br>&gt=3B Gr=
ub-devel@gnu.org<br>&gt=3B <a href=3D"https://lists.gnu.org/mailman/listinf=
o/grub-devel" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub=
-devel</a><br>&gt=3B <br> <br> <br></pre><br>______________________________=
_________________=0A=
Grub-devel mailing list=0A=
Grub-devel@gnu.org=0A=
https://lists.gnu.org/mailman/listinfo/grub-devel</div> 		 	   		  </div></=
body>
</html>=

--_92f1b890-1f23-486a-9962-ee56dc600f0f_--

