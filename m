Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1foIUB-0007Da-Fj
	for mharc-grub-devel@gnu.org; Fri, 10 Aug 2018 21:14:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59260)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <decui@microsoft.com>) id 1foIU8-0007DU-UC
	for grub-devel@gnu.org; Fri, 10 Aug 2018 21:14:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <decui@microsoft.com>) id 1foIU5-0004n2-Ok
	for grub-devel@gnu.org; Fri, 10 Aug 2018 21:14:28 -0400
Received: from mail-pu1apc01on0096.outbound.protection.outlook.com
	([104.47.126.96]:51568
	helo=APC01-PU1-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <decui@microsoft.com>) id 1foIU5-0004ln-1E
	for grub-devel@gnu.org; Fri, 10 Aug 2018 21:14:25 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
	s=selector1;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=mtXYVYECXHuBkwZTW7EiHfIVUrZqMDWiO7xUikWUcGM=;
	b=Jkh3/i9YTIeGxKU20h4zwCTQY1bQNNBim04OdG9insS9HjvveTPdOWcRzlxPlfQEwxOXtYg1+O9ATip+e1/fAv1dkq8g9bGiPG++ePWH4Axv8X0BEq36idWT5zxq5OrmHl5SpgpwQlTtl9rlgV6LH6IwmhnXTJ0OI1ieE9uwosg=
Received: from KU1P153MB0166.APCP153.PROD.OUTLOOK.COM (10.170.173.13) by
	KU1P153MB0183.APCP153.PROD.OUTLOOK.COM (10.170.175.145) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.1080.1; Sat, 11 Aug 2018 01:14:19 +0000
Received: from KU1P153MB0166.APCP153.PROD.OUTLOOK.COM
	([fe80::1512:ab28:d4b7:73d6]) by KU1P153MB0166.APCP153.PROD.OUTLOOK.COM
	([fe80::1512:ab28:d4b7:73d6%2]) with mapi id 15.20.1080.000;
	Sat, 11 Aug 2018 01:14:19 +0000
From: Dexuan Cui <decui@microsoft.com>
To: Paul Menzel <paulepanter@users.sourceforge.net>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: RE: Questions about grub_video_set_mode()
Thread-Topic: Questions about grub_video_set_mode()
Thread-Index: AdQuqXKeMuxws7Y7Qg2MkkKNvvBIkwBCVICAAFb3dqA=
Date: Sat, 11 Aug 2018 01:14:19 +0000
Message-ID: <KU1P153MB0166B8697D49C2DC2C0AE41DBF3B0@KU1P153MB0166.APCP153.PROD.OUTLOOK.COM>
References: <PU1P153MB0169A76C9F032E22A5BA8301BF260@PU1P153MB0169.APCP153.PROD.OUTLOOK.COM>
	<ff4d44d2f8ca30cf9fa8eac3cf1421db5e7bd4be.camel@users.sourceforge.net>
In-Reply-To: <ff4d44d2f8ca30cf9fa8eac3cf1421db5e7bd4be.camel@users.sourceforge.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=True;
	MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;
	MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Owner=decui@microsoft.com;
	MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2018-08-11T01:14:17.4799972Z;
	MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=General;
	MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Application=Microsoft
	Azure Information Protection;
	MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Extended_MSFT_Method=Automatic;
	Sensitivity=General
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=decui@microsoft.com; 
x-originating-ip: [2001:4898:80e8:a:4cd2:1cfa:8ddd:5f23]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; KU1P153MB0183;
	6:yexVX0L4Ld0aTPGA7EtiqKbkycAShF+ngyGCiT2A70ClyBsWMr3N08ymBWsDbdnsqiR6d8XQpF+KpT2FLnmMXRDpNNKDABjhEkMdbfX9fZPPKDFcWsB41HXKjbitjUfdp5vv6H40LUd8to5p2SSbneV/UevFk+caCXJI4Qf2IPjC7uMqpn9evt0pjAmfqPbdSP47tKx+UHhsbXfnRjr647AhRr6wISZsTOBOe4B8qmRkFlPfObSjLj4PhOaJtYAg2eHF15cOqMBGSjvbF5MpLxUYAULc+wtmlEpLAKQ/px2T8Ee3ABbE69eo3X53J9boCL3+Sv6B+906ESneOkktVgfeTUpi2nV0iU9pWbxasZuWCwOI8BoUJUkYTgpZQataxzkCA1kb1/RGpxAEkaAdH7/sAVn4FEVZxph3TKnXf9BOgw+9DJpArs88d6juTjjquBGtsTZ/vib3RMWIH2oHGQ==;
	5:5aZU9F/EXexgZAXLnHgmeTvbPsxLFZZkOCiGvhpntJaAXAB60X4Huf84R5p8l+zDL2Vv1Raid4dYkPgkazRKZ0CBIgs8UbkpFcttrHAiTaHtN98212sR+YzLdfgfqpPptWiE0QOfFw3lOEb24ZXxaRdkHZ91DEl3h/nTNmjK3Y4=;
	7:EbN73dcB8fedDqvR/Tz3tBGXX9LlPM6ooOBEPF/BUXrNnQh98/+5ZefDozNUO2j+ip3XQ6B4seLQxXx2Rx5labHx0KsF6ytpAP20ew9/fFjrtskpLUYTCK9uKDaz8S5dq3um04xRRMYW9zfCdyVb04bTJ7aOAGguWSYb2nLzTyJuvYLbaZewaXPY470B4btXwXrtbcM8FDSyhsWKqhSHU+xfDWyOJ+4DAmNZ/ROv7NulVtzOjLtXbik+iZ8JWF+3
x-ms-exchange-antispam-srfa-diagnostics: SOS;
x-ms-office365-filtering-correlation-id: 6d08627e-344d-4dac-90e2-08d5ff27c3cc
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: BCL:0; PCL:0;
	RULEID:(7020095)(4652040)(8989117)(4534165)(4627221)(201703031133081)(201702281549075)(8990107)(5600074)(711020)(4618075)(2017052603328)(7193020);
	SRVR:KU1P153MB0183; 
x-ms-traffictypediagnostic: KU1P153MB0183:
x-microsoft-antispam-prvs: <KU1P153MB018360F4FCD798B0C7E79006BF3B0@KU1P153MB0183.APCP153.PROD.OUTLOOK.COM>
x-exchange-antispam-report-test: UriScan:(42262312472803);
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(8211001083)(6040522)(2401047)(8121501046)(5005006)(93006095)(93001095)(3231311)(944501410)(52105095)(3002001)(10201501046)(6055026)(149027)(150027)(6041310)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(20161123562045)(20161123558120)(20161123564045)(20161123560045)(6072148)(201708071742011)(7699016);
	SRVR:KU1P153MB0183; BCL:0; PCL:0; RULEID:; SRVR:KU1P153MB0183; 
x-forefront-prvs: 0761DE1EDD
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(376002)(346002)(366004)(136003)(396003)(39860400002)(199004)(189003)(486006)(86362001)(6246003)(97736004)(316002)(68736007)(186003)(6116002)(476003)(22452003)(256004)(6436002)(229853002)(55016002)(81166006)(81156014)(8936002)(2900100001)(76176011)(7696005)(5250100002)(9686003)(8676002)(53936002)(478600001)(74316002)(4326008)(105586002)(10290500003)(86612001)(10090500001)(102836004)(2906002)(6506007)(7736002)(5660300001)(446003)(33656002)(305945005)(11346002)(46003)(6916009)(14454004)(7116003)(25786009)(8990500004)(99286004)(106356001);
	DIR:OUT; SFP:1102; SCL:1; SRVR:KU1P153MB0183;
	H:KU1P153MB0166.APCP153.PROD.OUTLOOK.COM; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; A:1; MX:1; 
received-spf: None (protection.outlook.com: microsoft.com does not designate
	permitted sender hosts)
x-microsoft-antispam-message-info: jJWdvKOk6H3Nsi1lRLcVgbzSYm2G3JqYQUWj/MGrNKaUTfkp352tViOeUQXsLpBgIMJOrfxvBBmyP1dlRNEw8ujZVf/utbQ0Q3XBBBVFclJUpX8rdRRtoVYOgpm/VJEXf3VE5vVB6RC79wzDGdh24TU1WTGhBRYqHcSpDm1wmIHB2PnmuIpSoXLaCm/PhPNREdCsI3js4CGhJB45KcbdPTuMWULXTe3JDjK/5RBferBDSUazBIVlg/ucWXtLQPbiZTuWKkEqLjlIMW6I7+HfHLDFqu5L5X3V7FR9P11sU8+6aD013gRtQn4AjwKF5TD+IUX+aKtTz+tD9kwgUjyJwagSI8yZ8aFhPQp+1n0Cwrs=
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d08627e-344d-4dac-90e2-08d5ff27c3cc
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Aug 2018 01:14:19.1730 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KU1P153MB0183
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.126.96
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
X-List-Received-Date: Sat, 11 Aug 2018 01:14:30 -0000

PiBGcm9tOiBQYXVsIE1lbnplbCA8cGF1bGVwYW50ZXJAdXNlcnMuc291cmNlZm9yZ2UubmV0Pg0K
PiBTZW50OiBUaHVyc2RheSwgQXVndXN0IDksIDIwMTggMTI6MzAgQU0NCj4gLi4uDQo+ID4gNC4g
V2hhdCdzIHRoZSBiZXN0IHdheSB0byBkZWJ1ZyBncnViX3ZpZGVvX3NldF9tb2RlKCk/DQo+ID4g
ICBncnViX2RwcmludGYoKSBjYW4ndCBvdXRwdXQgYW55dGhpbmcgaW4gdGhpcyBmdW5jdGlvbi4N
Cj4gDQo+IFdoeT8gQmVjYXVzZSB0aGUgZGlzcGxheSBpcyBub3Qgd29ya2luZz8NCkhpIFBhdWws
DQpBY3R1YWxseSBpdCB3b3JrcyAtLSBpdCBsb29rcyBzb21laG93IEkgd2FzIGNhcmVsZXNzLi4u
IEknbSBzb3JyeSENCg0KPiA+IERvZXMgZ3J1YiBzdXBwb3J0IHJlbW90ZSBkZWJ1Z2dpbmcgdmlh
IG5ldHdvcms/DQo+ID4gSSBrbm93IGdkYiBjYW4gZGVidWcgZ3J1YiBpbiBRZW11LCBidXQgaGVy
ZSB0aGUgaXNzdWUgbG9va3MgbGlrZQ0KPiA+IEh5cGVyLVYgc3BlY2lmaWMuDQo+IA0KPiBJZiBI
eXBlci1WIGNhbiBlbXVsYXRlIGEgc2VyaWFsIHBvcnQsIHRoZW4gdGhpcyBzaG91bGQgYmUgb25l
IHdheSB0bw0KPiBnby4gU29tZXRoaW5nIGxpa2UgYmVsb3cgZm9yIGAvZXRjL2RlZmF1bHQvZ3J1
YmAuDQo+IA0KPiBHUlVCX1RFUk1JTkFMPSJjb25zb2xlIHNlcmlhbCINCj4gR1JVQl9TRVJJQUxf
Q09NTUFORD0ic2VyaWFsIC0tdW5pdD0wIC0tc3BlZWQ9MTE1MjAwIg0KIA0KVGhpcyBzZXJpYWwg
cG9ydCB3b3JrcyB2ZXJ5IHdlbGwgZm9yIG1lLiBUaGFua3MgZm9yIHNoYXJpbmcgdGhlIHRyaWNr
IQ0KDQo+IA0KPiBQYXVsDQoNCkFib3V0IG15IG9yaWdpbmFsIHF1ZXN0aW9ucywgaXQgbG9va3Mg
Z3J1YiBpcyBkb2luZyByaWdodCBoZXJlOiBzb21ldGltZXMNCnRoZSBWTSBjYW4gaGF2ZSAibGlu
dXhfZ2Z4X21vZGU9dGV4dCIsIGFuZCBpZiB0aGlzIGhhcHBlbnMsIGl0IGxvb2tzIGNvcnJlY3QN
CmZvciBncnViIHRvIHNldCBncnViX3ZpZGVvX2FkYXB0ZXJfYWN0aXZlIHRvIE5VTEwuDQoNCkhv
d2V2ZXIsIEkgYmVsaWV2ZSB0aGUgbGluZQ0KZ3J1Yl9tZW1zZXQgKCZtb2RlX2luZm8sIDAsIHNp
emVvZiAobW9kZV9pbmZvKSk7IA0KaXMgdW5uZWNlc3NhcnksIGFuZCB0aGUgY29tbW50IGJlZm9y
ZSB0aGUgbGluZSANCmdydWJfdmlkZW9fYWRhcHRlcl9hY3RpdmUgPSBOVUxMOw0KbWF5IHNlZW0g
aW5jb3JyZWN0LiBPZiBjb3Vyc2UsIHRoaXMgaXMgaGFybWxlc3MuDQoNClRoYW5rcywNCi0tIERl
eHVhbg0K

