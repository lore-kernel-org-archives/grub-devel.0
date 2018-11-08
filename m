Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gKtVm-0002i3-N8
	for mharc-grub-devel@gnu.org; Thu, 08 Nov 2018 18:14:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54899)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=8439eeaa9=Alistair.Francis@wdc.com>)
	id 1gKt20-0002Nx-ON
	for grub-devel@gnu.org; Thu, 08 Nov 2018 17:44:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=8439eeaa9=Alistair.Francis@wdc.com>)
	id 1gKt1t-00070r-2v
	for grub-devel@gnu.org; Thu, 08 Nov 2018 17:44:06 -0500
Received: from esa2.hgst.iphmx.com ([68.232.143.124]:58009)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=8439eeaa9=Alistair.Francis@wdc.com>)
	id 1gKt1q-0006nm-VC
	for grub-devel@gnu.org; Thu, 08 Nov 2018 17:43:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
	d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
	t=1541717115; x=1573253115;
	h=from:to:cc:subject:date:message-id:references:
	in-reply-to:content-id:content-transfer-encoding: mime-version;
	bh=+Q4+dC+oEI0LHz/o0P+46P9YsAuF+Z82Z9VjOpaS/SQ=;
	b=ZdUCSibYaeCYhtieBFbCLYO10cnzOkE+nuXb6PuPhrqTfjy+kJjG5ZMt
	K5qXs11H9ms9tM8WkYz8YqO/Yg12KCGwsBzEbxKaI/zbOL8eqacQm1WiA
	SxLWdJ39yXfv77BYi6Ha5hQASrutqzSW6QVD4C35R6vpSkfTTxZrWNqUU
	9hIBZBPddFITcA42U6M+kFv1Q4+VcEP9lCFSCrA1d/khyCuUcA92CaxrI
	YXxVfJrEFay5WYpXJm9TcYWVEFyBBAJouVtNiM9apoCBRgbBdr99Ij3e4
	84MtbF1P5fjCpzyI5pxZaYCKBoOxpopX7rW6mU/4UC1dTaWzaW7lHXOi9 g==;
X-IronPort-AV: E=Sophos;i="5.54,481,1534780800"; d="scan'208";a="191585401"
Received: from mail-cys01nam02lp0055.outbound.protection.outlook.com (HELO
	NAM02-CY1-obe.outbound.protection.outlook.com) ([207.46.163.55])
	by ob1.hgst.iphmx.com with ESMTP; 09 Nov 2018 06:45:07 +0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sharedspace.onmicrosoft.com; s=selector1-wdc-com;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=+Q4+dC+oEI0LHz/o0P+46P9YsAuF+Z82Z9VjOpaS/SQ=;
	b=FfN03nt7EvB5Kiqtl9TqTcTfkgcn4zhlBF9zDPjyEN7DRyZRwlbAyN8TgGWO0pokOuLb5eWsC5X5US1dWneRwMzUbsCguP76LuHI6AkasKk0iZGz1fAaBYgG0UDyiYcYYD+ek0OXWjX2SJNws0wWqGlPDsf6GI7Jm2iBjX8QUuA=
Received: from MWHPR04MB0401.namprd04.prod.outlook.com (10.173.48.18) by
	MWHPR04MB0193.namprd04.prod.outlook.com (10.169.201.142) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.1294.26; Thu, 8 Nov 2018 22:43:51 +0000
Received: from MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::4853:2cc0:27bc:a62e]) by
	MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::4853:2cc0:27bc:a62e%12]) with mapi id 15.20.1294.034;
	Thu, 8 Nov 2018 22:43:51 +0000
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
Subject: Re: [PATCH 1/9] efi: Rename armxx to arch
Thread-Topic: [PATCH 1/9] efi: Rename armxx to arch
Thread-Index: AQHUdfpfWOLCBNqqX0OWhGhWjqE936VGfREA
Date: Thu, 8 Nov 2018 22:43:50 +0000
Message-ID: <8aa202fc5791f64cada9ca253e6ee9226a9077e0.camel@wdc.com>
References: <20181106175837.9083-1-agraf@suse.de>
	<20181106175837.9083-2-agraf@suse.de>
In-Reply-To: <20181106175837.9083-2-agraf@suse.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=Alistair.Francis@wdc.com; 
x-originating-ip: [199.255.44.250]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; MWHPR04MB0193;
	6:PDvCampHw2VqFu8iJgfMBKRNz7Dcs4eFQ7Hj+L7GV6+RtaH8X7Eg0pnWa20nnBRt8MzrrUTljayVnhIhiG4/4N+rdkx3bqCu5b/6crGmr+uYxdQF8AGr6vTGRQHoyBG1xli3bwZf+ljvZK40WZjkfQcVHruiAzxnckH4MQuVgTIwzAotDAAFyz+5GmdwRWMgJTsFbhgZxMrH+aZcsrBJ6i45n7Bb/PGnCOa9LiuvBIMkgRrsnKJfvXjJOXmWv30dWetNUwSnDhRVnAlReBk/SMOvicv9+0MU1xMOKeM907xXp/+wHlPajzQ/gi92tTwf+W1sAf5L+WovHiMsKwN77g2v+QxLeNajwynJV+KWRrj9mTvLRAoRP/1XufeGVMmojykDDM1SfqYwDZqSEXq1w/Nhe9efWVqIOfhrpPDSba1XYwZoLY0Y89U05vK8UbFlcY6MID+LOIGHoie2CLHVfA==;
	5:uXzwuS8Ct1VFghQFDliXnCzC8LijIeXzqN7C581zN88Z+Dd4Rvbs9QMCLXB0Z1Vt5Y5bhzOeS59nlYx33L0olASIq4g02d31d/Ca2J+TrsiAoOJphVX8Rab6kuZa20299to9tqP5TrQ9rnOkjL1qvrLy0bKOza7wias8VSoJw7E=;
	7:yJiOQ7HkUrx8pPvdI7wkHHYPikDI3tUmJ+6yH22TtIMl7kNWQusmqqoKH4tvDxkUgev23z8X30WDmxdDO9b0OMISjpF9kGwddbgxkGkM439HOriZh+keJEix7Z7wWR1+1H2JvX4/PDLr0ZSaDeVuEg==
x-ms-exchange-antispam-srfa-diagnostics: SOS;SOR;
x-ms-office365-filtering-correlation-id: 1e302d9e-9c58-4393-5008-08d645cba792
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: BCL:0; PCL:0;
	RULEID:(7020095)(4652040)(8989299)(4534185)(4627221)(201703031133081)(201702281549075)(8990200)(5600074)(711020)(4618075)(2017052603328)(7153060)(7193020);
	SRVR:MWHPR04MB0193; 
x-ms-traffictypediagnostic: MWHPR04MB0193:
wdcipoutbound: EOP-TRUE
x-microsoft-antispam-prvs: <MWHPR04MB01930F406F157BF7A2D6777990C50@MWHPR04MB0193.namprd04.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:;
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(8211001083)(6040522)(2401047)(8121501046)(5005006)(93006095)(93001095)(10201501046)(3002001)(3231382)(944501410)(52105095)(6055026)(148016)(149066)(150057)(6041310)(20161123558120)(20161123564045)(20161123560045)(20161123562045)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(201708071742011)(7699051)(76991095);
	SRVR:MWHPR04MB0193; BCL:0; PCL:0; RULEID:; SRVR:MWHPR04MB0193; 
x-forefront-prvs: 0850800A29
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(346002)(376002)(366004)(396003)(39860400002)(136003)(189003)(199004)(53936002)(86362001)(6512007)(8936002)(81156014)(66066001)(8676002)(81166006)(575784001)(68736007)(25786009)(72206003)(6436002)(14454004)(478600001)(4326008)(7736002)(71190400001)(71200400001)(316002)(105586002)(97736004)(7416002)(106356001)(6486002)(186003)(2900100001)(26005)(5660300001)(229853002)(305945005)(14444005)(256004)(6506007)(2616005)(476003)(99286004)(102836004)(3846002)(6116002)(446003)(110136005)(11346002)(486006)(2906002)(39060400002)(6246003)(54906003)(76176011)(2501003)(118296001)(36756003);
	DIR:OUT; SFP:1102; SCL:1; SRVR:MWHPR04MB0193;
	H:MWHPR04MB0401.namprd04.prod.outlook.com; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; MX:1; A:1; 
x-microsoft-antispam-message-info: UHHpw+zB1jysek6swX+M3q/zXBABBXG4GNmJZXFC0a8/FlZ5O2k/c27g2l/E8PHcGkKaU7wINaeBPA+94UJj9Fgz/lkEOJ/v5IAZNvoq9CBTSNghxEyVCfLwzMoJRnLidQHNvbzUtsuVqQDaUrvFr9fS4ieChLfyUX4VDf92p1s3gcJSRMOHlJc24ohpNfmX6gL3YedVRDVbGw0icmrL974mZHs+U2bUGDu8pZ7SWUljPzuR9e3pl+bNxgylgBQTHS+tJKMJWdGWjdnkfDwn3pdZ5peiycVpoNDYivvpe0NH1bF3FTlOTM507o3ZTGGK4q4VHO/5io1GolHDktFqo1+/Y0ADY/hC6iF9n1sjADk=
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="utf-8"
Content-ID: <5A8624380C00564CA94259AC3C0377DE@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e302d9e-9c58-4393-5008-08d645cba792
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Nov 2018 22:43:50.9633 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR04MB0193
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 68.232.143.124
X-Mailman-Approved-At: Thu, 08 Nov 2018 18:14:50 -0500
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
X-List-Received-Date: Thu, 08 Nov 2018 22:44:09 -0000

T24gVHVlLCAyMDE4LTExLTA2IGF0IDE4OjU4ICswMTAwLCBBbGV4YW5kZXIgR3JhZiB3cm90ZToN
Cj4gU29tZSBhcmNoaXRlY3R1cmVzIHdhbnQgdG8gYm9vdCBMaW51eCBhcyBwbGFpbiBVRUZJIGJp
bmFyeS4gVG9kYXkNCj4gdGhhdA0KPiByZWFsbHkgb25seSBlbmNvbXBhc3NlcyBBUk0gYW5kIEFB
cmNoNjQsIGJ1dCBnb2luZyBmb3J3YXJkIG1vcmUNCj4gYXJjaGl0ZWN0dXJlcyBtYXkgYWRvcHQg
dGhhdCBtb2RlbC4NCj4gDQo+IFNvIHJlbmFtZSBvdXIgaW50ZXJuYWwgQVBJIGFjY29yZGluZ2x5
Lg0KPiANCj4gU2lnbmVkLW9mZi1ieTogQWxleGFuZGVyIEdyYWYgPGFncmFmQHN1c2UuZGU+DQoN
ClJldmlld2VkLWJ5OiBBbGlzdGFpciBGcmFuY2lzIDxhbGlzdGFpci5mcmFuY2lzQHdkYy5jb20+
DQoNCkFsaXN0YWlyDQoNCj4gLS0tDQo+ICBncnViLWNvcmUvbG9hZGVyL2FybTY0L2xpbnV4LmMg
ICAgfCAxMCArKysrKy0tLS0tDQo+ICBncnViLWNvcmUvbG9hZGVyL2FybTY0L3hlbl9ib290LmMg
fCAgNiArKystLS0NCj4gIGluY2x1ZGUvZ3J1Yi9hcm0vbGludXguaCAgICAgICAgICB8ICAyICst
DQo+ICBpbmNsdWRlL2dydWIvYXJtNjQvbGludXguaCAgICAgICAgfCAgMiArLQ0KPiAgaW5jbHVk
ZS9ncnViL2VmaS9lZmkuaCAgICAgICAgICAgIHwgIDQgKystLQ0KPiAgNSBmaWxlcyBjaGFuZ2Vk
LCAxMiBpbnNlcnRpb25zKCspLCAxMiBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9n
cnViLWNvcmUvbG9hZGVyL2FybTY0L2xpbnV4LmMgYi9ncnViLQ0KPiBjb3JlL2xvYWRlci9hcm02
NC9saW51eC5jDQo+IGluZGV4IDFmODYyMjlmOC4uYmVlOTg1OWFhIDEwMDY0NA0KPiAtLS0gYS9n
cnViLWNvcmUvbG9hZGVyL2FybTY0L2xpbnV4LmMNCj4gKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9h
cm02NC9saW51eC5jDQo+IEBAIC00OCw3ICs0OCw3IEBAIHN0YXRpYyBncnViX2FkZHJfdCBpbml0
cmRfc3RhcnQ7DQo+ICBzdGF0aWMgZ3J1Yl9hZGRyX3QgaW5pdHJkX2VuZDsNCj4gIA0KPiAgZ3J1
Yl9lcnJfdA0KPiAtZ3J1Yl9hcm14eF9lZmlfbGludXhfY2hlY2tfaW1hZ2UgKHN0cnVjdCBsaW51
eF9hcm14eF9rZXJuZWxfaGVhZGVyICoNCj4gbGgpDQo+ICtncnViX2FyY2hfZWZpX2xpbnV4X2No
ZWNrX2ltYWdlIChzdHJ1Y3QgbGludXhfYXJjaF9rZXJuZWxfaGVhZGVyICoNCj4gbGgpDQo+ICB7
DQo+ICAgIGlmIChsaC0+bWFnaWMgIT0gR1JVQl9MSU5VWF9BUk1YWF9NQUdJQ19TSUdOQVRVUkUp
DQo+ICAgICAgcmV0dXJuIGdydWJfZXJyb3IoR1JVQl9FUlJfQkFEX09TLCAiaW52YWxpZCBtYWdp
YyBudW1iZXIiKTsNCj4gQEAgLTEwOSw3ICsxMDksNyBAQCBmYWlsdXJlOg0KPiAgfQ0KPiAgDQo+
ICBncnViX2Vycl90DQo+IC1ncnViX2FybXh4X2VmaV9saW51eF9ib290X2ltYWdlIChncnViX2Fk
ZHJfdCBhZGRyLCBncnViX3NpemVfdCBzaXplLA0KPiBjaGFyICphcmdzKQ0KPiArZ3J1Yl9hcmNo
X2VmaV9saW51eF9ib290X2ltYWdlIChncnViX2FkZHJfdCBhZGRyLCBncnViX3NpemVfdCBzaXpl
LA0KPiBjaGFyICphcmdzKQ0KPiAgew0KPiAgICBncnViX2VmaV9tZW1vcnlfbWFwcGVkX2Rldmlj
ZV9wYXRoX3QgKm1lbXBhdGg7DQo+ICAgIGdydWJfZWZpX2hhbmRsZV90IGltYWdlX2hhbmRsZTsN
Cj4gQEAgLTE3Miw3ICsxNzIsNyBAQCBncnViX2xpbnV4X2Jvb3QgKHZvaWQpDQo+ICAgIGlmIChm
aW5hbGl6ZV9wYXJhbXNfbGludXggKCkgIT0gR1JVQl9FUlJfTk9ORSkNCj4gICAgICByZXR1cm4g
Z3J1Yl9lcnJubzsNCj4gIA0KPiAtICByZXR1cm4gKGdydWJfYXJteHhfZWZpX2xpbnV4X2Jvb3Rf
aW1hZ2UoKGdydWJfYWRkcl90KWtlcm5lbF9hZGRyLA0KPiArICByZXR1cm4gKGdydWJfYXJjaF9l
ZmlfbGludXhfYm9vdF9pbWFnZSgoZ3J1Yl9hZGRyX3Qpa2VybmVsX2FkZHIsDQo+ICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBrZXJuZWxfc2l6ZSwgbGludXhfYXJn
cykpOw0KPiAgfQ0KPiAgDQo+IEBAIC0yODYsNyArMjg2LDcgQEAgZ3J1Yl9jbWRfbGludXggKGdy
dWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fDQo+ICgodW51c2VkKSksDQo+ICAJCWludCBh
cmdjLCBjaGFyICphcmd2W10pDQo+ICB7DQo+ICAgIGdydWJfZmlsZV90IGZpbGUgPSAwOw0KPiAt
ICBzdHJ1Y3QgbGludXhfYXJteHhfa2VybmVsX2hlYWRlciBsaDsNCj4gKyAgc3RydWN0IGxpbnV4
X2FyY2hfa2VybmVsX2hlYWRlciBsaDsNCj4gIA0KPiAgICBncnViX2RsX3JlZiAobXlfbW9kKTsN
Cj4gIA0KPiBAQCAtMzA1LDcgKzMwNSw3IEBAIGdydWJfY21kX2xpbnV4IChncnViX2NvbW1hbmRf
dCBjbWQgX19hdHRyaWJ1dGVfXw0KPiAoKHVudXNlZCkpLA0KPiAgICBpZiAoZ3J1Yl9maWxlX3Jl
YWQgKGZpbGUsICZsaCwgc2l6ZW9mIChsaCkpIDwgKGxvbmcpIHNpemVvZiAobGgpKQ0KPiAgICAg
IHJldHVybiBncnViX2Vycm5vOw0KPiAgDQo+IC0gIGlmIChncnViX2FybXh4X2VmaV9saW51eF9j
aGVja19pbWFnZSAoJmxoKSAhPSBHUlVCX0VSUl9OT05FKQ0KPiArICBpZiAoZ3J1Yl9hcmNoX2Vm
aV9saW51eF9jaGVja19pbWFnZSAoJmxoKSAhPSBHUlVCX0VSUl9OT05FKQ0KPiAgICAgIGdvdG8g
ZmFpbDsNCj4gIA0KPiAgICBncnViX2xvYWRlcl91bnNldCgpOw0KPiBkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5fYm9vdC5jIGIvZ3J1Yi0NCj4gY29yZS9sb2FkZXIvYXJt
NjQveGVuX2Jvb3QuYw0KPiBpbmRleCAxMDAzYTBiOTkuLmZkZjBhMzQ2YSAxMDA2NDQNCj4gLS0t
IGEvZ3J1Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5fYm9vdC5jDQo+ICsrKyBiL2dydWItY29yZS9s
b2FkZXIvYXJtNjQveGVuX2Jvb3QuYw0KPiBAQCAtMjY1LDcgKzI2NSw3IEBAIHhlbl9ib290ICh2
b2lkKQ0KPiAgICBpZiAoZXJyKQ0KPiAgICAgIHJldHVybiBlcnI7DQo+ICANCj4gLSAgcmV0dXJu
IGdydWJfYXJteHhfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKHhlbl9oeXBlcnZpc29yLT5zdGFydCwN
Cj4gKyAgcmV0dXJuIGdydWJfYXJjaF9lZmlfbGludXhfYm9vdF9pbWFnZSAoeGVuX2h5cGVydmlz
b3ItPnN0YXJ0LA0KPiAgCQkJCQkgIHhlbl9oeXBlcnZpc29yLT5zaXplLA0KPiAgCQkJCQkgIHhl
bl9oeXBlcnZpc29yLT5jbWRsaW5lKTsNCj4gIH0NCj4gQEAgLTQ2OCw4ICs0NjgsOCBAQCBncnVi
X2NtZF94ZW5faHlwZXJ2aXNvciAoZ3J1Yl9jb21tYW5kX3QgY21kDQo+IF9fYXR0cmlidXRlX18g
KCh1bnVzZWQpKSwNCj4gIA0KPiAgICBpZiAoZ3J1Yl9maWxlX3JlYWQgKGZpbGUsICZzaCwgc2l6
ZW9mIChzaCkpICE9IChsb25nKSBzaXplb2YgKHNoKSkNCj4gICAgICBnb3RvIGZhaWw7DQo+IC0g
IGlmIChncnViX2FybXh4X2VmaV9saW51eF9jaGVja19pbWFnZQ0KPiAtICAgICAgKChzdHJ1Y3Qg
bGludXhfYXJteHhfa2VybmVsX2hlYWRlciAqKSAmc2gpICE9IEdSVUJfRVJSX05PTkUpDQo+ICsg
IGlmIChncnViX2FyY2hfZWZpX2xpbnV4X2NoZWNrX2ltYWdlDQo+ICsgICAgICAoKHN0cnVjdCBs
aW51eF9hcmNoX2tlcm5lbF9oZWFkZXIgKikgJnNoKSAhPSBHUlVCX0VSUl9OT05FKQ0KPiAgICAg
IGdvdG8gZmFpbDsNCj4gICAgZ3J1Yl9maWxlX3NlZWsgKGZpbGUsIDApOw0KPiAgDQo+IGRpZmYg
LS1naXQgYS9pbmNsdWRlL2dydWIvYXJtL2xpbnV4LmggYi9pbmNsdWRlL2dydWIvYXJtL2xpbnV4
LmgNCj4gaW5kZXggNzEyYmExN2I5Li45OTU4MDAxMjYgMTAwNjQ0DQo+IC0tLSBhL2luY2x1ZGUv
Z3J1Yi9hcm0vbGludXguaA0KPiArKysgYi9pbmNsdWRlL2dydWIvYXJtL2xpbnV4LmgNCj4gQEAg
LTM2LDcgKzM2LDcgQEAgc3RydWN0IGxpbnV4X2FybV9rZXJuZWxfaGVhZGVyIHsNCj4gIA0KPiAg
I2lmIGRlZmluZWQoX19hcm1fXykNCj4gICMgZGVmaW5lIEdSVUJfTElOVVhfQVJNWFhfTUFHSUNf
U0lHTkFUVVJFDQo+IEdSVUJfTElOVVhfQVJNX01BR0lDX1NJR05BVFVSRQ0KPiAtIyBkZWZpbmUg
bGludXhfYXJteHhfa2VybmVsX2hlYWRlciBsaW51eF9hcm1fa2VybmVsX2hlYWRlcg0KPiArIyBk
ZWZpbmUgbGludXhfYXJjaF9rZXJuZWxfaGVhZGVyIGxpbnV4X2FybV9rZXJuZWxfaGVhZGVyDQo+
ICAjZW5kaWYNCj4gIA0KPiAgI2lmIGRlZmluZWQgR1JVQl9NQUNISU5FX1VCT09UDQo+IGRpZmYg
LS1naXQgYS9pbmNsdWRlL2dydWIvYXJtNjQvbGludXguaCBiL2luY2x1ZGUvZ3J1Yi9hcm02NC9s
aW51eC5oDQo+IGluZGV4IDg2NTUwNjdlMC4uNDI2OWFkYzZkIDEwMDY0NA0KPiAtLS0gYS9pbmNs
dWRlL2dydWIvYXJtNjQvbGludXguaA0KPiArKysgYi9pbmNsdWRlL2dydWIvYXJtNjQvbGludXgu
aA0KPiBAQCAtMzgsNyArMzgsNyBAQCBzdHJ1Y3QgbGludXhfYXJtNjRfa2VybmVsX2hlYWRlcg0K
PiAgDQo+ICAjaWYgZGVmaW5lZChfX2FhcmNoNjRfXykNCj4gICMgZGVmaW5lIEdSVUJfTElOVVhf
QVJNWFhfTUFHSUNfU0lHTkFUVVJFDQo+IEdSVUJfTElOVVhfQVJNNjRfTUFHSUNfU0lHTkFUVVJF
DQo+IC0jIGRlZmluZSBsaW51eF9hcm14eF9rZXJuZWxfaGVhZGVyIGxpbnV4X2FybTY0X2tlcm5l
bF9oZWFkZXINCj4gKyMgZGVmaW5lIGxpbnV4X2FyY2hfa2VybmVsX2hlYWRlciBsaW51eF9hcm02
NF9rZXJuZWxfaGVhZGVyDQo+ICAjZW5kaWYNCj4gIA0KPiAgI2VuZGlmIC8qICEgR1JVQl9BUk02
NF9MSU5VWF9IRUFERVIgKi8NCj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lZmkvZWZpLmgg
Yi9pbmNsdWRlL2dydWIvZWZpL2VmaS5oDQo+IGluZGV4IDJjNjY0OGQ0Ni4uZWM0NGFlZjdlIDEw
MDY0NA0KPiAtLS0gYS9pbmNsdWRlL2dydWIvZWZpL2VmaS5oDQo+ICsrKyBiL2luY2x1ZGUvZ3J1
Yi9lZmkvZWZpLmgNCj4gQEAgLTk0LDggKzk0LDggQEAgZXh0ZXJuIHZvaWQgKCpFWFBPUlRfVkFS
KGdydWJfZWZpX25ldF9jb25maWcpKQ0KPiAoZ3J1Yl9lZmlfaGFuZGxlX3QgaG5kLA0KPiAgdm9p
ZCAqRVhQT1JUX0ZVTkMoZ3J1Yl9lZmlfZ2V0X2Zpcm13YXJlX2ZkdCkodm9pZCk7DQo+ICBncnVi
X2Vycl90IEVYUE9SVF9GVU5DKGdydWJfZWZpX2dldF9yYW1fYmFzZSkoZ3J1Yl9hZGRyX3QgKik7
DQo+ICAjaW5jbHVkZSA8Z3J1Yi9jcHUvbGludXguaD4NCj4gLWdydWJfZXJyX3QgZ3J1Yl9hcm14
eF9lZmlfbGludXhfY2hlY2tfaW1hZ2Uoc3RydWN0DQo+IGxpbnV4X2FybXh4X2tlcm5lbF9oZWFk
ZXIgKmxoKTsNCj4gLWdydWJfZXJyX3QgZ3J1Yl9hcm14eF9lZmlfbGludXhfYm9vdF9pbWFnZShn
cnViX2FkZHJfdCBhZGRyLA0KPiBncnViX3NpemVfdCBzaXplLA0KPiArZ3J1Yl9lcnJfdCBncnVi
X2FyY2hfZWZpX2xpbnV4X2NoZWNrX2ltYWdlKHN0cnVjdA0KPiBsaW51eF9hcmNoX2tlcm5lbF9o
ZWFkZXIgKmxoKTsNCj4gK2dydWJfZXJyX3QgZ3J1Yl9hcmNoX2VmaV9saW51eF9ib290X2ltYWdl
KGdydWJfYWRkcl90IGFkZHIsDQo+IGdydWJfc2l6ZV90IHNpemUsDQo+ICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgY2hhciAqYXJncyk7DQo+ICAjZW5kaWYNCj4g
IA0K

