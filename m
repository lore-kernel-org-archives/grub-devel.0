Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fr5pH-0000gC-AW
	for mharc-grub-devel@gnu.org; Sat, 18 Aug 2018 14:19:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46847)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jame88fane@gmx.de>) id 1fr5pF-0000dc-EW
	for grub-devel@gnu.org; Sat, 18 Aug 2018 14:19:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jame88fane@gmx.de>) id 1fr5pC-0008FW-Bk
	for grub-devel@gnu.org; Sat, 18 Aug 2018 14:19:49 -0400
Received: from mout.gmx.net ([212.227.17.20]:44703)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jame88fane@gmx.de>) id 1fr5pC-0008Eg-2Q
	for grub-devel@gnu.org; Sat, 18 Aug 2018 14:19:46 -0400
Received: from BlackEye ([79.209.229.149]) by mail.gmx.com (mrgmx101
	[212.227.17.168]) with ESMTPSA (Nemesis) id 0M7kwW-1g4NWK02z2-00vLVO
	for <grub-devel@gnu.org>; Sat, 18 Aug 2018 20:19:44 +0200
From: <jame88fane@gmx.de>
To: <grub-devel@gnu.org>
Subject: Grub2 EFI: add check for hybrid application
Date: Sat, 18 Aug 2018 20:19:45 +0200
Message-ID: <012901d43720$0aa25940$1fe70bc0$@gmx.de>
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_012A_01D43730.CE2B7760"
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AdQ3IATY3PvGqgnGQc2GV4bx47ER1w==
Content-Language: de
X-Provags-ID: V03:K1:nUVGpZLMuy9U1e0hOPnv0t0kpM2zg0WaQ/3gbxOAya6qGR9QT5m
	K9UW/ThD7qhX6PqJ3ibkyfWVa/FWoS1FDDNx0UtN+dTFiCaR8RDKF6cgbqJgduF3bcws8y3
	/vfNsboLpnKGhatPEW85wWZn+JY52mb+hLBjOUI5nupm+4W7bapU7e51LpwNd7koFDcSCQa
	mCD65/BGz5gwK0PWIfx0g==
X-UI-Out-Filterresults: notjunk:1;V01:K0:E5kEzONRBew=:BBI6mrQlTAofh4ndiQ04Aj
	3x7NyWK5FA8mPPHdKx/HGD4yiDsICHCmncId29oxNY2AMqGgcuBt5nRYH/+AfU8eGTvStYi9W
	c2klyEaKhx4y3C9oK64tpgToTy9DlIqbYVampjgY0XbGj2Q5IrmYl6A2wzs7ok4z7ICbNwZwJ
	IVVFeMYhwAGhCutcu1lTC6Xdxe+kFFP7Yf1cS5tkI6PVFjoIL1CIY+mOYDK7wbxs3IiN3sGVl
	M/cpl/r5+2bVZIW3zZRCxOGawF1Ty6gGm7ZqN0mReEwam0O3+9vGcTBcwiFpQjN2HRY0GL+ql
	lifeeavZJxZHxOj+txa5vppZ8rColmeeVSjfTiYASDvvmwJnMVV29uWCWQIyFUy19ABro4ds1
	xWERSZbm65kDT23cTAAd5ya8Oga+2RIUvczUrWP8npL3UlJbUGLPoH5exiLishZlQK+4Z5Vhv
	2gR79arwZx8Aos6p91H3jDHNIH+vWMDs5clOGK6V0kKL+sOPIkB6chRm3cAg9Ej2S1vo+9k7w
	BrYDDjJPaLd2V+RvOaPIgs9731kdOXUgzhaRHbrH8jaOwZTDwN6aLhrSDj5M52vh6kRDUJ3kQ
	eO7/5QqhWnHv8ANV4d6ZP0muHOS6BcHbN71uPHa3H4l2Qqa+R5KxBYZWbFRg0C12hCUscArIw
	oLgFsTDyGhmsiKoPIfF2F8IEEuM0wQAPS1yZKhXUU5cIPLMRkjwL6gQb5naoHrqFOmwg8jmXU
	0Ffjih9VMt+5ckJ0tzsjWLXAjhMTZyEVXXcKVVDMPGvBv6/ML1Glzk6RDn088aHldTB63vikn
	gydFw/z
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.17.20
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 18 Aug 2018 18:19:50 -0000

This is a multipart message in MIME format.

------=_NextPart_000_012A_01D43730.CE2B7760
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hello,

can you add the possibility to check if a hybrid application should be
loaded in EFI or kernel mode or if a setting possibility can be set? I
wanted to use linuxefi and intridefi, but grub told me it was a "kernel too
old" although it should be started in EFI mode.

 

I use linuxefi and intridefi to load certain extra parameters into the RAM.


------=_NextPart_000_012A_01D43730.CE2B7760
Content-Type: text/html;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" =
xmlns:o=3D"urn:schemas-microsoft-com:office:office" =
xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" =
xmlns=3D"http://www.w3.org/TR/REC-html40"><head><META =
HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; =
charset=3Dus-ascii"><meta name=3DGenerator content=3D"Microsoft Word 15 =
(filtered medium)"><style><!--
/* Font Definitions */
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
	margin-bottom:.0001pt;
	font-size:11.0pt;
	font-family:"Calibri",sans-serif;
	mso-fareast-language:EN-US;}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:#0563C1;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{mso-style-priority:99;
	color:#954F72;
	text-decoration:underline;}
span.E-MailFormatvorlage17
	{mso-style-type:personal-compose;
	font-family:"Calibri",sans-serif;
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-family:"Calibri",sans-serif;
	mso-fareast-language:EN-US;}
@page WordSection1
	{size:612.0pt 792.0pt;
	margin:70.85pt 70.85pt 2.0cm 70.85pt;}
div.WordSection1
	{page:WordSection1;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]--></head><body lang=3DDE =
link=3D"#0563C1" vlink=3D"#954F72"><div class=3DWordSection1><p =
class=3DMsoNormal>Hello,<o:p></o:p></p><p class=3DMsoNormal>can you add =
the possibility to check if a hybrid application should be loaded in EFI =
or kernel mode or if a setting possibility can be set? I wanted to use =
linuxefi and intridefi, but grub told me it was a &quot;kernel too =
old&quot; although it should be started in EFI mode.<o:p></o:p></p><p =
class=3DMsoNormal><o:p>&nbsp;</o:p></p><p class=3DMsoNormal>I use =
linuxefi and intridefi to load certain extra parameters into the =
RAM.<o:p></o:p></p></div></body></html>
------=_NextPart_000_012A_01D43730.CE2B7760--


