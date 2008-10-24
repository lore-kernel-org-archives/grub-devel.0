Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KtQUF-0000QC-Sr
	for mharc-grub-devel@gnu.org; Fri, 24 Oct 2008 13:30:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KtQUD-0000MG-Nk
	for grub-devel@gnu.org; Fri, 24 Oct 2008 13:30:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KtQUB-0000J0-Un
	for grub-devel@gnu.org; Fri, 24 Oct 2008 13:30:09 -0400
Received: from [199.232.76.173] (port=58442 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KtQUB-0000Id-R0
	for grub-devel@gnu.org; Fri, 24 Oct 2008 13:30:07 -0400
Received: from mu-out-0910.google.com ([209.85.134.191]:36326)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jjscampos@gmail.com>) id 1KtQUA-000850-RJ
	for grub-devel@gnu.org; Fri, 24 Oct 2008 13:30:07 -0400
Received: by mu-out-0910.google.com with SMTP id i2so683415mue.6
	for <grub-devel@gnu.org>; Fri, 24 Oct 2008 10:30:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:from:to:subject:date
	:message-id:mime-version:content-type:x-mailer:thread-index
	:content-language;
	bh=2QVTkrKQfl3jqaW63BAtZFpz4FRY/7ewmpq/85AX1aQ=;
	b=JqVFROyZE1A9K5A6PmbDdI0JPG+v5Hr2adaI7HAYtbsccZD7wu1AjiCth2tC037ydi
	D2356VL0qMc148cX2UObfm+TZqL74A9Ahp0sn1dEDBAnQHCS3tegTVlcJ9wwsOEzSLGg
	hg6QxFIUora20Anl/RiJ9N5I+YrF1OURXz94U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=from:to:subject:date:message-id:mime-version:content-type:x-mailer
	:thread-index:content-language;
	b=Mhj+EPBcDduU95foA5peVLtKxucvI38vFD7MwMoEJyEhyyAyFBpVtKBMaGJ4a6pBgw
	LsMGit0KkrMVjMfDAHFkSnnU+r22U62nQYNmrRF51whgPJrRgcow0b+ExXcB9MQ+AZAF
	wCp8FDdx9WKzOsgFrsNlsl3MXg9QPIFS1NWm4=
Received: by 10.181.146.14 with SMTP id y14mr992006bkn.16.1224869404818;
	Fri, 24 Oct 2008 10:30:04 -0700 (PDT)
Received: from posto1e113 (fw-priv.eseig.wan.ipp.pt [193.136.56.222])
	by mx.google.com with ESMTPS id 12sm971563fgg.0.2008.10.24.10.30.01
	(version=SSLv3 cipher=RC4-MD5); Fri, 24 Oct 2008 10:30:02 -0700 (PDT)
From: =?iso-8859-1?Q?Jos=E9_Campos?= <jjscampos@gmail.com>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Fri, 24 Oct 2008 18:36:25 +0100
Message-ID: <000001c935ff$0b612be0$222383a0$@com>
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_0001_01C93607.6D2593E0"
X-Mailer: Microsoft Office Outlook 12.0
Thread-Index: Ack1/wlZJxvrFtUBS62M9cGTXCaTBw==
Content-Language: pt
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Can't Load image with background_image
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
X-List-Received-Date: Fri, 24 Oct 2008 17:30:10 -0000

Esta é uma mensagem com várias partes no formato MIME.

------=_NextPart_000_0001_01C93607.6D2593E0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

                Hello, all

=20

                I already can load a pff font file.

=20

                But can not load any image (png or tga). Even if I press =
=91c=92
on grub boot start and enter the lines my self, I receive the following =
:

                                Error: No video mode activated

                When I try: background_image /grub/ESEIG.png

=20

                Follow all the command inserted on grub Minimal =
BASH-like
line editor:

      font /grub/unifont.pff

      set gfxmode=3D640x400

insmod gfxterm

insmod vbe

insmod png

terminal gfxterm

=20

                background_image /grub/ESEIG.png  =E7 error where

=20

=20

                Many thanks. Nice weekend to all.

=20

                Jos=E9 Campos


------=_NextPart_000_0001_01C93607.6D2593E0
Content-Type: text/html;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" =
xmlns:o=3D"urn:schemas-microsoft-com:office:office" =
xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" =
xmlns=3D"http://www.w3.org/TR/REC-html40">

<head>
<meta http-equiv=3DContent-Type content=3D"text/html; =
charset=3Diso-8859-1">
<meta name=3DGenerator content=3D"Microsoft Word 12 (filtered medium)">
<style>
<!--
 /* Font Definitions */
 @font-face
	{font-family:Wingdings;
	panose-1:5 0 0 0 0 0 0 0 0 0;}
@font-face
	{font-family:Wingdings;
	panose-1:5 0 0 0 0 0 0 0 0 0;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
@font-face
	{font-family:Consolas;
	panose-1:2 11 6 9 2 2 4 3 2 4;}
 /* Style Definitions */
 p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
	margin-bottom:.0001pt;
	font-size:11.0pt;
	font-family:"Calibri","sans-serif";}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:blue;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{mso-style-priority:99;
	color:purple;
	text-decoration:underline;}
p.MsoPlainText, li.MsoPlainText, div.MsoPlainText
	{mso-style-priority:99;
	mso-style-link:"Texto simples Car=E1cter";
	margin:0cm;
	margin-bottom:.0001pt;
	font-size:10.5pt;
	font-family:Consolas;}
span.EstiloCorreioElectrnico17
	{mso-style-type:personal-compose;
	font-family:"Calibri","sans-serif";
	color:windowtext;}
span.TextosimplesCarcter
	{mso-style-name:"Texto simples Car=E1cter";
	mso-style-priority:99;
	mso-style-link:"Texto simples";
	font-family:Consolas;}
.MsoChpDefault
	{mso-style-type:export-only;}
@page Section1
	{size:612.0pt 792.0pt;
	margin:70.85pt 3.0cm 70.85pt 3.0cm;}
div.Section1
	{page:Section1;}
-->
</style>
<!--[if gte mso 9]><xml>
 <o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
 <o:shapelayout v:ext=3D"edit">
  <o:idmap v:ext=3D"edit" data=3D"1" />
 </o:shapelayout></xml><![endif]-->
</head>

<body lang=3DPT link=3Dblue vlink=3Dpurple>

<div class=3DSection1>

<p class=3DMsoNormal>=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =
Hello, all<o:p></o:p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

<p class=3DMsoNormal>=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 <span =
lang=3DEN-US>I already can load a pff
font file.<o:p></o:p></span></p>

<p class=3DMsoNormal><span lang=3DEN-US><o:p>&nbsp;</o:p></span></p>

<p class=3DMsoNormal><span =
lang=3DEN-US>=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 But can not =
load any image
(png or tga). Even if I press &#8216;c&#8217; on grub boot start and =
enter the
lines my self, I receive the following :<o:p></o:p></span></p>

<p class=3DMsoNormal><span =
lang=3DEN-US>=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 Error: No
video mode activated<o:p></o:p></span></p>

<p class=3DMsoNormal><span =
lang=3DEN-US>=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 When I try:
background_image /grub/ESEIG.png<o:p></o:p></span></p>

<p class=3DMsoNormal><span lang=3DEN-US><o:p>&nbsp;</o:p></span></p>

<p class=3DMsoNormal><span =
lang=3DEN-US>=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 Follow all =
the command
inserted on grub Minimal BASH-like line editor:<o:p></o:p></span></p>

<p class=3DMsoPlainText><span lang=3DEN-US>=A0=A0=A0=A0=A0 font =
/grub/unifont.pff<o:p></o:p></span></p>

<p class=3DMsoPlainText><span lang=3DEN-US>=A0 =A0=A0=A0 set =
gfxmode=3D640x400<o:p></o:p></span></p>

<p class=3DMsoPlainText style=3D'text-indent:35.4pt'><span =
lang=3DEN-US>insmod
gfxterm<o:p></o:p></span></p>

<p class=3DMsoPlainText style=3D'text-indent:35.4pt'><span =
lang=3DEN-US>insmod vbe<o:p></o:p></span></p>

<p class=3DMsoPlainText style=3D'text-indent:35.4pt'><span =
lang=3DEN-US>insmod png<o:p></o:p></span></p>

<p class=3DMsoPlainText style=3D'text-indent:35.4pt'>terminal =
gfxterm<o:p></o:p></p>

<p class=3DMsoNormal><span lang=3DEN-US><o:p>&nbsp;</o:p></span></p>

<p class=3DMsoNormal><span =
lang=3DEN-US>=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =
background_image /grub/ESEIG.png=A0
</span><span lang=3DEN-US =
style=3D'font-family:Wingdings'>=E7</span><span lang=3DEN-US>
error where<o:p></o:p></span></p>

<p class=3DMsoNormal><span lang=3DEN-US><o:p>&nbsp;</o:p></span></p>

<p class=3DMsoNormal><span lang=3DEN-US><o:p>&nbsp;</o:p></span></p>

<p class=3DMsoNormal><span =
lang=3DEN-US>=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 Many thanks. =
Nice weekend
to all.<o:p></o:p></span></p>

<p class=3DMsoNormal><span lang=3DEN-US><o:p>&nbsp;</o:p></span></p>

<p class=3DMsoNormal><span =
lang=3DEN-US>=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 Jos=E9 =
Campos<o:p></o:p></span></p>

</div>

</body>

</html>

------=_NextPart_000_0001_01C93607.6D2593E0--



