Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LLCrG-0007kq-66
	for mharc-grub-devel@gnu.org; Fri, 09 Jan 2009 03:36:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LLCrE-0007j2-CJ
	for grub-devel@gnu.org; Fri, 09 Jan 2009 03:36:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LLCrD-0007gh-59
	for grub-devel@gnu.org; Fri, 09 Jan 2009 03:36:43 -0500
Received: from [199.232.76.173] (port=60534 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LLCrC-0007ga-WB
	for grub-devel@gnu.org; Fri, 09 Jan 2009 03:36:43 -0500
Received: from mx20.gnu.org ([199.232.41.8]:29125)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <ZToufie@metropolitan.co.za>)
	id 1LLCrC-0000oo-Lg
	for grub-devel@gnu.org; Fri, 09 Jan 2009 03:36:42 -0500
Received: from delivery.imcf.co.za ([196.30.14.14] helo=imcfds4.imcf.co.za)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ZToufie@metropolitan.co.za>) id 1LLCrA-00020h-Ei
	for grub-devel@gnu.org; Fri, 09 Jan 2009 03:36:41 -0500
Received: from MailVault ([192.168.2.52]) by imcfds4.imcf.co.za with Microsoft
	SMTPSVC(6.0.3790.0); Fri, 9 Jan 2009 09:36:05 +0200
Received: from 8260-7.imcf.co.za ([192.168.1.1]) by imcfmva22.imcf.co.za with
	Microsoft SMTPSVC(6.0.3790.3959); Fri, 9 Jan 2009 09:35:41 +0200
X-AuditID: c0a80437-aa940bb0000004b3-eb-4967fd36a2bd
Received: from pdcsmtp02.site (unknown [196.30.250.50])
	by 8260-7.imcf.co.za (Symantec Mail Security) with ESMTP id 522AE55800A
	for <grub-devel@gnu.org>; Sat, 10 Jan 2009 03:43:18 +0200 (CAT)
Received: from PDCEXC04.za.metgroup.biz ([10.1.7.171])
	by pdcsmtp02.site (8.14.3/8.14.3/SuSE Linux 0.8) with ESMTP id
	n097ZhT8013885
	for <grub-devel@gnu.org>; Fri, 9 Jan 2009 09:35:44 +0200
Received: from pdcexc03.za.metgroup.biz ([10.1.7.170]) by
	PDCEXC04.za.metgroup.biz with Microsoft SMTPSVC(6.0.3790.1830); 
	Fri, 9 Jan 2009 09:35:43 +0200
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01C9722C.E0D89BC1"
X-MimeOLE: Produced By Microsoft Exchange V6.5
Date: Fri, 9 Jan 2009 09:35:43 +0200
Message-ID: <423152529E588A45B3BAA14B3553CFA602ADA893@pdcexc03.za.metgroup.biz>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: Contributing/Testing gfxmenu on x86_64 Fedora 10
Thread-Index: AclyLOELMR8NbfDDR3q+KXb3Eaiz3g==
From: "Zahir Toufie" <ZToufie@metropolitan.co.za>
To: <grub-devel@gnu.org>
X-OriginalArrivalTime: 09 Jan 2009 07:35:43.0483 (UTC)
	FILETIME=[E0F1A4B0:01C9722C]
X-Brightmail-Tracker: AAAAAg0iiY0NIpHr
X-detected-kernel: by mx20.gnu.org: Windows 2000 SP4, XP SP1+
X-Greylist: delayed 3407 seconds by postgrey-1.27 at nadesico;
	Fri, 09 Jan 2009 03:36:38 EST
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Contributing/Testing gfxmenu on x86_64 Fedora 10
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
X-List-Received-Date: Fri, 09 Jan 2009 08:36:44 -0000

This is a multi-part message in MIME format.

------_=_NextPart_001_01C9722C.E0D89BC1
Content-Type: text/plain;
	charset="us-ascii"
content-transfer-encoding: quoted-printable

Hello from Cape Town, South Africa,

 

I've been following the grub 2 dev for about a month now and have been
hacking and testing Colin's gfxmenu code on my system which is an x86_64
based Fedora 10 installation using an ATI HD 2400 XT video card.

 

I'd like to contribute fixes/enhancements, concentrating on the gfxmenu
side of things, but my contributions will not be limted to that area as
I have discovered other problems, e.g. getting vbe (1680x1050x32) modes
to work, etc. 

 

I do understand that Colin's gfxmenu code has'nt been committed as yet,
but for now would anyone mind if I started testing and contributing code
towards that area?

 

Regards

 

Zahir Toufie

 

 

 

 


This message is subject to Metropolitans disclaimer pertaining to electronic=
 communications. To view the disclaimer please visit http://www.metropolitan=
.co.za/disclaimer.asp 

------_=_NextPart_001_01C9722C.E0D89BC1
Content-Type: text/html;
	charset="us-ascii"
content-transfer-encoding: quoted-printable

<html xmlns:o=3D"urn:schemas-microsoft-com:office:office" xmlns:w=3D"urn:sch=
emas-microsoft-com:office:word" xmlns:st1=3D"urn:schemas-microsoft-com:offic=
e:smarttags" xmlns=3D"http://www.w3.org/TR/REC-html40">

<head>
<meta http-equiv=3DContent-Type content=3D"text/html; charset=3Dus-ascii">
<meta name=3DGenerator content=3D"Microsoft Word 11 (filtered medium)">
<o:SmartTagType namespaceuri=3D"urn:schemas-microsoft-com:office:smarttags"
 name=3D"country-region"/>
<o:SmartTagType namespaceuri=3D"urn:schemas-microsoft-com:office:smarttags"
 name=3D"City"/>
<o:SmartTagType namespaceuri=3D"urn:schemas-microsoft-com:office:smarttags"
 name=3D"place"/>
<!--[if !mso]>
<style>
st1\:*{behavior:url(#default#ieooui) }
</style>
<![endif]-->
<style>
<!--
 /* Style Definitions */
 p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0mm;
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
	{size:612.0pt 792.0pt;
	margin:72.0pt 90.0pt 72.0pt 90.0pt;}
div.Section1
	{page:Section1;}
-->
</style>

</head>

<body lang=3DEN-US link=3Dblue vlink=3Dpurple>

<div class=3DSection1>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:10=
.0pt;
font-family:Arial'>Hello from <st1:place w:st=3D"on"><st1:City w:st=3D"on">C=
ape
  Town</st1:City>, <st1:country-region w:st=3D"on">South Africa</st1:country=
-region></st1:place>,<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:10=
.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:10=
.0pt;
font-family:Arial'>I&#8217;ve been following the grub 2 dev for about a mont=
h
now and have been hacking and testing Colin&#8217;s gfxmenu code on my syste=
m
which is an x86_64 based Fedora 10 installation using an ATI HD 2400 XT vide=
o
card.<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:10=
.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:10=
.0pt;
font-family:Arial'>I&#8217;d like to contribute fixes/enhancements,
concentrating on the gfxmenu side of things, but my contributions will not b=
e
limted to that area as I have discovered other problems, e.g. getting vbe
(1680x1050x32) modes to work, etc. <o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:10=
.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:10=
.0pt;
font-family:Arial'>I do understand that Colin&#8217;s gfxmenu code has&#8217=
;nt
been committed as yet, but for now would anyone mind if I started testing an=
d
contributing code towards that area?<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:10=
.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:10=
.0pt;
font-family:Arial'>Regards<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:10=
.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:10=
.0pt;
font-family:Arial'>Zahir Toufie<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:10=
.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:10=
.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:10=
.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span style=3D'font-size:10=
.0pt;
font-family:Arial'>&nbsp;<o:p></o:p></span></font></p>

</div>

<p>This message is subject to Metropolitans disclaimer pertaining to electro=
nic communications. To view the disclaimer please visit http://www.metropoli=
tan.co.za/disclaimer.asp </p>
</body>

</html>

------_=_NextPart_001_01C9722C.E0D89BC1--




