Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k8OOH-0008KF-C9
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2020 09:44:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59704)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <NaveenChaudhary2010@hotmail.com>)
 id 1k8LGK-0002bn-Bw; Wed, 19 Aug 2020 06:24:08 -0400
Received: from mail-bn8nam12olkn2077.outbound.protection.outlook.com
 ([40.92.21.77]:42080 helo=NAM12-BN8-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <NaveenChaudhary2010@hotmail.com>)
 id 1k8LGG-0008VS-Kl; Wed, 19 Aug 2020 06:24:07 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=lWRlGXzi5VV33EDZW5dfVFWQAuO2lxhL5AJ/97kUykomXyDOw9FuHXvkGIGkNUB8XhnRnKFOvz3EBXug5fL3taH9hd/9/I5G6VBIiL/eBEXrpgqBv6ItUF8a3ExaI/+CfvcNDY22rfjCIeFv1F0lN8xVpuoQarI50FFz6Yjm7crnePbAWlPCas+7qSrGcq8Df7liVz8jOqEYlxgPFmCFH0nzYC7zOCoQTZ73dqbilOCAuT+FbgzwwFFMaQfdL8Ly1Ol4NpjGVOvI88cGBs/2yyzt9BLKFJskrFOwqC0nD5sdRt4xe69s7AguFzkSPG6Cx2jM6HXmap4cDXu7hdvN3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D9GcRVgIkyHr9IRzvkSrqIpdEOlYiDMRSK8uzvhXFvE=;
 b=doHj8OAUhSMX0MfgWybuIALWAnx/LZpByvV7RrcnAvO2ISvfxCZ4ypMX4ktoI75GVDKdq8TzA8mPHl8RwmjQCwGNW1epk9vWMyKTT2qCyPylxwRnMg0R9BsRq//W885k2cnJdWVd3WEQYhWR9eRhJfbpKuYHDsr5CEW7skAlVe2H9IQ+mkA2iBy4lhukPy/DE2mJfNX0objDJMVai/wXo7E3L8na4cRaRylEm85WinzBSsiuxpYnn8DGN0VBxgiZGrLqiTkIK8M46eE2IUOWnCvdzXDAacHtOniR1IaKGMZpLVmHnXpR03KpQeaV6FV/yukwD+Uu+AFKu5nNy5yPEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D9GcRVgIkyHr9IRzvkSrqIpdEOlYiDMRSK8uzvhXFvE=;
 b=F0yuu0bucuqmwbOPaIg2mmxhgok5gPBydIqcj+a9HaZZOwtCAlOt5sTBcc30IMN6C/9RhcTxEU1pX4DXvTF8MVT7g2rupmvgPHpqhOXA3q2vQWvRYGCFFA1XdfUKwqK4NLCp0Re5EF9+XmzBank3pqC7xhA26lvhZFKWfs0Cmc6gVhN5hi82bsoB4MmGcb1S8rd18iooddzl9tpGUmvAtw21JYXUG4ZhhA5S5KeJZzx2JTZc0FSkJeuMPcUPYZEkRVN97en7UZz8+WJOUbC0EzLTfeJPNE12jYaewga30aBoGaQBs/+lgxPCTlzqqauxMN2Gxi4ovvnpx3cf7nBg3Q==
Received: from MWHPR17CA0063.namprd17.prod.outlook.com (2603:10b6:300:93::25)
 by SN6PR2101MB1327.namprd21.prod.outlook.com (2603:10b6:805:107::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3305.7; Wed, 19 Aug
 2020 10:24:01 +0000
Received: from MW2NAM10FT056.eop-nam10.prod.protection.outlook.com
 (2603:10b6:300:93:cafe::bb) by MWHPR17CA0063.outlook.office365.com
 (2603:10b6:300:93::25) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3305.25 via Frontend
 Transport; Wed, 19 Aug 2020 10:24:01 +0000
Received: from MN2PR14MB2990.namprd14.prod.outlook.com
 (2a01:111:e400:7e87::44) by MW2NAM10FT056.mail.protection.outlook.com
 (2a01:111:e400:7e87::295) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3305.24 via Frontend
 Transport; Wed, 19 Aug 2020 10:24:01 +0000
Received: from MN2PR14MB2990.namprd14.prod.outlook.com
 ([fe80::6870:8060:2ecd:38ab]) by MN2PR14MB2990.namprd14.prod.outlook.com
 ([fe80::6870:8060:2ecd:38ab%7]) with mapi id 15.20.3305.024; Wed, 19 Aug 2020
 10:24:01 +0000
From: Naveen Chaudhary <NaveenChaudhary2010@hotmail.com>
To: "bug-grub@gnu.org" <bug-grub@gnu.org>, "grub-devel@gnu.org"
 <grub-devel@gnu.org>
Subject: GRUB build failure
Thread-Topic: GRUB build failure
Thread-Index: AQHWdhIlKgalaasrKkaFLHw5zKoLtw==
Date: Wed, 19 Aug 2020 10:24:01 +0000
Message-ID: <MN2PR14MB29901D4F8C71BE0C5AF6736FA25D0@MN2PR14MB2990.namprd14.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-incomingtopheadermarker: OriginalChecksum:47B73F759DDCB4F19911A880C022EF03B964BF31E6C32DAD81D3B762C83626B8;
 UpperCasedChecksum:90D31AC0E69F6F5031F929688D1D547255CD2F2BA211F0990C5C58CB7B305743;
 SizeAsReceived:6705; Count:41
x-tmn: [uDFaUWYGkUndaCysvNZhUMt5WPpsztAxzJxAqWihQf0=]
x-ms-publictraffictype: Email
x-incomingheadercount: 41
x-eopattributedmessage: 0
x-ms-office365-filtering-correlation-id: 28eda1e2-a803-4506-6f41-08d84429fdb0
x-ms-traffictypediagnostic: SN6PR2101MB1327:
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: CPTzZQAh3jIR++VJvQcJ6aCMmZcT3wKbFiUqcsNzzTqoF9Wpeye+W/KAfNvtrQ1T8u2wLBx+6jDDitbEDDmqzAIxzfa2FQWqmpW2L4PyMi+OB/NqyF+GAcbszMfp0bANt+2yUqFlLkktnQMyAT4zzhxIS1+iDfH7lJQSJVJK+McYZv1CfkDm5xL09xWiIfP1FolM1z4EvPdjqMNT6SJiAB8I5/KWB8GFq2pgeY5KelgfR471Y6tzM0qQM3XmAm6q
x-ms-exchange-antispam-messagedata: buIQFcLqYga9v4bioH/w4llNsEglzzgNsyn6vf008F3v0rr37LcNkoFk05I/Hr/F24qOKwQvPHfcV7GCevu9+Ag1LWIXdWUnCTEqYnPTwq46ouQlaT9DDxHumou9gg0mjQzNhplSkL6clOnqxxJiS8wyr1UXtbWBeFVCSy/hJhI=
x-ms-exchange-transport-forked: True
Content-Type: multipart/alternative;
 boundary="_000_MN2PR14MB29901D4F8C71BE0C5AF6736FA25D0MN2PR14MB2990namp_"
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-3174-0-msonline-outlook-fb0b2.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-AuthSource: MW2NAM10FT056.eop-nam10.prod.protection.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 28eda1e2-a803-4506-6f41-08d84429fdb0
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Aug 2020 10:24:01.2961 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Internet
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN6PR2101MB1327
Received-SPF: pass client-ip=40.92.21.77;
 envelope-from=NaveenChaudhary2010@hotmail.com;
 helo=NAM12-BN8-obe.outbound.protection.outlook.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/19 06:24:01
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
X-List-Received-Date: Wed, 19 Aug 2020 10:24:08 -0000

--_000_MN2PR14MB29901D4F8C71BE0C5AF6736FA25D0MN2PR14MB2990namp_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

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


--_000_MN2PR14MB29901D4F8C71BE0C5AF6736FA25D0MN2PR14MB2990namp_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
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
<b>Host</b> : Ubuntu 18.04.3 LTS</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
<b>GCC</b> : gcc (Ubuntu 7.3.0-16ubuntu3) 7.3.0</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
<b>uname</b> : Linux vm 5.0.0-27-generic #28~18.04.1-Ubuntu SMP Thu Aug 22 =
03:00:32 UTC 2019 x86_64 x86_64 x86_64 GNU/Linux<br>
</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
I have clone the GRUB2 from <a href=3D"https://github.com/rhboot/grub2" id=
=3D"LPlnk215171">
https://github.com/rhboot/grub2</a> today and the HEAD points to e7b8856f8b=
e3292afdb38d2e8c70ad8d62a61e10 (linux: Fix integer overflows in initrd size=
 handling).</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
I followed the below steps to compile after cloning :</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
$ ./bootstrap</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
$ ./autogen.sh</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
<p style=3D"margin:0in;font-family:Calibri;font-size:11.0pt" lang=3D"en-US"=
><span style=3D"font-family: calibri, helvetica, sans-serif; font-size: 12p=
t; color: rgb(0, 0, 0); background-color: rgba(0, 0, 0, 0);">$ export EFI_A=
RCH=3Dx86_64</span></p>
<p style=3D"margin:0in;font-family:Calibri;font-size:11.0pt" lang=3D"en-US"=
><span style=3D"font-family: calibri, helvetica, sans-serif; font-size: 12p=
t; color: rgb(0, 0, 0); background-color: rgba(0, 0, 0, 0);">$ ./configure =
--with-platform=3Defi --target=3D$EFI_ARCH
 --program-prefix=3D&quot;&quot;</span></p>
<p style=3D"margin:0in;font-family:Calibri;font-size:11.0pt" lang=3D"en-US"=
><span style=3D"font-family: calibri, helvetica, sans-serif; font-size: 12p=
t; color: rgb(0, 0, 0); background-color: rgba(0, 0, 0, 0);">$ make</span><=
/p>
<p style=3D"margin:0in;font-family:Calibri;font-size:11.0pt" lang=3D"en-US"=
><span style=3D"font-family: calibri, helvetica, sans-serif; font-size: 12p=
t; color: rgb(0, 0, 0); background-color: rgba(0, 0, 0, 0);"><br>
</span></p>
<p style=3D"margin:0in;font-family:Calibri;font-size:11.0pt" lang=3D"en-US"=
><span style=3D"font-family: calibri, helvetica, sans-serif; font-size: 12p=
t; color: rgb(0, 0, 0); background-color: rgba(0, 0, 0, 0);">I get the belo=
w error :</span></p>
<p style=3D"margin:0in;font-family:Calibri;font-size:11.0pt" lang=3D"en-US"=
><span style=3D"font-family: calibri, helvetica, sans-serif; font-size: 12p=
t; color: rgb(0, 0, 0); background-color: rgba(0, 0, 0, 0);"><br>
</span></p>
<p style=3D"margin:0in;font-family:Calibri;font-size:11.0pt" lang=3D"en-US"=
><span style=3D"font-family: calibri, helvetica, sans-serif; font-size: 12p=
t; color: rgb(0, 0, 0); background-color: rgba(0, 0, 0, 0);">Making all in =
grub-core</p>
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
<p style=3D"margin:0in;font-family:Calibri;font-size:11.0pt" lang=3D"en-US"=
><span style=3D"font-family: calibri, helvetica, sans-serif; font-size: 12p=
t; color: rgb(0, 0, 0); background-color: rgba(0, 0, 0, 0);"><br>
</span></p>
<p style=3D"margin:0in;font-family:Calibri;font-size:11.0pt" lang=3D"en-US"=
><span style=3D"font-family: calibri, helvetica, sans-serif; font-size: 12p=
t; color: rgb(0, 0, 0); background-color: rgba(0, 0, 0, 0);"><br>
</span></p>
<p style=3D"margin:0in;font-family:Calibri;font-size:11.0pt" lang=3D"en-US"=
><span style=3D"font-family: calibri, helvetica, sans-serif; font-size: 12p=
t; color: rgb(0, 0, 0); background-color: rgba(0, 0, 0, 0);">Can someone pl=
ease direct me what am I missing and why
 I get this error.</span></p>
<p style=3D"margin:0in;font-family:Calibri;font-size:11.0pt" lang=3D"en-US"=
><span style=3D"font-family: calibri, helvetica, sans-serif; font-size: 12p=
t; color: rgb(0, 0, 0); background-color: rgba(0, 0, 0, 0);"><br>
</span></p>
<p style=3D"margin:0in;font-family:Calibri;font-size:11.0pt" lang=3D"en-US"=
><span style=3D"font-family: calibri, helvetica, sans-serif; font-size: 12p=
t; color: rgb(0, 0, 0); background-color: rgba(0, 0, 0, 0);">Regards,</span=
></p>
<p style=3D"margin:0in;font-family:Calibri;font-size:11.0pt" lang=3D"en-US"=
><span style=3D"font-family: calibri, helvetica, sans-serif; font-size: 12p=
t; color: rgb(0, 0, 0); background-color: rgba(0, 0, 0, 0);">Naveen<br>
</span></p>
<br>
</div>
</body>
</html>

--_000_MN2PR14MB29901D4F8C71BE0C5AF6736FA25D0MN2PR14MB2990namp_--

