Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jMATx-0002Up-U5
	for mharc-grub-devel@gnu.org; Wed, 08 Apr 2020 09:11:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41366)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wvervoorn@eltan.com>) id 1jMATu-0002Ua-Ql
 for grub-devel@gnu.org; Wed, 08 Apr 2020 09:11:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <wvervoorn@eltan.com>) id 1jMATt-0001AD-Aw
 for grub-devel@gnu.org; Wed, 08 Apr 2020 09:11:02 -0400
Received: from cpsmtpb-ews09.kpnxchange.com ([213.75.39.14]:56934)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <wvervoorn@eltan.com>) id 1jMATs-00018c-Ou
 for grub-devel@gnu.org; Wed, 08 Apr 2020 09:11:01 -0400
Received: from cpsps-ews04.kpnxchange.com ([10.94.84.171]) by
 cpsmtpb-ews09.kpnxchange.com with Microsoft SMTPSVC(8.5.9600.16384); 
 Wed, 8 Apr 2020 14:57:52 +0200
X-Brand: +YTO/YbK+g==
X-KPN-SpamVerdict: e1=0;e2=0;e3=0;e4=(e1=10;e3=10;e2=11;e4=10);EVW:Whi
 te;BM:NotScanned;FinalVerdict:Clean
X-CMAE-Analysis: v=2.3 cv=A4b3w5eG c=1 sm=1 tr=0 cx=a_idp_e
 a=WB5lYbMG1jvHJ1f8o08CVQ==:117 a=+94oq0dzjs5YbdIDA+8OCg==:17
 a=xqWC_Br6kY4A:10 a=HsDtDo0tafEA:10 a=cl8xLZFz6L8A:10
 a=X5F7dNyOAAAA:8 a=_cZ8mLzXj-LFWi9G4S8A:9 a=CjuIK1q_8ugA:10
 a=yMhMjlubAAAA:8 a=SSmOFEACAAAA:8 a=rUEsLtjIS20cCKLu3DkA:9
 a=xEQFegGm9im87gFU:21 a=gKO2Hq4RSVkA:10 a=UiCQ7L4-1S4A:10
 a=hTZeC7Yk6K0A:10 a=frz4AuCg-hUA:10 a=pS7LufLo7ZPxIL5li5Lt:22
X-CM-AcctID: kpn@feedback.cloudmark.com
Received: from smtp.kpnmail.nl ([195.121.84.14]) by cpsps-ews04.kpnxchange.com
 over TLS secured channel with Microsoft SMTPSVC(8.5.9600.16384); 
 Wed, 8 Apr 2020 14:57:52 +0200
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=kpnmail.nl; s=kpnmail01;
 h=mime-version:content-type:message-id:date:subject:to:from;
 bh=Xb1OPP23Fsct0srFYNXuWtdre0A76yAwlGe7x8rVweA=;
 b=ldI/BdVOYEBJ5QCSPZ8cBDMUiFa+R8IiIkIOH3xkPHK7m4SdxL65i56tay8acD+CYNg0nAYC5EZRM
 y4HYqJBf6FUzlwELqfBugY+LysDlSCzO358llskuk1rMIYG1zt0r668eqNyIb3+TLhWRLcqmjT1Dhd
 900oRcBvft/9Y9Q4=
X-KPN-VerifiedSender: No
X-CMASSUN: 33|KSbrcC2a6sYBHX2tOotKjp+bhdOLiqJKIHsMEXuL1/pghCBzJYk8iKllhkUIw6e
 +hgBBqrYp2z4orJXELbNetA==
X-Originating-IP: 84.85.114.86
Received: from Eltsrv03.Eltan.local (ip54557256.adsl-surfen.hetnet.nl
 [84.85.114.86]) by smtp.kpnmail.nl (Halon) with ESMTPSA
 id 8e8403f7-7998-11ea-b75f-00505699d6e5;
 Wed, 08 Apr 2020 14:57:52 +0200 (CEST)
Received: from Eltsrv03.Eltan.local (192.168.100.3) by Eltsrv03.Eltan.local
 (192.168.100.3) with Microsoft SMTP Server (TLS) id 15.0.847.32; Wed, 8 Apr
 2020 14:57:51 +0200
Received: from Eltsrv03.Eltan.local ([fe80::24e7:1cc6:a76a:a3a8]) by
 Eltsrv03.Eltan.local ([fe80::24e7:1cc6:a76a:a3a8%12]) with mapi id
 15.00.0847.040; Wed, 8 Apr 2020 14:57:51 +0200
From: Wim Vervoorn <wvervoorn@eltan.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: XHCI support for grub2
Thread-Topic: XHCI support for grub2
Thread-Index: AdYNpPeEjHO8PhQ2TZKO4OuWB8UOZQ==
Date: Wed, 8 Apr 2020 12:57:50 +0000
Message-ID: <816158c967854e65afca7b10b3cf45ad@Eltsrv03.Eltan.local>
Accept-Language: nl-NL, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Content-Type: multipart/alternative;
 boundary="_000_816158c967854e65afca7b10b3cf45adEltsrv03Eltanlocal_"
MIME-Version: 1.0
X-OriginalArrivalTime: 08 Apr 2020 12:57:52.0366 (UTC)
 FILETIME=[506660E0:01D60DA5]
X-RcptDomain: gnu.org
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 213.75.39.14
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 08 Apr 2020 13:11:04 -0000

--_000_816158c967854e65afca7b10b3cf45adEltsrv03Eltanlocal_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hello,

We are trying to use grub2 as a coreboot payload.

I noticed there is no XHCI support in the current grub tree. Is this a driv=
er that will be added in the future or is the only way to use it to either =
have a UEFI or SeaBIOS payload as well to provide the runtime support for X=
HCI?

Best Regards,
Wim Vervoorn

Eltan B.V.
Ambachtstraat 23
5481 SM Schijndel
The Netherlands

T : +31-(0)73-594 46 64
E : wvervoorn@eltan.com
W : http://www.eltan.com<http://www.eltan.com/>


"THIS MESSAGE CONTAINS CONFIDENTIAL INFORMATION. UNLESS YOU ARE THE INTENDE=
D RECIPIENT OF THIS MESSAGE, ANY USE OF THIS MESSAGE IS STRICTLY PROHIBITED=
. IF YOU HAVE RECEIVED THIS MESSAGE IN ERROR, PLEASE IMMEDIATELY NOTIFY THE=
 SENDER BY TELEPHONE +31-(0)73-5944664 OR REPLY EMAIL, AND IMMEDIATELY DELE=
TE THIS MESSAGE AND ALL COPIES."


--_000_816158c967854e65afca7b10b3cf45adEltsrv03Eltanlocal_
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
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
	margin-bottom:.0001pt;
	font-size:11.0pt;
	font-family:"Calibri",sans-serif;}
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
	font-family:"Calibri",sans-serif;
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-family:"Calibri",sans-serif;}
@page WordSection1
	{size:612.0pt 792.0pt;
	margin:72.0pt 72.0pt 72.0pt 72.0pt;}
div.WordSection1
	{page:WordSection1;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-US" link=3D"#0563C1" vlink=3D"#954F72">
<div class=3D"WordSection1">
<p class=3D"MsoNormal">Hello,<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">We are trying to use grub2 as a coreboot payload.<o:=
p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">I noticed there is no XHCI support in the current gr=
ub tree. Is this a driver that will be added in the future or is the only w=
ay to use it to either have a UEFI or SeaBIOS payload as well to provide th=
e runtime support for XHCI?<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal" style=3D"mso-margin-top-alt:auto;mso-margin-bottom-a=
lt:auto"><span lang=3D"NL" style=3D"font-size:10.0pt;font-family:&quot;Aria=
l&quot;,sans-serif">Best Regards,</span><span lang=3D"NL" style=3D"font-siz=
e:12.0pt;font-family:&quot;Times New Roman&quot;,serif"><o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span lang=3D"NL" style=3D"font-size:10.0pt;font-fam=
ily:&quot;Arial&quot;,sans-serif">Wim Vervoorn<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"NL" style=3D"font-size:10.0pt;font-fam=
ily:&quot;Arial&quot;,sans-serif"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"NL" style=3D"font-size:10.0pt;font-fam=
ily:&quot;Arial&quot;,sans-serif">Eltan B.V.</span><span lang=3D"NL"><o:p><=
/o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"NL" style=3D"font-size:10.0pt;font-fam=
ily:&quot;Arial&quot;,sans-serif">Ambachtstraat 23<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"DE" style=3D"font-size:10.0pt;font-fam=
ily:&quot;Arial&quot;,sans-serif">5481 SM Schijndel<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"DE" style=3D"font-size:10.0pt;font-fam=
ily:&quot;Arial&quot;,sans-serif">The Netherlands<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"DE" style=3D"font-size:10.0pt;font-fam=
ily:&quot;Arial&quot;,sans-serif"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"DE" style=3D"font-size:10.0pt;font-fam=
ily:&quot;Arial&quot;,sans-serif">T : &#43;31-(0)73-594 46 64</span><span l=
ang=3D"DE" style=3D"font-family:&quot;Arial&quot;,sans-serif"><o:p></o:p></=
span></p>
<p class=3D"MsoNormal"><span lang=3D"DE" style=3D"font-size:10.0pt;font-fam=
ily:&quot;Arial&quot;,sans-serif">E : wvervoorn@eltan.com</span><span lang=
=3D"DE" style=3D"font-family:&quot;Arial&quot;,sans-serif"><o:p></o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:&quot;Ar=
ial&quot;,sans-serif">W :
<a href=3D"http://www.eltan.com/"><span style=3D"color:blue">http://www.elt=
an.com</span></a><o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:&quot;Ar=
ial&quot;,sans-serif"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:&quot;Ar=
ial&quot;,sans-serif"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:&quot;Ar=
ial&quot;,sans-serif">&quot;THIS MESSAGE CONTAINS CONFIDENTIAL INFORMATION.=
 UNLESS YOU ARE THE INTENDED RECIPIENT OF THIS MESSAGE, ANY USE OF THIS MES=
SAGE IS STRICTLY PROHIBITED. IF YOU HAVE RECEIVED THIS
 MESSAGE IN ERROR, PLEASE IMMEDIATELY NOTIFY THE SENDER BY TELEPHONE &#43;3=
1-(0)73-5944664 OR REPLY EMAIL, AND IMMEDIATELY DELETE THIS MESSAGE AND ALL=
 COPIES.&quot;<span style=3D"color:#1F497D">&nbsp;</span></span><o:p></o:p>=
</p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
</div>
</body>
</html>

--_000_816158c967854e65afca7b10b3cf45adEltsrv03Eltanlocal_--

