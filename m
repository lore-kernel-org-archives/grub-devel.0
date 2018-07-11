Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fd9IL-0003n8-7W
	for mharc-grub-devel@gnu.org; Wed, 11 Jul 2018 03:12:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41666)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nguyentu.me@outlook.com>) id 1fd9IJ-0003my-AB
	for grub-devel@gnu.org; Wed, 11 Jul 2018 03:12:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nguyentu.me@outlook.com>) id 1fd9IF-00009F-Bs
	for grub-devel@gnu.org; Wed, 11 Jul 2018 03:12:11 -0400
Received: from mail-oln040092253041.outbound.protection.outlook.com
	([40.92.253.41]:45225
	helo=APC01-SG2-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <nguyentu.me@outlook.com>)
	id 1fd9IE-00008J-MH
	for grub-devel@gnu.org; Wed, 11 Jul 2018 03:12:07 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
	s=selector1;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=C9JAGrSXm+k0FP8Xmf80CvTLBhRYg7xOVH35oV4y0xY=;
	b=haFzzCRW/fGCRBAZxMEDXCat6hrFBK+jbGG0rJsUxk+H7YRE45sM1VnlTS6hnF/OyDAwH2VI8eF7U4ZIQSc981n1QTbBp0HO2v973KGLi0FIMFb6e6b8b0lr1m5fzeA2LvNiPu6o6l1iiIlp/NqG4P81qNZoDo80sruC5zPtB25njp0VJ1FYMCiKHvAwXwXHNbu/nu2u6+sty7I5ogbIMPgB8vEVSaFpl5T2bSxb3RMp/kINvOMgtp0HoWt0TBWpDLY433meMF0P4UjZIfNDpcYZ3K6+U/P51MTeQBy9bAPq5WJRXpJMEtVhIpWOt979EoqALV3TzpR80O3OOUtsKg==
Received: from HK2APC01FT106.eop-APC01.prod.protection.outlook.com
	(10.152.248.55) by HK2APC01HT109.eop-APC01.prod.protection.outlook.com
	(10.152.249.110) with Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id 15.20.930.16;
	Wed, 11 Jul 2018 07:12:02 +0000
Received: from PS1PR01MB1035.apcprd01.prod.exchangelabs.com (10.152.248.53) by
	HK2APC01FT106.mail.protection.outlook.com (10.152.249.181) with
	Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id 15.20.930.16 via
	Frontend Transport; Wed, 11 Jul 2018 07:12:02 +0000
Received: from PS1PR01MB1035.apcprd01.prod.exchangelabs.com
	([fe80::4cd0:796c:55ee:6fad]) by
	PS1PR01MB1035.apcprd01.prod.exchangelabs.com
	([fe80::4cd0:796c:55ee:6fad%3]) with mapi id 15.20.0952.017;
	Wed, 11 Jul 2018 07:12:02 +0000
From: =?utf-8?B?Tmd1eeG7hW4gVOG7qQ==?= <nguyentu.me@outlook.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: V/v: V/v: Compatibility with Bootmgr
Thread-Topic: V/v: Compatibility with Bootmgr
Thread-Index: AQHUFQV6mirRYCSnVEGhaMCPPwMu+KSCdBoAgAUzz2qAAAKZoIAAluwAgAFf4b4=
Date: Wed, 11 Jul 2018 07:12:02 +0000
Message-ID: <PS1PR01MB1035E2514B9BB6BD02DF9770FA5A0@PS1PR01MB1035.apcprd01.prod.exchangelabs.com>
References: <PS1PR01MB1035F00D1D973BAFEF8BBC08FA5B0@PS1PR01MB1035.apcprd01.prod.exchangelabs.com>
	<PS1PR01MB1035386DA4268CBDC3C3EFE5FA5B0@PS1PR01MB1035.apcprd01.prod.exchangelabs.com>,
	<20180710100658.GA16871@router-fw-old.local.net-space.pl>
In-Reply-To: <20180710100658.GA16871@router-fw-old.local.net-space.pl>
Accept-Language: vi-VN, en-US
Content-Language: vi-VN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-incomingtopheadermarker: OriginalChecksum:AD3F1E359AB108FACD05E841ABBF7AF27FE66196526B0290E04A2BA156A9C7DA;
	UpperCasedChecksum:18256F8C89E3586BE612E5697EF64918CA1A4C9809A6BB6952B807A738E1F44C;
	SizeAsReceived:7309; Count:46
x-ms-exchange-messagesentrepresentingtype: 1
x-tmn: [KbhulPBW0zFunUPDRsQqgnkSYN3YTWIP295DbCMrl+k=]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; HK2APC01HT109;
	7:lrh7sJLF92XqobYnYi+0GadGnyOXFFklY3FbOQwUwyrBUSlSgI/VqEJsCuEd5YEsgtop6NDBgzCDV8tdrUwKqS2ML4biN0uWZ1gCCaOHjQeXxdeyZtB++nGRmMjfKpH/vusj2zMfPwe98b5CanqKgNP0/QU0lkVG9oW72e4iUsjcuHN4a3viUgrCsENU1bCKmwa1OL/Y79y+mhjSeLmLJ6HC0L6pVDXQ3i1jXMZoicJ1YfG3L/8zFvsk71LrBFEK
x-incomingheadercount: 46
x-eopattributedmessage: 0
x-microsoft-antispam: UriScan:; BCL:0; PCL:0;
	RULEID:(7020095)(201702061078)(5061506573)(5061507331)(1603103135)(2017031320274)(2017031324274)(2017031323274)(2017031322404)(1603101448)(1601125500)(1701031045);
	SRVR:HK2APC01HT109; 
x-ms-traffictypediagnostic: HK2APC01HT109:
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0; RULEID:(82015058);
	SRVR:HK2APC01HT109; BCL:0; PCL:0; RULEID:; SRVR:HK2APC01HT109; 
x-forefront-prvs: 0730093765
x-forefront-antispam-report: SFV:NSPM;
	SFS:(7070007)(199004)(189003)(966005)(7696005)(74316002)(105586002)(55016002)(14454004)(8936002)(85202003)(8676002)(2900100001)(68736007)(25786009)(104016004)(486006)(106356001)(85182001)(606006)(236005)(6436002)(6306002)(54896002)(19627405001)(5660300001)(86362001)(81156014)(45080400002)(256004)(76176011)(9686003)(99286004)(97736004)(20460500001)(33656002)(5250100002)(102836004)(6916009)(6606003)(6346003)(82202002)(87572001)(6506007)(476003)(11346002)(446003)(26005);
	DIR:OUT; SFP:1901; SCL:1; SRVR:HK2APC01HT109;
	H:PS1PR01MB1035.apcprd01.prod.exchangelabs.com; FPR:; SPF:None;
	PTR:InfoNoRecords; A:1; MX:1; LANG:; 
received-spf: None (protection.outlook.com: outlook.com does not designate
	permitted sender hosts)
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=nguyentu.me@outlook.com; 
x-microsoft-antispam-message-info: UjePw/gBBywJUwsRYaFh47WqSSHfLCsd5k3gdOo2x4gSnM/rQOA8QqvAAhEDIOfsiL802lElAQO/wS8XSkJzQDjFEYTa6wJOCPCNmIgCtXneWn3kFLSuESZ2i177+SVUbf/ALM9qeDEeiK6LORza4u3Hexef/+w0zU4TIoN/atFSmqsya/T8xpDiLpOe3tXSmZZwLiFNuouI+0p6Pwa40T1Mk4TA63TH00AH6NQ/hAo=
Content-Type: multipart/alternative;
	boundary="_000_PS1PR01MB1035E2514B9BB6BD02DF9770FA5A0PS1PR01MB1035apcp_"
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: d4d70346-2c10-4f39-8c00-e767963926d9
X-MS-Exchange-CrossTenant-Network-Message-Id: 8cd54a88-e5d0-4cd3-e73a-08d5e6fd99c4
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: d4d70346-2c10-4f39-8c00-e767963926d9
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Jul 2018 07:12:02.2704 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Internet
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: HK2APC01HT109
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 40.92.253.41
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
X-List-Received-Date: Wed, 11 Jul 2018 07:12:12 -0000

--_000_PS1PR01MB1035E2514B9BB6BD02DF9770FA5A0PS1PR01MB1035apcp_
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64

SSB0cmllZCB0aGUgbGF0ZXN0IGZyb20gdGhlIEdpdCByZXBvc2l0b3J5IGFuZCBub3cgaXQgd29y
a3MuDQpCdXQgaSBjYW4gb25seSBjb21waWxlIGZvciBpMzg2LXBjLg0KVGhpcyBlcnJvciBpcyBn
aXZlbiB3aGVuIGNvbXBpbGluZyB4ODZfNjQtZWZpOg0KDQpncnViX3JlYm9vdCBpbiByZWJvb3Qg
aXMgZHVwbGljYXRlZCBpbiBrZXJuZWwNCg0KaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3Mv
PzUzNTE3DQpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXw0KVMawzIA6IEdydWItZGV2
ZWwgPGdydWItZGV2ZWwtYm91bmNlcytuZ3V5ZW50dS5tZT1vdXRsb29rLmNvbUBnbnUub3JnPiB0
aGF5IG3hurd0IGNobyBEYW5pZWwgS2lwZXIgPGRraXBlckBuZXQtc3BhY2UucGw+DQrEkGHMgyBn
xrDMiWk6IDEwIFRoYcyBbmcgQmHMiXkgMjAxOCA1OjA2OjU4IENIDQrEkMOqzIFuOiBOZ3V5Pz8/
biBUPz8/DQpDYzogVGhlIGRldmVsb3BtZW50IG9mIEdOVSBHUlVCOyBEYW5pZWwgS2lwZXINCkNo
4bunIMSR4buBOiBSZTogVi92OiBDb21wYXRpYmlsaXR5IHdpdGggQm9vdG1ncg0KDQpPbiBUdWUs
IEp1bCAxMCwgMjAxOCBhdCAwMTowOToyM0FNICswMDAwLCBOZ3V5Pz8/biBUPz8/IHdyb3RlOg0K
PiBTb3JyeSwNCj4NCj4gR3J1YjIgY29uZmlnZmlsZToNCj4NCj4gbnRsZHIgL2Jvb3RtZ3INCg0K
V2hhdCBraW5kIG9mIFdpbmRvd3MgZG8geW91IHVzZT8gV2hpY2ggR1JVQjIgdmVyc2lvbiBkbyB5
b3UgdXNlPw0KQ291bGQgeW91IHRyeSB0aGUgbGF0ZXN0IG9uZSBmcm9tIHRoZSBnaXQgdHJlZT8N
Cg0KRGFuaWVsDQoNCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fDQpHcnViLWRldmVsIG1haWxpbmcgbGlzdA0KR3J1Yi1kZXZlbEBnbnUub3JnDQpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsDQo=

--_000_PS1PR01MB1035E2514B9BB6BD02DF9770FA5A0PS1PR01MB1035apcp_
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: base64

PGh0bWw+DQo8aGVhZD4NCjxtZXRhIGh0dHAtZXF1aXY9IkNvbnRlbnQtVHlwZSIgY29udGVudD0i
dGV4dC9odG1sOyBjaGFyc2V0PXV0Zi04Ij4NCjxzdHlsZSB0eXBlPSJ0ZXh0L2NzcyIgc3R5bGU9
ImRpc3BsYXk6bm9uZTsiPjwhLS0gUCB7bWFyZ2luLXRvcDowO21hcmdpbi1ib3R0b206MDt9IC0t
Pjwvc3R5bGU+DQo8L2hlYWQ+DQo8Ym9keSBkaXI9Imx0ciI+DQo8ZGl2IGlkPSJkaXZ0YWdkZWZh
dWx0d3JhcHBlciIgc3R5bGU9ImZvbnQtc2l6ZToxMnB0O2NvbG9yOiMwMDAwMDA7Zm9udC1mYW1p
bHk6Q2FsaWJyaSxIZWx2ZXRpY2Esc2Fucy1zZXJpZjsiIGRpcj0ibHRyIj4NCjxkaXYgaWQ9Imd0
LXJlcy1jb250ZW50Ij4NCjxkaXYgaWQ9Imd0LXJlcy1kaXItY3RyIiBkaXI9Imx0ciIgY2xhc3M9
InRyYW5zLXZlcmlmaWVkLWJ1dHRvbi1zbWFsbCI+PHNwYW4gaWQ9InJlc3VsdF9ib3giIGNsYXNz
PSIiIGxhbmc9ImVuIj48c3Bhbj5JIHRyaWVkIHRoZSBsYXRlc3QgZnJvbSB0aGUgR2l0IHJlcG9z
aXRvcnkgYW5kIG5vdyBpdCB3b3Jrcy48L3NwYW4+PC9zcGFuPjwvZGl2Pg0KPC9kaXY+DQo8ZGl2
IGlkPSJndC1yZXMtY29udGVudCI+DQo8ZGl2IGlkPSJndC1yZXMtZGlyLWN0ciIgZGlyPSJsdHIi
IGNsYXNzPSJ0cmFucy12ZXJpZmllZC1idXR0b24tc21hbGwiPjxzcGFuIGlkPSJyZXN1bHRfYm94
IiBjbGFzcz0iIiBsYW5nPSJlbiI+PHNwYW4+QnV0IGkgY2FuIG9ubHkgY29tcGlsZSBmb3IgaTM4
Ni1wYy48YnI+DQpUaGlzIGVycm9yIGlzIGdpdmVuIHdoZW4gY29tcGlsaW5nIHg4Nl82NC1lZmk6
PGJyPg0KPGJyPg0KPGRpdj5ncnViX3JlYm9vdCBpbiByZWJvb3QgaXMgZHVwbGljYXRlZCBpbiBr
ZXJuZWwgPGJyPg0KPC9kaXY+DQo8L3NwYW4+PC9zcGFuPjwvZGl2Pg0KPC9kaXY+DQo8YnI+DQo8
YSBocmVmPSJodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/NTM1MTciIGNsYXNzPSJPV0FB
dXRvTGluayIgaWQ9IkxQbG5rOTk2OTY4Ij5odHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/
NTM1MTc8L2E+PGJyPg0KPC9kaXY+DQo8aHIgc3R5bGU9ImRpc3BsYXk6aW5saW5lLWJsb2NrO3dp
ZHRoOjk4JSIgdGFiaW5kZXg9Ii0xIj4NCjxkaXYgaWQ9ImRpdlJwbHlGd2RNc2ciIGRpcj0ibHRy
Ij48Zm9udCBmYWNlPSJDYWxpYnJpLCBzYW5zLXNlcmlmIiBzdHlsZT0iZm9udC1zaXplOjExcHQi
IGNvbG9yPSIjMDAwMDAwIj48Yj5UxrDMgDo8L2I+IEdydWItZGV2ZWwgJmx0O2dydWItZGV2ZWwt
Ym91bmNlcyYjNDM7bmd1eWVudHUubWU9b3V0bG9vay5jb21AZ251Lm9yZyZndDsgdGhheSBt4bq3
dCBjaG8gRGFuaWVsIEtpcGVyICZsdDtka2lwZXJAbmV0LXNwYWNlLnBsJmd0Ozxicj4NCjxiPsSQ
YcyDIGfGsMyJaTo8L2I+IDEwIFRoYcyBbmcgQmHMiXkgMjAxOCA1OjA2OjU4IENIPGJyPg0KPGI+
xJDDqsyBbjo8L2I+IE5ndXk/Pz9uIFQ/Pz88YnI+DQo8Yj5DYzo8L2I+IFRoZSBkZXZlbG9wbWVu
dCBvZiBHTlUgR1JVQjsgRGFuaWVsIEtpcGVyPGJyPg0KPGI+Q2jhu6cgxJHhu4E6PC9iPiBSZTog
Vi92OiBDb21wYXRpYmlsaXR5IHdpdGggQm9vdG1ncjwvZm9udD4NCjxkaXY+Jm5ic3A7PC9kaXY+
DQo8L2Rpdj4NCjxkaXYgY2xhc3M9IkJvZHlGcmFnbWVudCI+PGZvbnQgc2l6ZT0iMiI+PHNwYW4g
c3R5bGU9ImZvbnQtc2l6ZToxMXB0OyI+DQo8ZGl2IGNsYXNzPSJQbGFpblRleHQiPk9uIFR1ZSwg
SnVsIDEwLCAyMDE4IGF0IDAxOjA5OjIzQU0gJiM0MzswMDAwLCBOZ3V5Pz8/biBUPz8/IHdyb3Rl
Ojxicj4NCiZndDsgU29ycnksPGJyPg0KJmd0Ozxicj4NCiZndDsgR3J1YjIgY29uZmlnZmlsZTo8
YnI+DQomZ3Q7PGJyPg0KJmd0OyBudGxkciAvYm9vdG1ncjxicj4NCjxicj4NCldoYXQga2luZCBv
ZiBXaW5kb3dzIGRvIHlvdSB1c2U/IFdoaWNoIEdSVUIyIHZlcnNpb24gZG8geW91IHVzZT88YnI+
DQpDb3VsZCB5b3UgdHJ5IHRoZSBsYXRlc3Qgb25lIGZyb20gdGhlIGdpdCB0cmVlPzxicj4NCjxi
cj4NCkRhbmllbDxicj4NCjxicj4NCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fPGJyPg0KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3Q8YnI+DQpHcnViLWRldmVs
QGdudS5vcmc8YnI+DQo8YSBocmVmPSJodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsIj5odHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsPC9hPjxicj4NCjwvZGl2Pg0KPC9zcGFuPjwvZm9udD48L2Rpdj4NCjwvYm9keT4N
CjwvaHRtbD4NCg==

--_000_PS1PR01MB1035E2514B9BB6BD02DF9770FA5A0PS1PR01MB1035apcp_--

