Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RDpEF-0004kG-Bm
	for mharc-grub-devel@gnu.org; Tue, 11 Oct 2011 23:11:35 -0400
Received: from eggs.gnu.org ([140.186.70.92]:52921)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julio.cruz@smartmatic.com>) id 1RDpEC-0004k3-Gj
	for grub-devel@gnu.org; Tue, 11 Oct 2011 23:11:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julio.cruz@smartmatic.com>) id 1RDpEB-0004iv-Hy
	for grub-devel@gnu.org; Tue, 11 Oct 2011 23:11:32 -0400
Received: from na3sys010aog108.obsmtp.com ([74.125.245.84]:49395)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <julio.cruz@smartmatic.com>) id 1RDpEB-0004iT-Ae
	for grub-devel@gnu.org; Tue, 11 Oct 2011 23:11:31 -0400
Received: from radamantis.ve.sbp.com ([200.75.155.180]) by
	na3sys010aob108.postini.com ([74.125.244.12]) with SMTP; 
	Tue, 11 Oct 2011 20:11:30 PDT
X-MimeOLE: Produced By Microsoft Exchange V6.5
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01CC888C.54B94EC7"
Subject: RE: Read Sectors
Date: Tue, 11 Oct 2011 23:09:17 -0400
Message-ID: <7E907DA1EF69544ABFBAD2B96C02A5117B1DF0@radamantis.ve.sbp.com>
In-Reply-To: <7E907DA1EF69544ABFBAD2B96C02A5117B1DEE@radamantis.ve.sbp.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: Read Sectors
Thread-Index: AcyIi4PMtDzj5DcATR2bqg2kId64TQAAMoaQ
References: <7E907DA1EF69544ABFBAD2B96C02A5117B1DEE@radamantis.ve.sbp.com>
From: "Julio Alberto Cruz Barroso" <julio.cruz@smartmatic.com>
To: "The development of GNU GRUB" <grub-devel@gnu.org>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
X-Received-From: 74.125.245.84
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
X-List-Received-Date: Wed, 12 Oct 2011 03:11:33 -0000

This is a multi-part message in MIME format.

------_=_NextPart_001_01CC888C.54B94EC7
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

I already read some files from the OS partition but now we need to read
all data partition.

=20

=20

From: grub-devel-bounces+julio.cruz=3Dsmartmatic.com@gnu.org
[mailto:grub-devel-bounces+julio.cruz=3Dsmartmatic.com@gnu.org] On =
Behalf
Of Julio Alberto Cruz Barroso
Sent: Tuesday, October 11, 2011 10:33 PM
To: grub-devel@gnu.org
Subject: Read Sectors

=20

Dear all,

=20

I have a module to read some byte sectors from a OS partition to get a
HASH and validate the OS.

=20

I try to use grub_file_open and grub_disk_open function without success.

=20

My system have two (2) compact flash (hard disk). The system must boot
with one CF or two CF (with priority setup).

=20

Thanks all,

=20

Julio


------_=_NextPart_001_01CC888C.54B94EC7
Content-Type: text/html;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" =
xmlns:o=3D"urn:schemas-microsoft-com:office:office" =
xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" =
xmlns=3D"http://www.w3.org/TR/REC-html40"><head><META =
HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; =
charset=3Dus-ascii"><meta name=3DGenerator content=3D"Microsoft Word 12 =
(filtered medium)"><style><!--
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
	{mso-style-type:personal;
	font-family:"Calibri","sans-serif";
	color:windowtext;}
span.EmailStyle18
	{mso-style-type:personal-reply;
	font-family:"Calibri","sans-serif";
	color:#1F497D;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-size:10.0pt;}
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
</o:shapelayout></xml><![endif]--></head><body lang=3DES-VE link=3Dblue =
vlink=3Dpurple><div class=3DWordSection1><p class=3DMsoNormal><span =
lang=3DEN-US>I already read some files from the OS partition but now we =
need to read all data partition.<o:p></o:p></span></p><p =
class=3DMsoNormal><span lang=3DEN-US =
style=3D'color:#1F497D'><o:p>&nbsp;</o:p></span></p><p =
class=3DMsoNormal><span lang=3DEN-US =
style=3D'color:#1F497D'><o:p>&nbsp;</o:p></span></p><div><div =
style=3D'border:none;border-top:solid #B5C4DF 1.0pt;padding:3.0pt 0in =
0in 0in'><p class=3DMsoNormal><b><span lang=3DEN-US =
style=3D'font-size:10.0pt;font-family:"Tahoma","sans-serif"'>From:</span>=
</b><span lang=3DEN-US =
style=3D'font-size:10.0pt;font-family:"Tahoma","sans-serif"'> =
grub-devel-bounces+julio.cruz=3Dsmartmatic.com@gnu.org =
[mailto:grub-devel-bounces+julio.cruz=3Dsmartmatic.com@gnu.org] <b>On =
Behalf Of </b>Julio Alberto Cruz Barroso<br><b>Sent:</b> Tuesday, =
October 11, 2011 10:33 PM<br><b>To:</b> =
grub-devel@gnu.org<br><b>Subject:</b> Read =
Sectors<o:p></o:p></span></p></div></div><p =
class=3DMsoNormal><o:p>&nbsp;</o:p></p><p class=3DMsoNormal><span =
lang=3DEN-US>Dear all,<o:p></o:p></span></p><p class=3DMsoNormal><span =
lang=3DEN-US><o:p>&nbsp;</o:p></span></p><p class=3DMsoNormal><span =
lang=3DEN-US>I have a module to read some byte sectors from a OS =
partition to get a HASH and validate the OS.<o:p></o:p></span></p><p =
class=3DMsoNormal><span lang=3DEN-US><o:p>&nbsp;</o:p></span></p><p =
class=3DMsoNormal><span lang=3DEN-US>I try to use grub_file_open and =
grub_disk_open function without success.<o:p></o:p></span></p><p =
class=3DMsoNormal><span lang=3DEN-US><o:p>&nbsp;</o:p></span></p><p =
class=3DMsoNormal><span lang=3DEN-US>My system have two (2) compact =
flash (hard disk). The system must boot with one CF or two CF (with =
priority setup).<o:p></o:p></span></p><p class=3DMsoNormal><span =
lang=3DEN-US><o:p>&nbsp;</o:p></span></p><p class=3DMsoNormal><span =
lang=3DEN-US>Thanks all,<o:p></o:p></span></p><p class=3DMsoNormal><span =
lang=3DEN-US><o:p>&nbsp;</o:p></span></p><p class=3DMsoNormal><span =
lang=3DEN-US>Julio<o:p></o:p></span></p></div></body></html>
------_=_NextPart_001_01CC888C.54B94EC7--

