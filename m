Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ka9qd-0005lk-8S
	for mharc-grub-devel@gnu.org; Mon, 01 Sep 2008 09:53:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ka9qb-0005lY-3t
	for grub-devel@gnu.org; Mon, 01 Sep 2008 09:53:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ka9qZ-0005lI-Co
	for grub-devel@gnu.org; Mon, 01 Sep 2008 09:53:36 -0400
Received: from [199.232.76.173] (port=54167 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ka9qZ-0005lF-9c
	for grub-devel@gnu.org; Mon, 01 Sep 2008 09:53:35 -0400
Received: from web31601.mail.mud.yahoo.com ([68.142.198.147]:34648)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1Ka9qY-0007NJ-Lt
	for grub-devel@gnu.org; Mon, 01 Sep 2008 09:53:35 -0400
Received: (qmail 30713 invoked by uid 60001); 1 Sep 2008 13:53:33 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=z1h59sL1Pw+5iTropWAvZbIxBM1f3NzNF6vs3djQnKqYHHO9bHKnKYxIS/g95VF9CpFf2yShPIGhANfDWve+uyhYHN7PseopGQ5LtD2TUSnGnGSlr5dKMpZkPMsTIv1RDn5iGbtSiU8UxwHtnQXNIx50Fn1ttyXoOiAGXg+iRQo=;
X-YMail-OSG: D01oPkAVM1nDooTZWYazb1qFHfM.vbMRfYXjchcsmRAMxagzea4bbGvvYM_f7W2MRzZ6MWoleKt1HsTAi3__eonkPn5khq_YuQhWTTMbmeAwpZWlXKLb_An_PmBezXQAyJgmVEL4P4.X5N6DkHDfMYc-
Received: from [202.62.94.130] by web31601.mail.mud.yahoo.com via HTTP;
	Mon, 01 Sep 2008 06:53:32 PDT
X-Mailer: YahooMailRC/1096.28 YahooMailWebService/0.7.218.2
Date: Mon, 1 Sep 2008 06:53:32 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-883709835-1220277212=:29469"
Message-ID: <955987.29469.qm@web31601.mail.mud.yahoo.com>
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
X-List-Received-Date: Mon, 01 Sep 2008 13:53:37 -0000

--0-883709835-1220277212=:29469
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

=0A=0A=0A=0A----- Original Message ----=0AFrom: Bean <bean123ch@gmail.com>=
=0ATo: The development of GRUB 2 <grub-devel@gnu.org>=0ASent: Monday, 1 Sep=
tember, 2008 6:32:28 PM=0ASubject: Re: Windows,grub and grub2=0A=0AOn Mon, =
Sep 1, 2008 at 6:48 PM, Viswesh S <viswesh_vichu@yahoo.com> wrote:=0A>=0A>=
=0A=0AHi,=0A=0AI doubt that this is caused by int 13, as grub2 doesn't chan=
ge it.=0ABesides, the boot sector is read properly in grub2, so int 13 shou=
ld=0Abe working.=0A=0AI have thought of another possible reason for this. I=
n grub2, %dh is=0A0, perhaps it should be set to the partition number. Plea=
se test if=0Athe new patch works.=0A=0A-- =0ABean=0A=0A=0AHi,=0A=0ATo get m=
ore insight and see whether the values are proper,I dumped the structure me=
mbers.=0A=0ASo for the commands:=0A=0Aset root=3D(hd0,1)=0Achainloader +1=
=0A=0AThis is disk and partition strucure member values.=0A=0Adisk->name=3D=
(hd0,1)=0Adisk->has_partitions=3D1=0Adisk->id=3D0x80=0A=0AFor the partition=
 p,=0A=0Ap->offset=3D0=0Ap->index=3D0=0Ap->data=3D0=0Ap->start=3D0x3f=0Ap->=
len =3D 0x0=0Ap->offset=3D0x4e1edec=0Ap->partmap->name=3D(null)=0Apart_addr=
=3D0x7be=0A=0AAnd this is the dump from the mbr:=0A=0A000001b0=C2=A0=C2=A0 =
00 00 00 00 00 00 00 00=C2=A0=C2=A0=C2=A0=C2=A0 81 eb 09 00 00 00 80 01=C2=
=A0 |................|=0A000001c0=C2=A0=C2=A0 01 00 07 fe=C2=A0 ff ff 3f 00=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A000 00 ec ed e1 =
04 00 fe=C2=A0 |......?.........|=0A000001d0=C2=A0 =C2=A0ff ff 07 fe ff ff =
00 f0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 e1 04 00 18 30 0b 00 fe=C2=A0 |............0...|=0A000001e0=
=C2=A0=C2=A0 ff ff 82 fe ff ff cf 0e=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 12 10 33 91 3b 00 00 fe=C2=A0=
 |..........3.;...|=0A000001f0=C2=A0=C2=A0=C2=A0 ff ff 83 fe ff ff 02 a0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A04d 10 bf ea 53 02 55 aa=C2=A0 |........M...S.U.|=0A=0AViswesh=0A=0Aps=
:-The previous patch also didnt work :-(=0A=0A=0A      Download prohibited?=
 No problem. CHAT from any browser, without download. Go to http://in.webme=
ssenger.yahoo.com/
--0-883709835-1220277212=:29469
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt"><DIV><BR></DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, h=
elvetica, sans-serif"><BR>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: ar=
ial, helvetica, sans-serif">----- Original Message ----<BR>From: Bean &lt;b=
ean123ch@gmail.com&gt;<BR>To: The development of GRUB 2 &lt;grub-devel@gnu.=
org&gt;<BR>Sent: Monday, 1 September, 2008 6:32:28 PM<BR>Subject: Re: Windo=
ws,grub and grub2<BR><BR>On Mon, Sep 1, 2008 at 6:48 PM, Viswesh S &lt;<A h=
ref=3D"mailto:viswesh_vichu@yahoo.com" ymailto=3D"mailto:viswesh_vichu@yaho=
o.com">viswesh_vichu@yahoo.com</A>&gt; wrote:<BR>&gt;<BR>&gt;<BR><BR>Hi,<BR=
><BR>I doubt that this is caused by int 13, as grub2 doesn't change it.<BR>=
Besides, the boot sector is read properly in grub2, so int 13 should<BR>be =
working.<BR><BR>I have thought of another possible reason for this. In grub=
2, %dh is<BR>0, perhaps it should be set to the partition number. Please te=
st if<BR>the new patch works.<BR><BR>-- <BR>Bean<BR></DIV>=0A<DIV style=3D"=
FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A=
<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">H=
i,</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sa=
ns-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial,=
 helvetica, sans-serif">To get more insight and see whether the values are =
proper,I dumped the structure members.</DIV>=0A<DIV style=3D"FONT-SIZE: 10p=
t; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"=
FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">So for the comm=
ands:</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica,=
 sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: ari=
al, helvetica, sans-serif">set root=3D(hd0,1)</DIV>=0A<DIV style=3D"FONT-SI=
ZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">chainloader +1</DIV>=
=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif=
">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helveti=
ca, sans-serif">This is disk and partition strucure member values.</DIV>=0A=
<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&=
nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica,=
 sans-serif">disk-&gt;name=3D(hd0,1)</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt;=
 FONT-FAMILY: arial, helvetica, sans-serif">disk-&gt;has_partitions=3D1</DI=
V>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-ser=
if">disk-&gt;id=3D0x80</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: =
arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt;=
 FONT-FAMILY: arial, helvetica, sans-serif">For the partition p,</DIV>=0A<D=
IV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nb=
sp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, s=
ans-serif">p-&gt;offset=3D0</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAM=
ILY: arial, helvetica, sans-serif">p-&gt;index=3D0</DIV>=0A<DIV style=3D"FO=
NT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">p-&gt;data=3D0</D=
IV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-se=
rif">p-&gt;start=3D0x3f</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY:=
 arial, helvetica, sans-serif">p-&gt;len =3D 0x0</DIV>=0A<DIV style=3D"FONT=
-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">p-&gt;offset=3D0x4e=
1edec</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica,=
 sans-serif">=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetic=
a, sans-serif">p-&gt;partmap-&gt;name=3D(null)</DIV>=0A<DIV style=3D"FONT-S=
IZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">part_addr=3D0x7be</DI=
V></DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sa=
ns-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial,=
 helvetica, sans-serif">And this is the dump from the mbr:</DIV>=0A<DIV sty=
le=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</D=
IV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-se=
rif">000001b0&nbsp;&nbsp; 00 00 00 00 00 00 00 00&nbsp;&nbsp;&nbsp;&nbsp; 8=
1 eb 09 00 00 00 80 01&nbsp; |................|<BR>000001c0&nbsp;&nbsp; 01 =
00 07 fe&nbsp; ff ff 3f 00&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;00 00 ec ed e1 04 00 fe&nbsp; |......?.........|<BR>000001d0&nbs=
p; &nbsp;ff ff 07 fe ff ff 00 f0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; e1 04 00 18 30 0b 00 fe&nbsp; |..=
..........0...|<BR>000001e0&nbsp;&nbsp; ff ff 82 fe ff ff cf 0e&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 12=
 10 33 91 3b 00 00 fe&nbsp; |..........3.;...|<BR>000001f0&nbsp;&nbsp;&nbsp=
; ff ff 83 fe ff ff 02 a0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;4d 10 bf ea 53 02 55 aa&nbsp; |........M.=
..S.U.|</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetic=
a, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: a=
rial, helvetica, sans-serif">Viswesh</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt;=
 FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FO=
NT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">ps:-The previous =
patch also didnt work :-(</DIV></DIV></div><br>=0A=0A=0A=0A      <!--2--><h=
r size=3D1></hr> Unlimited freedom, unlimited storage. <a href=3D"http://in=
.rd.yahoo.com/tagline_mail_2/*http://help.yahoo.com/l/in/yahoo/mail/yahooma=
il/tools/tools-08.html/">Get it now</a></body></html>
--0-883709835-1220277212=:29469--


