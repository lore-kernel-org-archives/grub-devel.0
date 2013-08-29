Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VEwOJ-0001Ie-Uh
	for mharc-grub-devel@gnu.org; Thu, 29 Aug 2013 03:11:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47175)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VEwO9-0001IK-Da
	for grub-devel@gnu.org; Thu, 29 Aug 2013 03:11:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VEwNz-0007lj-84
	for grub-devel@gnu.org; Thu, 29 Aug 2013 03:11:29 -0400
Received: from weald.air.saab.se ([136.163.212.3]:46439)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VEwNy-0007jw-T1
	for grub-devel@gnu.org; Thu, 29 Aug 2013 03:11:19 -0400
Received: from mailhub1.air.saab.se ([136.163.213.4])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id r7T7B7OT018813
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 29 Aug 2013 09:11:07 +0200
Received: from corpappl742.corp.saab.se ([136.163.101.17])
	by mailhub1.air.saab.se (8.13.8/8.13.8) with ESMTP id r7T7Axtm010244
	for <grub-devel@gnu.org>; Thu, 29 Aug 2013 09:10:59 +0200
Received: from CORPAPPL747.corp.saab.se ([169.254.4.137]) by
	corpappl742.corp.saab.se ([136.163.101.17]) with mapi id 14.03.0158.001;
	Thu, 29 Aug 2013 09:10:58 +0200
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: USB 1.0/1.1 devices on modern machines with only EHCI/XHCI.
Thread-Topic: USB 1.0/1.1 devices on modern machines with only EHCI/XHCI.
Thread-Index: Ac6khhy+4ZMkjubhSL6AzAk+3ww5eQ==
Date: Thu, 29 Aug 2013 07:10:58 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F91C424@corpappl747.corp.saab.se>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: multipart/alternative;
	boundary="_000_BBCDB0B9B472124D9EED8CB900AA04CA1F91C424corpappl747corp_"
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: r7T7Axtm010244
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=2.594, required 5, BAYES_50 0.80,
	HTML_MESSAGE 0.00, PB_NE_FROMS 1.00, RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1378365060.52667@RExkBo+BeZ4lz4oD6ki58w
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Thu, 29 Aug 2013 09:11:07 +0200 (CEST)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 136.163.212.3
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
X-List-Received-Date: Thu, 29 Aug 2013 07:11:38 -0000

--_000_BBCDB0B9B472124D9EED8CB900AA04CA1F91C424corpappl747corp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi,

Is there a known problem with these devices in GRUB?
I have a core i7 based Dell Latitude 6430 with an integrated broadcom smart=
 card reader. The devices looks like it is a USB 1.0/1.1 device, probably s=
itting behind some hub to the EHCI-controller.
As far as I can tell, this machine does not have a companion UHCI controlle=
r at all.
GRUB does not detect this device. I had a older machine with the same broad=
com smart card reader but sitting on a companion controller UHCI. That work=
ed just fine.

Regards,
Christian


--_000_BBCDB0B9B472124D9EED8CB900AA04CA1F91C424corpappl747corp_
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
<p class=3D"MsoNormal">Hi,<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Is there a known problem with these devices in GRUB?=
 <o:p></o:p></p>
<p class=3D"MsoNormal">I have a core i7 based Dell Latitude 6430 with an in=
tegrated broadcom smart card reader. The devices looks like it is a USB 1.0=
/1.1 device, probably sitting behind some hub to the EHCI-controller.<o:p><=
/o:p></p>
<p class=3D"MsoNormal">As far as I can tell, this machine does not have a c=
ompanion UHCI controller at all.<o:p></o:p></p>
<p class=3D"MsoNormal">GRUB does not detect this device. I had a older mach=
ine with the same broadcom smart card reader but sitting on a companion con=
troller UHCI. That worked just fine.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Regards,<o:p></o:p></p>
<p class=3D"MsoNormal">Christian<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
</div>
</body>
</html>

--_000_BBCDB0B9B472124D9EED8CB900AA04CA1F91C424corpappl747corp_--

