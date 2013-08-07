Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V6yvE-0006wb-Ew
	for mharc-grub-devel@gnu.org; Wed, 07 Aug 2013 04:16:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58155)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1V6yv3-0006gt-8q
	for grub-devel@gnu.org; Wed, 07 Aug 2013 04:16:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1V6yuu-0005hY-Ku
	for grub-devel@gnu.org; Wed, 07 Aug 2013 04:16:33 -0400
Received: from gate2.combitech.se ([146.75.247.197]:50606
	helo=weald2.air.saab.se) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1V6yuu-0005fM-9r
	for grub-devel@gnu.org; Wed, 07 Aug 2013 04:16:24 -0400
Received: from mailhub1.air.saab.se ([136.163.213.4])
	by weald2.air.saab.se (8.14.4/8.14.4) with ESMTP id r778G8mJ007451
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 7 Aug 2013 10:16:08 +0200
Received: from corpappl742.corp.saab.se ([136.163.101.17])
	by mailhub1.air.saab.se (8.13.8/8.13.8) with ESMTP id r778G2mt020994
	for <grub-devel@gnu.org>; Wed, 7 Aug 2013 10:16:02 +0200
Received: from CORPAPPL747.corp.saab.se ([169.254.4.133]) by
	corpappl742.corp.saab.se ([136.163.101.17]) with mapi id 14.03.0123.003;
	Wed, 7 Aug 2013 10:16:01 +0200
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Missing USB devices.
Thread-Topic: Missing USB devices.
Thread-Index: Ac6TQeSPsiRvd5OnQnWx8mdmtClr3g==
Date: Wed, 7 Aug 2013 08:16:00 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1420D64F@corpappl747.corp.saab.se>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: multipart/alternative;
	boundary="_000_BBCDB0B9B472124D9EED8CB900AA04CA1420D64Fcorpappl747corp_"
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: r778G2mt020994
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=1.793, required 5, BAYES_40 -0.00,
	HTML_MESSAGE 0.00, PB_NE_FROMS 1.00, RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1376468162.41739@J9fMcDP+FSVTSMOB+h/p7A
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald2.air.saab.se [136.163.212.4]);
	Wed, 07 Aug 2013 10:16:08 +0200 (CEST)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 146.75.247.197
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
X-List-Received-Date: Wed, 07 Aug 2013 08:16:43 -0000

--_000_BBCDB0B9B472124D9EED8CB900AA04CA1420D64Fcorpappl747corp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi.

I'm running trunk version 5079 on a rather normal PC. EHCI + UHCI controlle=
r.
I load all USB drivers including OHCI. Now with this latest version GRUB do=
esn't seem to want to talk to my keyboard anymore.
If I replug the device and reload usb_keyboard then it might work, but not =
right off the bat.
I also have a CCID smartcard reader and it is the same story there.
A normal keyboard plugged while running seems to work just fine though.
All devices are listed with the "usb" command. It looks like it can do cont=
rol transfers but not real transfers. (lost configuration, reset device?)
I noticed that Ales had a similar problem with the fuloong device with OHCI=
. I don't run OHCI so...

I am a little bit lost

--_000_BBCDB0B9B472124D9EED8CB900AA04CA1420D64Fcorpappl747corp_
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
span.EmailStyle17
	{mso-style-type:personal-compose;
	font-family:"Calibri","sans-serif";
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-family:"Calibri","sans-serif";
	mso-fareast-language:EN-US;}
@page WordSection1
	{size:612.0pt 792.0pt;
	margin:70.85pt 70.85pt 70.85pt 70.85pt;}
div.WordSection1
	{page:WordSection1;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"SV" link=3D"blue" vlink=3D"purple">
<div class=3D"WordSection1">
<p class=3D"MsoNormal">Hi.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">I'm running trunk version 5079 on a rather normal PC=
. EHCI &#43; UHCI controller.<o:p></o:p></p>
<p class=3D"MsoNormal">I load all USB drivers including OHCI. Now with this=
 latest version GRUB doesn't seem to want to talk to my keyboard anymore.<o=
:p></o:p></p>
<p class=3D"MsoNormal">If I replug the device and reload usb_keyboard then =
it might work, but not right off the bat.<o:p></o:p></p>
<p class=3D"MsoNormal">I also have a CCID smartcard reader and it is the sa=
me story there.<o:p></o:p></p>
<p class=3D"MsoNormal">A normal keyboard plugged while running seems to wor=
k just fine though.<o:p></o:p></p>
<p class=3D"MsoNormal">All devices are listed with the &quot;usb&quot; comm=
and. It looks like it can do control transfers but not real transfers. (los=
t configuration, reset device?)<o:p></o:p></p>
<p class=3D"MsoNormal">I noticed that Ales had a similar problem with the f=
uloong device with OHCI. I don't run OHCI so&#8230;
<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">I am a little bit lost <o:p></o:p></p>
</div>
</body>
</html>

--_000_BBCDB0B9B472124D9EED8CB900AA04CA1420D64Fcorpappl747corp_--

