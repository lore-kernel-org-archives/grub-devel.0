Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOGJB-00053l-GX
	for mharc-grub-devel@gnu.org; Wed, 30 Jul 2008 14:21:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOGJ9-00053G-F8
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:21:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOGJ6-000534-0C
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:21:54 -0400
Received: from [199.232.76.173] (port=41148 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOGJ5-000531-RY
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:21:51 -0400
Received: from web31601.mail.mud.yahoo.com ([68.142.198.147]:41598)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1KOGJ5-0004BC-IC
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:21:51 -0400
Received: (qmail 26890 invoked by uid 60001); 30 Jul 2008 18:21:50 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=edyu+xfNVyHHVOqPNcDHfy6bP2z/kktvk/3eiWAoV4TpuSzbmOtyG4HVX3EkyCCS0VEiHidcGMI8ofX99OIo0sYuKz410cIpOMVdH01Y54ZENf93gvQIzx6vhN5B1EQNHs0ZLpsMDYV4iAw89G9ga9OZlPKezvoMcmApSabIBh8=;
Received: from [202.62.94.130] by web31601.mail.mud.yahoo.com via HTTP;
	Wed, 30 Jul 2008 11:21:50 PDT
X-Mailer: YahooMailRC/1042.48 YahooMailWebService/0.7.218
Date: Wed, 30 Jul 2008 11:21:50 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1959483493-1217442110=:26395"
Message-ID: <641957.26395.qm@web31601.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: Windows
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
X-List-Received-Date: Wed, 30 Jul 2008 18:21:56 -0000

--0-1959483493-1217442110=:26395
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The problem is that, I am not able to boot windows by this configuration.=
=0AI am getting the error=0A"A disk read Error Occurred"=0AIf I make the wi=
ndows disk as the first boot device,then windows is coming up properly.=0AH=
ence I feel this is something to do with the grub2 configuration which is m=
issing.=0AIf any needs any information(about my machine) to configure grub2=
 for windows,please let me know.=0ARegards,=0AViswesh=0A=0A=0A=0A----- Orig=
inal Message ----=0AFrom: Pavel Roskin <proski@gnu.org>=0ATo: The developme=
nt of GRUB 2 <grub-devel@gnu.org>=0ASent: Wednesday, 30 July, 2008 11:39:56=
 PM=0ASubject: Re: Windows=0A=0AOn Wed, 2008-07-30 at 11:00 -0700, Viswesh =
S wrote:=0A> menuentry "Windows" {=0A>=C2=A0 =C2=A0 chainloader (hd1,1)+1=
=0A> }=0A>=C2=A0 =0A> Is all this is sufficient or is there anything else I=
 should add.=0A=0AI think you are better off describing the problem, not as=
king others to=0Aguess what could be wrong without knowing what the problem=
 is.=0A=0A-- =0ARegards,=0APavel Roskin=0A=0A=0A___________________________=
____________________=0AGrub-devel mailing list=0AGrub-devel@gnu.org=0Ahttp:=
//lists.gnu.org/mailman/listinfo/grub-devel=0A=0A=0A=0A      Unlimited free=
dom, unlimited storage. Get it now, on http://help.yahoo.com/l/in/yahoo/mai=
l/yahoomail/tools/tools-08.html/
--0-1959483493-1217442110=:26395
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt"><P>The problem is that, I am not able to boot windows by this configur=
ation.</P>=0A<P>&nbsp;</P>=0A<P>I am getting the error</P>=0A<P>&nbsp;</P>=
=0A<P>"A disk read Error Occurred"</P>=0A<P>&nbsp;</P>=0A<P>If I make the w=
indows disk as the first boot device,then windows is coming up properly.</P=
>=0A<P>&nbsp;</P>=0A<P>Hence I feel this is something to do with the grub2 =
configuration which is missing.</P>=0A<P>&nbsp;</P>=0A<P>If any needs any i=
nformation(about my machine) to configure grub2 for windows,please let me k=
now.</P>=0A<P>&nbsp;</P>=0A<P>Regards,</P>=0A<P>&nbsp;</P>=0A<P>Viswesh</P>=
=0A<DIV><BR></DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, hel=
vetica, sans-serif"><BR>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: aria=
l, helvetica, sans-serif">----- Original Message ----<BR>From: Pavel Roskin=
 &lt;proski@gnu.org&gt;<BR>To: The development of GRUB 2 &lt;grub-devel@gnu=
.org&gt;<BR>Sent: Wednesday, 30 July, 2008 11:39:56 PM<BR>Subject: Re: Wind=
ows<BR><BR>On Wed, 2008-07-30 at 11:00 -0700, Viswesh S wrote:<BR>&gt; menu=
entry "Windows" {<BR>&gt;&nbsp; &nbsp; chainloader (hd1,1)+1<BR>&gt; }<BR>&=
gt;&nbsp; <BR>&gt; Is all this is sufficient or is there anything else I sh=
ould add.<BR><BR>I think you are better off describing the problem, not ask=
ing others to<BR>guess what could be wrong without knowing what the problem=
 is.<BR><BR>-- <BR>Regards,<BR>Pavel Roskin<BR><BR><BR>____________________=
___________________________<BR>Grub-devel mailing list<BR><A href=3D"mailto=
:Grub-devel@gnu.org" ymailto=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.o=
rg</A><BR><A href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel"
 target=3D_blank>http://lists.gnu.org/mailman/listinfo/grub-devel</A><BR></=
DIV></DIV></div><br>=0A=0A=0A      <!--6--><hr size=3D1></hr> Add more frie=
nds to your messenger and enjoy! <a href=3D"http://in.rd.yahoo.com/tagline_=
messenger_6/*http://in.messenger.yahoo.com/invite/"> Invite them now.</a></=
body></html>
--0-1959483493-1217442110=:26395--


