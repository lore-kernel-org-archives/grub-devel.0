Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KaBJJ-0004Io-14
	for mharc-grub-devel@gnu.org; Mon, 01 Sep 2008 11:27:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KaBJH-0004Hb-Ih
	for grub-devel@gnu.org; Mon, 01 Sep 2008 11:27:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KaBJD-0004FB-Px
	for grub-devel@gnu.org; Mon, 01 Sep 2008 11:27:19 -0400
Received: from [199.232.76.173] (port=60711 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KaBJD-0004F2-Ic
	for grub-devel@gnu.org; Mon, 01 Sep 2008 11:27:15 -0400
Received: from web31601.mail.mud.yahoo.com ([68.142.198.147]:45192)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1KaBJD-0000tM-NU
	for grub-devel@gnu.org; Mon, 01 Sep 2008 11:27:16 -0400
Received: (qmail 231 invoked by uid 60001); 1 Sep 2008 15:27:14 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=3/MjE4Oj+p1UOzslekKXB5q+aHzpqdKj/589S9hbEfuw+UWy5Tf6cz63lrXs3jV9hEk8lptd2IoMNZLl2PK4BLl8Zga23USFviCqTdvVhMKlshfW6NBG0DkyFrYLKZTWLYqcqT/pcGQtkt8n30gc0HBkW70t2Enx13gms7TfQts=;
X-YMail-OSG: 5wAm9l4VM1kyJNEaK4N0x8o.xaljwAaMHyuABYj5WacebhZxqcN1oAsP940ijkY6EXuuVeo.u9E8f7gBojrrf9bC3zJOjBx1QYV8bJpc5DHBnuBBitXEIA5I04blvaoRT475vqVyMqC_jK_9FHX455o-
Received: from [202.62.94.130] by web31601.mail.mud.yahoo.com via HTTP;
	Mon, 01 Sep 2008 08:27:13 PDT
X-Mailer: YahooMailRC/1096.28 YahooMailWebService/0.7.218.2
Date: Mon, 1 Sep 2008 08:27:13 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1717820100-1220282833=:220"
Message-ID: <91692.220.qm@web31601.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: Windows,grub and grub2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 01 Sep 2008 15:27:19 -0000

--0-1717820100-1220282833=:220
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

=0A=0A=0A=0A----- Original Message ----=0AFrom: Bean <bean123ch@gmail.com>=
=0ATo: The development of GRUB 2 <grub-devel@gnu.org>=0ASent: Monday, 1 Sep=
tember, 2008 8:05:29 PM=0ASubject: Re: Windows,grub and grub2=0A=0A=0AHi,=
=0A=0APerhaps you can dump the biosdisk information as well=0A=0A#include <=
grub/machine/biosdisk.h>=0A=0A...=0A=0Astruct grub_biosdisk_data *data =3D =
(struct grub_biosdisk_data *) dev->disk->data=0A=0Athen print its members (=
drive, cylinders, heads, sectors, flags).=0AAlso, please try copy the boot =
sector to a file and chainload it.=0A=0A=0A-- =0ABean=0A=0AHi,=0A=0AI have =
dumped the biosdisk information also=0A=0Adata->drive=3D0x80=0Adata->cylind=
ers=3D0x3ff=0Adata->heads=3D0xff=0Adata->sectors=3D0x3f=0Adata->flag=3D0x1=
=0A=0AChainloading from a file doesnt help either=0A=0Add if=3D/dev/hda1 of=
=3Dchainload.txt bs=3D512 count=3D1=0A=0AIn the grub2 command:=0A=0Aset roo=
t=3D(hd0,1)=0Achainloader (hd0,4)/boot/chainload.txt=0A=0ANo effect :( same=
 error=0A=0AViswesh=0A=0A=0A=0A____________________________________________=
___=0AGrub-devel mailing list=0AGrub-devel@gnu.org=0Ahttp://lists.gnu.org/m=
ailman/listinfo/grub-devel=0A=0A=0A=0A      Unlimited freedom, unlimited st=
orage. Get it now, on http://help.yahoo.com/l/in/yahoo/mail/yahoomail/tools=
/tools-08.html/
--0-1717820100-1220282833=:220
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt"><DIV><BR></DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, h=
elvetica, sans-serif"><BR>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: ar=
ial, helvetica, sans-serif">----- Original Message ----<BR>From: Bean &lt;b=
ean123ch@gmail.com&gt;<BR>To: The development of GRUB 2 &lt;grub-devel@gnu.=
org&gt;<BR>Sent: Monday, 1 September, 2008 8:05:29 PM<BR>Subject: Re: Windo=
ws,grub and grub2<BR><BR><BR>Hi,<BR><BR>Perhaps you can dump the biosdisk i=
nformation as well<BR><BR>#include &lt;grub/machine/biosdisk.h&gt;<BR><BR>.=
..<BR><BR>struct grub_biosdisk_data *data =3D (struct grub_biosdisk_data *)=
 dev-&gt;disk-&gt;data<BR><BR>then print its members (drive, cylinders, hea=
ds, sectors, flags).<BR>Also, please try copy the boot sector to a file and=
 chainload it.<BR><BR><BR>-- <BR>Bean<BR><BR>Hi,</DIV>=0A<DIV style=3D"FONT=
-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV=
 style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">I hav=
e dumped the biosdisk information also</DIV>=0A<DIV style=3D"FONT-SIZE: 10p=
t; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"=
FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">data-&gt;drive=
=3D0x80</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetic=
a, sans-serif">data-&gt;cylinders=3D0x3ff</DIV>=0A<DIV style=3D"FONT-SIZE: =
10pt; FONT-FAMILY: arial, helvetica, sans-serif">data-&gt;heads=3D0xff</DIV=
>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-seri=
f">data-&gt;sectors=3D0x3f</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMI=
LY: arial, helvetica, sans-serif">data-&gt;flag=3D0x1</DIV>=0A<DIV style=3D=
"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=
=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif=
">Chainloading from a file doesnt help either</DIV>=0A<DIV style=3D"FONT-SI=
ZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV st=
yle=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">dd if=3D=
/dev/hda1 of=3Dchainload.txt bs=3D512 count=3D1</DIV>=0A<DIV style=3D"FONT-=
SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV =
style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">In the=
 grub2 command:</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, =
helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-F=
AMILY: arial, helvetica, sans-serif">set root=3D(hd0,1)</DIV>=0A<DIV style=
=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">chainloader=
 (hd0,4)/boot/chainload.txt</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAM=
ILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: =
10pt; FONT-FAMILY: arial, helvetica, sans-serif">No effect :( same error</D=
IV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-se=
rif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helv=
etica, sans-serif">Viswesh</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMI=
LY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 1=
0pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=
=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif"><BR>_______=
________________________________________<BR>Grub-devel mailing list<BR><A h=
ref=3D"mailto:Grub-devel@gnu.org" ymailto=3D"mailto:Grub-devel@gnu.org">Gru=
b-devel@gnu.org</A><BR><A href=3D"http://lists.gnu.org/mailman/listinfo/gru=
b-devel" target=3D_blank>http://lists.gnu.org/mailman/listinfo/grub-devel</=
A><BR></DIV></DIV></div><br>=0A=0A=0A=0A      <!--2--><hr size=3D1></hr> Un=
limited freedom, unlimited storage. <a href=3D"http://in.rd.yahoo.com/tagli=
ne_mail_2/*http://help.yahoo.com/l/in/yahoo/mail/yahoomail/tools/tools-08.h=
tml/">Get it now</a></body></html>
--0-1717820100-1220282833=:220--


