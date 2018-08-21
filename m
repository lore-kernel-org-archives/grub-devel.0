Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fs62u-0003Nj-51
	for mharc-grub-devel@gnu.org; Tue, 21 Aug 2018 08:46:04 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43628)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <SherryZhang@zhaoxin.com>) id 1fs1Xl-0004Wz-W5
	for grub-devel@gnu.org; Tue, 21 Aug 2018 03:57:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <SherryZhang@zhaoxin.com>) id 1fs1Xi-0002gF-PR
	for grub-devel@gnu.org; Tue, 21 Aug 2018 03:57:37 -0400
Received: from [203.148.12.81] (port=31733 helo=ZXSHCAS1.zhaoxin.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <SherryZhang@zhaoxin.com>)
	id 1fs1Xi-0002ai-8U
	for grub-devel@gnu.org; Tue, 21 Aug 2018 03:57:34 -0400
Received: from zxbjmbx3.zhaoxin.com (10.29.252.165) by ZXSHCAS1.zhaoxin.com
	(10.28.252.161) with Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.1261.35;
	Tue, 21 Aug 2018 15:42:18 +0800
Received: from zxbjmbx1.zhaoxin.com (10.29.252.163) by zxbjmbx3.zhaoxin.com
	(10.29.252.165) with Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.1261.35;
	Tue, 21 Aug 2018 15:42:17 +0800
Received: from zxbjmbx1.zhaoxin.com ([fe80::b41a:737:a784:b70d]) by
	zxbjmbx1.zhaoxin.com ([fe80::b41a:737:a784:b70d%16]) with mapi id
	15.01.1261.035; Tue, 21 Aug 2018 15:42:17 +0800
From: "Sherry Zhang(BJ-RD)" <SherryZhang@zhaoxin.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: the rootcause of the grub2 that can support USB keyboard 
Thread-Topic: the rootcause of the grub2 that can support USB keyboard 
Thread-Index: AdQ5HxL9uB9414r+TJqm0zQXATPdog==
Date: Tue, 21 Aug 2018 07:42:17 +0000
Message-ID: <b17ae19589a24f95803c9ede2a54f924@zhaoxin.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.29.8.35]
Content-Type: multipart/alternative;
	boundary="_000_b17ae19589a24f95803c9ede2a54f924zhaoxincom_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 203.148.12.81
X-Mailman-Approved-At: Tue, 21 Aug 2018 08:46:02 -0400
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
X-List-Received-Date: Tue, 21 Aug 2018 07:57:39 -0000

--_000_b17ae19589a24f95803c9ede2a54f924zhaoxincom_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi all,

Rencently, I have learned the GRUB2. And I have a question about it.

The first  experiment:

Platform: i386-pc
Sata : MBR format

I have read the grub-2.02 source code and I find the core.img including the=
 modules : ext2 part_msdos biosdisk
I delete the grub.cfg in the "/boot/grub/grub/cfg",so the system will enter=
 the command-line of the grub.
So the grub only has modules as followings:
Name           Ref    count              Dependencies
Minicmd          1
Normal           1                       buf io,gettext,terminal,crypto,ext=
cmd,boot
Gzio             0
Bufio             1
Gettext           1
Terminal                 2
Crypto            2
Extcmd           2
Boot             2
Biosdisk                  1
Part_msdos               1
Ext2              1                        fshelp
Fshelp            2

But I have found the USB keyboard module-usb_keyboard.mod that I don't load=
 ,
So why the usb keyboard can be used when I don't load usb modules?

Best regards,
Sherry Zhang



?????
?????????????????????????????????????????????????????
CONFIDENTIAL NOTE:
This email contains confidential or legally privileged information and is f=
or the sole use of its intended recipient. Any unauthorized review, use, co=
pying or forwarding of this email or the content of this email is strictly =
prohibited.

--_000_b17ae19589a24f95803c9ede2a54f924zhaoxincom_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:DengXian;
	panose-1:2 1 6 0 3 1 1 1 1 1;}
@font-face
	{font-family:DengXian;
	panose-1:2 1 6 0 3 1 1 1 1 1;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
	margin-bottom:.0001pt;
	text-align:justify;
	text-justify:inter-ideograph;
	font-size:10.5pt;
	font-family:DengXian;}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:#0563C1;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{mso-style-priority:99;
	color:#954F72;
	text-decoration:underline;}
span.EmailStyle17
	{mso-style-type:personal-compose;
	font-family:DengXian;
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;}
/* Page Definitions */
@page WordSection1
	{size:612.0pt 792.0pt;
	margin:72.0pt 90.0pt 72.0pt 90.0pt;}
div.WordSection1
	{page:WordSection1;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"ZH-CN" link=3D"#0563C1" vlink=3D"#954F72" style=3D"text-justi=
fy-trim:punctuation">
<div class=3D"WordSection1">
<p class=3D"MsoNormal"><span lang=3D"EN-US">Hi all,<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Rencently, I have learned the G=
RUB2. And I have a question about it.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><b><span lang=3D"EN-US" style=3D"background:yellow;m=
so-highlight:yellow">The first &nbsp;experiment:</span><span lang=3D"EN-US"=
><o:p></o:p></span></b></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Platform: i386-pc<o:p></o:p></s=
pan></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Sata : MBR format<o:p></o:p></s=
pan></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">I have read the grub-2.02 sourc=
e code and I find the core.img including the modules : ext2 part_msdos bios=
disk<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">I delete the grub.cfg in the &#=
8220;/boot/grub/grub/cfg&#8221;,so the system will enter the command-line o=
f the grub.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">So the grub only has modules as=
 followings:<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Name&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Ref&nbsp;&nbsp;&nbsp; count&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Dependenci=
es<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Minicmd &nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;1<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Normal &nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;1&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; buf io,gettext,terminal,crypto,extcmd,boot<o:p></o:p></=
span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Gzio &nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Bufio &nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;1<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Gettext &nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;1<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Terminal &nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;2=
<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Crypto &nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;2<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Extcmd &nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;2<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Boot &nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;2<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Biosdisk &nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;1<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Part_msdos&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1<o:p></o:p=
></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Ext2&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; fshelp<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Fshelp &nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;2<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">But I have found the USB keyboa=
rd module-usb_keyboard.mod that I don</span>&#8216;<span lang=3D"EN-US">t l=
oad ,<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">So why the usb keyboard can be =
used when I don&#8217;t load usb modules?<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Best regards,<o:p></o:p></span>=
</p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Sherry Zhang<o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><o:p>&nbsp;</o:p></span></p>
</div>
<p></p>
<br>
<br>
<div style=3D"font-size:10pt; line-height:10pt; font-family: '&#23435;&#203=
07;';color:#595959;">&#20445;&#23494;&#22768;&#26126;&#65306;</div>
<div style=3D"font-size:10pt; line-height:10pt; font-family: '&#23435;&#203=
07;';color:#595959;">&#26412;&#37038;&#20214;&#21547;&#26377;&#20445;&#2349=
4;&#25110;&#19987;&#26377;&#20449;&#24687;&#65292;&#20165;&#20379;&#25351;&=
#23450;&#25910;&#20214;&#20154;&#20351;&#29992;&#12290;&#20005;&#31105;&#23=
545;&#26412;&#37038;&#20214;&#25110;&#20854;&#20869;&#23481;&#20570;&#20219=
;&#20309;&#26410;&#32463;&#25480;&#26435;&#30340;&#26597;&#38405;&#12289;&#=
20351;&#29992;&#12289;&#22797;&#21046;&#25110;&#36716;&#21457;&#12290;</div=
>
<div style=3D"font-size:10pt; line-height:10pt; font-family: 'Times New Rom=
an';color:#595959;">
<i>CONFIDENTIAL NOTE: </i></div>
<div style=3D"font-size:10pt; line-height:10pt; font-family: 'Times New Rom=
an';color:#595959;">
<i>This email contains confidential or legally privileged information and i=
s for the sole use of its intended recipient. Any unauthorized review, use,=
 copying or forwarding of this email or the content of this email is strict=
ly prohibited.</i></div>
</body>
</html>

--_000_b17ae19589a24f95803c9ede2a54f924zhaoxincom_--

