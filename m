Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OqWKO-0001UY-Us
	for mharc-grub-devel@gnu.org; Tue, 31 Aug 2010 15:17:05 -0400
Received: from [140.186.70.92] (port=34995 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OqWKL-0001TA-Fz
	for grub-devel@gnu.org; Tue, 31 Aug 2010 15:17:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1OqWJy-0005wN-8s
	for grub-devel@gnu.org; Tue, 31 Aug 2010 15:16:42 -0400
Received: from master.dr.deshaw.com ([149.77.227.1]:48070)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1OqWJy-0005wI-4j
	for grub-devel@gnu.org; Tue, 31 Aug 2010 15:16:38 -0400
Received: from winmail.deshaw.com ([149.77.228.32])
	by master.dr.deshaw.com (8.13.8+Sun/8.13.7/2.0.kim.desco.357) with
	ESMTP id o7VJGana018661
	for <grub-devel@gnu.org>; Tue, 31 Aug 2010 15:16:36 -0400 (EDT)
Received: from NYCMBX3.winmail.deshaw.com ([149.77.72.43]) by
	maildrcas1.winmail.deshaw.com ([149.77.228.32]) with mapi;
	Tue, 31 Aug 2010 15:16:35 -0400
From: "Turner, Ian" <Ian.Turner@deshaw.com>
To: "'The development of GNU GRUB'" <grub-devel@gnu.org>
Date: Tue, 31 Aug 2010 15:16:36 -0400
Thread-Topic: status of grub netboot in GRUB2
Thread-Index: ActJP5xEqkhaToy0S7u1HBG3d97V4gAAVkBg
Message-ID: <D1A3B6E525F5F943AB9D12DED819DD5F013EAFE0@NYCMBX3.winmail.deshaw.com>
References: <COL116-W35B5396B6E6649360C79C4A38A0@phx.gbl>
In-Reply-To: <COL116-W35B5396B6E6649360C79C4A38A0@phx.gbl>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: en-US
Content-Type: multipart/alternative;
	boundary="_000_D1A3B6E525F5F943AB9D12DED819DD5F013EAFE0NYCMBX3winmaild_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: RE: status of grub netboot in GRUB2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 31 Aug 2010 19:17:04 -0000

--_000_D1A3B6E525F5F943AB9D12DED819DD5F013EAFE0NYCMBX3winmaild_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Netboot works in grub2, but only using the PXE protocol. If you don't have =
a PXE BIOS on your NIC then you are out of luck.

--Ian

From: grub-devel-bounces+ian.turner=3Ddeshaw.com@gnu.org [mailto:grub-devel=
-bounces+ian.turner=3Ddeshaw.com@gnu.org] On Behalf Of John Lumby
Sent: Tuesday, August 31, 2010 3:06 PM
To: grub-devel@gnu.org
Subject: status of grub netboot in GRUB2

Anyone know if any work is being done on implementing a netboot function in=
to GRUB2 similar to what is available in GRUB1?    I.e.,
   .   supports current network hardware with self-contained drivers
   .  does not require PXE hardware
   .  does not require any other software

I see this article in this forum talking about some plans
http://lists.gnu.org/archive/html/grub-devel/2006-05/msg00058.html

and this one more recently
http://lists.gnu.org/archive/html/grub-devel/2008-01/msg00640.html

-  but they are all years ago ...

Or -  is there any kind of netboot functionality in GRUB2 or being worked o=
n by anyone?

John Lumby

--_000_D1A3B6E525F5F943AB9D12DED819DD5F013EAFE0NYCMBX3winmaild_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">

<head>
<META HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3DGenerator content=3D"Microsoft Word 12 (filtered medium)">
<style>
<!--
 /* Font Definitions */
 @font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
@font-face
	{font-family:Tahoma;
	panose-1:2 11 6 4 3 5 4 4 2 4;}
@font-face
	{font-family:"Lucida Sans Typewriter";
	panose-1:2 11 5 9 3 5 4 3 2 4;}
 /* Style Definitions */
 p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
	margin-bottom:.0001pt;
	font-size:12.0pt;
	font-family:"Times New Roman","serif";}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:blue;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{mso-style-priority:99;
	color:purple;
	text-decoration:underline;}
p
	{mso-style-priority:99;
	mso-margin-top-alt:auto;
	margin-right:0in;
	mso-margin-bottom-alt:auto;
	margin-left:0in;
	font-size:12.0pt;
	font-family:"Times New Roman","serif";}
span.EmailStyle18
	{mso-style-type:personal-reply;
	font-family:"Lucida Sans Typewriter","sans-serif";
	color:green;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-size:10.0pt;}
@page WordSection1
	{size:8.5in 11.0in;
	margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
	{page:WordSection1;}
-->
</style>
<!--[if gte mso 9]><xml>
 <o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
 <o:shapelayout v:ext=3D"edit">
  <o:idmap v:ext=3D"edit" data=3D"1" />
 </o:shapelayout></xml><![endif]-->
</head>

<body lang=3DEN-US link=3Dblue vlink=3Dpurple>

<div class=3DWordSection1>

<p class=3DMsoNormal><font size=3D2 color=3Dgreen face=3D"Lucida Sans Typew=
riter"><span
style=3D'font-size:10.0pt;font-family:"Lucida Sans Typewriter","sans-serif"=
;
color:green'>Netboot works in grub2, but only using the PXE protocol. If yo=
u don&#8217;t
have a PXE BIOS on your NIC then you are out of luck.<o:p></o:p></span></fo=
nt></p>

<p class=3DMsoNormal><font size=3D2 color=3Dgreen face=3D"Lucida Sans Typew=
riter"><span
style=3D'font-size:10.0pt;font-family:"Lucida Sans Typewriter","sans-serif"=
;
color:green'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dgreen face=3D"Lucida Sans Typew=
riter"><span
style=3D'font-size:10.0pt;font-family:"Lucida Sans Typewriter","sans-serif"=
;
color:green'>--Ian<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dgreen face=3D"Lucida Sans Typew=
riter"><span
style=3D'font-size:10.0pt;font-family:"Lucida Sans Typewriter","sans-serif"=
;
color:green'><o:p>&nbsp;</o:p></span></font></p>

<div style=3D'border:none;border-left:solid blue 1.5pt;padding:0in 0in 0in =
4.0pt'>

<div>

<div style=3D'border:none;border-top:solid #B5C4DF 1.0pt;padding:3.0pt 0in =
0in 0in'>

<p class=3DMsoNormal><b><font size=3D2 face=3DTahoma><span style=3D'font-si=
ze:10.0pt;
font-family:"Tahoma","sans-serif";font-weight:bold'>From:</span></font></b>=
<font
size=3D2 face=3DTahoma><span style=3D'font-size:10.0pt;font-family:"Tahoma"=
,"sans-serif"'>
grub-devel-bounces+ian.turner=3Ddeshaw.com@gnu.org
[mailto:grub-devel-bounces+ian.turner=3Ddeshaw.com@gnu.org] <b><span
style=3D'font-weight:bold'>On Behalf Of </span></b>John Lumby<br>
<b><span style=3D'font-weight:bold'>Sent:</span></b> Tuesday, August 31, 20=
10
3:06 PM<br>
<b><span style=3D'font-weight:bold'>To:</span></b> grub-devel@gnu.org<br>
<b><span style=3D'font-weight:bold'>Subject:</span></b> status of grub netb=
oot in
GRUB2<o:p></o:p></span></font></p>

</div>

</div>

<p class=3DMsoNormal><font size=3D3 face=3D"Times New Roman"><span style=3D=
'font-size:
12.0pt'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DTahoma><span style=3D'font-size:=
10.0pt;
font-family:"Tahoma","sans-serif"'>Anyone know if any work is being done on
implementing a netboot function into GRUB2 similar to what is available in
GRUB1?&nbsp;&nbsp;&nbsp; I.e.,&nbsp;&nbsp; <br>
&nbsp;&nbsp; .&nbsp;&nbsp; supports current network hardware with
self-contained drivers<br>
&nbsp;&nbsp; .&nbsp; does not require PXE hardware<br>
&nbsp;&nbsp; .&nbsp; does not require any other software<br>
<br>
I see this article in this forum talking about some plans <br>
http://lists.gnu.org/archive/html/grub-devel/2006-05/msg00058.html<br>
<br>
and this one more recently<br>
http://lists.gnu.org/archive/html/grub-devel/2008-01/msg00640.html<br>
<br>
-&nbsp; but they are all years ago ...<br>
<br>
Or -&nbsp; is there any kind of netboot functionality in GRUB2 or being wor=
ked
on by anyone?<br>
<br>
John Lumby<o:p></o:p></span></font></p>

</div>

</div>

</body>

</html>

--_000_D1A3B6E525F5F943AB9D12DED819DD5F013EAFE0NYCMBX3winmaild_--

