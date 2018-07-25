Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fiEi6-0007bM-FZ
	for mharc-grub-devel@gnu.org; Wed, 25 Jul 2018 03:59:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60758)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <neil.baylis@hpe.com>) id 1fi7kp-0001C5-BY
	for grub-devel@gnu.org; Tue, 24 Jul 2018 20:34:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <neil.baylis@hpe.com>) id 1fi7kk-0002WG-C8
	for grub-devel@gnu.org; Tue, 24 Jul 2018 20:34:11 -0400
Received: from g9t5008.houston.hpe.com ([15.241.48.72]:38924)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <neil.baylis@hpe.com>) id 1fi7kk-0002Uc-0S
	for grub-devel@gnu.org; Tue, 24 Jul 2018 20:34:06 -0400
Received: from G1W8106.americas.hpqcorp.net (g1w8106.austin.hp.com
	[16.193.72.61])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-SHA384 (256/256 bits))
	(No client certificate requested)
	by g9t5008.houston.hpe.com (Postfix) with ESMTPS id B682257
	for <grub-devel@gnu.org>; Wed, 25 Jul 2018 00:34:04 +0000 (UTC)
Received: from G9W8670.americas.hpqcorp.net (16.220.49.29) by
	G1W8106.americas.hpqcorp.net (16.193.72.61) with Microsoft SMTP Server
	(TLS) id 15.0.1367.3; Wed, 25 Jul 2018 00:32:59 +0000
Received: from G2W6311.americas.hpqcorp.net (16.197.64.53) by
	G9W8670.americas.hpqcorp.net (16.220.49.29) with Microsoft SMTP Server
	(TLS) id 15.0.1367.3; Wed, 25 Jul 2018 00:32:58 +0000
Received: from NAM01-BN3-obe.outbound.protection.outlook.com (15.241.52.13) by
	G2W6311.americas.hpqcorp.net (16.197.64.53) with Microsoft SMTP
	Server (TLS)
	id 15.0.1367.3 via Frontend Transport; Wed, 25 Jul 2018 00:32:58 +0000
Received: from TU4PR8401MB0941.NAMPRD84.PROD.OUTLOOK.COM (10.169.46.151) by
	TU4PR8401MB0912.NAMPRD84.PROD.OUTLOOK.COM (10.169.46.146) with
	Microsoft SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.973.16; Wed, 25 Jul 2018 00:32:57 +0000
Received: from TU4PR8401MB0941.NAMPRD84.PROD.OUTLOOK.COM
	([fe80::4d0e:24ed:e93a:dea0]) by
	TU4PR8401MB0941.NAMPRD84.PROD.OUTLOOK.COM
	([fe80::4d0e:24ed:e93a:dea0%8]) with mapi id 15.20.0973.022;
	Wed, 25 Jul 2018 00:32:57 +0000
From: "Baylis, Neil" <neil.baylis@hpe.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: General Protection Fault while reading initrd from mdraid volume.
Thread-Topic: General Protection Fault while reading initrd from mdraid volume.
Thread-Index: AdQjrkzbTJIsx8nJS4WWDekPgk8CoQ==
Date: Wed, 25 Jul 2018 00:32:57 +0000
Message-ID: <TU4PR8401MB0941A44D81B3C93C6E6D6591E4540@TU4PR8401MB0941.NAMPRD84.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=neil.baylis@hpe.com; 
x-originating-ip: [108.185.212.83]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; TU4PR8401MB0912;
	6:Zq+NDKpy8Valj2A76WSb8vNSB/O0t2ZDg4hQPs/KLOQ2dbbycamTj1yrWQrQCgO6W00kBpAxVtNendrApZrgVwGohWicpCvZAf7ZGknVngueb8XtqBvabrX3peRQuaAFQt6iHdrwOxNxqbJC7ZQjrwUlI+J7Uiayss3UkVe5P2ZmZss19+Isbuv11j2o1Lso48qVNZUTGvpGaD25/UCHdAGAvImZVmQp+2zlPeQmpCLD2mBrl/CFqXzanqLyE3WWImaWwtAtKzuNpCqfHvTPRNRvOO/uR3X9pZ8MGDxqjftvfPUf6b3de2YLTY6PU8BiHCb6rFzMTe0j3/w0zirYRLY1DG9/r/5buNL3Wh81onbBWQQ3Eg1Yb1+TE+FDoLZEUybgMrIRGHPkU3QJU9GRJ9Z25s6w/NGIpHxoCUc6OeA46WJ75nzJE33DdDjjQfBjxXDell6VHj5/JUm4uBWLkw==;
	5:tIWeE/wx7mD3w+i3gOJzo+SyTXmauozEWkWEaJilD7uj19l0B6R8MULlxOSC3EP59vpGrKNejDMj1a2NGFYhhwnIdgP7UVTErWsnBrSvufm2zPTCkxIGCNZ4URNwqKur82rgh5AeWMpxbqAhl1tSLgo4gnpnuNYKn3kwUDrof1g=;
	7:MmdV5gukntfxnM1G6P2IRmwWyEkTGiSJKixw+I3D78hbnZ3RS3tAbWzbZ08XrlzQNqTXGSw0ecCBB0HNQhU2l4QW/FxD8SXp9L9TEUkF4U8E8cyCaQ3SwpXpcX56au5T+D0E2N9Veh6H3lY1yw5CJV56u3AWdjgHTdxu9wN3XYLaZ8W+bvh5euMWy/TEQ4QflFxyF+jn2LpNLg8/WV4XtMBoGxHBBO8he1N7aKkvEpuAVvZWz1mDY4Xp0yCdZMi7
x-ms-exchange-antispam-srfa-diagnostics: SOS;
x-ms-office365-filtering-correlation-id: 1844f24d-cd2c-47a0-31c6-08d5f1c62b11
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: BCL:0; PCL:0;
	RULEID:(7020095)(4652040)(8989117)(5600073)(711020)(4618075)(4534165)(4627221)(201703031133081)(201702281549075)(8990107)(2017052603328)(7153060)(7193020);
	SRVR:TU4PR8401MB0912; 
x-ms-traffictypediagnostic: TU4PR8401MB0912:
x-microsoft-antispam-prvs: <TU4PR8401MB09120B1BDDE47EED6855E663E4540@TU4PR8401MB0912.NAMPRD84.PROD.OUTLOOK.COM>
x-exchange-antispam-report-test: UriScan:(28532068793085)(21748063052155);
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(8211001083)(6040522)(2401047)(5005006)(8121501046)(93006095)(93001095)(3231311)(944501410)(52105095)(3002001)(10201501046)(6055026)(149027)(150027)(6041310)(20161123558120)(20161123562045)(20161123560045)(20161123564045)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(6072148)(201708071742011)(7699016);
	SRVR:TU4PR8401MB0912; BCL:0; PCL:0; RULEID:;
	SRVR:TU4PR8401MB0912; 
x-forefront-prvs: 0744CFB5E8
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(136003)(39860400002)(376002)(396003)(366004)(346002)(189003)(199004)(6306002)(99286004)(186003)(33656002)(478600001)(316002)(5250100002)(6506007)(102836004)(6436002)(476003)(5630700001)(53936002)(5660300001)(55016002)(14454004)(8676002)(8936002)(81166006)(2501003)(68736007)(7696005)(2900100001)(2906002)(5640700003)(7736002)(74316002)(6916009)(256004)(86362001)(9686003)(81156014)(54896002)(25786009)(3846002)(790700001)(6116002)(105586002)(106356001)(66066001)(14444005)(97736004)(486006)(26005)(2351001);
	DIR:OUT; SFP:1102; SCL:1; SRVR:TU4PR8401MB0912;
	H:TU4PR8401MB0941.NAMPRD84.PROD.OUTLOOK.COM; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; MX:1; A:1; 
received-spf: None (protection.outlook.com: hpe.com does not designate
	permitted sender hosts)
x-microsoft-antispam-message-info: wvoDFv+3sw923DhdxxpgbC3Qwisa7z9QPgBGLNY8TrB8+XAozW64SYxnPKXAy5VhiJmxGsHHQWVyrmgnaCfYUCJgoXNqq2TZMVj4OcNf4fW5cJYHmXo96HU3CihcHhzf8A0u4v7jFUxzUhsqRfcL4YYBffl0/QeSuyDQtseC3b9/qnECOdyNZguEOhbytHNmh75CRyVpB+qgguM319iisYd72Qp6CkV5Xk392gx1NFX6hS6QcjjWbUH8PP0w+soJFnMdu2F2W1EfH9cl0qIQxYMeHTgcgiWAtDwe3774pSHk9L4jTn/tr6j85kyBU2f+8I6PrJTBHkZgGfzHjv9fDLaSlu7DN3QbMjMI9EZUnUA=
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: multipart/alternative;
	boundary="_000_TU4PR8401MB0941A44D81B3C93C6E6D6591E4540TU4PR8401MB0941_"
MIME-Version: 1.0
X-MS-Exchange-CrossTenant-Network-Message-Id: 1844f24d-cd2c-47a0-31c6-08d5f1c62b11
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Jul 2018 00:32:57.0478 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TU4PR8401MB0912
X-OriginatorOrg: hpe.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 15.241.48.72
X-Mailman-Approved-At: Wed, 25 Jul 2018 03:59:49 -0400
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
X-List-Received-Date: Wed, 25 Jul 2018 00:34:16 -0000

--_000_TU4PR8401MB0941A44D81B3C93C6E6D6591E4540TU4PR8401MB0941_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

I'm working on an embedded system with many already installed units, and mu=
ltiple different boot architectures. I'm in the process of updating the fir=
mware to use grub 2.02 instead of 1.95. We're booting a custom linux kernel=
, and have a custom bios.

I have encountered a problem on one kind of hardware. The same thing works =
correctly in all other systems. The nature of the problem is that while gru=
b is reading the initrd file, it hits a GPF. The bios prints out a register=
 dump and returns to grub, which promptly hits another GPF. This goes on fo=
rever until I powercycle the system.

We're using official debian grub packages. I see the problem in Debian 2.02=
~beta2-22+deb8u1, Debian 2.02~beta3-5, as well as in grub built from the to=
p of the grub source tree about two weeks ago. It never fails on grub 1.95.

The unique thing about the systems that fail is that they do not use efi, a=
nd they are booting from mdraid partitions. All the systems with efi work f=
ine, with or without mdraid. All the non-efi systems with only a single boo=
t drive (no raid) work fine.

When it hits the GPF, the EIP is pointing into the middle of a block of zer=
oes. Seems unlikely to be a real code area.

Here are some further things I've found out:


1.  If I enter the grub command prompt and execute the grub commands manual=
ly, it works. The same commands read from the grub.cfg file hit the error.



2.  If I edit the grub.cfg and insert a 3 second sleep after it reads the k=
ernel, but before it reads the initrd, then it works.


3.  If I hack the function grub_cmd_initrd() by adding a call to invalidate=
 the grub cache at the beginning of the function, that makes it work.


4.  I booted into a failing system using a rescue boot method, and deleted =
all the raid partitions. Since we use raid metadata format 1.0, the system =
should still be bootable as a raw disk instead of as a raid. I rebooted, an=
d was dropped into grub-rescue because it couldn't find the original raid v=
olume that was there when I ran grub-install. However, I pointed it to the =
/boot on the raw disk device (hd0,2) and voila, it was able to boot. This m=
akes me think the problem is in grub's low level raid code for the i386-pc =
case. i.e., grub was reading the exact same blocks that it reads in the fai=
lure case, but it was reading them without using the mdraid driver. With th=
e mdraid driver, it fails.



5.  The initrd is about 5.7 Mbytes in size. I copied a smaller one from ano=
ther system that was only 3.6 Mbytes. That enabled it to work. I suspect th=
is is because the smaller initrd was so small that it finished loading befo=
re the 2 seconds elapsed.



6.  Changing the mdraid metadata format doesn't help. I've tried 0.9, 1.0, =
and 1.2. All  behave the same way.

I began suspecting some interaction with the cache when I noticed that the =
cache timeout is 2 seconds, and I had separately found that a delay > 2 sec=
onds would fix the problem. So there's some kind of interaction between the=
 raid driver and the grub cache that hits this. I tried changing the cache =
algorithm in various ways so that blocks would hash to different locations,=
 but this didn't help. I also tried locating /boot in a different partition=
, and this didn't help either.

So at the moment, I can proceed with the workaround of adding a sleep in th=
e grub.cfg file. However, it would be much better if we could get clarity t=
hat this is indeed a grub bug. I hesitate to file a bug at the moment becau=
se it would be very difficult to provide a way to reproduce it. I'm working=
 to see if I can reproduce it on generic hardware.

If anyone can provide hints for how to debug this, it would be most welcome=
. At the moment I'm modifying the source, adding printouts etc., then recom=
piling grub and reinstalling it on the target. Also, if anyone knows a quic=
k hack to disable the grub cache, I'd like to try it.

Thanks,

Neil Baylis



--_000_TU4PR8401MB0941A44D81B3C93C6E6D6591E4540TU4PR8401MB0941_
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
@font-face
	{font-family:Consolas;
	panose-1:2 11 6 9 2 2 4 3 2 4;}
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
p.MsoListParagraph, li.MsoListParagraph, div.MsoListParagraph
	{mso-style-priority:34;
	margin-top:0in;
	margin-right:0in;
	margin-bottom:0in;
	margin-left:.5in;
	margin-bottom:.0001pt;
	font-size:11.0pt;
	font-family:"Calibri",sans-serif;}
span.EmailStyle17
	{mso-style-type:personal-compose;
	font-family:Consolas;
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-family:"Calibri",sans-serif;}
@page WordSection1
	{size:8.5in 11.0in;
	margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
	{page:WordSection1;}
/* List Definitions */
@list l0
	{mso-list-id:1870296170;
	mso-list-type:hybrid;
	mso-list-template-ids:-1988071342 67698703 67698713 67698715 67698703 6769=
8713 67698715 67698703 67698713 67698715;}
@list l0:level1
	{mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;}
@list l0:level2
	{mso-level-number-format:alpha-lower;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;}
@list l0:level3
	{mso-level-number-format:roman-lower;
	mso-level-tab-stop:none;
	mso-level-number-position:right;
	text-indent:-9.0pt;}
@list l0:level4
	{mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;}
@list l0:level5
	{mso-level-number-format:alpha-lower;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;}
@list l0:level6
	{mso-level-number-format:roman-lower;
	mso-level-tab-stop:none;
	mso-level-number-position:right;
	text-indent:-9.0pt;}
@list l0:level7
	{mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;}
@list l0:level8
	{mso-level-number-format:alpha-lower;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;}
@list l0:level9
	{mso-level-number-format:roman-lower;
	mso-level-tab-stop:none;
	mso-level-number-position:right;
	text-indent:-9.0pt;}
ol
	{margin-bottom:0in;}
ul
	{margin-bottom:0in;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-US" link=3D"#0563C1" vlink=3D"#954F72">
<div class=3D"WordSection1">
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
">I&#8217;m working on an embedded system with many already installed units=
, and multiple different boot architectures. I&#8217;m in the process of up=
dating the firmware to use grub 2.02 instead of
 1.95. We&#8217;re booting a custom linux kernel, and have a custom bios.<o=
:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
">I have encountered a problem on one kind of hardware. The same thing work=
s correctly in all other systems. The nature of the problem is that while g=
rub is reading the initrd file, it hits
 a GPF. The bios prints out a register dump and returns to grub, which prom=
ptly hits another GPF. This goes on forever until I powercycle the system.<=
o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
">We&#8217;re using official debian grub packages. I see the problem in Deb=
ian 2.02~beta2-22&#43;deb8u1, Debian 2.02~beta3-5, as well as in grub built=
 from the top of the grub source tree about two
 weeks ago. It never fails on grub 1.95.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
">The unique thing about the systems that fail is that they do not use efi,=
 and they are booting from mdraid partitions. All the systems with efi work=
 fine, with or without mdraid. All the
 non-efi systems with only a single boot drive (no raid) work fine.<o:p></o=
:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
">When it hits the GPF, the EIP is pointing into the middle of a block of z=
eroes. Seems unlikely to be a real code area.
<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
">Here are some further things I&#8217;ve found out:<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoListParagraph" style=3D"text-indent:-.25in;mso-list:l0 level=
1 lfo1"><![if !supportLists]><span style=3D"font-size:10.0pt;font-family:Co=
nsolas"><span style=3D"mso-list:Ignore">1.<span style=3D"font:7.0pt &quot;T=
imes New Roman&quot;">&nbsp;
</span></span></span><![endif]><span style=3D"font-size:10.0pt;font-family:=
Consolas">If I enter the grub command prompt and execute the grub commands =
manually, it works. The same commands read from the grub.cfg file hit the e=
rror.<o:p></o:p></span></p>
<p class=3D"MsoListParagraph"><span style=3D"font-size:10.0pt;font-family:C=
onsolas"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoListParagraph" style=3D"text-indent:-.25in;mso-list:l0 level=
1 lfo1"><![if !supportLists]><span style=3D"font-size:10.0pt;font-family:Co=
nsolas"><span style=3D"mso-list:Ignore">2.<span style=3D"font:7.0pt &quot;T=
imes New Roman&quot;">&nbsp;
</span></span></span><![endif]><span style=3D"font-size:10.0pt;font-family:=
Consolas">If I edit the grub.cfg and insert a 3 second sleep after it reads=
 the kernel, but before it reads the initrd, then it works.<o:p></o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoListParagraph" style=3D"text-indent:-.25in;mso-list:l0 level=
1 lfo1"><![if !supportLists]><span style=3D"font-size:10.0pt;font-family:Co=
nsolas"><span style=3D"mso-list:Ignore">3.<span style=3D"font:7.0pt &quot;T=
imes New Roman&quot;">&nbsp;
</span></span></span><![endif]><span style=3D"font-size:10.0pt;font-family:=
Consolas">If I hack the function grub_cmd_initrd() by adding a call to inva=
lidate the grub cache at the beginning of the function, that makes it work.=
<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoListParagraph" style=3D"text-indent:-.25in;mso-list:l0 level=
1 lfo1"><![if !supportLists]><span style=3D"font-size:10.0pt;font-family:Co=
nsolas"><span style=3D"mso-list:Ignore">4.<span style=3D"font:7.0pt &quot;T=
imes New Roman&quot;">&nbsp;
</span></span></span><![endif]><span style=3D"font-size:10.0pt;font-family:=
Consolas">I booted into a failing system using a rescue boot method, and de=
leted all the raid partitions. Since we use raid metadata format 1.0, the s=
ystem should still be bootable as
 a raw disk instead of as a raid. I rebooted, and was dropped into grub-res=
cue because it couldn&#8217;t find the original raid volume that was there =
when I ran grub-install. However, I pointed it to the /boot on the raw disk=
 device (hd0,2) and voila, it was able
 to boot. This makes me think the problem is in grub&#8217;s low level raid=
 code for the i386-pc case. i.e., grub was reading the exact same blocks th=
at it reads in the failure case, but it was reading them without using the =
mdraid driver. With the mdraid driver,
 it fails.<o:p></o:p></span></p>
<p class=3D"MsoListParagraph"><span style=3D"font-size:10.0pt;font-family:C=
onsolas"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoListParagraph" style=3D"text-indent:-.25in;mso-list:l0 level=
1 lfo1"><![if !supportLists]><span style=3D"font-size:10.0pt;font-family:Co=
nsolas"><span style=3D"mso-list:Ignore">5.<span style=3D"font:7.0pt &quot;T=
imes New Roman&quot;">&nbsp;
</span></span></span><![endif]><span style=3D"font-size:10.0pt;font-family:=
Consolas">The initrd is about 5.7 Mbytes in size. I copied a smaller one fr=
om another system that was only 3.6 Mbytes. That enabled it to work. I susp=
ect this is because the smaller initrd
 was so small that it finished loading before the 2 seconds elapsed.<o:p></=
o:p></span></p>
<p class=3D"MsoListParagraph"><span style=3D"font-size:10.0pt;font-family:C=
onsolas"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoListParagraph" style=3D"text-indent:-.25in;mso-list:l0 level=
1 lfo1"><![if !supportLists]><span style=3D"font-size:10.0pt;font-family:Co=
nsolas"><span style=3D"mso-list:Ignore">6.<span style=3D"font:7.0pt &quot;T=
imes New Roman&quot;">&nbsp;
</span></span></span><![endif]><span style=3D"font-size:10.0pt;font-family:=
Consolas">Changing the mdraid metadata format doesn&#8217;t help. I&#8217;v=
e tried 0.9, 1.0, and 1.2. All&nbsp; behave the same way.<o:p></o:p></span>=
</p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
">I began suspecting some interaction with the cache when I noticed that th=
e cache timeout is 2 seconds, and I had separately found that a delay &gt; =
2 seconds would fix the problem. So there&#8217;s
 some kind of interaction between the raid driver and the grub cache that h=
its this. I tried changing the cache algorithm in various ways so that bloc=
ks would hash to different locations, but this didn&#8217;t help. I also tr=
ied locating /boot in a different partition,
 and this didn&#8217;t help either.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
">So at the moment, I can proceed with the workaround of adding a sleep in =
the grub.cfg file. However, it would be much better if we could get clarity=
 that this is indeed a grub bug. I hesitate
 to file a bug at the moment because it would be very difficult to provide =
a way to reproduce it. I&#8217;m working to see if I can reproduce it on ge=
neric hardware.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
">If anyone can provide hints for how to debug this, it would be most welco=
me. At the moment I&#8217;m modifying the source, adding printouts etc., th=
en recompiling grub and reinstalling it on
 the target. Also, if anyone knows a quick hack to disable the grub cache, =
I&#8217;d like to try it.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
">Thanks,<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
">Neil Baylis<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:10.0pt;font-family:Consolas=
"><o:p>&nbsp;</o:p></span></p>
</div>
</body>
</html>

--_000_TU4PR8401MB0941A44D81B3C93C6E6D6591E4540TU4PR8401MB0941_--

