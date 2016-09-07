Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bhdgi-0003hq-In
	for mharc-grub-devel@gnu.org; Wed, 07 Sep 2016 10:18:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58389)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sakar.arora@nxp.com>) id 1bhdgf-0003fG-7Y
	for grub-devel@gnu.org; Wed, 07 Sep 2016 10:18:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sakar.arora@nxp.com>) id 1bhdga-0007x9-Pc
	for grub-devel@gnu.org; Wed, 07 Sep 2016 10:18:48 -0400
Received: from mail-db5eur01on0070.outbound.protection.outlook.com
	([104.47.2.70]:1920
	helo=EUR01-DB5-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sakar.arora@nxp.com>) id 1bhdga-0007wF-Az
	for grub-devel@gnu.org; Wed, 07 Sep 2016 10:18:44 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=xh798hj+mk32bGd3mXMGsYaJhf0Vlxw776mpOVE10bI=;
	b=AaCgvkUl6Cb4LCr1VT0TPpdt6Ikj8sybpeIGzVhkhN/y++03jgBeDErakQPansFFJ3sBJ2c6sxy5BlzFrP54ZhgOzkiL2tCc8qAnEWFWncInBs0iAEzrwXY5arOy/jNazoWhC7vuP3tZrFtjApTEBSMLqbkWzz3C7j7ExZdteqU=
Received: from VI1PR04MB2173.eurprd04.prod.outlook.com (10.166.43.147) by
	DB6PR0401MB2296.eurprd04.prod.outlook.com (10.168.54.145) with
	Microsoft SMTP Server (version=TLS1_0,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA_P384) id
	15.1.609.3; Wed, 7 Sep 2016 11:45:50 +0000
Received: from VI1PR04MB2173.eurprd04.prod.outlook.com ([10.166.43.147]) by
	VI1PR04MB2173.eurprd04.prod.outlook.com ([10.166.43.147]) with mapi id
	15.01.0609.013; Wed, 7 Sep 2016 11:45:49 +0000
From: Sakar Arora <sakar.arora@nxp.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
CC: Bhupesh Sharma <bhupesh.sharma@nxp.com>
Subject: TFTP issue with large block sizes
Thread-Topic: TFTP issue with large block sizes
Thread-Index: AdII/UEYqqBVgte5RpGaOm8Uky9KZA==
Date: Wed, 7 Sep 2016 11:45:49 +0000
Message-ID: <VI1PR04MB217353DCD34AB8683C27699AF8F80@VI1PR04MB2173.eurprd04.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=sakar.arora@nxp.com; 
x-originating-ip: [192.88.169.1]
x-ms-office365-filtering-correlation-id: 0571bab7-8962-43d1-6c5c-08d3d71483ad
x-microsoft-exchange-diagnostics: 1; DB6PR0401MB2296;
	6:P2sljR+uTRDxQ+3BqHk4HQTpAIR6yAhGVoQ3WEyb47zW/sZjPrzCCz4VLHu29hA5AepSvco3Q4XNIrwhfI32YgFKIj4JTSbcBgkKGho7XTTyjQLqJMXgrtOJJCrkGreqOjmAdkFxpkaAXeZo0OhIK/igLb12k12zuaHrIsYSVSHb9tqN3JRqWTR4XABF46Eac2ZhD888dVRVkB/NWtDSSPM1PIPiEWSjOoB3kPkjc3apN/7zNxcJaO7minRujgecA+X6ylC87pMELjZRSr4p5m+m8+GQMIc80at1MxHOzD1jgMuR2aZw4X930CFJFyZfeqd71Uu4oXvwCdulIMLpGQ==;
	5:PogW59TR8X5yRmPMjyTfEeDI+awTYvY7WT2Eu/20kJCN2w9C9QErr3DJzKMBk8Te5mXLGJHltBMqya0Tvb3Jdag6nNwNcPymawAqu81/bFYjCyi8hTv5TKfAxa7hcUhpb81ILVF6/dtZvfd8iKMmoA==;
	24:YT5nOXF5XnKaS/nJltNeR0pf4gt8ZOHn50uk840sO/Fqk6vyB3P6hPxDt95VpInMLy5Gybw+IZhNLhRkq91idBPaxYjkGc3naGoJfAVk824=;
	7:VoHfvLE/t/zsl3yFBUklKm0khzurhDrvMXcXFYhfRncrhwye1o3+q6VvB9X8ptCwH2mIjvAZ2s8TkAJq2j1HKNuqtXK7Aw9LsYHWoDRm8kSEXNnPx+xIleCZJr1ULh7j3bEEV2QAouKYD+QhCbt3lgbDGJP6tqBGwSIDoMjynOvQ3KGRMVKmC5TP1Voy9Vk3sNiu/jAIHoLQxX+2JQjyOpZTvRr8fEEo9Z7WcmvOhoObd8rSqwH3ot4ZgnR64dgC
x-microsoft-antispam: UriScan:;BCL:0;PCL:0;RULEID:;SRVR:DB6PR0401MB2296;
x-microsoft-antispam-prvs: <DB6PR0401MB22969796BE37BA2951B6DE92F8F80@DB6PR0401MB2296.eurprd04.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:(21748063052155);
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(6040176)(601004)(2401047)(8121501046)(5005006)(10201501046)(3002001)(6055026);
	SRVR:DB6PR0401MB2296; BCL:0; PCL:0; RULEID:;
	SRVR:DB6PR0401MB2296; 
x-forefront-prvs: 0058ABBBC7
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10009020)(6009001)(7916002)(199003)(189002)(3846002)(16236675004)(101416001)(5660300001)(66066001)(54356999)(86362001)(8936002)(50986999)(76576001)(81156014)(189998001)(110136002)(7696003)(15975445007)(7846002)(9326002)(9686002)(81166006)(7736002)(106356001)(19580395003)(2501003)(74316002)(19300405004)(77096005)(790700001)(586003)(68736007)(2351001)(33656002)(229853001)(4326007)(5002640100001)(450100001)(102836003)(105586002)(2906002)(87936001)(97736004)(3660700001)(6116002)(19625215002)(122556002)(5640700001)(5630700001)(3280700002)(2900100001)(8676002)(10400500002)(92566002);
	DIR:OUT; SFP:1101; SCL:1; SRVR:DB6PR0401MB2296;
	H:VI1PR04MB2173.eurprd04.prod.outlook.com; FPR:; SPF:None;
	PTR:InfoNoRecords; A:1; MX:1; LANG:en; 
received-spf: None (protection.outlook.com: nxp.com does not designate
	permitted sender hosts)
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: multipart/alternative;
	boundary="_000_VI1PR04MB217353DCD34AB8683C27699AF8F80VI1PR04MB2173eurp_"
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Sep 2016 11:45:49.6799 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB6PR0401MB2296
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.2.70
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
X-List-Received-Date: Wed, 07 Sep 2016 14:18:50 -0000

--_000_VI1PR04MB217353DCD34AB8683C27699AF8F80VI1PR04MB2173eurp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi

The tftp block size is hardcoded in grub source code to 1024 bytes. I made =
some changes to alter block size via grub environment variable to increase =
tftp download speed.
But I am facing reliability issues with large block sizes that lead to IP p=
acket fragmentation, though the download speed does increase proportionatel=
y with block size.

Downloading kernel Image.gz via linux command fails at times with "timeout =
reading ./Image.gz" error message. Has anybody else tried playing with the =
tftp block size?
What are your observations?

This is on grub master branch. Boot firmware is UEFI on aarch64.

Thanks
Sakar


--_000_VI1PR04MB217353DCD34AB8683C27699AF8F80VI1PR04MB2173eurp_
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
	{margin:0in;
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
<body lang=3D"EN-US" link=3D"#0563C1" vlink=3D"#954F72">
<div class=3D"WordSection1">
<p class=3D"MsoNormal">Hi<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">The tftp block size is hardcoded in grub source code=
 to 1024 bytes. I made some changes to alter block size via grub environmen=
t variable to increase tftp download speed.<o:p></o:p></p>
<p class=3D"MsoNormal">But I am facing reliability issues with large block =
sizes that lead to IP packet fragmentation, though the download speed does =
increase proportionately with block size.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Downloading kernel Image.gz via linux command fails =
at times with &#8220;timeout reading ./Image.gz&#8221; error message. Has a=
nybody else tried playing with the tftp block size?<o:p></o:p></p>
<p class=3D"MsoNormal">What are your observations?<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">This is on grub master branch. Boot firmware is UEFI=
 on aarch64.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Thanks<o:p></o:p></p>
<p class=3D"MsoNormal">Sakar<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
</div>
</body>
</html>

--_000_VI1PR04MB217353DCD34AB8683C27699AF8F80VI1PR04MB2173eurp_--

