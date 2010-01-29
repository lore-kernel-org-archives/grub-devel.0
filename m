Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NapTd-0001gL-JV
	for mharc-grub-devel@gnu.org; Fri, 29 Jan 2010 06:57:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NapTa-0001fJ-Hv
	for grub-devel@gnu.org; Fri, 29 Jan 2010 06:57:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NapTZ-0001f7-Gg
	for grub-devel@gnu.org; Fri, 29 Jan 2010 06:57:25 -0500
Received: from [199.232.76.173] (port=57061 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NapTZ-0001f2-Cl
	for grub-devel@gnu.org; Fri, 29 Jan 2010 06:57:25 -0500
Received: from edge1.acronis.com ([91.195.23.132]:35967)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_MD5:16)
	(Exim 4.60) (envelope-from <Georgy.Buranov@acronis.com>)
	id 1NapTX-0001Yy-Iw
	for grub-devel@gnu.org; Fri, 29 Jan 2010 06:57:24 -0500
From: Georgy Buranov <Georgy.Buranov@acronis.com>
To: Georgy Buranov <Georgy.Buranov@acronis.com>, "grub-devel@gnu.org"
	<grub-devel@gnu.org>
Date: Fri, 29 Jan 2010 14:56:20 +0300
Thread-Topic: Grub2 on UEFI
Thread-Index: AcqgzZHi/iKAqxHyQNK0yNJRsL43FQACxB+Q
Message-ID: <41BA663C8B2F72499F48B0EF991C188E04793780EE@RU-EXSTRCL1.ru.corp.acronis.com>
Accept-Language: ru-RU, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: ru-RU, en-US
Content-Type: multipart/alternative;
	boundary="_000_41BA663C8B2F72499F48B0EF991C188E04793780EERUEXSTRCL1ruc_"
MIME-Version: 1.0
X-detected-operating-system: by monty-python.gnu.org: Windows 2000 SP4, XP SP1+
Cc: 
Subject: RE: Grub2 on UEFI
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 29 Jan 2010 11:57:27 -0000

--_000_41BA663C8B2F72499F48B0EF991C188E04793780EERUEXSTRCL1ruc_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Just want to add the main thing. I got grub2 from Fedora 12 install CD (it =
is named bootx64.efi there to process autoload by EFI Firmware Loader) and =
it works just fine.
However when I compile GRUB2 from sources


./configure --with-platform=3Defi --target=3Dx86_64
make
./grub-mkimage -d- -o bootx64.efi modules_list

and try to put it instead of Fedora's grub. it does not work! The computer =
just restarts when running it, in the beginning.


From: Buranov, Georgy
Sent: Friday, January 29, 2010 1:27 PM
To: 'grub-devel@gnu.org'
Subject: Grub2 on UEFI

Hello all.

I am now researching GRUB2 working on UEFI and I can't figure out even basi=
c things. There is not much documentation in Wiki, so any help is appreciat=
ed.

Note: My UEFI implementation is on 64bit Intel Motherboard, so it differs f=
rom Apple's EFI

The basic questions are:


*         What about chainloading in grub2? Does it support loading another=
 EFI loader? Particularly, I want to load Windows Boot Manager (in term of =
EFI that's EFI file) from GRUB?



*         What about  device names in grub2 for EFI? The problem  is that o=
ld device names were based on BIOS device names, and it seems that in EFI i=
t's not the same. For example, what disk is hd0?


*         If it possible to exit grub with EFI ERROR to process loading the=
 next loader?

There are actually much more questions than that so if anyone was working w=
ith EFI, it would be great

Regards,
Georgy

--_000_41BA663C8B2F72499F48B0EF991C188E04793780EERUEXSTRCL1ruc_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">

<head>
<meta http-equiv=3DContent-Type content=3D"text/html; charset=3Dus-ascii">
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
p.MsoListParagraph, li.MsoListParagraph, div.MsoListParagraph
	{mso-style-priority:34;
	margin-top:0cm;
	margin-right:0cm;
	margin-bottom:0cm;
	margin-left:36.0pt;
	margin-bottom:.0001pt;
	font-size:11.0pt;
	font-family:"Calibri","sans-serif";}
span.EmailStyle18
	{mso-style-type:personal;
	font-family:"Calibri","sans-serif";
	color:windowtext;}
span.EmailStyle19
	{mso-style-type:personal-reply;
	font-family:"Calibri","sans-serif";
	color:#1F497D;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-size:10.0pt;}
@page Section1
	{size:612.0pt 792.0pt;
	margin:2.0cm 42.5pt 2.0cm 3.0cm;}
div.Section1
	{page:Section1;}
 /* List Definitions */
 @list l0
	{mso-list-id:1885674182;
	mso-list-type:hybrid;
	mso-list-template-ids:-2041943520 67698689 67698691 67698693 67698689 6769=
8691 67698693 67698689 67698691 67698693;}
@list l0:level1
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-18.0pt;
	font-family:Symbol;}
@list l0:level2
	{mso-level-tab-stop:72.0pt;
	mso-level-number-position:left;
	text-indent:-18.0pt;}
@list l0:level3
	{mso-level-tab-stop:108.0pt;
	mso-level-number-position:left;
	text-indent:-18.0pt;}
@list l0:level4
	{mso-level-tab-stop:144.0pt;
	mso-level-number-position:left;
	text-indent:-18.0pt;}
@list l0:level5
	{mso-level-tab-stop:180.0pt;
	mso-level-number-position:left;
	text-indent:-18.0pt;}
@list l0:level6
	{mso-level-tab-stop:216.0pt;
	mso-level-number-position:left;
	text-indent:-18.0pt;}
@list l0:level7
	{mso-level-tab-stop:252.0pt;
	mso-level-number-position:left;
	text-indent:-18.0pt;}
@list l0:level8
	{mso-level-tab-stop:288.0pt;
	mso-level-number-position:left;
	text-indent:-18.0pt;}
@list l0:level9
	{mso-level-tab-stop:324.0pt;
	mso-level-number-position:left;
	text-indent:-18.0pt;}
ol
	{margin-bottom:0cm;}
ul
	{margin-bottom:0cm;}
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

<div class=3DSection1>

<p class=3DMsoNormal><span style=3D'color:#1F497D'>Just want to add the mai=
n thing.
I got grub2 from Fedora 12 install CD (it is named bootx64.efi there to pro=
cess
autoload by EFI Firmware Loader) and it works just fine.<o:p></o:p></span><=
/p>

<p class=3DMsoNormal><span style=3D'color:#1F497D'>However when I compile G=
RUB2
from sources <o:p></o:p></span></p>

<p class=3DMsoNormal><span style=3D'color:#1F497D'><o:p>&nbsp;</o:p></span>=
</p>

<p class=3DMsoNormal><span style=3D'color:#1F497D'><o:p>&nbsp;</o:p></span>=
</p>

<p class=3DMsoNormal><span style=3D'color:#1F497D'>./configure --with-platf=
orm=3Defi
--target=3Dx86_64<o:p></o:p></span></p>

<p class=3DMsoNormal><span style=3D'color:#1F497D'>make<o:p></o:p></span></=
p>

<p class=3DMsoNormal><span style=3D'color:#1F497D'>./grub-mkimage -d-</span=
> <span
style=3D'color:#1F497D'>-o bootx64.efi modules_list<o:p></o:p></span></p>

<p class=3DMsoNormal><span style=3D'color:#1F497D'><o:p>&nbsp;</o:p></span>=
</p>

<p class=3DMsoNormal><span style=3D'color:#1F497D'>and try to put it instea=
d of Fedora's
grub. it does not work! The computer just restarts when running it, in the
beginning.<o:p></o:p></span></p>

<p class=3DMsoNormal><span style=3D'color:#1F497D'><o:p>&nbsp;</o:p></span>=
</p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

<div>

<div style=3D'border:none;border-top:solid #B5C4DF 1.0pt;padding:3.0pt 0cm =
0cm 0cm'>

<p class=3DMsoNormal><b><span style=3D'font-size:10.0pt;font-family:"Tahoma=
","sans-serif"'>From:</span></b><span
style=3D'font-size:10.0pt;font-family:"Tahoma","sans-serif"'> Buranov, Geor=
gy <br>
<b>Sent:</b> Friday, January 29, 2010 1:27 PM<br>
<b>To:</b> 'grub-devel@gnu.org'<br>
<b>Subject:</b> Grub2 on UEFI<o:p></o:p></span></p>

</div>

</div>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

<p class=3DMsoNormal>Hello all.<o:p></o:p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

<p class=3DMsoNormal>I am now researching GRUB2 working on UEFI and I can't
figure out even basic things. There is not much documentation in Wiki, so a=
ny
help is appreciated.<o:p></o:p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

<p class=3DMsoNormal>Note: My UEFI implementation is on 64bit Intel Motherb=
oard,
so it differs from Apple's EFI<o:p></o:p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

<p class=3DMsoNormal>The basic questions are:<o:p></o:p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

<p class=3DMsoListParagraph style=3D'text-indent:-18.0pt;mso-list:l0 level1=
 lfo2'><![if !supportLists]><span
style=3D'font-family:Symbol'><span style=3D'mso-list:Ignore'>&middot;<span
style=3D'font:7.0pt "Times New Roman"'>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;
</span></span></span><![endif]>What about chainloading in grub2? Does it
support loading another EFI loader? Particularly, I want to load Windows Bo=
ot
Manager (in term of EFI that's EFI file) from GRUB?<o:p></o:p></p>

<p class=3DMsoListParagraph><o:p>&nbsp;</o:p></p>

<p class=3DMsoListParagraph style=3D'text-indent:-18.0pt;mso-list:l0 level1=
 lfo2'><![if !supportLists]><span
style=3D'font-family:Symbol'><span style=3D'mso-list:Ignore'>&middot;<span
style=3D'font:7.0pt "Times New Roman"'>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;
</span></span></span><![endif]>What about &nbsp;device names in grub2 for E=
FI? The
problem&nbsp; is that old device names were based on BIOS device names, and=
 it
seems that in EFI it's not the same. For example, what disk is hd0?<o:p></o=
:p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

<p class=3DMsoListParagraph style=3D'text-indent:-18.0pt;mso-list:l0 level1=
 lfo2'><![if !supportLists]><span
style=3D'font-family:Symbol'><span style=3D'mso-list:Ignore'>&middot;<span
style=3D'font:7.0pt "Times New Roman"'>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;
</span></span></span><![endif]>If it possible to exit grub with EFI ERROR t=
o
process loading the next loader?<o:p></o:p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

<p class=3DMsoNormal>There are actually much more questions than that so if
anyone was working with EFI, it would be great<o:p></o:p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

<p class=3DMsoNormal>Regards,<o:p></o:p></p>

<p class=3DMsoNormal>Georgy<o:p></o:p></p>

</div>

</body>

</html>

--_000_41BA663C8B2F72499F48B0EF991C188E04793780EERUEXSTRCL1ruc_--


