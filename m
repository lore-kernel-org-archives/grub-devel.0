Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ff2vx-000699-RA
	for mharc-grub-devel@gnu.org; Mon, 16 Jul 2018 08:48:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39939)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nguyentu.me@outlook.com>) id 1ff2vt-00067q-9f
	for grub-devel@gnu.org; Mon, 16 Jul 2018 08:48:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nguyentu.me@outlook.com>) id 1ff2vq-00059E-3M
	for grub-devel@gnu.org; Mon, 16 Jul 2018 08:48:53 -0400
Received: from mail-oln040092254013.outbound.protection.outlook.com
	([40.92.254.13]:29478
	helo=APC01-PU1-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <nguyentu.me@outlook.com>)
	id 1ff2vp-00058J-Fv
	for grub-devel@gnu.org; Mon, 16 Jul 2018 08:48:50 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
	s=selector1;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=pa9xNko5Y3yngWJ3bLygn072FL+qSkdW//dSyA7u/KY=;
	b=VYNvoUFsIS/6z4J5yQzG6yPYVCeusJdZii+Pg3IkekqjE9BbA+m8KQyejSMMuRxedUqZ+Ws6/MzM4f4M+poOJIk7ar6RgyC9S8Q5MptJ91V2wz92ed5UFD80x/piorwzcc9FvLcM93ukM3qFLMLYy859xKQ6bwpInA7IPbAcphriXQvybZodbKqtFTdc3MQyYcKaqlNn+i3svU50ykGYqvkdkZlVedLUB5LNSC8I7ZilMCIGLqkkQV+6CZVYwLgyibmc/x0jwwCHN3qtL8Oa/EH4GbhD3it7E8n5mONJGHctGr3D7Z/c1fc3CGtdUprhq+zjKlgvq2ix4aX70YTk4w==
Received: from HK2APC01FT035.eop-APC01.prod.protection.outlook.com
	(10.152.248.57) by HK2APC01HT166.eop-APC01.prod.protection.outlook.com
	(10.152.249.213) with Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id 15.20.952.17;
	Mon, 16 Jul 2018 12:48:45 +0000
Received: from KL1PR01MB1157.apcprd01.prod.exchangelabs.com (10.152.248.57) by
	HK2APC01FT035.mail.protection.outlook.com (10.152.248.182) with
	Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id 15.20.952.17 via
	Frontend Transport; Mon, 16 Jul 2018 12:48:45 +0000
Received: from KL1PR01MB1157.apcprd01.prod.exchangelabs.com
	([fe80::ad3e:7ba1:bde0:bd6d]) by
	KL1PR01MB1157.apcprd01.prod.exchangelabs.com
	([fe80::ad3e:7ba1:bde0:bd6d%6]) with mapi id 15.20.0952.021;
	Mon, 16 Jul 2018 12:48:45 +0000
From: =?utf-8?B?Tmd1eeG7hW4gVOG7qQ==?= <nguyentu.me@outlook.com>
To: Daniel Kiper <dkiper@net-space.pl>
CC: The development of GNU GRUB <grub-devel@gnu.org>
Subject: V/v: V/v: Compatibility with Bootmgr
Thread-Topic: V/v: Compatibility with Bootmgr
Thread-Index: AQHUFQV6mirRYCSnVEGhaMCPPwMu+KSCdBoAgAUzz2qAAAKZoIAAluwAgAmXcBc=
Date: Mon, 16 Jul 2018 12:48:45 +0000
Message-ID: <KL1PR01MB1157DD222111EF70290E5F5FFA5D0@KL1PR01MB1157.apcprd01.prod.exchangelabs.com>
References: <PS1PR01MB1035F00D1D973BAFEF8BBC08FA5B0@PS1PR01MB1035.apcprd01.prod.exchangelabs.com>
	<PS1PR01MB1035386DA4268CBDC3C3EFE5FA5B0@PS1PR01MB1035.apcprd01.prod.exchangelabs.com>,
	<20180710100658.GA16871@router-fw-old.local.net-space.pl>
In-Reply-To: <20180710100658.GA16871@router-fw-old.local.net-space.pl>
Accept-Language: en-US, vi-VN
Content-Language: vi-VN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-incomingtopheadermarker: OriginalChecksum:FFAF5C4522889FCC4327F80093B7CFD141DB61AF848532CBF10A65EFC500AFA7;
	UpperCasedChecksum:790BF73423F10BB4D21591909F4799583B5EAB9568B4967427948D121FABF3EF;
	SizeAsReceived:7324; Count:47
x-ms-exchange-messagesentrepresentingtype: 1
x-tmn: [3fUxRSLuF5A9bDuwOu4umgqZGbPby+Gn]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; HK2APC01HT166;
	7:4QOjWIA51kUnCiTycLl45IXfDfX8pizmHqcNBFkMflS3h0zreBowlAw3sK2/0tUcBVKTUUBx7Z+OJwc5sdAPcmI1pEyGrjDTZMFK+4xfXtbXccbBG86bWQa3ieAu6vBZ/tEbUcpRdfZrJI38Bj7GTloyIzo4nkrlHf5YPV5wBixH2M5X8/6i57h0D8ebNCIHwxw2jwmXqh9fFKEEab8TdSLo8BLZmUzDZXDh1K49BekiPbRQliHRSie+WnAZoAM2
x-incomingheadercount: 47
x-eopattributedmessage: 0
x-microsoft-antispam: UriScan:; BCL:0; PCL:0;
	RULEID:(7020095)(201702061078)(5061506573)(5061507331)(1603103135)(2017031320274)(2017031324274)(2017031323274)(2017031322404)(1603101448)(1601125500)(1701031045);
	SRVR:HK2APC01HT166; 
x-ms-traffictypediagnostic: HK2APC01HT166:
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0; RULEID:(82015058);
	SRVR:HK2APC01HT166; BCL:0; PCL:0; RULEID:; SRVR:HK2APC01HT166; 
x-forefront-prvs: 073515755F
x-forefront-antispam-report: SFV:NSPM;
	SFS:(7070007)(199004)(189003)(86362001)(85182001)(25786009)(4326008)(99286004)(56003)(74316002)(81156014)(5250100002)(14454004)(966005)(6436002)(8676002)(68736007)(486006)(6346003)(26005)(7696005)(82202002)(256004)(6306002)(33656002)(87572001)(76176011)(6916009)(8936002)(5660300001)(6606003)(102836004)(20460500001)(446003)(55016002)(2900100001)(106356001)(9686003)(19627405001)(6506007)(11346002)(236005)(54896002)(85202003)(97736004)(105586002)(104016004)(606006)(476003)(15519875005);
	DIR:OUT; SFP:1901; SCL:1; SRVR:HK2APC01HT166;
	H:KL1PR01MB1157.apcprd01.prod.exchangelabs.com; FPR:; SPF:None;
	PTR:InfoNoRecords; A:1; MX:1; LANG:; 
received-spf: None (protection.outlook.com: outlook.com does not designate
	permitted sender hosts)
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=nguyentu.me@outlook.com; 
x-microsoft-antispam-message-info: 98BNtjtIdEdo4MowbMwGNtrh4xSRJ8vyt5ORZjSRpqGMAEGgbpOjcesLdThJeHR9P9rPCyjzEX2NqESUz3+1zkWkZ8M+2c5cLyVMzAZvjMZ2k4L5thKez9oM+JOuRIMA7Lr9vCvZfti4kMR/acKVxRxSDO/K2F3aOsDqFIlqwjWPbh7AKCheTiL3gBFCgpia18QNwTprzIAb6E02kcEIigeIGI9nPkz5IowD/ekpNg8=
Content-Type: multipart/alternative;
	boundary="_000_KL1PR01MB1157DD222111EF70290E5F5FFA5D0KL1PR01MB1157apcp_"
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: d4d70346-2c10-4f39-8c00-e767963926d9
X-MS-Exchange-CrossTenant-Network-Message-Id: a985ff46-f630-4cb1-0ddd-08d5eb1a77d3
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: d4d70346-2c10-4f39-8c00-e767963926d9
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Jul 2018 12:48:45.3696 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Internet
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: HK2APC01HT166
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 40.92.254.13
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
X-List-Received-Date: Mon, 16 Jul 2018 12:48:56 -0000

--_000_KL1PR01MB1157DD222111EF70290E5F5FFA5D0KL1PR01MB1157apcp_
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64

LSBNeSB1c2VycyB1c2UgV2luZG93cyAxMCBWSEQuDQpXaGVuIHVzaW5nIHRoZSAibnRsZHIgL3Bh
dGgvdG8vYm9vdG1nciIgY29tbWFuZCwgbm90aGluZyBvbiB0aGUgc2NyZWVuIGV4Y2VwdCB0aGUg
Y3VycmVudCBiYWNrZ3JvdW5kIGltYWdlLg0KaHR0cHM6Ly9pbWd1ci5jb20vYS94RXJYTmxzDQoN
Cg0KLSBMYXN0IHZlcnNpb24gR3J1YiAyLjAyLg0KLSBJIHRyaWVkIHRoZSBsYXRlc3QgdmVyc2lv
biBmcm9tIHRoZSBHSVQgdHJlZSwgdGhpcyB2ZXJzaW9uIHdvcmtzIGZvciBvbmUgb2YgdGhlIG1h
Y2hpbmVzLCBub3QgYWxsLg0KDQpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXw0KVMaw
zIA6IERhbmllbCBLaXBlciA8ZGtpcGVyQG5ldC1zcGFjZS5wbD4NCsSQYcyDIGfGsMyJaTogMTAg
VGhhzIFuZyBCYcyJeSAyMDE4IDU6MDY6NTggQ0gNCsSQw6rMgW46IE5ndXk/Pz9uIFQ/Pz8NCkNj
OiBEYW5pZWwgS2lwZXI7IFRoZSBkZXZlbG9wbWVudCBvZiBHTlUgR1JVQg0KQ2jhu6cgxJHhu4E6
IFJlOiBWL3Y6IENvbXBhdGliaWxpdHkgd2l0aCBCb290bWdyDQoNCk9uIFR1ZSwgSnVsIDEwLCAy
MDE4IGF0IDAxOjA5OjIzQU0gKzAwMDAsIE5ndXk/Pz9uIFQ/Pz8gd3JvdGU6DQo+IFNvcnJ5LA0K
Pg0KPiBHcnViMiBjb25maWdmaWxlOg0KPg0KPiBudGxkciAvYm9vdG1ncg0KDQpXaGF0IGtpbmQg
b2YgV2luZG93cyBkbyB5b3UgdXNlPyBXaGljaCBHUlVCMiB2ZXJzaW9uIGRvIHlvdSB1c2U/DQpD
b3VsZCB5b3UgdHJ5IHRoZSBsYXRlc3Qgb25lIGZyb20gdGhlIGdpdCB0cmVlPw0KDQpEYW5pZWwN
Cg0K

--_000_KL1PR01MB1157DD222111EF70290E5F5FFA5D0KL1PR01MB1157apcp_
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: base64

PGh0bWw+DQo8aGVhZD4NCjxtZXRhIGh0dHAtZXF1aXY9IkNvbnRlbnQtVHlwZSIgY29udGVudD0i
dGV4dC9odG1sOyBjaGFyc2V0PXV0Zi04Ij4NCjxzdHlsZSB0eXBlPSJ0ZXh0L2NzcyIgc3R5bGU9
ImRpc3BsYXk6bm9uZTsiPjwhLS0gUCB7bWFyZ2luLXRvcDowO21hcmdpbi1ib3R0b206MDt9IC0t
Pjwvc3R5bGU+DQo8L2hlYWQ+DQo8Ym9keSBkaXI9Imx0ciI+DQo8ZGl2IGlkPSJkaXZ0YWdkZWZh
dWx0d3JhcHBlciIgc3R5bGU9ImZvbnQtc2l6ZToxMnB0O2NvbG9yOiMwMDAwMDA7Zm9udC1mYW1p
bHk6Q2FsaWJyaSxIZWx2ZXRpY2Esc2Fucy1zZXJpZjsiIGRpcj0ibHRyIj4NCjxwIHN0eWxlPSJt
YXJnaW4tdG9wOjA7bWFyZ2luLWJvdHRvbTowIj48L3A+DQo8ZGl2Pg0KPGRpdj48c3BhbiBzdHls
ZT0iZm9udC1zaXplOiAxMnB0OyI+LSZuYnNwOzwvc3Bhbj48c3BhbiBzdHlsZT0iZm9udC1zaXpl
OiAxMnB0OyI+TXkgdXNlcnMgdXNlIFdpbmRvd3MgMTAgVkhELjwvc3Bhbj48YnI+DQo8L2Rpdj4N
CjwvZGl2Pg0KPGRpdj48c3BhbiBzdHlsZT0iZm9udC1zaXplOiAxMnB0OyI+PHNwYW4+V2hlbiB1
c2luZyB0aGUgJnF1b3Q7bnRsZHIgL3BhdGgvdG8vYm9vdG1nciZxdW90OyBjb21tYW5kLCBub3Ro
aW5nIG9uIHRoZSBzY3JlZW4gZXhjZXB0IHRoZSBjdXJyZW50IGJhY2tncm91bmQgaW1hZ2UuPC9z
cGFuPjxicj4NCjwvc3Bhbj48L2Rpdj4NCjxkaXY+PHNwYW4gc3R5bGU9ImZvbnQtc2l6ZTogMTJw
dDsiPjxzcGFuPjxhIGhyZWY9Imh0dHBzOi8vaW1ndXIuY29tL2EveEVyWE5scyIgY2xhc3M9Ik9X
QUF1dG9MaW5rIiBpZD0iTFBsbms3MTY1NjciIHByZXZpZXdyZW1vdmVkPSJ0cnVlIj5odHRwczov
L2ltZ3VyLmNvbS9hL3hFclhObHM8L2E+PGJyPg0KPGJyPg0KPC9zcGFuPjwvc3Bhbj48L2Rpdj4N
CjxkaXY+PHNwYW4gc3R5bGU9ImZvbnQtc2l6ZTogMTJwdDsiPjxicj4NCjwvc3Bhbj48L2Rpdj4N
CjxkaXY+PHNwYW4+LSZuYnNwO0xhc3QgdmVyc2lvbiZuYnNwO0dydWIgMi4wMi48L3NwYW4+PGJy
Pg0KPC9kaXY+DQo8ZGl2PjxzcGFuPi0mbmJzcDs8c3Bhbj48c3Bhbj5JIHRyaWVkIHRoZSBsYXRl
c3QgdmVyc2lvbiBmcm9tIHRoZSBHSVQgdHJlZSwgdGhpcyB2ZXJzaW9uIHdvcmtzIGZvciBvbmUg
b2YgdGhlIG1hY2hpbmVzLCBub3QgYWxsLjwvc3Bhbj48L3NwYW4+PC9zcGFuPjwvZGl2Pg0KPGRp
dj48c3Bhbj48YnI+DQo8L3NwYW4+PC9kaXY+DQo8L2Rpdj4NCjxociBzdHlsZT0iZGlzcGxheTpp
bmxpbmUtYmxvY2s7d2lkdGg6OTglIiB0YWJpbmRleD0iLTEiPg0KPGRpdiBpZD0iZGl2UnBseUZ3
ZE1zZyIgZGlyPSJsdHIiPjxmb250IGZhY2U9IkNhbGlicmksIHNhbnMtc2VyaWYiIHN0eWxlPSJm
b250LXNpemU6MTFwdCIgY29sb3I9IiMwMDAwMDAiPjxiPlTGsMyAOjwvYj4gRGFuaWVsIEtpcGVy
ICZsdDtka2lwZXJAbmV0LXNwYWNlLnBsJmd0Ozxicj4NCjxiPsSQYcyDIGfGsMyJaTo8L2I+IDEw
IFRoYcyBbmcgQmHMiXkgMjAxOCA1OjA2OjU4IENIPGJyPg0KPGI+xJDDqsyBbjo8L2I+IE5ndXk/
Pz9uIFQ/Pz88YnI+DQo8Yj5DYzo8L2I+IERhbmllbCBLaXBlcjsgVGhlIGRldmVsb3BtZW50IG9m
IEdOVSBHUlVCPGJyPg0KPGI+Q2jhu6cgxJHhu4E6PC9iPiBSZTogVi92OiBDb21wYXRpYmlsaXR5
IHdpdGggQm9vdG1ncjwvZm9udD4NCjxkaXY+Jm5ic3A7PC9kaXY+DQo8L2Rpdj4NCjxkaXYgY2xh
c3M9IkJvZHlGcmFnbWVudCI+PGZvbnQgc2l6ZT0iMiI+PHNwYW4gc3R5bGU9ImZvbnQtc2l6ZTox
MXB0OyI+DQo8ZGl2IGNsYXNzPSJQbGFpblRleHQiPk9uIFR1ZSwgSnVsIDEwLCAyMDE4IGF0IDAx
OjA5OjIzQU0gJiM0MzswMDAwLCBOZ3V5Pz8/biBUPz8/IHdyb3RlOjxicj4NCiZndDsgU29ycnks
PGJyPg0KJmd0Ozxicj4NCiZndDsgR3J1YjIgY29uZmlnZmlsZTo8YnI+DQomZ3Q7PGJyPg0KJmd0
OyBudGxkciAvYm9vdG1ncjxicj4NCjxicj4NCldoYXQga2luZCBvZiBXaW5kb3dzIGRvIHlvdSB1
c2U/IFdoaWNoIEdSVUIyIHZlcnNpb24gZG8geW91IHVzZT88YnI+DQpDb3VsZCB5b3UgdHJ5IHRo
ZSBsYXRlc3Qgb25lIGZyb20gdGhlIGdpdCB0cmVlPzxicj4NCjxicj4NCkRhbmllbDxicj4NCjxi
cj4NCjwvZGl2Pg0KPC9zcGFuPjwvZm9udD48L2Rpdj4NCjwvYm9keT4NCjwvaHRtbD4NCg==

--_000_KL1PR01MB1157DD222111EF70290E5F5FFA5D0KL1PR01MB1157apcp_--

