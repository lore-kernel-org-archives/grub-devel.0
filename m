Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbMLr-0001Ez-5y
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 04:44:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59209)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nguyentu.me@outlook.com>) id 1fbMLo-0001DL-Dw
	for grub-devel@gnu.org; Fri, 06 Jul 2018 04:44:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nguyentu.me@outlook.com>) id 1fbMLl-0004jf-8o
	for grub-devel@gnu.org; Fri, 06 Jul 2018 04:44:24 -0400
Received: from mail-oln040092255104.outbound.protection.outlook.com
	([40.92.255.104]:45746
	helo=APC01-HK2-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <nguyentu.me@outlook.com>)
	id 1fbMLk-0004bK-D8
	for grub-devel@gnu.org; Fri, 06 Jul 2018 04:44:21 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
	s=selector1;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=In9qQIhtqXvlYvd26zDTQn6oW+qcZIvRGfu4Pny9b+c=;
	b=qk0yyJE9baNUHrKa6GwXCEdPp8uDrKIJniYdYl9FJjmIIrWJvq/RQsRmrwYAW5HLTqVmHy9yoUWyNPgh/MTQBK7cTYDKdxkWRerNJsCF0WljG0n+L09sHxyDjJNhhBQIOZLgT6O0CdGOXQbzd0ffWPtVRo+s7ynA6xIJrsa68UQ4lBZfxAhbAaTc4y/AiBLUMe8hZrf5XZVecmH8FrJsWo47tgJNJrgBEuLkfUpV/ZIHna1/HBY6JcI3wCp5/Tm3fxzMF99GgnmgU44cXrh2by7zYhsCrUOeNBZ7eDL2F/Vn/ASFVWrlscOj83cGJ/RN2447xJHW7A496hN4NPXvwA==
Received: from SG2APC01FT064.eop-APC01.prod.protection.outlook.com
	(10.152.250.52) by SG2APC01HT184.eop-APC01.prod.protection.outlook.com
	(10.152.251.77) with Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id 15.20.906.15;
	Fri, 6 Jul 2018 08:44:16 +0000
Received: from HK2PR01MB1027.apcprd01.prod.exchangelabs.com (10.152.250.53) by
	SG2APC01FT064.mail.protection.outlook.com (10.152.251.229) with
	Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id 15.20.906.15 via
	Frontend Transport; Fri, 6 Jul 2018 08:44:16 +0000
Received: from HK2PR01MB1027.apcprd01.prod.exchangelabs.com
	([fe80::49c3:cf0a:75c1:5593]) by
	HK2PR01MB1027.apcprd01.prod.exchangelabs.com
	([fe80::49c3:cf0a:75c1:5593%2]) with mapi id 15.20.0930.016;
	Fri, 6 Jul 2018 08:44:16 +0000
From: Nguy?n T? <nguyentu.me@outlook.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Compatibility with Bootmgr
Thread-Topic: Compatibility with Bootmgr
Thread-Index: AQHUFQV6mirRYCSnVEGhaMCPPwMu+A==
Date: Fri, 6 Jul 2018 08:44:15 +0000
Message-ID: <HK2PR01MB1027792BCE6CAC54F8367422FA470@HK2PR01MB1027.apcprd01.prod.exchangelabs.com>
Accept-Language: vi-VN, en-US
Content-Language: vi-VN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-incomingtopheadermarker: OriginalChecksum:40CCC2F4683F890295104809C0C26A00E50CDD9A4552BA76783B886455A0C13B;
	UpperCasedChecksum:8E1B3998927310DF3DBE97B590C20441C7F2A934FF2B12286AD2A5C7F52695F7;
	SizeAsReceived:6935; Count:44
x-ms-exchange-messagesentrepresentingtype: 1
x-tmn: [oeKUcTC6PRhQ++CC3sJzQMmndsnTw86dinAk0PrgHNA=]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; SG2APC01HT184;
	7:h9OZsQXgyhWUX3rEglm2ylPjpTd+ad1mLOTz5lYFtULFHN6VLX2jx+qWhbXmIkVif+Vaa77X18Gi5eovZIN2uzewNUBHL2HYQYKnRUR9FaQe/fujMelJOZpya26QmMqjd01b0Jn4BAM1GCIt3zOP/X1apdwXWMxmHKK0uf2K/GisYyHlrAaWeC53UcpxrRb0LmhWslnX5LBGI0SWYu64ltRoPof7/ZlUl1w4UUVpEtcMjZihAnvAEmRP5WgGmyn1
x-incomingheadercount: 44
x-eopattributedmessage: 0
x-microsoft-antispam: UriScan:; BCL:0; PCL:0;
	RULEID:(7020095)(201702061078)(5061506573)(5061507331)(1603103135)(2017031320274)(2017031324274)(2017031323274)(2017031322404)(1601125500)(1603101448)(1701031045);
	SRVR:SG2APC01HT184; 
x-ms-traffictypediagnostic: SG2APC01HT184:
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0; RULEID:(444000031);
	SRVR:SG2APC01HT184; BCL:0; PCL:0; RULEID:; SRVR:SG2APC01HT184; 
x-forefront-prvs: 0725D9E8D0
x-forefront-antispam-report: SFV:NSPM;
	SFS:(7070007)(189003)(199004)(102836004)(97736004)(25786009)(74316002)(68736007)(3480700004)(8936002)(6506007)(606006)(2501003)(9686003)(236005)(966005)(256004)(7696005)(54896002)(6306002)(5250100002)(55016002)(8676002)(81156014)(6346003)(104016004)(82202002)(20460500001)(86362001)(105586002)(33656002)(14454004)(7116003)(6606003)(5660300001)(26005)(99286004)(6916009)(6436002)(486006)(2900100001)(87572001)(106356001)(19627405001)(476003)(5640700003)(2351001)(15519875005);
	DIR:OUT; SFP:1901; SCL:1; SRVR:SG2APC01HT184;
	H:HK2PR01MB1027.apcprd01.prod.exchangelabs.com; FPR:; SPF:None;
	PTR:InfoNoRecords; MX:1; A:1; LANG:; 
received-spf: None (protection.outlook.com: outlook.com does not designate
	permitted sender hosts)
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=nguyentu.me@outlook.com; 
x-microsoft-antispam-message-info: ZsJ/z/dxe2CD2Fvf6JF5IcZYcQxevnwXmQcUjspAkoUNjjNIegN5auUyyRLYhxpcy5PbEjB09CAxty8aEl4/DF1RjsV0KMcZ67y06ekM0aICVO61MbIH+pQOJW+7Cutx5vzkemwVQLR51yqwW7PHGJsx27aPuBqwagZEj5JszFcq/UZ5XusGAyXKr7pUtB+Rb+XYFBwaH11Q6Pb9N59uj441aV/GLBKrIGGhTttISCI=
Content-Type: multipart/alternative;
	boundary="_000_HK2PR01MB1027792BCE6CAC54F8367422FA470HK2PR01MB1027apcp_"
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: d4d70346-2c10-4f39-8c00-e767963926d9
X-MS-Exchange-CrossTenant-Network-Message-Id: dc709028-8689-47c9-8c14-08d5e31ca816
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: d4d70346-2c10-4f39-8c00-e767963926d9
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Jul 2018 08:44:15.9821 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Internet
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SG2APC01HT184
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 40.92.255.104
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
X-List-Received-Date: Fri, 06 Jul 2018 08:44:25 -0000

--_000_HK2PR01MB1027792BCE6CAC54F8367422FA470HK2PR01MB1027apcp_
Content-Type: text/plain; charset="windows-1258"
Content-Transfer-Encoding: quoted-printable

Hi,


Some users have reported that they have problems booting WinPE from Grub2. =
Specifically, you will not see anything other than the current background i=
mage. In the most recent case, the screen shows ripples when booting Window=
s VHD on PCs using MSI H81M-P33 motherboards. This problem does not occur i=
f WinPE and Windows VHD are booted from Grub4dos.


https://imgur.com/a/78D2QHx


Hope to have a patch, please.

<https://imgur.com/a/78D2QHx>


--_000_HK2PR01MB1027792BCE6CAC54F8367422FA470HK2PR01MB1027apcp_
Content-Type: text/html; charset="windows-1258"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dwindows-1=
258">
<style type=3D"text/css" style=3D"display:none;"><!-- P {margin-top:0;margi=
n-bottom:0;} --></style>
</head>
<body dir=3D"ltr">
<div id=3D"divtagdefaultwrapper" style=3D"font-size:12pt;color:#000000;font=
-family:Calibri,Helvetica,sans-serif;" dir=3D"ltr">
<p style=3D"margin-top:0;margin-bottom:0">Hi,</p>
<p style=3D"margin-top:0;margin-bottom:0"><br>
</p>
<p style=3D"margin-top:0;margin-bottom:0"><span>Some users have reported th=
at they have problems booting WinPE from Grub2. Specifically, you will not =
see anything other than the current background image. In the most recent ca=
se, the screen shows ripples when
 booting Windows VHD on PCs using MSI H81M-P33 motherboards. This problem d=
oes not occur if WinPE and Windows VHD are booted from Grub4dos.</span><br>
</p>
<p style=3D"margin-top:0;margin-bottom:0"><br>
</p>
<p style=3D"margin-top:0;margin-bottom:0"><a href=3D"https://imgur.com/a/78=
D2QHx" class=3D"OWAAutoLink" id=3D"LPlnk592727" previewremoved=3D"true">htt=
ps://imgur.com/a/78D2QHx</a></p>
<p style=3D"margin-top:0;margin-bottom:0"><br>
</p>
<p style=3D"margin-top:0;margin-bottom:0"><span>Hope to have a patch, pleas=
e.</span><br>
</p>
<p style=3D"margin-top:0;margin-bottom:0"><a href=3D"https://imgur.com/a/78=
D2QHx" class=3D"OWAAutoLink" previewremoved=3D"true" id=3D"LPlnk538611"></a=
><br>
<br>
</p>
</div>
</body>
</html>

--_000_HK2PR01MB1027792BCE6CAC54F8367422FA470HK2PR01MB1027apcp_--

