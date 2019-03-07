Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h1w72-0001zt-Kw
	for mharc-grub-devel@gnu.org; Thu, 07 Mar 2019 11:43:16 -0500
Received: from eggs.gnu.org ([209.51.188.92]:54329)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wladislav.artsimovich@iws.fraunhofer.de>)
	id 1h1w6y-0001wt-GA
	for grub-devel@gnu.org; Thu, 07 Mar 2019 11:43:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wladislav.artsimovich@iws.fraunhofer.de>)
	id 1h1w6w-0007i4-Gi
	for grub-devel@gnu.org; Thu, 07 Mar 2019 11:43:12 -0500
Received: from mx-relay47-hz1.antispameurope.com ([94.100.133.223]:34073)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <wladislav.artsimovich@iws.fraunhofer.de>)
	id 1h1w6w-0007dn-5U
	for grub-devel@gnu.org; Thu, 07 Mar 2019 11:43:10 -0500
Received: from mail-mtaDD25.fraunhofer.de ([192.102.167.25]) by
	mx-relay47-hz1.antispameurope.com; Thu, 07 Mar 2019 17:42:58 +0100
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: =?us-ascii?q?A0CJBQCFSYFc/+zSYJlkHgEGBwaBZYE?=
	=?us-ascii?q?OLyQvaIEDMYRhkmGDCZc7gWcNiSMiOBIBAQMBAQcBAwJtHQuFfl4BgQAmAQQ?=
	=?us-ascii?q?bgxuBEWMCrESKKYEviyyBWD6BEYJdhH6GGQKKRIYJk0gDBAICgSKRWSGKe4g?=
	=?us-ascii?q?6inGSX4EoNiGBVnFPgm2CFReOHj8BAY0SgR8BAQ?=
X-IronPort-AV: E=Sophos;i="5.58,451,1544482800"; d="scan'208,217";a="35707899"
Received: from mail-gw.iws.fraunhofer.de ([153.96.210.236])
	by mail-mtaDD25.fraunhofer.de with ESMTP; 07 Mar 2019 17:42:49 +0100
Received: from exchangesvr4.iws.fraunhofer.de (exchangesvr4.iws.fraunhofer.de
	[10.108.130.118])
	by mail-gw.iws.fraunhofer.de (Postfix) with ESMTPS id BD3187345
	for <grub-devel@gnu.org>; Thu,  7 Mar 2019 17:42:48 +0100 (CET)
Received: from exchangesvr4.iws.fraunhofer.de (10.108.130.118) by
	exchangesvr4.iws.fraunhofer.de (10.108.130.118) with Microsoft SMTP
	Server (TLS) id 15.0.1473.3; Thu, 7 Mar 2019 17:42:48 +0100
Received: from exchangesvr4.iws.fraunhofer.de ([::1]) by
	exchangesvr4.iws.fraunhofer.de ([::1]) with mapi id 15.00.1473.003;
	Thu, 7 Mar 2019 17:42:48 +0100
From: "Artsimovich, Wladislav" <wladislav.artsimovich@iws.fraunhofer.de>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: getting KEVS for booting DFly
Thread-Topic: getting KEVS for booting DFly
Thread-Index: AdTVBMQ2Fgfyf0oWTbqiEUd+a6GG4w==
Date: Thu, 7 Mar 2019 16:42:47 +0000
Message-ID: <342edaeecabc440b83768ee95576a515@exchangesvr4.iws.fraunhofer.de>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-exchange-transport-fromentityheader: Hosted
x-originating-ip: [10.108.121.24]
Content-Type: multipart/alternative;
	boundary="_000_342edaeecabc440b83768ee95576a515exchangesvr4iwsfraunhof_"
MIME-Version: 1.0
X-cloud-security-sender: wladislav.artsimovich@iws.fraunhofer.de
X-cloud-security-recipient: grub-devel@gnu.org
X-cloud-security-Virusscan: CLEAN
X-cloud-security-disclaimer: This E-Mail was scanned by E-Mailservice on
	mx-relay47-hz1.antispameurope.com with A88C536054E
X-cloud-security-connect: mail-mtaDD25.fraunhofer.de[192.102.167.25], TLS=1,
	IP=192.102.167.25
X-cloud-security: scantime:1.174
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 94.100.133.223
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
X-List-Received-Date: Thu, 07 Mar 2019 16:43:14 -0000

--_000_342edaeecabc440b83768ee95576a515exchangesvr4iwsfraunhof_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Dear GRUB team,

I'm interested in getting DragonFlyBSD to boot without a BIOS environment (=
e.g. using coreboot / libreboot with the coreboot-grub payload to load the =
kernel directly) and require some help getting information to relay to the =
DFly devs to make this possible.

Booting the kernel directly is possible for FreeBSD via the kfreebsd comman=
d. DragonFlyBSD, a fork of FreeBSD doesn't work with this command and crash=
es / gets stuck without producing any error and freezes the screen. Also th=
e DFly boot loader doesn't run without a BIOS environment either.
It was explained to me in the FreeBSD IRC channel, that kfreebsd passes a b=
unch of "KEVS" (Kernel environment variables) to the kernel to make it boot=
. The theory that the channel proposed is that these KEVS are incompatible =
with DFly's Kernel. The DFly team however has no time to investigate this.
I would like to compile a list of KEVS, that kfreebsd passes to the FreeBSD=
 kernel to make it boot and give that list to the DFly devs. Then they woul=
d compare the list with what the DFLY kernel expects and figure out what is=
 incompatible and whether it is possible to make it compatible within a rea=
sonable time frame.
I have no experience with such low level stuff however.

Where can I find how many and which KEVS are passed to the kernel by kfreeb=
sd?
Which source files would I have to go through to compile such a list?
What am I looking for when parsing said source files?


Best regards,

Vlad

--_000_342edaeecabc440b83768ee95576a515exchangesvr4iwsfraunhof_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Word 14 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
	margin-bottom:.0001pt;
	font-size:11.0pt;
	font-family:"Calibri","sans-serif";
	mso-fareast-language:EN-US;}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:blue;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{mso-style-priority:99;
	color:purple;
	text-decoration:underline;}
span.E-MailFormatvorlage17
	{mso-style-type:personal-compose;
	font-family:"Calibri","sans-serif";
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-family:"Calibri","sans-serif";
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
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"DE" link=3D"blue" vlink=3D"purple">
<div class=3D"WordSection1">
<p class=3D"MsoNormal">Dear GRUB team,<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">&shy;&shy;I'm interested in get=
ting DragonFlyBSD to boot without a BIOS environment (e.g. using coreboot /=
 libreboot with the coreboot-grub payload to load the kernel directly) and =
require some help getting information to relay
 to the DFly devs to make this possible.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Booting the kernel directly is =
possible for FreeBSD via the kfreebsd command. DragonFlyBSD, a fork of Free=
BSD doesn&#8217;t work with this command and crashes / gets stuck without p=
roducing any error and freezes the screen.
 Also the DFly boot loader doesn&#8217;t run without a BIOS environment eit=
her.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">It was explained to me in the F=
reeBSD IRC channel, that kfreebsd passes a bunch of &#8220;KEVS&#8221; (Ker=
nel environment variables) to the kernel to make it boot. The theory that t=
he channel proposed is that these KEVS are incompatible
 with DFly&#8217;s Kernel. The DFly team however has no time to investigate=
 this.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">I would like to compile a list =
of KEVS, that kfreebsd passes to the FreeBSD kernel to make it boot and giv=
e that list to the DFly devs. Then they would compare the list with what th=
e DFLY kernel expects and figure out
 what is incompatible and whether it is possible to make it compatible with=
in a reasonable time frame.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">I have no experience with such =
low level stuff however.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Where can I find how many and w=
hich KEVS are passed to the kernel by kfreebsd?<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Which source files would I have=
 to go through to compile such a list?<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">What am I looking for when pars=
ing said source files?<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Best regards,<o:p></o:p></span>=
</p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Vlad<o:p></o:p></span></p>
</div>
</body>
</html>

--_000_342edaeecabc440b83768ee95576a515exchangesvr4iwsfraunhof_--

