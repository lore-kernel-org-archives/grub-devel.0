Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fsQFO-0004Hp-5o
	for mharc-grub-devel@gnu.org; Wed, 22 Aug 2018 06:20:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40928)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <SherryZhang@zhaoxin.com>) id 1fsQFL-0004HQ-11
	for grub-devel@gnu.org; Wed, 22 Aug 2018 06:20:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <SherryZhang@zhaoxin.com>) id 1fsQFG-0004RM-V9
	for grub-devel@gnu.org; Wed, 22 Aug 2018 06:20:14 -0400
Received: from [203.148.12.81] (port=9836 helo=ZXSHCAS1.zhaoxin.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <SherryZhang@zhaoxin.com>)
	id 1fsQFF-0004KW-Pr
	for grub-devel@gnu.org; Wed, 22 Aug 2018 06:20:10 -0400
Received: from zxbjmbx2.zhaoxin.com (10.29.252.164) by ZXSHCAS1.zhaoxin.com
	(10.28.252.161) with Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.1261.35;
	Wed, 22 Aug 2018 18:20:01 +0800
Received: from zxbjmbx1.zhaoxin.com (10.29.252.163) by zxbjmbx2.zhaoxin.com
	(10.29.252.164) with Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.1261.35;
	Wed, 22 Aug 2018 18:20:00 +0800
Received: from zxbjmbx1.zhaoxin.com ([fe80::b41a:737:a784:b70d]) by
	zxbjmbx1.zhaoxin.com ([fe80::b41a:737:a784:b70d%16]) with mapi id
	15.01.1261.035; Wed, 22 Aug 2018 18:20:00 +0800
From: "Sherry Zhang(BJ-RD)" <SherryZhang@zhaoxin.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: How can I debug the grub2.02? 
Thread-Topic: How can I debug the grub2.02? 
Thread-Index: AdQ6AZUMV4ardeOnQxOK5ShbFmggrA==
Date: Wed, 22 Aug 2018 10:20:00 +0000
Message-ID: <f2937ec1f6e648f690ffb9b38112943a@zhaoxin.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.29.8.35]
Content-Type: multipart/alternative;
	boundary="_000_f2937ec1f6e648f690ffb9b38112943azhaoxincom_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 203.148.12.81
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
X-List-Received-Date: Wed, 22 Aug 2018 10:20:16 -0000

--_000_f2937ec1f6e648f690ffb9b38112943azhaoxincom_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi all,
Platform : i386-pc
Grub2.02

I run into a error while I am testing.  I have found that it is normal berf=
ore BIOS using the INT19 . But when the linux OS System is booting , I can =
see the error log.
So I doubt the error happens when the grub is running.
If I want to debug grub, how can I see the booting log of the boot.img and =
core.img?
For example :
Grub-core/kern/main.c
grub_boot_time ("After loading embedded modules.");
How can I see this log?

Best regards,
Sherry Zhang



?????
?????????????????????????????????????????????????????
CONFIDENTIAL NOTE:
This email contains confidential or legally privileged information and is f=
or the sole use of its intended recipient. Any unauthorized review, use, co=
pying or forwarding of this email or the content of this email is strictly =
prohibited.

--_000_f2937ec1f6e648f690ffb9b38112943azhaoxincom_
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
	{mso-style-type:export-only;
	font-family:DengXian;}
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
<p class=3D"MsoNormal"><span lang=3D"EN-US">Platform : i386-pc<o:p></o:p></=
span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Grub2.02<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">I run into a error while I am t=
esting. &nbsp;I have found that it is normal berfore BIOS using the INT19 .=
 But when the linux
</span><span lang=3D"EN-US">OS </span><span lang=3D"EN-US" style=3D"color:#=
2E3033;background:#EEF0F2">System is booting , I can see the error log.</sp=
an><span lang=3D"EN-US" style=3D"font-size:9.0pt;font-family:&quot;Arial&qu=
ot;,sans-serif;color:#2E3033;background:#EEF0F2"><o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">So I doubt the error happens wh=
en the grub is running.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">If I want to debug grub, how ca=
n I see the booting log of the boot.img and core.img?<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">For example :<o:p></o:p></span>=
</p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Grub-core/kern/main.c<o:p></o:p=
></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">grub_boot_time (&quot;After loa=
ding embedded modules.&quot;);<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">How can I see this log?<o:p></o=
:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Best regards,<o:p></o:p></span>=
</p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Sherry Zhang <o:p></o:p></span>=
</p>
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

--_000_f2937ec1f6e648f690ffb9b38112943azhaoxincom_--

