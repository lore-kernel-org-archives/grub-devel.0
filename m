Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TJxYr-0006Lh-BV
	for mharc-grub-devel@gnu.org; Thu, 04 Oct 2012 22:22:45 -0400
Received: from eggs.gnu.org ([208.118.235.92]:41433)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <legendary_bibo@hotmail.com>) id 1TJxYn-0006L1-Ob
	for grub-devel@gnu.org; Thu, 04 Oct 2012 22:22:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <legendary_bibo@hotmail.com>) id 1TJxYm-0003jl-5R
	for grub-devel@gnu.org; Thu, 04 Oct 2012 22:22:41 -0400
Received: from col0-omc3-s5.col0.hotmail.com ([65.55.34.143]:7922)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <legendary_bibo@hotmail.com>) id 1TJxYl-0003jV-Sp
	for grub-devel@gnu.org; Thu, 04 Oct 2012 22:22:40 -0400
Received: from COL002-W75 ([65.55.34.136]) by col0-omc3-s5.col0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.4675); 
	Thu, 4 Oct 2012 19:22:37 -0700
Message-ID: <COL002-W7506F3BC30A6461D17D0BEFD8B0@phx.gbl>
Content-Type: multipart/alternative;
	boundary="_13c55b81-7405-4b80-9cdf-de46b0205fca_"
X-Originating-IP: [184.98.242.181]
From: Gerard Butler <legendary_bibo@hotmail.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: RE: Conditional themes?
Date: Thu, 4 Oct 2012 20:22:37 -0600
Importance: Normal
In-Reply-To: <op.wlnqxkckw201t7@cnd0370px4.ent.rt.verigy.net>
References: <op.wlnqxkckw201t7@cnd0370px4.ent.rt.verigy.net>
MIME-Version: 1.0
X-OriginalArrivalTime: 05 Oct 2012 02:22:37.0891 (UTC)
	FILETIME=[49B88930:01CDA2A0]
X-detected-operating-system: by eggs.gnu.org: Windows 2000 SP4, XP SP1+
X-Received-From: 65.55.34.143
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
X-List-Received-Date: Fri, 05 Oct 2012 02:22:43 -0000

--_13c55b81-7405-4b80-9cdf-de46b0205fca_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

You can make your theme dynamic by using percentages in your theme.txt (so =
then when you change the values in grub.cfg to a different resolution the t=
heme file will work just fine). However when grub stretches certain images =
it can make the appearance a bit unsightly. Over the past year of working w=
ith grub themes (I've made 18 in total) I found a couple methods to over co=
me this. You could make a theme for every resolution=2C which I don't recom=
mend because it is a lot more work. The other way is to stick to using elem=
ents that won't look bad after being stretched such as solid colored elemen=
ts=2C or simple gradients.

> To: grub-devel@gnu.org
> Subject: Conditional themes?
> Date: Thu=2C 4 Oct 2012 16:09:10 +0200
> From: t.bubeck@reinform.de
>=20
> Hello GRUB=2C
>=20
> are there plans to make theming conditional=2C depending on screen =20
> resolution? Today you have one theme=2C which is used for all screen =20
> resolutions from 320x200 up to 1600x800. When using "gfxmode=3Dauto" you =
do =20
> not really know=2C which resolution you get. The theme may look ugly or m=
ay =20
> be completly unusable (see =20
> https://bugzilla.redhat.com/show_bug.cgi?id=3D850783).
>=20
> I could think of some application logic in grub.cfg=2C e.g.
>=20
> if [ "${gfxwidth}" -lt 800 ]=3B then
>    theme=3D${root}/grub2/themes/small
> else
>    theme=3D${root}/grub2/themes/large
> fi
>=20
> What do you think about that?
>=20
> An even more general idea would be to implement a shellish backticks =20
> operator $() and extend some commands to print out information (here =20
> "videoinfo")=2C like:
>=20
> width=3D$(videoinfo --show-width)
> if [ "${width}" -lt 800 ]=3B then
>    theme=3D${root}/grub2/themes/small
> else
>    theme=3D${root}/grub2/themes/large
> fi
>=20
> Any comments?
>=20
> Kind regards=2C
>   Tilmann
>=20
> +-------+-------------------------------------------------------------+
> |       | dr. tilmann bubeck               reinform medien- und       |
> |       |                                  informationstechnologie AG |
> | rein  | fon  : +49 (711) 7 82 76-52      loeffelstr. 40             |
> | form  | fax  : +49 (711) 7 82 76-46      70597 stuttgart / germany  |
> |    AG | cell.: +49 (172) 8 84 29 72      fon: +49 (711) 75 86 56-10 |
> |       | email: t.bubeck@reinform.de      http://www.reinform.de     |
> |       +-------------------------------------------------------------+
> |       | pflichtangaben nach paragraph 80=2C AktG:                     |
> |       | reinform medien- und informationstechnologie AG=2C stuttgart  |
> |       | handelsregister stuttgart=2C HRB 23001                        |
> |       | vorstand:     dr. tilmann bubeck (vorsitz)                  |
> |       | aufsichtsrat: frank stege (vorsitz)                         |
> +-------+-------------------------------------------------------------+
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
 		 	   		  =

--_13c55b81-7405-4b80-9cdf-de46b0205fca_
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
<body class=3D'hmmessage'><div dir=3D'ltr'>You can make your theme dynamic =
by using percentages in your theme.txt (so then when you change the values =
in grub.cfg to a different resolution the theme file will work just fine). =
However when grub stretches certain images it can make the appearance a bit=
 unsightly. Over the past year of working with grub themes (I've made 18 in=
 total) I found a couple methods to over come this. You could make a theme =
for every resolution=2C which I don't recommend because it is a lot more wo=
rk. The other way is to stick to using elements that won't look bad after b=
eing stretched such as solid colored elements=2C or simple gradients.<br><b=
r><div><div id=3D"SkyDrivePlaceholder"></div>&gt=3B To: grub-devel@gnu.org<=
br>&gt=3B Subject: Conditional themes?<br>&gt=3B Date: Thu=2C 4 Oct 2012 16=
:09:10 +0200<br>&gt=3B From: t.bubeck@reinform.de<br>&gt=3B <br>&gt=3B Hell=
o GRUB=2C<br>&gt=3B <br>&gt=3B are there plans to make theming conditional=
=2C depending on screen  <br>&gt=3B resolution? Today you have one theme=2C=
 which is used for all screen  <br>&gt=3B resolutions from 320x200 up to 16=
00x800. When using "gfxmode=3Dauto" you do  <br>&gt=3B not really know=2C w=
hich resolution you get. The theme may look ugly or may  <br>&gt=3B be comp=
letly unusable (see  <br>&gt=3B https://bugzilla.redhat.com/show_bug.cgi?id=
=3D850783).<br>&gt=3B <br>&gt=3B I could think of some application logic in=
 grub.cfg=2C e.g.<br>&gt=3B <br>&gt=3B if [ "${gfxwidth}" -lt 800 ]=3B then=
<br>&gt=3B    theme=3D${root}/grub2/themes/small<br>&gt=3B else<br>&gt=3B  =
  theme=3D${root}/grub2/themes/large<br>&gt=3B fi<br>&gt=3B <br>&gt=3B What=
 do you think about that?<br>&gt=3B <br>&gt=3B An even more general idea wo=
uld be to implement a shellish backticks  <br>&gt=3B operator $() and exten=
d some commands to print out information (here  <br>&gt=3B "videoinfo")=2C =
like:<br>&gt=3B <br>&gt=3B width=3D$(videoinfo --show-width)<br>&gt=3B if [=
 "${width}" -lt 800 ]=3B then<br>&gt=3B    theme=3D${root}/grub2/themes/sma=
ll<br>&gt=3B else<br>&gt=3B    theme=3D${root}/grub2/themes/large<br>&gt=3B=
 fi<br>&gt=3B <br>&gt=3B Any comments?<br>&gt=3B <br>&gt=3B Kind regards=2C=
<br>&gt=3B   Tilmann<br>&gt=3B <br>&gt=3B +-------+------------------------=
-------------------------------------+<br>&gt=3B |       | dr. tilmann bube=
ck               reinform medien- und       |<br>&gt=3B |       |          =
                        informationstechnologie AG |<br>&gt=3B | rein  | fo=
n  : +49 (711) 7 82 76-52      loeffelstr. 40             |<br>&gt=3B | for=
m  | fax  : +49 (711) 7 82 76-46      70597 stuttgart / germany  |<br>&gt=
=3B |    AG | cell.: +49 (172) 8 84 29 72      fon: +49 (711) 75 86 56-10 |=
<br>&gt=3B |       | email: t.bubeck@reinform.de      http://www.reinform.d=
e     |<br>&gt=3B |       +------------------------------------------------=
-------------+<br>&gt=3B |       | pflichtangaben nach paragraph 80=2C AktG=
:                     |<br>&gt=3B |       | reinform medien- und informatio=
nstechnologie AG=2C stuttgart  |<br>&gt=3B |       | handelsregister stuttg=
art=2C HRB 23001                        |<br>&gt=3B |       | vorstand:    =
 dr. tilmann bubeck (vorsitz)                  |<br>&gt=3B |       | aufsic=
htsrat: frank stege (vorsitz)                         |<br>&gt=3B +-------+=
-------------------------------------------------------------+<br>&gt=3B <b=
r>&gt=3B _______________________________________________<br>&gt=3B Grub-dev=
el mailing list<br>&gt=3B Grub-devel@gnu.org<br>&gt=3B https://lists.gnu.or=
g/mailman/listinfo/grub-devel<br></div> 		 	   		  </div></body>
</html>=

--_13c55b81-7405-4b80-9cdf-de46b0205fca_--

