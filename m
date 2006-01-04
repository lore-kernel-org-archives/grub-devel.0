Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Eu675-0003Er-Jf
	for mharc-grub-devel@gnu.org; Wed, 04 Jan 2006 05:43:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Eu64E-0002zf-RW
	for grub-devel@gnu.org; Wed, 04 Jan 2006 05:40:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Eu5xo-0002Gr-R5
	for grub-devel@gnu.org; Wed, 04 Jan 2006 05:34:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Eu5lz-0000qd-09
	for grub-devel@gnu.org; Wed, 04 Jan 2006 05:21:39 -0500
Received: from [194.90.9.27] (helo=mxout4.netvision.net.il)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Eu5nM-0006Zf-89
	for grub-devel@gnu.org; Wed, 04 Jan 2006 05:23:04 -0500
Received: from srv2003.bladefusion.com ([212.143.53.202])
	by mxout4.netvision.net.il
	(Sun Java System Messaging Server 6.1 HotFix 0.11 (built Jan 28 2005))
	with ESMTP id <0ISK003S4CMZ9QE0@mxout4.netvision.net.il> for
	grub-devel@gnu.org; Wed, 04 Jan 2006 12:18:50 +0200 (IST)
Date: Wed, 04 Jan 2006 12:22:26 +0200
From: Rudy Attias <RudyA@bladefusion.com>
To: grub-devel@gnu.org
Message-id: <D9CA1D9A8AF4F04D991B766E04D8260613DDDC@srv2003.bladefusion.com>
MIME-version: 1.0
X-MIMEOLE: Produced By Microsoft Exchange V6.5.7226.0
Content-type: multipart/alternative;
	boundary="Boundary_(ID_d20QqBRmfXBV/g6aqx1ySA)"
Content-class: urn:content-classes:message
Thread-topic: Disk controler driver.
Thread-index: AcYRGLtb/lF+f3YQQzeetRo28fU1dA==
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Subject: Disk controler driver.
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
X-List-Received-Date: Wed, 04 Jan 2006 10:43:18 -0000

This is a multi-part message in MIME format.

--Boundary_(ID_d20QqBRmfXBV/g6aqx1ySA)
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7BIT

Hey All, 

 

My name is Rudy and I'm very interested in the grub development, I have
a few questions that I guess will be best answered in this mailing
group. I'm interested in booting from the network using pxegrub which
right now work great for me.I'm using the tg3 driver on IBM
bladecenters(I even upgraded the driver to the latest from etherboot),
but I have another requirement, when the bootloader boot from the
network I would like to choose an OS that reside on fiber channel (could
be any lun, not only 0) Do you think it is doable? As I'm new to the
project and it will take me some time to learn the code I was wondering
if it can be implemented by inserting the drivers needed for the FC card
and loading it like I load the network drivers... your input will much
appreciated,

 

Rudy Attias

 

P.S 

 

All development of course will be posted to the main grub development
:-)

 


--Boundary_(ID_d20QqBRmfXBV/g6aqx1ySA)
Content-type: text/html; charset=us-ascii
Content-transfer-encoding: 7BIT

<html xmlns:o="urn:schemas-microsoft-com:office:office" xmlns:w="urn:schemas-microsoft-com:office:word" xmlns="http://www.w3.org/TR/REC-html40">

<head>
<meta http-equiv=Content-Type content="text/html; charset=us-ascii">
<meta name=Generator content="Microsoft Word 11 (filtered medium)">
<style>
<!--
 /* Font Definitions */
 @font-face
	{font-family:Wingdings;
	panose-1:5 0 0 0 0 0 0 0 0 0;}
 /* Style Definitions */
 p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
	margin-bottom:.0001pt;
	text-align:right;
	direction:rtl;
	unicode-bidi:embed;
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
	{size:595.3pt 841.9pt;
	margin:72.0pt 90.0pt 72.0pt 90.0pt;}
div.Section1
	{page:Section1;}
-->
</style>

</head>

<body lang=EN-US link=blue vlink=purple>

<div class=Section1 dir=RTL>

<p class=MsoNormal dir=LTR style='text-align:left;direction:ltr;unicode-bidi:
embed'><font size=2 face=Arial><span style='font-size:10.0pt;font-family:Arial'>Hey
All, <o:p></o:p></span></font></p>

<p class=MsoNormal dir=LTR style='text-align:left;direction:ltr;unicode-bidi:
embed'><font size=2 face=Arial><span style='font-size:10.0pt;font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=MsoNormal dir=LTR style='text-align:left;direction:ltr;unicode-bidi:
embed'><font size=2 face=Arial><span style='font-size:10.0pt;font-family:Arial'>My
name is Rudy and I'm very interested in the grub development, I have a few
questions that I guess will be best answered in this mailing group. I'm
interested in booting from the network using pxegrub which right now work great
for me.I'm using the tg3 driver on IBM bladecenters(I even upgraded the driver
to the latest from etherboot), but I have another requirement, when the
bootloader boot from the network I would like to choose an OS that reside on fiber
channel (could be any lun, not only 0) Do you think it is doable? As I'm new to
the project and it will take me some time to learn the code I was wondering if
it can be implemented by inserting the drivers needed for the FC card and
loading it like I load the network drivers&#8230; your input will much appreciated,<o:p></o:p></span></font></p>

<p class=MsoNormal dir=LTR style='text-align:left;direction:ltr;unicode-bidi:
embed'><font size=2 face=Arial><span style='font-size:10.0pt;font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=MsoNormal dir=LTR style='text-align:left;direction:ltr;unicode-bidi:
embed'><font size=2 face=Arial><span style='font-size:10.0pt;font-family:Arial'>Rudy
Attias<o:p></o:p></span></font></p>

<p class=MsoNormal dir=LTR style='text-align:left;direction:ltr;unicode-bidi:
embed'><font size=2 face=Arial><span style='font-size:10.0pt;font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=MsoNormal dir=LTR style='text-align:left;direction:ltr;unicode-bidi:
embed'><font size=2 face=Arial><span style='font-size:10.0pt;font-family:Arial'>P.S
<o:p></o:p></span></font></p>

<p class=MsoNormal dir=LTR style='text-align:left;direction:ltr;unicode-bidi:
embed'><font size=2 face=Arial><span style='font-size:10.0pt;font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=MsoNormal dir=LTR style='text-align:left;direction:ltr;unicode-bidi:
embed'><font size=2 face=Arial><span style='font-size:10.0pt;font-family:Arial'>All
development of course will be posted to the main grub development </span></font><font
size=2 face=Wingdings><span style='font-size:10.0pt;font-family:Wingdings'>J</span></font><font
size=2 face=Arial><span style='font-size:10.0pt;font-family:Arial'><o:p></o:p></span></font></p>

<p class=MsoNormal dir=LTR style='text-align:left;direction:ltr;unicode-bidi:
embed'><font size=2 face=Arial><span style='font-size:10.0pt;font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

</div>

</body>

</html>

--Boundary_(ID_d20QqBRmfXBV/g6aqx1ySA)--


