Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fxVc8-0006QO-Vl
	for mharc-grub-devel@gnu.org; Wed, 05 Sep 2018 07:04:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44967)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <SherryZhang@zhaoxin.com>) id 1fxVc6-0006Q4-LJ
	for grub-devel@gnu.org; Wed, 05 Sep 2018 07:04:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <SherryZhang@zhaoxin.com>) id 1fxVc1-0006at-H4
	for grub-devel@gnu.org; Wed, 05 Sep 2018 07:04:46 -0400
Received: from [203.148.12.82] (port=40541 helo=ZXSHCAS2.zhaoxin.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <SherryZhang@zhaoxin.com>)
	id 1fxVbz-0006RT-GW
	for grub-devel@gnu.org; Wed, 05 Sep 2018 07:04:41 -0400
Received: from zxbjmbx1.zhaoxin.com (10.29.252.163) by ZXSHCAS2.zhaoxin.com
	(10.28.252.162) with Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.1261.35;
	Wed, 5 Sep 2018 19:04:28 +0800
Received: from zxbjmbx1.zhaoxin.com (10.29.252.163) by zxbjmbx1.zhaoxin.com
	(10.29.252.163) with Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.1261.35;
	Wed, 5 Sep 2018 19:04:27 +0800
Received: from zxbjmbx1.zhaoxin.com ([fe80::b41a:737:a784:b70d]) by
	zxbjmbx1.zhaoxin.com ([fe80::b41a:737:a784:b70d%16]) with mapi id
	15.01.1261.035; Wed, 5 Sep 2018 19:04:27 +0800
From: "Sherry Zhang(BJ-RD)" <SherryZhang@zhaoxin.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Question: grub2 grubx64.efi and  load dynamic modules
Thread-Topic: Question: grub2 grubx64.efi and  load dynamic modules
Thread-Index: AdRFCDCK9j/s9YHfQFC74tuSFFJGLQ==
Date: Wed, 5 Sep 2018 11:04:27 +0000
Message-ID: <481595e67a2244ad81d246d51720dd64@zhaoxin.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.29.8.35]
Content-Type: multipart/alternative;
	boundary="_000_481595e67a2244ad81d246d51720dd64zhaoxincom_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 203.148.12.82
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
X-List-Received-Date: Wed, 05 Sep 2018 11:04:48 -0000

--_000_481595e67a2244ad81d246d51720dd64zhaoxincom_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi all,

Target=3Dx86_64-efi
Question1: I have read  that grubx64.efi is  made of PE header , kernel.img=
 and modules.
So are compressed the kernel.img and modules?

Question2: How does the grub2  implement to load dynamic module ?

Best regards,
Sherry Zhang


?????
?????????????????????????????????????????????????????
CONFIDENTIAL NOTE:
This email contains confidential or legally privileged information and is f=
or the sole use of its intended recipient. Any unauthorized review, use, co=
pying or forwarding of this email or the content of this email is strictly =
prohibited.

--_000_481595e67a2244ad81d246d51720dd64zhaoxincom_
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
span.apple-converted-space
	{mso-style-name:apple-converted-space;}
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
<p class=3D"MsoNormal"><span lang=3D"EN-US">Hi all, <o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Target=3Dx86_64-efi<o:p></o:p><=
/span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Question1: I have read &nbsp;th=
at grubx64.efi is &nbsp;made of PE header , kernel.img and modules.<o:p></o=
:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">So are compressed the kernel.im=
g and modules?<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Question2: How does the grub2 <=
/span><span class=3D"apple-converted-space"><span lang=3D"EN-US" style=3D"f=
ont-size:9.0pt;font-family:&quot;Arial&quot;,sans-serif;color:#3385FF;backg=
round:#EEEEEE">&nbsp;</span></span><span lang=3D"EN-US" style=3D"font-size:=
9.0pt;font-family:&quot;Arial&quot;,sans-serif;color:#3385FF;background:#EE=
EEEE">implement
 to load dynamic module ?</span><span lang=3D"EN-US"><o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Best regards,<o:p></o:p></span>=
</p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Sherry Zhang <o:p></o:p></span>=
</p>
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

--_000_481595e67a2244ad81d246d51720dd64zhaoxincom_--

