Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1BDaK1-00013P-6d
	for mharc-grub-devel@gnu.org; Tue, 13 Apr 2004 22:40:17 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1BDaJw-00011N-B2
	for grub-devel@gnu.org; Tue, 13 Apr 2004 22:40:12 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1BDaJP-0000qf-8e
	for grub-devel@gnu.org; Tue, 13 Apr 2004 22:40:10 -0400
Received: from [12.25.1.128] (helo=gtfw2.enterasys.com)
	by monty-python.gnu.org with esmtp (Exim 4.30) id 1BDaJO-0000qL-KS
	for grub-devel@gnu.org; Tue, 13 Apr 2004 22:39:38 -0400
Received: from NHROCAVG2.ets.enterasys.com (nhrocavg2.enterasys.com
	[134.141.79.124])
	by gtfw2.enterasys.com (0.25.1/8.12.6) with ESMTP id i3E2dbTD003123
	for <grub-devel@gnu.org>; Tue, 13 Apr 2004 22:39:37 -0400 (EDT)
Received: from NHROCCNC1.ets.enterasys.com ([134.141.79.124]) by
	134.141.79.124 with InterScan Messaging Security Suite;
	Tue, 13 Apr 2004 22:39:37 -0400
Received: from source ([134.141.77.90]) by host ([134.141.79.124]) with SMTP; 
	Tue, 13 Apr 2004 22:39:37 -0400
Received: from maandmbx1 ([134.141.93.30]) by NHROCCNC1.ets.enterasys.com with
	Microsoft SMTPSVC(5.0.2195.6713); Tue, 13 Apr 2004 22:39:37 -0400
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01C421C9.BA817F05"
X-MimeOLE: Produced By Microsoft Exchange V6.5.6944.0
Date: Tue, 13 Apr 2004 22:39:37 -0400
Message-ID: <C28780ABC637504896EB86B4FB75FFBF98C0D5@MAANDMBX1.ets.enterasys.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: grub fails to tftp a file with more than 64K blocks
Thread-Index: AcQhybqX46GWaaUERGa68FWc+Y/V3w==
From: "Guzovsky, Eduard" <eguzovsk@enterasys.com>
To: <grub-devel@gnu.org>
X-OriginalArrivalTime: 14 Apr 2004 02:39:37.0741 (UTC)
	FILETIME=[BAAF4BD0:01C421C9]
X-pstn-version: pmps:sps_win32_1_1_0c1 pase:2.5
X-pstn-levels: (C:78.1961 M:99.4056 P:95.9108 R:95.9108 S:72.9269 )
X-pstn-settings: 4 (0.2500:0.7500) p:13 m:13 C:14 r:13
X-pstn-addresses: from <eguzovsk@enterasys.com> forward (org good) 
Subject: grub fails to tftp a file with more than 64K blocks
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 14 Apr 2004 02:40:13 -0000

This is a multi-part message in MIME format.

------_=_NextPart_001_01C421C9.BA817F05
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Grub version 0.94 with (or without) "grub-0[1].94-diskless-1.patch"
fails to tftp a file with more than 64K blocks. Bellow is a fix. Note
that the bug exists in buf_fill() function.=20

"grub-0[1].94-diskless-1.patch" has identical code in tftp_file_read()
function which does not have this problem.

=20

-Ed

=20

=20

*** grub-0.94/netboot/fsys_tftp.c   Tue Apr 13 15:48:25 2004

--- grub-0.94.orig/netboot/fsys_tftp.c Thu Apr 8 15:45:37 2004

***************

*** 375,381 ****

      /* Neither TFTP_OACK nor TFTP_DATA.  */

      break;

 =20

!     if ((block || bcounter) && (block !=3D (unsigned short)(prevblock =
+
1)))

      /* Block order should be continuous */

      tp.u.ack.block =3D htons (block =3D prevblock);

       =20

--- 375,381 ----

      /* Neither TFTP_OACK nor TFTP_DATA.  */

      break;

 =20

!     if ((block || bcounter) && (block !=3D prevblock + 1))

      /* Block order should be continuous */

      tp.u.ack.block =3D htons (block =3D prevblock);

       =20


------_=_NextPart_001_01C421C9.BA817F05
Content-Type: text/html;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:o=3D"urn:schemas-microsoft-com:office:office" =
xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns=3D"http://www.w3.org/TR/REC-html40">

<head>
<meta http-equiv=3DContent-Type content=3D"text/html; =
charset=3Dus-ascii">
<meta name=3DGenerator content=3D"Microsoft Word 11 (filtered medium)">
<style>
<!--
 /* Style Definitions */
 p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
	margin-bottom:.0001pt;
	font-size:12.0pt;
	font-family:"Times New Roman";}
a:link, span.MsoHyperlink
	{color:blue;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{color:purple;
	text-decoration:underline;}
span.EmailStyle17
	{mso-style-type:personal-compose;
	font-family:Arial;
	color:windowtext;}
@page Section1
	{size:8.5in 11.0in;
	margin:1.0in 1.25in 1.0in 1.25in;}
div.Section1
	{page:Section1;}
-->
</style>

</head>

<body lang=3DEN-US link=3Dblue vlink=3Dpurple>

<div class=3DSection1>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;
font-family:Arial'>Grub version 0.94 with (or without) =
&#8220;grub-0[1].94-diskless-1.patch&#8221;
fails to tftp a file with more than 64K blocks. Bellow is a fix. Note =
that the
bug exists in buf_fill() function. <o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;
font-family:Arial'>&#8220;grub-0[1].94-diskless-1.patch&#8221; has =
identical
code in tftp_file_read() function which does not have this =
problem.<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;
font-family:Arial'>-Ed<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>*** grub-0.94/netboot/fsys_tftp.c&nbsp;&nbsp; =
Tue
Apr 13 15:48:25 2004<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>--- grub-0.94.orig/netboot/fsys_tftp.c Thu =
Apr 8
15:45:37 2004<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>***************<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>*** 375,381 ****<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>&nbsp; &nbsp;&nbsp;&nbsp; /* Neither =
TFTP_OACK nor
TFTP_DATA.&nbsp; */<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>&nbsp; &nbsp;&nbsp;&nbsp; =
break;<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>&nbsp; <o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>!&nbsp;&nbsp;&nbsp;&nbsp; if ((block || =
bcounter)
&amp;&amp; (block !=3D (unsigned short)(prevblock + =
1)))<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>&nbsp; &nbsp;&nbsp;&nbsp; /* Block order =
should be
continuous */<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>&nbsp; &nbsp;&nbsp;&nbsp; tp.u.ack.block =3D =
htons
(block =3D prevblock);<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =
<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>--- 375,381 ----<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>&nbsp; &nbsp;&nbsp;&nbsp; /* Neither =
TFTP_OACK nor
TFTP_DATA.&nbsp; */<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>&nbsp; &nbsp;&nbsp;&nbsp; =
break;<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>&nbsp; <o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>!&nbsp;&nbsp;&nbsp;&nbsp; if ((block || =
bcounter)
&amp;&amp; (block !=3D prevblock + 1))<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>&nbsp; &nbsp;&nbsp;&nbsp; /* Block order =
should be
continuous */<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Courier New"><span =
style=3D'font-size:10.0pt;
font-family:"Courier New"'>&nbsp; &nbsp;&nbsp;&nbsp; tp.u.ack.block =3D =
htons
(block =3D prevblock);<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;
font-family:Arial'>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =
<o:p></o:p></span></font></p>

</div>

</body>

</html>

------_=_NextPart_001_01C421C9.BA817F05--


