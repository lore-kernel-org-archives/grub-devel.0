Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DGi2B-0006hm-Dg
	for mharc-grub-devel@gnu.org; Wed, 30 Mar 2005 13:35:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DGi29-0006hA-65
	for grub-devel@gnu.org; Wed, 30 Mar 2005 13:35:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DGhzg-00060B-30
	for grub-devel@gnu.org; Wed, 30 Mar 2005 13:32:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DGhzX-0005w4-4d
	for grub-devel@gnu.org; Wed, 30 Mar 2005 13:32:35 -0500
Received: from [194.158.229.33] (helo=mail-fs.sunrise.ch)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DGhhX-000355-DP
	for grub-devel@gnu.org; Wed, 30 Mar 2005 13:13:59 -0500
Received: from perle (62.167.133.41) by mail-fs.sunrise.ch (7.0.042)
	id 422D8D2C007FFF09 for grub-devel@gnu.org;
	Wed, 30 Mar 2005 20:13:58 +0200
Message-ID: <422D8D2C007FFF09@mta-fs-be-04.sunrise.ch> (added by
	postmaster@sunrise.ch)
From: "Nicolas Weidmann" <weidmann@acm.org>
To: <grub-devel@gnu.org>
Date: Wed, 30 Mar 2005 20:13:53 +0200
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_0000_01C53565.00CD7100"
X-Mailer: Microsoft Office Outlook, Build 11.0.5510
Thread-Index: AcU1VDsqxEb0yPGcSAmSjQC0C0iA3Q==
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.2180
Subject: Will there be some memory available below 640Kb for the loaded OS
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
X-List-Received-Date: Wed, 30 Mar 2005 18:35:17 -0000

This is a multi-part message in MIME format.

------=_NextPart_000_0000_01C53565.00CD7100
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hi,

 

I would like to know if the Grub2 will leave some predefined memory area
below the 640Kb?

 

I asked this question long ago for the first version of Grub and got no
positive answer to it.

 

The reason I ask is that I have an OS, in ELF format, that relies on the
physical pages to be loaded and not on the virtual pages.

 

It allows me to have a full ELF executable that has the most part of the
code above 1Mb and that is located above 3Gb in virtual memory.

I also have the SMP boot code below the 640Kb. This SMP boot code has its
virtual pages matching the physical pages.

 

I am interested in using a grub (grub2) but I don't want to mess around.

 

(I know that grub currently does not load executables based on the physical
pages).

 

Will there be an area of those first 640Kb of memory that grub will not use?

 

Thank you,

 

 

Nicolas


------=_NextPart_000_0000_01C53565.00CD7100
Content-Type: text/html;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:o=3D"urn:schemas-microsoft-com:office:office" =
xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns=3D"http://www.w3.org/TR/REC-html40">

<head>
<META HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; =
charset=3Dus-ascii">
<meta name=3DGenerator content=3D"Microsoft Word 11 (filtered medium)">
<style>
<!--
 /* Style Definitions */
 p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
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
	{size:595.3pt 841.9pt;
	margin:70.85pt 70.85pt 70.85pt 70.85pt;}
div.Section1
	{page:Section1;}
-->
</style>

</head>

<body lang=3DFR link=3Dblue vlink=3Dpurple>

<div class=3DSection1>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DFR-CH =
style=3D'font-size:
10.0pt;font-family:Arial'>Hi,<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DFR-CH =
style=3D'font-size:
10.0pt;font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'>I would like to know if the Grub2 will leave =
some
predefined memory area below the 640Kb?<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'>I asked this question long ago for the first =
version
of Grub and got no positive answer to it.<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'>The reason I ask is that I have an OS, in ELF =
format,
that relies on the physical pages to be loaded and not on the virtual =
pages.<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'>It allows me to have a full ELF executable =
that has
the most part of the code above 1Mb and that is located above 3Gb in =
virtual
memory.<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'>I also have the SMP boot code below the 640Kb. =
This
SMP boot code has its virtual pages matching the physical =
pages.<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'>I am interested in using a grub (grub2) but I =
don&#8217;t
want to mess around.<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'>(I know that grub currently does not load =
executables
based on the physical pages).<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'>Will there be an area of those first 640Kb of =
memory that
grub will not use?<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'>Thank you,<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span lang=3DEN-US =
style=3D'font-size:
10.0pt;font-family:Arial'>Nicolas<o:p></o:p></span></font></p>

</div>

</body>

</html>

------=_NextPart_000_0000_01C53565.00CD7100--



