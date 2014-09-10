Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XRmbq-0007CO-Rs
	for mharc-grub-devel@gnu.org; Wed, 10 Sep 2014 14:27:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48787)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Sajeesh.Kochunny@Emulex.Com>) id 1XRiBv-0001Vt-FW
	for grub-devel@gnu.org; Wed, 10 Sep 2014 09:44:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Sajeesh.Kochunny@Emulex.Com>) id 1XRiBn-0000b8-Qn
	for grub-devel@gnu.org; Wed, 10 Sep 2014 09:44:11 -0400
Received: from cmexedge2.ext.emulex.com ([138.239.224.100]:55596)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Sajeesh.Kochunny@Emulex.Com>) id 1XRiBn-0000aq-It
	for grub-devel@gnu.org; Wed, 10 Sep 2014 09:44:03 -0400
Received: from CMEXHTCAS2.ad.emulex.com (138.239.115.218) by
	CMEXEDGE2.ext.emulex.com (138.239.224.100) with Microsoft SMTP Server
	(TLS) id 14.3.174.1; Wed, 10 Sep 2014 06:13:14 -0700
Received: from CMEXMB1.ad.emulex.com ([169.254.1.13]) by
	CMEXHTCAS2.ad.emulex.com ([2002:8aef:73da::8aef:73da]) with mapi id
	14.03.0174.001; Wed, 10 Sep 2014 06:13:04 -0700
From: Sajeesh Kochunny <Sajeesh.Kochunny@Emulex.Com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Grub2 queries link status using GetStatus API quite often
Thread-Topic: Grub2 queries link status using GetStatus API quite often
Thread-Index: Ac/M+PIdIh4tm5m1TXqWRncm81Qw2g==
Date: Wed, 10 Sep 2014 13:13:04 +0000
Message-ID: <49178FDCAE65D7429FD7FE232DCBE3CB301EEE11@CMEXMB1.ad.emulex.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.226.252.20]
Content-Type: multipart/alternative;
	boundary="_000_49178FDCAE65D7429FD7FE232DCBE3CB301EEE11CMEXMB1ademulex_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8
X-Received-From: 138.239.224.100
X-Mailman-Approved-At: Wed, 10 Sep 2014 14:27:14 -0400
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
X-List-Received-Date: Wed, 10 Sep 2014 13:44:19 -0000

--_000_49178FDCAE65D7429FD7FE232DCBE3CB301EEE11CMEXMB1ademulex_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hello,

Recently we have an issue where is link status Is queried very often which =
is slowing down the PXE boot process.  grub2 is querying link status freque=
ntly using GetStatus API.
Can you please confirm under what conditions link status gets queried ??

Thanks,
Sajeesh.

--_000_49178FDCAE65D7429FD7FE232DCBE3CB301EEE11CMEXMB1ademulex_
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
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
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
	{mso-style-type:personal-compose;
	font-family:"Calibri","sans-serif";
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-family:"Calibri","sans-serif";}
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
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-US" link=3D"blue" vlink=3D"purple">
<div class=3D"WordSection1">
<p class=3D"MsoNormal">Hello,<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Recently we have an issue where is link status Is qu=
eried very often which is slowing down the PXE boot process. &nbsp;grub2 is=
 querying link status frequently using GetStatus API.
<o:p></o:p></p>
<p class=3D"MsoNormal">Can you please confirm under what conditions link st=
atus gets queried ??<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Thanks,<o:p></o:p></p>
<p class=3D"MsoNormal">Sajeesh.<o:p></o:p></p>
</div>
</body>
</html>

--_000_49178FDCAE65D7429FD7FE232DCBE3CB301EEE11CMEXMB1ademulex_--

