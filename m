Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RXyBq-00062S-9J
	for mharc-grub-devel@gnu.org; Tue, 06 Dec 2011 11:48:22 -0500
Received: from eggs.gnu.org ([140.186.70.92]:33192)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kent.loving@boeing.com>) id 1RXyBi-000607-Uz
	for Grub-devel@gnu.org; Tue, 06 Dec 2011 11:48:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kent.loving@boeing.com>) id 1RXyBh-0002Ah-Qj
	for Grub-devel@gnu.org; Tue, 06 Dec 2011 11:48:14 -0500
Received: from stl-smtpout-01.boeing.com ([130.76.96.56]:36784)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kent.loving@boeing.com>) id 1RXyBh-0002AP-LV
	for Grub-devel@gnu.org; Tue, 06 Dec 2011 11:48:13 -0500
Received: from slb-av-01.boeing.com (slb-av-01.boeing.com [129.172.13.4])
	by stl-smtpout-01.ns.cs.boeing.com (8.14.4/8.14.4/8.14.4/SMTPOUT) with
	ESMTP id pB6GmAwv000907
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <Grub-devel@gnu.org>; Tue, 6 Dec 2011 10:48:20 -0600 (CST)
Received: from slb-av-01.boeing.com (localhost [127.0.0.1])
	by slb-av-01.boeing.com (8.14.4/8.14.4/DOWNSTREAM_RELAY) with ESMTP id
	pB6Glv49028735
	for <Grub-devel@gnu.org>; Tue, 6 Dec 2011 08:47:58 -0800 (PST)
Received: from XCH-NWHT-08.nw.nos.boeing.com (xch-nwht-08.nw.nos.boeing.com
	[130.247.25.112])
	by slb-av-01.boeing.com (8.14.4/8.14.4/UPSTREAM_RELAY) with ESMTP id
	pB6GlvBv028720
	(version=TLSv1/SSLv3 cipher=RC4-MD5 bits=128 verify=OK)
	for <Grub-devel@gnu.org>; Tue, 6 Dec 2011 08:47:57 -0800 (PST)
Received: from XCH-NW-08V.nw.nos.boeing.com ([130.247.25.89]) by
	XCH-NWHT-08.nw.nos.boeing.com ([130.247.25.112]) with mapi;
	Tue, 6 Dec 2011 08:47:57 -0800
From: "Loving, Kent" <kent.loving@boeing.com>
To: "Grub-devel@gnu.org" <Grub-devel@gnu.org>
Date: Tue, 6 Dec 2011 08:47:55 -0800
Subject: does the chainloader command ever return?
Thread-Topic: does the chainloader command ever return?
Thread-Index: Acy0Ns2cbsULrVV0TQCoxtTWFe1f/A==
Message-ID: <CDEDD3F85588BD4DA6850F876161950B4C7C5FF267@XCH-NW-08V.nw.nos.boeing.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: en-US
Content-Type: multipart/alternative;
	boundary="_000_CDEDD3F85588BD4DA6850F876161950B4C7C5FF267XCHNW08Vnwnos_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Solaris 9.1
X-Received-From: 130.76.96.56
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 06 Dec 2011 16:48:20 -0000

--_000_CDEDD3F85588BD4DA6850F876161950B4C7C5FF267XCHNW08Vnwnos_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

In all the grub config files I've scanned, chainloader is always the last c=
ommand, which makes sense. But if there is an error in starting the chain l=
oad, does chainloader return with some error code?

I want a dual-boot system (windows XP/linux) that normally boots the window=
s XP partition, but if that partition is not yet loaded or horribly corrupt=
ed, I want grub to automatically boot the other (linux) partition.


Kent Loving
425-315-3043 (cell)
206-544-8038 (desk)

--_000_CDEDD3F85588BD4DA6850F876161950B4C7C5FF267XCHNW08Vnwnos_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40"><head><meta http-equiv=3DContent-Type content=
=3D"text/html; charset=3Dus-ascii"><meta name=3DGenerator content=3D"Micros=
oft Word 12 (filtered medium)"><style><!--
/* Font Definitions */
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
@font-face
	{font-family:Ravie;
	panose-1:4 4 8 5 5 8 9 2 6 2;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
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
span.EmailStyle17
	{mso-style-type:personal-compose;
	font-family:"Calibri","sans-serif";
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;}
@page WordSection1
	{size:8.5in 11.0in;
	margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
	{page:WordSection1;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]--></head><body lang=3DEN-US link=3Dblue vli=
nk=3Dpurple><div class=3DWordSection1><p class=3DMsoNormal>In all the grub =
config files I&#8217;ve scanned, chainloader is always the last command, wh=
ich makes sense. But if there is an error in starting the chain load, does =
chainloader return with some error code?<o:p></o:p></p><p class=3DMsoNormal=
><o:p>&nbsp;</o:p></p><p class=3DMsoNormal>I want a dual-boot system (windo=
ws XP/linux) that normally boots the windows XP partition, but if that part=
ition is not yet loaded or horribly corrupted, I want grub to automatically=
 boot the other (linux) partition.<o:p></o:p></p><p class=3DMsoNormal><o:p>=
&nbsp;</o:p></p><p class=3DMsoNormal><span style=3D'font-size:12.0pt;font-f=
amily:"Times New Roman","serif"'><o:p>&nbsp;</o:p></span></p><p class=3DMso=
Normal><span style=3D'font-size:12.0pt;font-family:Ravie;color:fuchsia'>Ken=
t Loving</span><span style=3D'font-size:12.0pt;font-family:"Times New Roman=
","serif"'> <br></span><span style=3D'font-size:12.0pt;font-family:Ravie;co=
lor:fuchsia'>425-315-3043 (cell)</span><span style=3D'font-size:12.0pt;font=
-family:"Times New Roman","serif"'> <br></span><span style=3D'font-size:12.=
0pt;font-family:Ravie;color:fuchsia'>206-544-8038 (desk)</span><span style=
=3D'font-size:12.0pt;font-family:"Times New Roman","serif"'> </span><o:p></=
o:p></p></div></body></html>=

--_000_CDEDD3F85588BD4DA6850F876161950B4C7C5FF267XCHNW08Vnwnos_--

