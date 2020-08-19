Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k8OOH-0008KI-I2
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2020 09:44:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33034)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <naveenchaudhary2010@hotmail.com>)
 id 1k8LMe-0005RG-Rk; Wed, 19 Aug 2020 06:30:40 -0400
Received: from mail-bn8nam11olkn2081.outbound.protection.outlook.com
 ([40.92.20.81]:52649 helo=NAM11-BN8-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <naveenchaudhary2010@hotmail.com>)
 id 1k8LMa-0001B0-G9; Wed, 19 Aug 2020 06:30:40 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=nywhDSOYFqE6fmnE2piKRu76xL6pH5d37E/qSOMNMMJuh0o0b0W5QN1UKGWKpSVxXmCEUj3lNSTh5ydtExUHcLVFfwBIEcw5KTGQQJsELiGbR94PHCk4joOUZ1QXaRtOBRmG5iNwhc0QiLMfyB3zG88isvjA9s3+UMjCWYm0lcmwUjlcJyOb+EQuvbCPNc5Ij3YpcDte2I93Rett1KjriawCWDhOt1rM9c1cqWt/gxGJck3N9JvNIuMKYLdrQMRrk7SXO1mWsQPxOrgsSQJ7Zy3XgP4SU0B20+509nccqtjg4HX+6K5JvtNtyBuh2s8bC6so4ZNp3V43OlpaD1gF+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TAoYUcx0S76oD0AU98aAgFU+jGFR2T6UkoxGSpKixig=;
 b=oO/YYYMUTkS71gp2o8+T9tlyDUm/i87J1iyV0AG6jZHFB2S0bkDMhPRyHcguna2tUNrEEsErjYeYzu05aPJv88dsAjJF61Aem6wTk/w4+lVnY9p3ItjRAFtIj2fYpG6xmsjgBXwW0It+BOSrjdy+rCG9siaNLYIyMXlEEgqFhXdDxUrCTQdyUnr7YQfPSoaVKaXOXs9TagNhZVK4MdXSRWUSMBZknFY7L8J3m9cr6uH4IXLUkcx7khZbKmgKSO0WlI9bj3cqkvl9mFTY+Wl2eJkRy0SrrhvcQr4l5N4ZdoDwnNLWgfMc0L32Ws0U5EXy0hNWvpBTiHruWolCSnsEpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TAoYUcx0S76oD0AU98aAgFU+jGFR2T6UkoxGSpKixig=;
 b=CaArxBBnzZtGiRYLHOPumEW9A3bmvUMyJDvSctDFyoXKpil9xu4ynQ1VsPXjyXzqWMgrRnfyueRnqQVmXMAof5c3bc+qEdYZoR57S8/2enMOFUL+3AOGBMJzPlyKz2QTLZsnU0Qq/wW82SV77I67L5WzirAeFfwN75eOeW+nFw4mo2qDSV3cwQ/ZZ2T2qgyUq50v3Vr2DiVmQRxZAWgOv9dKvdRRJVCFO0at+HYOt7yOFvDhK9KB8XsueJ92ogKJuLiyWTev2hQmSRC455jvs2H3SYzDmxQqtIaTKXnjpmLvTbX7tJNb3nBpQ/FGwcOLFT6qWx/fIr31ezGFVr9mog==
Received: from BN8NAM11FT052.eop-nam11.prod.protection.outlook.com
 (2a01:111:e400:fc4b::4a) by
 BN8NAM11HT082.eop-nam11.prod.protection.outlook.com (2a01:111:e400:fc4b::240)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3305.24; Wed, 19 Aug
 2020 10:30:34 +0000
Received: from MN2PR14MB2990.namprd14.prod.outlook.com
 (2a01:111:e400:fc4b::4f) by BN8NAM11FT052.mail.protection.outlook.com
 (2a01:111:e400:fc4b::466) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3283.16 via Frontend
 Transport; Wed, 19 Aug 2020 10:30:34 +0000
Received: from MN2PR14MB2990.namprd14.prod.outlook.com
 ([fe80::6870:8060:2ecd:38ab]) by MN2PR14MB2990.namprd14.prod.outlook.com
 ([fe80::6870:8060:2ecd:38ab%7]) with mapi id 15.20.3305.024; Wed, 19 Aug 2020
 10:30:34 +0000
From: Naveen Chaudhary <naveenchaudhary2010@hotmail.com>
To: "bug-grub@gnu.org" <bug-grub@gnu.org>, "grub-devel@gnu.org"
 <grub-devel@gnu.org>
Subject: Re: GRUB build failure
Thread-Topic: GRUB build failure
Thread-Index: AQHWdhIlKgalaasrKkaFLHw5zKoLt6k/OyiZ
Date: Wed, 19 Aug 2020 10:30:34 +0000
Message-ID: <MN2PR14MB2990A9AE992CA2B4AF2D9BAFA25D0@MN2PR14MB2990.namprd14.prod.outlook.com>
References: <MN2PR14MB29901D4F8C71BE0C5AF6736FA25D0@MN2PR14MB2990.namprd14.prod.outlook.com>
In-Reply-To: <MN2PR14MB29901D4F8C71BE0C5AF6736FA25D0@MN2PR14MB2990.namprd14.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-incomingtopheadermarker: OriginalChecksum:BCEB933BB1CB21EE7522A9716ED091E161EEA216AF4E11B19A8714D4D941F43D;
 UpperCasedChecksum:14308EFAF9144449E1E03E7F03619CA5D6D0397981E32442C65C7622712A3F13;
 SizeAsReceived:6964; Count:44
x-ms-exchange-messagesentrepresentingtype: 1
x-tmn: [WBMNIFqgyVenbLwnZMP3MM4IX6JX7wH1C61t6AcJng/LNQXSOdnv0Q==]
x-ms-publictraffictype: Email
x-incomingheadercount: 44
x-eopattributedmessage: 0
x-ms-office365-filtering-correlation-id: 9d5e5574-c880-4fba-f643-08d8442ae7e0
x-ms-traffictypediagnostic: BN8NAM11HT082:
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: z+NzoIz4+2gqsUsnzf5LXAC79XNrj3/1/ykE9uuWb+DAPNelcLrox5Wvcae2Q9PTT9eFldinAFnSBH9enJ6Rf7dH0yT5EwMpmp2db+hCdh0vcWu6fJcAXJ0C7Ak3B/vNUR3azGDENukYkdZ8weHFuRXZtVsKxhdDutpZMjGjKsPkrvOEB6DQGqqRPBDMTO4VDFvxBZBGOnlY3Kkz8n0tURxxbuZp3D9YHmjQatanbUXtuuHwy15NXlq3PJuQO3AQ
x-ms-exchange-antispam-messagedata: VELYfEXawZTvD0lLczhrcG7ndu/X0XdIhj48Zn0OxstniTd1LfG9PNabbfsS0VQ0cawL1EQQifS0ytJCY3SF7P/OsveYB3SjGitXfQkqUML4M9dalRzaNG87O/bOGRkGEQxTMKr0ruMTkiLruwln44y2ApYrwBJdtQxsFWQPs8E=
x-ms-exchange-transport-forked: True
Content-Type: multipart/alternative;
 boundary="_000_MN2PR14MB2990A9AE992CA2B4AF2D9BAFA25D0MN2PR14MB2990namp_"
MIME-Version: 1.0
X-OriginatorOrg: hotmail.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-AuthSource: BN8NAM11FT052.eop-nam11.prod.protection.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d5e5574-c880-4fba-f643-08d8442ae7e0
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Aug 2020 10:30:34.1920 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Internet
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8NAM11HT082
Received-SPF: pass client-ip=40.92.20.81;
 envelope-from=naveenchaudhary2010@hotmail.com;
 helo=NAM11-BN8-obe.outbound.protection.outlook.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/19 06:30:34
X-ACL-Warn: Detected OS   = Windows NT kernel [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 HTML_FONT_LOW_CONTRAST=0.001, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=-1, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 19 Aug 2020 09:44:32 -0400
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
X-List-Received-Date: Wed, 19 Aug 2020 10:30:41 -0000

--_000_MN2PR14MB2990A9AE992CA2B4AF2D9BAFA25D0MN2PR14MB2990namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi,

I figured out that I should add "--disable-werror" to the configure.

After this I was able to build successfully.

Thanks,
Naveen
________________________________
From: Naveen Chaudhary
Sent: Wednesday, August 19, 2020 3:54 PM
To: bug-grub@gnu.org <bug-grub@gnu.org>; grub-devel@gnu.org <grub-devel@gnu=
.org>
Subject: GRUB build failure

Hi,

Host : Ubuntu 18.04.3 LTS
GCC : gcc (Ubuntu 7.3.0-16ubuntu3) 7.3.0
uname : Linux vm 5.0.0-27-generic #28~18.04.1-Ubuntu SMP Thu Aug 22 03:00:3=
2 UTC 2019 x86_64 x86_64 x86_64 GNU/Linux

I have clone the GRUB2 from https://github.com/rhboot/grub2 today and the H=
EAD points to e7b8856f8be3292afdb38d2e8c70ad8d62a61e10 (linux: Fix integer =
overflows in initrd size handling).

I followed the below steps to compile after cloning :
$ ./bootstrap
$ ./autogen.sh

$ export EFI_ARCH=3Dx86_64

$ ./configure --with-platform=3Defi --target=3D$EFI_ARCH --program-prefix=
=3D""

$ make


I get the below error :


Making all in grub-core

make[2]: Entering directory '/home/naveen/Desktop/workspace/grub2/grub-core=
'
make  all-am
make[3]: Entering directory '/home/naveen/Desktop/workspace/grub2/grub-core=
'
gcc -std=3Dgnu99 -Os -m64 -Wall -W -Wshadow -Wpointer-arith -Wundef -Wchar-=
subscripts -Wcomment -Wdeprecated-declarations -Wdisabled-optimization -Wdi=
v-by-zero -Wfloat-equal -Wformat-extra-args -Wformat-security -Wformat-y2k =
-Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Wmain -Wmissing-=
braces -Wmissing-format-attribute -Wmultichar -Wparentheses -Wreturn-type -=
Wsequence-point -Wshadow -Wsign-compare -Wswitch -Wtrigraphs -Wunknown-prag=
mas -Wunused -Wunused-function -Wunused-label -Wunused-parameter -Wunused-v=
alue  -Wunused-variable -Wwrite-strings -Wnested-externs -Wstrict-prototype=
s -g -Wredundant-decls -Wmissing-prototypes -Wmissing-declarations  -Wextra=
 -Wattributes -Wendif-labels -Winit-self -Wint-to-pointer-cast -Winvalid-pc=
h -Wmissing-field-initializers -Wnonnull -Woverflow -Wvla -Wpointer-to-int-=
cast -Wstrict-aliasing -Wvariadic-macros -Wvolatile-register-var -Wpointer-=
sign -Wmissing-include-dirs -Wmissing-prototypes -Wmissing-declarations -Wf=
ormat=3D2 -freg-struct-return -mno-mmx -mno-sse -mno-sse2 -mno-sse3 -mno-3d=
now -msoft-float -fno-dwarf2-cfi-asm -mno-stack-arg-probe -fno-asynchronous=
-unwind-tables -fno-unwind-tables -fno-ident -mcmodel=3Dlarge -mno-red-zone=
 -fno-stack-protector -Wtrampolines -Werror   -ffreestanding   -m64 -Wl,-me=
lf_x86_64 -Wl,--build-id=3Dnone  -nostdlib -Wl,-N -Wl,-r,-d   -o disk.modul=
e lib/disk_module-disk.o
/usr/bin/x86_64-linux-gnu-ld: -r and -pie may not be used together
collect2: error: ld returned 1 exit status
Makefile:27605: recipe for target 'disk.module' failed
make[3]: *** [disk.module] Error 1



Can someone please direct me what am I missing and why I get this error.


Regards,

Naveen


--_000_MN2PR14MB2990A9AE992CA2B4AF2D9BAFA25D0MN2PR14MB2990namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
Hi,</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
I figured out that I should add &quot;--disable-werror&quot; to the configu=
re.</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
After this I was able to build successfully.</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
Thanks,</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
Naveen<br>
</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Naveen Chaudhary<br>
<b>Sent:</b> Wednesday, August 19, 2020 3:54 PM<br>
<b>To:</b> bug-grub@gnu.org &lt;bug-grub@gnu.org&gt;; grub-devel@gnu.org &l=
t;grub-devel@gnu.org&gt;<br>
<b>Subject:</b> GRUB build failure</font>
<div>&nbsp;</div>
</div>
<style type=3D"text/css" style=3D"display:none">
<!--
p
	{margin-top:0;
	margin-bottom:0}
-->
</style>
<div dir=3D"ltr">
<div style=3D"font-family:Calibri,Helvetica,sans-serif; font-size:12pt; col=
or:rgb(0,0,0)">
Hi,</div>
<div style=3D"font-family:Calibri,Helvetica,sans-serif; font-size:12pt; col=
or:rgb(0,0,0)">
<br>
</div>
<div style=3D"font-family:Calibri,Helvetica,sans-serif; font-size:12pt; col=
or:rgb(0,0,0)">
<b>Host</b> : Ubuntu 18.04.3 LTS</div>
<div style=3D"font-family:Calibri,Helvetica,sans-serif; font-size:12pt; col=
or:rgb(0,0,0)">
<b>GCC</b> : gcc (Ubuntu 7.3.0-16ubuntu3) 7.3.0</div>
<div style=3D"font-family:Calibri,Helvetica,sans-serif; font-size:12pt; col=
or:rgb(0,0,0)">
<b>uname</b> : Linux vm 5.0.0-27-generic #28~18.04.1-Ubuntu SMP Thu Aug 22 =
03:00:32 UTC 2019 x86_64 x86_64 x86_64 GNU/Linux<br>
</div>
<div style=3D"font-family:Calibri,Helvetica,sans-serif; font-size:12pt; col=
or:rgb(0,0,0)">
<br>
</div>
<div style=3D"font-family:Calibri,Helvetica,sans-serif; font-size:12pt; col=
or:rgb(0,0,0)">
I have clone the GRUB2 from <a href=3D"https://github.com/rhboot/grub2" id=
=3D"LPlnk215171">
https://github.com/rhboot/grub2</a> today and the HEAD points to e7b8856f8b=
e3292afdb38d2e8c70ad8d62a61e10 (linux: Fix integer overflows in initrd size=
 handling).</div>
<div style=3D"font-family:Calibri,Helvetica,sans-serif; font-size:12pt; col=
or:rgb(0,0,0)">
<br>
</div>
<div style=3D"font-family:Calibri,Helvetica,sans-serif; font-size:12pt; col=
or:rgb(0,0,0)">
I followed the below steps to compile after cloning :</div>
<div style=3D"font-family:Calibri,Helvetica,sans-serif; font-size:12pt; col=
or:rgb(0,0,0)">
$ ./bootstrap</div>
<div style=3D"font-family:Calibri,Helvetica,sans-serif; font-size:12pt; col=
or:rgb(0,0,0)">
$ ./autogen.sh</div>
<div style=3D"font-family:Calibri,Helvetica,sans-serif; font-size:12pt; col=
or:rgb(0,0,0)">
<p lang=3D"en-US" style=3D"margin:0in; font-family:Calibri; font-size:11.0p=
t"><span style=3D"font-family:calibri,helvetica,sans-serif; font-size:12pt;=
 color:rgb(0,0,0); background-color:rgba(0,0,0,0)">$ export EFI_ARCH=3Dx86_=
64</span></p>
<p lang=3D"en-US" style=3D"margin:0in; font-family:Calibri; font-size:11.0p=
t"><span style=3D"font-family:calibri,helvetica,sans-serif; font-size:12pt;=
 color:rgb(0,0,0); background-color:rgba(0,0,0,0)">$ ./configure --with-pla=
tform=3Defi --target=3D$EFI_ARCH --program-prefix=3D&quot;&quot;</span></p>
<p lang=3D"en-US" style=3D"margin:0in; font-family:Calibri; font-size:11.0p=
t"><span style=3D"font-family:calibri,helvetica,sans-serif; font-size:12pt;=
 color:rgb(0,0,0); background-color:rgba(0,0,0,0)">$ make</span></p>
<p lang=3D"en-US" style=3D"margin:0in; font-family:Calibri; font-size:11.0p=
t"><span style=3D"font-family:calibri,helvetica,sans-serif; font-size:12pt;=
 color:rgb(0,0,0); background-color:rgba(0,0,0,0)"><br>
</span></p>
<p lang=3D"en-US" style=3D"margin:0in; font-family:Calibri; font-size:11.0p=
t"><span style=3D"font-family:calibri,helvetica,sans-serif; font-size:12pt;=
 color:rgb(0,0,0); background-color:rgba(0,0,0,0)">I get the below error :<=
/span></p>
<p lang=3D"en-US" style=3D"margin:0in; font-family:Calibri; font-size:11.0p=
t"><span style=3D"font-family:calibri,helvetica,sans-serif; font-size:12pt;=
 color:rgb(0,0,0); background-color:rgba(0,0,0,0)"><br>
</span></p>
<p lang=3D"en-US" style=3D"margin:0in; font-family:Calibri; font-size:11.0p=
t"><span style=3D"font-family:calibri,helvetica,sans-serif; font-size:12pt;=
 color:rgb(0,0,0); background-color:rgba(0,0,0,0)">Making all in grub-core<=
/p>
<div>make[2]: Entering directory '/home/naveen/Desktop/workspace/grub2/grub=
-core'</div>
<div>make &nbsp;all-am</div>
<div>make[3]: Entering directory '/home/naveen/Desktop/workspace/grub2/grub=
-core'</div>
<div>gcc -std=3Dgnu99 -Os -m64 -Wall -W -Wshadow -Wpointer-arith -Wundef -W=
char-subscripts -Wcomment -Wdeprecated-declarations -Wdisabled-optimization=
 -Wdiv-by-zero -Wfloat-equal -Wformat-extra-args -Wformat-security -Wformat=
-y2k -Wimplicit -Wimplicit-function-declaration
 -Wimplicit-int -Wmain -Wmissing-braces -Wmissing-format-attribute -Wmultic=
har -Wparentheses -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -W=
switch -Wtrigraphs -Wunknown-pragmas -Wunused -Wunused-function -Wunused-la=
bel -Wunused-parameter -Wunused-value
 &nbsp;-Wunused-variable -Wwrite-strings -Wnested-externs -Wstrict-prototyp=
es -g -Wredundant-decls -Wmissing-prototypes -Wmissing-declarations &nbsp;-=
Wextra -Wattributes -Wendif-labels -Winit-self -Wint-to-pointer-cast -Winva=
lid-pch -Wmissing-field-initializers -Wnonnull
 -Woverflow -Wvla -Wpointer-to-int-cast -Wstrict-aliasing -Wvariadic-macros=
 -Wvolatile-register-var -Wpointer-sign -Wmissing-include-dirs -Wmissing-pr=
ototypes -Wmissing-declarations -Wformat=3D2 -freg-struct-return -mno-mmx -=
mno-sse -mno-sse2 -mno-sse3 -mno-3dnow
 -msoft-float -fno-dwarf2-cfi-asm -mno-stack-arg-probe -fno-asynchronous-un=
wind-tables -fno-unwind-tables -fno-ident -mcmodel=3Dlarge -mno-red-zone -f=
no-stack-protector -Wtrampolines -Werror &nbsp; -ffreestanding &nbsp; -m64 =
-Wl,-melf_x86_64 -Wl,--build-id=3Dnone &nbsp;-nostdlib
 -Wl,-N -Wl,-r,-d &nbsp; -o disk.module lib/disk_module-disk.o</div>
<div>/usr/bin/x86_64-linux-gnu-ld: -r and -pie may not be used together</di=
v>
<div>collect2: error: ld returned 1 exit status</div>
<div>Makefile:27605: recipe for target 'disk.module' failed</div>
make[3]: *** [disk.module] Error 1<br>
</span>
<p></p>
<p lang=3D"en-US" style=3D"margin:0in; font-family:Calibri; font-size:11.0p=
t"><span style=3D"font-family:calibri,helvetica,sans-serif; font-size:12pt;=
 color:rgb(0,0,0); background-color:rgba(0,0,0,0)"><br>
</span></p>
<p lang=3D"en-US" style=3D"margin:0in; font-family:Calibri; font-size:11.0p=
t"><span style=3D"font-family:calibri,helvetica,sans-serif; font-size:12pt;=
 color:rgb(0,0,0); background-color:rgba(0,0,0,0)"><br>
</span></p>
<p lang=3D"en-US" style=3D"margin:0in; font-family:Calibri; font-size:11.0p=
t"><span style=3D"font-family:calibri,helvetica,sans-serif; font-size:12pt;=
 color:rgb(0,0,0); background-color:rgba(0,0,0,0)">Can someone please direc=
t me what am I missing and why I get this
 error.</span></p>
<p lang=3D"en-US" style=3D"margin:0in; font-family:Calibri; font-size:11.0p=
t"><span style=3D"font-family:calibri,helvetica,sans-serif; font-size:12pt;=
 color:rgb(0,0,0); background-color:rgba(0,0,0,0)"><br>
</span></p>
<p lang=3D"en-US" style=3D"margin:0in; font-family:Calibri; font-size:11.0p=
t"><span style=3D"font-family:calibri,helvetica,sans-serif; font-size:12pt;=
 color:rgb(0,0,0); background-color:rgba(0,0,0,0)">Regards,</span></p>
<p lang=3D"en-US" style=3D"margin:0in; font-family:Calibri; font-size:11.0p=
t"><span style=3D"font-family:calibri,helvetica,sans-serif; font-size:12pt;=
 color:rgb(0,0,0); background-color:rgba(0,0,0,0)">Naveen<br>
</span></p>
<br>
</div>
</div>
</body>
</html>

--_000_MN2PR14MB2990A9AE992CA2B4AF2D9BAFA25D0MN2PR14MB2990namp_--

