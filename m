Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E7bkU-0003kt-Jw
	for mharc-grub-devel@gnu.org; Tue, 23 Aug 2005 12:35:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E7bjo-0003dq-PY
	for grub-devel@gnu.org; Tue, 23 Aug 2005 12:35:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E7bja-0003Vz-VA
	for grub-devel@gnu.org; Tue, 23 Aug 2005 12:34:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E7bja-0003UU-JN
	for grub-devel@gnu.org; Tue, 23 Aug 2005 12:34:46 -0400
Received: from [212.78.202.217] (helo=lmfilto03.st1.spray.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E7bct-0003Ic-60
	for grub-devel@gnu.org; Tue, 23 Aug 2005 12:27:51 -0400
Received: from localhost (localhost [127.0.0.1])
	by lmfilto03.st1.spray.net (Postfix) with ESMTP id 1B511253C60
	for <grub-devel@gnu.org>; Tue, 23 Aug 2005 16:26:54 +0000 (GMT)
Received: from cmcodec06.st1.spray.net ([212.78.203.82])
	by localhost (lmfilto03.st1.spray.net [212.78.202.32]) (amavisd-new,
	port 10024) with ESMTP id 28755-08 for <grub-devel@gnu.org>;
	Tue, 23 Aug 2005 16:26:53 +0000 (GMT)
Received: from cmcodec06.st1.spray.net (localhost [127.0.0.1])
	by cmcodec06.st1.spray.net (Postfix) with SMTP id A8C9110D68B
	for <grub-devel@gnu.org>; Tue, 23 Aug 2005 16:26:53 +0000 (GMT)
Comment: DomainKeys? See http://antispam.yahoo.com/domainkeys
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=caramail.com;
	h=From:Subject;
	b=TdbxHrHx/hMXMMXZWe0t7X1Lb+gCcBff5zb00I0ZguNfT+yky8wN4Q91JbTSSTXK73zxTX9lXw73yI07Pn7mjdy5R34zYeknbGwzg6FsF161I+MHAu7iflhBMVrWg35+jkhZMI7BGOW0jV0oZwuh9MIY6DqG9b3BarRGbLi0kkI=;
From: "John DOE" <ziteribo@caramail.com>
To: grub-devel@gnu.org
Message-ID: <18191767366713@lycos-europe.com>
X-Mailer: LycosMail
X-Priority: 3
X-Originating-IP: 193.249.100.26
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="=_NextPart_Lycos_67131819176737_ID"
Date: Tue, 23 Aug 2005 16:26:53 +0000 (GMT)
X-Virus-Scanned: by amavisd-new at spray.net
Subject: How to write a grub2 driver  ? Need help for ntfs & reiser4 ;-) !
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
X-List-Received-Date: Tue, 23 Aug 2005 16:35:09 -0000

This message is in MIME format. Since your mail reader does not understand this format, some or all of this message may not be legible.

--=_NextPart_Lycos_67131819176737_ID
Content-Type: text/html; charset="windows-1252"
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css">body{font:12px Arial;margin:3px;over=
flow-y:auto;overflow-x:auto}p{margin:0px;}blockquote, ol, ul{margin-top:0=
px;margin-bottom:0px;}</style></head>

<body><div style=3D"DISPLAY: block; FONT-SIZE: 12px; FONT-FAMILY: Arial">=
<P>Hello all !</P>
<P>&nbsp;</P>
<P>I want to write a driver for grub2 for ntfs &amp; reiser4 support. Wha=
t do I need to write this ? (source code ? , documentation ? )</P>
<P>&nbsp;</P>
<P>For ntfs, I have only found this :</P>
<P><A href=3D"http://www.microsoft.com/technet/prodtechnol/windowsserver2=
003/library/TechRef/81cc8a8a-bd32-4786-a849-03245d68d8e4.mspx">http://www=
.microsoft.com/technet/prodtechnol/windowsserver2003/library/TechRef/81cc=
8a8a-bd32-4786-a849-03245d68d8e4.mspx</A></P>
<P>&nbsp;</P>
<P>&amp; a beginning but still not finished ;-) ! :</P>
<P>&nbsp;</P>
<P><A href=3D"http://lists.gnu.org/archive/html/grub-devel/2004-08/msg000=
23.html">http://lists.gnu.org/archive/html/grub-devel/2004-08/msg00023.ht=
ml</A></P>
<P>&nbsp;</P>
<P>When I take a look at your other drivers I see magic_number &amp; othe=
r things. Where did you find these magic numbers lol ?</P>
<P>&nbsp;</P>
<P>I am not a programmer and I have never written a driver,&nbsp;so could=
 you provide me links or books to start ?</P>
<P>&nbsp;</P>
<P>Thank you in advance,</P>
<P>&nbsp;</P>
<P>Will</P></br><p style=3D"margin-top:11px;padding-top:3px;background-im=
age: url(http://mail.lycos.co.uk/Images/Mail/_content/dot.gif);background=
-repeat: repeat-x;background-position: 0px 0px;"><a href=3D"http://secure=
.caramail.lycos.fr/services/content/advdetail.jsp?advid=3Dadvprotekon&adv=
svc=3Dadvsecure&TARGETCODE=3DFR_footermail_link"><img src=3D"http://image=
s.lycos-europe.com/m/comc/lycos/cont/security/sm_protekon_transpa.gif"></=
img></a> CaraMail met en oeuvre un nouveau <a href=3D"http://secure.caram=
ail.lycos.fr/services/content/advdetail.jsp?advid=3Dadvprotekon&advsvc=3D=
advsecure&TARGETCODE=3DFR_footermail_link" target=3D"_blank"><font color=3D=
"#CC0000"><b>Concept de S=E9curit=E9 Globale</b></font></a> =E0 partir de=
 1,49 euros par mois</div></body></html>
--=_NextPart_Lycos_67131819176737_ID--



