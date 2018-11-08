Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gKtbg-0008Vp-80
	for mharc-grub-devel@gnu.org; Thu, 08 Nov 2018 18:21:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43834)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=8439eeaa9=Alistair.Francis@wdc.com>)
	id 1gKtbd-0008VT-Si
	for grub-devel@gnu.org; Thu, 08 Nov 2018 18:20:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=8439eeaa9=Alistair.Francis@wdc.com>)
	id 1gKtbW-0004cA-S5
	for grub-devel@gnu.org; Thu, 08 Nov 2018 18:20:57 -0500
Received: from esa1.hgst.iphmx.com ([68.232.141.245]:45362)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=8439eeaa9=Alistair.Francis@wdc.com>)
	id 1gKtbQ-0004WQ-KG
	for grub-devel@gnu.org; Thu, 08 Nov 2018 18:20:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
	d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
	t=1541719244; x=1573255244;
	h=from:to:cc:subject:date:message-id:references:
	in-reply-to:content-id:content-transfer-encoding: mime-version;
	bh=1+bcC9jEqORrmx8wuxTz43PJKjFJxjYgoCOoSvoaXTM=;
	b=EzjY+u9rVtXJBnbJf9u5EcGAQw0d03aQ0t+cgUl7Fmi4a9cG1NUlriQM
	ne7tgW7GC3XXehSAZmvgV+8PQ9GmiJNwOPOC82q1a370MfIO71TUWm++u
	yhaFp1hlJwxZH6a/w7Lds0nREUHVZksvj2e2dVLA8ZiNlmsYqmq9m6QPD
	cUTGgwpa607BFE/NdyjOv5p16N/RWijTe3kVyiEtdMNCbi10OJ0kjQrPK
	rDEaM8fBhzKNjpSAZo9AP/847uM5wvRGYWqfZ+VOeDOnjPOM1GVQiIsUf
	oNTI8dTg7KeGSrBbyhflhuTFFvOyoLI2zy0F3g1oCsnQz+mM28kP3Ktx3 w==;
X-IronPort-AV: E=Sophos;i="5.54,481,1534780800"; d="scan'208";a="198322639"
Received: from mail-sn1nam01lp0115.outbound.protection.outlook.com (HELO
	NAM01-SN1-obe.outbound.protection.outlook.com) ([207.46.163.115])
	by ob1.hgst.iphmx.com with ESMTP; 09 Nov 2018 07:20:40 +0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sharedspace.onmicrosoft.com; s=selector1-wdc-com;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=1+bcC9jEqORrmx8wuxTz43PJKjFJxjYgoCOoSvoaXTM=;
	b=Vd3hHdEQCOcRRxcHNGuyOD5N8dBmhsuKDjfWhtLFyeyTBS9wuDh2OQKxAxFpBdfvtC8cd1TalYleFSAi9ZKMkP2LotZeaU9YYVKMEzVX+jFC3naVrLZ3Jhc7DcDJZyT0ffv8L89oOrYxTvFwlRo7zLPEDwbFvZa9P7EiI60UreU=
Received: from MWHPR04MB0401.namprd04.prod.outlook.com (10.173.48.18) by
	MWHPR04MB0400.namprd04.prod.outlook.com (10.173.48.17) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.1294.30; Thu, 8 Nov 2018 23:20:38 +0000
Received: from MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::4853:2cc0:27bc:a62e]) by
	MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::4853:2cc0:27bc:a62e%12]) with mapi id 15.20.1294.034;
	Thu, 8 Nov 2018 23:20:38 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>, "agraf@suse.de" <agraf@suse.de>
CC: "pjones@redhat.com" <pjones@redhat.com>, "paul.walmsley@sifive.com"
	<paul.walmsley@sifive.com>, "bmeng.cn@gmail.com" <bmeng.cn@gmail.com>, 
	"greentime@andestech.com" <greentime@andestech.com>, "schwab@suse.de"
	<schwab@suse.de>, "mchang@suse.com" <mchang@suse.com>,
	"leif.lindholm@linaro.org" <leif.lindholm@linaro.org>,
	"lukas.auer@aisec.fraunhofer.de" <lukas.auer@aisec.fraunhofer.de>,
	"david.abdurachmanov@gmail.com" <david.abdurachmanov@gmail.com>,
	Atish Patra
	<Atish.Patra@wdc.com>, "rickchen36@gmail.com" <rickchen36@gmail.com>
Subject: Re: [PATCH 5/9] RISC-V: Add early startup code
Thread-Topic: [PATCH 5/9] RISC-V: Add early startup code
Thread-Index: AQHUdfpe1hVLnJo/UU+bJrgV+siX3KVGh1kA
Date: Thu, 8 Nov 2018 23:20:38 +0000
Message-ID: <c261d7b11e7ba801bf5d17eea4dc20c64bdf1cff.camel@wdc.com>
References: <20181106175837.9083-1-agraf@suse.de>
	<20181106175837.9083-6-agraf@suse.de>
In-Reply-To: <20181106175837.9083-6-agraf@suse.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=Alistair.Francis@wdc.com; 
x-originating-ip: [199.255.44.250]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; MWHPR04MB0400;
	6:a7zg1kYV4THUAJ3nP1lG+3q6A/+ep/yt0oJhQsWPIUmmMvLlOO8vtlPLgvjXH1ZTWb2Ylaph4k98TtxfnGkVXKvevkk8lSfUz27Bqxy4hCbNUIJOFvSGsySCILljvYENJdXgV1r3jyDIGz8vEb07EaYdtI8xtRmt9qo5vwIsrRJ1CZHkLymViTDaGgGXpTRPAE6Nzpyjx7wuQh98Gh758oRNNJLCeD7ICoLnkPMSfXUg7GNWm/uYySVBBG00Oecb9O6BfpBi35FSVBWl6SqLbjG4lwMXmpIOquq1xyNkl2p1SW4pFuK2PmjmmVWQYP5IVHJgYwUuqKlq+7C9TcdObsYI+z0SMPjetO//ogMBQdVsT/+RmU3owj8r+yjnkEfuzD7shlUVMW498714rHVtpuBc7lX+IpPgVWLmfHS9DmxJB/HFX39TkCBnkoambgX6wx2qcjBj+IFH8dSNqapGHQ==;
	5:oGenxHVmy3yNfU7Ov1DB2ZrCDHhhIWMKf2mWlHtv7Yj6ECfM80u9TUi6e29sRIC1Lsy5fprBCF0YRh4V3yM8ydtYSnlQc1unYhFXDh3cRd7cq6Kj7KTKK16bVeBUHk2Iv/o8lccF0pqklOwcQna4DMimm9K9o9o3/v7tbBVofV8=;
	7:sG48ab12R5LhmIFem7pt92ngD3kJwXJwG6pIvoHdr/3ZUnBozUgwqcHSGyzk3RWP+dDO57XrIrYS1m5J2DeTNCyjaL6hVzFRE3+pMvWjNMteBObLQROHp1VA9lpqVbQcOXT1CpJ4ZZiekArdYR2GUA==
x-ms-exchange-antispam-srfa-diagnostics: SOS;SOR;
x-ms-office365-filtering-correlation-id: 57214c2f-33f7-4159-dad3-08d645d0cb1c
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: BCL:0; PCL:0;
	RULEID:(7020095)(4652040)(8989299)(5600074)(711020)(4618075)(4534185)(4627221)(201703031133081)(201702281549075)(8990200)(2017052603328)(7153060)(7193020);
	SRVR:MWHPR04MB0400; 
x-ms-traffictypediagnostic: MWHPR04MB0400:
wdcipoutbound: EOP-TRUE
x-microsoft-antispam-prvs: <MWHPR04MB0400D3F0BB415ACDACB53EC790C50@MWHPR04MB0400.namprd04.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:(250305191791016)(22074186197030);
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(8211001083)(6040522)(2401047)(8121501046)(5005006)(93006095)(93001095)(10201501046)(3231382)(944501410)(52105095)(3002001)(6055026)(148016)(149066)(150057)(6041310)(20161123558120)(20161123564045)(20161123560045)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(20161123562045)(201708071742011)(7699051)(76991095);
	SRVR:MWHPR04MB0400; BCL:0; PCL:0; RULEID:; SRVR:MWHPR04MB0400; 
x-forefront-prvs: 0850800A29
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(396003)(39860400002)(376002)(366004)(346002)(136003)(189003)(199004)(6306002)(6486002)(6512007)(3846002)(8676002)(118296001)(76176011)(8936002)(2501003)(97736004)(6436002)(6246003)(53936002)(6116002)(54906003)(86362001)(110136005)(486006)(14454004)(446003)(186003)(39060400002)(81156014)(81166006)(316002)(256004)(2616005)(476003)(11346002)(5660300001)(72206003)(36756003)(7736002)(99286004)(4326008)(2906002)(229853002)(66066001)(102836004)(68736007)(25786009)(6506007)(2900100001)(7416002)(305945005)(71190400001)(26005)(106356001)(71200400001)(105586002)(478600001)(2004002);
	DIR:OUT; SFP:1102; SCL:1; SRVR:MWHPR04MB0400;
	H:MWHPR04MB0401.namprd04.prod.outlook.com; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; MX:1; A:1; 
x-microsoft-antispam-message-info: lRSX8FvMzNpAn7HNSIrsrGH5jA04pWLNpJuyo/4mgvLhjJER97fNIpKdD9p4L7fHEDh2UnXqhap22pc/WiL4VpeT5KuE8pkxouVQ4+yg0vibA3zsqWiPPVhD1wqrf3xVza8z5bEpTmpLSVFY1cQJbjdcg79S+1Fb9it+ZB452TSfFzZqbZt1kupjiDc20NLYGJNnVHxLUDnskwjaU8eH4l1fuA778le1iYv7WWoN6zvSpdwhMLdSal6XP/WHhPsInbZR7uJ/cytc5IZTsLySxYmxVZLgeDbQaDRRyQhTPzTjWLE9E4Yfp2/mG7H8mXzEiLD38/aJzjSLKQNUpckjo1Q33Mu12X3gXDq9m5VgU+o=
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="utf-8"
Content-ID: <E3247E582907CE4EB3B34DD2B67364CD@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 57214c2f-33f7-4159-dad3-08d645d0cb1c
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Nov 2018 23:20:38.0772 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR04MB0400
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 68.232.141.245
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
X-List-Received-Date: Thu, 08 Nov 2018 23:20:58 -0000

T24gVHVlLCAyMDE4LTExLTA2IGF0IDE4OjU4ICswMTAwLCBBbGV4YW5kZXIgR3JhZiB3cm90ZToN
Cj4gT24gZW50cnksIHdlIG5lZWQgdG8gc2F2ZSB0aGUgc3lzdGVtIHRhYmxlIHBvaW50ZXIgYXMg
d2VsbCBhcyBvdXINCj4gaW1hZ2UNCj4gaGFuZGxlLiBBZGQgYW4gZWFybHkgc3RhcnR1cCBmaWxl
IHRoYXQgc2F2ZXMgdGhlbSBhbmQgdGhlbiBicmluZ3MgdXMNCj4gaW50byBvdXIgbWFpbiBmdW5j
dGlvbi4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IEFsZXhhbmRlciBHcmFmIDxhZ3JhZkBzdXNlLmRl
Pg0KDQpSZXZpZXdlZC1ieTogQWxpc3RhaXIgRnJhbmNpcyA8YWxpc3RhaXIuZnJhbmNpc0B3ZGMu
Y29tPg0KDQpBbGlzdGFpcg0KDQo+IC0tLQ0KPiAgZ3J1Yi1jb3JlL2tlcm4vcmlzY3YvZWZpL3N0
YXJ0dXAuUyB8IDQ5DQo+ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrDQo+
ICAxIGZpbGUgY2hhbmdlZCwgNDkgaW5zZXJ0aW9ucygrKQ0KPiAgY3JlYXRlIG1vZGUgMTAwNjQ0
IGdydWItY29yZS9rZXJuL3Jpc2N2L2VmaS9zdGFydHVwLlMNCj4gDQo+IGRpZmYgLS1naXQgYS9n
cnViLWNvcmUva2Vybi9yaXNjdi9lZmkvc3RhcnR1cC5TIGIvZ3J1Yi0NCj4gY29yZS9rZXJuL3Jp
c2N2L2VmaS9zdGFydHVwLlMNCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQNCj4gaW5kZXggMDAwMDAw
MDAwLi4wMjZmOTliYWINCj4gLS0tIC9kZXYvbnVsbA0KPiArKysgYi9ncnViLWNvcmUva2Vybi9y
aXNjdi9lZmkvc3RhcnR1cC5TDQo+IEBAIC0wLDAgKzEsNDkgQEANCj4gKy8qDQo+ICsgKiAgR1JV
QiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcg0KPiArICogIENvcHlyaWdodCAoQykgMjAx
MyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuDQo+ICsgKg0KPiArICogIEdSVUIgaXMg
ZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQ0KPiAr
ICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2Ug
YXMNCj4gcHVibGlzaGVkIGJ5DQo+ICsgKiAgdGhlIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwg
ZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGljZW5zZSwNCj4gb3INCj4gKyAqICAoYXQgeW91ciBv
cHRpb24pIGFueSBsYXRlciB2ZXJzaW9uLg0KPiArICoNCj4gKyAqICBHUlVCIGlzIGRpc3RyaWJ1
dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsDQo+ICsgKiAgYnV0IFdJVEhP
VVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFudHkgb2YNCj4g
KyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0Uu
ICBTZWUgdGhlDQo+ICsgKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0
YWlscy4NCj4gKyAqDQo+ICsgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0
aGUgR05VIEdlbmVyYWwgUHVibGljDQo+IExpY2Vuc2UNCj4gKyAqICBhbG9uZyB3aXRoIEdSVUIu
ICBJZiBub3QsIHNlZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz47Lg0KPiArICovDQo+
ICsNCj4gKyNpbmNsdWRlIDxncnViL3N5bWJvbC5oPg0KPiArDQo+ICsjaWYgX19yaXNjdl94bGVu
ID09IDY0DQo+ICsjZGVmaW5lIHNsCQlzZA0KPiArI2RlZmluZSBsbAkJbGQNCj4gKyNlbHNlDQo+
ICsjZGVmaW5lIHNsCQlzdw0KPiArI2RlZmluZSBsbAkJbHcNCj4gKyNlbmRpZg0KPiArDQo+ICsN
Cj4gKwkuZmlsZSAJInN0YXJ0dXAuUyINCj4gKwkudGV4dA0KPiArRlVOQ1RJT04oX3N0YXJ0KQ0K
PiArCS8qDQo+ICsJICogIEVGSV9TWVNURU1fVEFCTEUgYW5kIEVGSV9IQU5ETEUgYXJlIHBhc3Nl
ZCBpbiBhMS9hMC4NCj4gKwkgKi8NCj4gKw0KPiArCWxsCWEyLCBlZmlfaW1hZ2VfaGFuZGxlX3Zh
bA0KPiArCXNsCWEwLCAwKGEyKQ0KPiArCWxsCWEyLCBlZmlfc3lzdGVtX3RhYmxlX3ZhbA0KPiAr
CXNsCWExLCAwKGEyKQ0KPiArCWxsCWEyLCBncnViX21haW5fdmFsDQo+ICsJanIJYTINCj4gK2dy
dWJfbWFpbl92YWw6DQo+ICsJLnF1YWQJRVhUX0MoZ3J1Yl9tYWluKQ0KPiArZWZpX3N5c3RlbV90
YWJsZV92YWw6DQo+ICsJLnF1YWQJRVhUX0MoZ3J1Yl9lZmlfc3lzdGVtX3RhYmxlKQ0KPiArZWZp
X2ltYWdlX2hhbmRsZV92YWw6DQo+ICsJLnF1YWQJRVhUX0MoZ3J1Yl9lZmlfaW1hZ2VfaGFuZGxl
KQ0KPiArDQo=

