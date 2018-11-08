Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gKtX5-0003l1-6s
	for mharc-grub-devel@gnu.org; Thu, 08 Nov 2018 18:16:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40377)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=8439eeaa9=Alistair.Francis@wdc.com>)
	id 1gKtWy-0003eG-He
	for grub-devel@gnu.org; Thu, 08 Nov 2018 18:16:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=8439eeaa9=Alistair.Francis@wdc.com>)
	id 1gKtPx-0004uF-Ah
	for grub-devel@gnu.org; Thu, 08 Nov 2018 18:08:56 -0500
Received: from esa1.hgst.iphmx.com ([68.232.141.245]:44597)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=8439eeaa9=Alistair.Francis@wdc.com>)
	id 1gKtPt-0004cc-Lw
	for grub-devel@gnu.org; Thu, 08 Nov 2018 18:08:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
	d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
	t=1541718529; x=1573254529;
	h=from:to:cc:subject:date:message-id:references:
	in-reply-to:content-id:content-transfer-encoding: mime-version;
	bh=ibNFXJM96aHPGln/CZuvXCI0iCpMK38g2jilabobNnE=;
	b=osDhesHJkMLAf3hr0pvQCsgktRRFCGtTkjk8ehYkAlUkOVC0QO+cbc7c
	TqH5WTh54LaxFeycYD07zv+mYJQiYxbfaYHnURPOL6ALsSLnsMgofGkyi
	3ojYHuKVvJs7+j9wO/53VVmNz2G5mQaUJb/wllSH7eGT2x5Xqva0hgFRp
	TbU43SVdUWqN7xDqBf3QK4R3nbFpGVhG9jS9AOQ/7IokrPNuBdZY/g9lJ
	vpwes7muvsE/bwFSxjDu8n6oqoNMy+ODe/yBWQl9DfsVjJ7kqdVmAw899
	YD9VsILD372LkrNhtf5U4v/ER44MNcHS435IVkweLgdy+eJYfM+5BM1F+ A==;
X-IronPort-AV: E=Sophos;i="5.54,481,1534780800"; d="scan'208";a="198321959"
Received: from mail-dm3nam05lp0111.outbound.protection.outlook.com (HELO
	NAM05-DM3-obe.outbound.protection.outlook.com) ([216.32.181.111])
	by ob1.hgst.iphmx.com with ESMTP; 09 Nov 2018 07:07:57 +0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sharedspace.onmicrosoft.com; s=selector1-wdc-com;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=ibNFXJM96aHPGln/CZuvXCI0iCpMK38g2jilabobNnE=;
	b=Cmr8E9GvgfjaJJyj47uYw396jsjnJJIbVDfBx7AP4gr6wQVEwWIOZ6hu8YBtvBRiAvk+QDD5uCNCD4mR4JTNjHm6uDTqneTdQMagCvbjcJYr7mZHv4/wzEd/EU7YnlI3GnaecD7z+CFfRTulF4nvR3X+yYlh3FzlNZYE3XExUWI=
Received: from MWHPR04MB0401.namprd04.prod.outlook.com (10.173.48.18) by
	MWHPR04MB0991.namprd04.prod.outlook.com (10.174.250.10) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.1294.20; Thu, 8 Nov 2018 23:07:55 +0000
Received: from MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::4853:2cc0:27bc:a62e]) by
	MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::4853:2cc0:27bc:a62e%12]) with mapi id 15.20.1294.034;
	Thu, 8 Nov 2018 23:07:55 +0000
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
Subject: Re: [PATCH 4/9] RISC-V: Add setjmp implementation
Thread-Topic: [PATCH 4/9] RISC-V: Add setjmp implementation
Thread-Index: AQHUdfpfGYkeizTXCEGwdP+5JHjNwqVGg8yA
Date: Thu, 8 Nov 2018 23:07:55 +0000
Message-ID: <02ac369e9ce63705a340b00e921afda70bad7fc7.camel@wdc.com>
References: <20181106175837.9083-1-agraf@suse.de>
	<20181106175837.9083-5-agraf@suse.de>
In-Reply-To: <20181106175837.9083-5-agraf@suse.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=Alistair.Francis@wdc.com; 
x-originating-ip: [199.255.44.250]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; MWHPR04MB0991;
	6:0UfkEcQjA+CvcBMRT5u877Fol+MOtkT92+HxilR/TdVZRkIC1CwPWVZJR8GZWyihR0UqRhgncys88lwicAdEAXvNglssU67oE03g8K2PhU36b566VaDvqIHh5FN5a/94WxIS68JOd0+vd6uD0Vl0qed7riAP8ofsfHTUVRqe4Okt/qdtLWnk11Jg+PE3uRP95/vl3VOkH3KxGxw/qo1viUF19dKhu6+Pd4IprcHHG227oVOBjyH5XKZ7KGYRVpW9et/Bd+Zu0ZK+tsmRHGixi9fazell6VsC1cJDTaJkDiveb1kY+6b/IvQbnWAOWPo6kDPBL/DzLiQ+jIv9+rYM2u64Bcs28QFVAcnfA/SPDjrE2ecglHuUxOGtovrz5EkyqWA+XkcM0myqqCbcYk4G0UmEtHrQhDORzw87ThNTDexldbaK+O5SHvh+MIWqzg9ViuKWmGTL98LjamrxE+fQpQ==;
	5:0lpSF5MGpewdD4R8LpasyRyuyqAbnc5Bmc57WIzXN7TfH02En7xxqzRT6VWaT/LlJNCGEjpVOgwQl94/YfmdqtfMa5GGhn3lfhZhiRQMB7sKufP16frCuGInXW4hcHZFMM48gSbuPNAUIheEMJOd1y3gqG8L7InrTj0QcBrcbSs=;
	7:KL4SX3tk9RuM4cNqg/PhZO3PipHODPsApt+lKNXzdS/ntreelswhrw5/ODEhjymGJ+prKV2pTXIlEQ/hlq9s4sUh4U9mBXtPP+P7yVn70Bg5xYZlzymhTDGJtbj5qKVvYsp1MmnRrhN5TMHBlTlgkQ==
x-ms-exchange-antispam-srfa-diagnostics: SOS;SOR;
x-ms-office365-filtering-correlation-id: 2c0159bc-d281-4066-039e-08d645cf046f
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: BCL:0; PCL:0;
	RULEID:(7020095)(4652040)(8989299)(4534185)(4627221)(201703031133081)(201702281549075)(8990200)(5600074)(711020)(4618075)(2017052603328)(7153060)(7193020);
	SRVR:MWHPR04MB0991; 
x-ms-traffictypediagnostic: MWHPR04MB0991:
wdcipoutbound: EOP-TRUE
x-microsoft-antispam-prvs: <MWHPR04MB0991F1D49EF8976BC0E93CCC90C50@MWHPR04MB0991.namprd04.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:(250305191791016)(22074186197030);
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(8211001083)(6040522)(2401047)(8121501046)(5005006)(3231382)(944501410)(52105095)(3002001)(10201501046)(93006095)(93001095)(6055026)(148016)(149066)(150057)(6041310)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(20161123562045)(20161123560045)(20161123564045)(20161123558120)(201708071742011)(7699051)(76991095);
	SRVR:MWHPR04MB0991; BCL:0; PCL:0; RULEID:; SRVR:MWHPR04MB0991; 
x-forefront-prvs: 0850800A29
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(136003)(396003)(39860400002)(376002)(346002)(366004)(199004)(189003)(53936002)(6116002)(2906002)(256004)(105586002)(72206003)(36756003)(54906003)(7416002)(81156014)(3846002)(81166006)(8676002)(2900100001)(68736007)(186003)(102836004)(6506007)(8936002)(2501003)(106356001)(110136005)(99286004)(316002)(26005)(39060400002)(76176011)(478600001)(6246003)(6486002)(14454004)(305945005)(575784001)(86362001)(6512007)(7736002)(71190400001)(476003)(6436002)(5660300001)(97736004)(6306002)(446003)(4326008)(2616005)(11346002)(25786009)(118296001)(66066001)(486006)(229853002)(71200400001)(2004002);
	DIR:OUT; SFP:1102; SCL:1; SRVR:MWHPR04MB0991;
	H:MWHPR04MB0401.namprd04.prod.outlook.com; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; A:1; MX:1; 
x-microsoft-antispam-message-info: UkBV5qa7YRggnPopSsm9kW5HFtEo7Z89EgHyp+qzaQ4GId9PFtBQcpVzsjyApdetzNLCZf0QkXXoWZgMPLo/NYpIXNt+37su7eGXp++wxlboQHDkoWjRpLJLezKIWmS4s4dbA+PQh01TYgfjvGnZIhvS+D5VwbWsK/uvYQFY0pG2cJRy826ygV1hcZvh5C8x9ImYqnrGcKM3J8BRbauGLEHTi1RaH2kTA31PGImj+da5BAN+b5g8lTyCJZleozbio/T0wZLJ9x4kQMKuEV2MiWWj23IvXUryvR61p/VAmBPJk21aUhb3o6rU68NUR0RgrLSqY2aE+kMGV9JJpB8jkZve7d5DhTFWHaabMndUEZo=
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="utf-8"
Content-ID: <01C1517570DEC34B9BC9C5B84CB3AEA6@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c0159bc-d281-4066-039e-08d645cf046f
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Nov 2018 23:07:55.2323 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR04MB0991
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
X-List-Received-Date: Thu, 08 Nov 2018 23:16:14 -0000

T24gVHVlLCAyMDE4LTExLTA2IGF0IDE4OjU4ICswMTAwLCBBbGV4YW5kZXIgR3JhZiB3cm90ZToN
Cj4gVGhpcyBwYXRjaCBhZGRzIGEgMzIvNjQgY2FwYWJsZSBzZXRqbXAgaW1wbGVtZW50YXRpb24g
Zm9yIFJJU0MtVi4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IEFsZXhhbmRlciBHcmFmIDxhZ3JhZkBz
dXNlLmRlPg0KDQpSZXZpZXdlZC1ieTogQWxpc3RhaXIgRnJhbmNpcyA8YWxpc3RhaXIuZnJhbmNp
c0B3ZGMuY29tPg0KDQpBbGlzdGFpcg0KDQo+IC0tLQ0KPiAgZ3J1Yi1jb3JlL2xpYi9yaXNjdi9z
ZXRqbXAuUyAgfCA4Mg0KPiArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrDQo+ICBpbmNsdWRlL2dydWIvcmlzY3YzMi9zZXRqbXAuaCB8IDI3ICsrKysrKysrKysrKysr
DQo+ICBpbmNsdWRlL2dydWIvcmlzY3Y2NC9zZXRqbXAuaCB8IDI3ICsrKysrKysrKysrKysrDQo+
ICAzIGZpbGVzIGNoYW5nZWQsIDEzNiBpbnNlcnRpb25zKCspDQo+ICBjcmVhdGUgbW9kZSAxMDA2
NDQgZ3J1Yi1jb3JlL2xpYi9yaXNjdi9zZXRqbXAuUw0KPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGlu
Y2x1ZGUvZ3J1Yi9yaXNjdjMyL3NldGptcC5oDQo+ICBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVk
ZS9ncnViL3Jpc2N2NjQvc2V0am1wLmgNCj4gDQo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGli
L3Jpc2N2L3NldGptcC5TIGIvZ3J1Yi0NCj4gY29yZS9saWIvcmlzY3Yvc2V0am1wLlMNCj4gbmV3
IGZpbGUgbW9kZSAxMDA2NDQNCj4gaW5kZXggMDAwMDAwMDAwLi4wNTNlMmU2YmENCj4gLS0tIC9k
ZXYvbnVsbA0KPiArKysgYi9ncnViLWNvcmUvbGliL3Jpc2N2L3NldGptcC5TDQo+IEBAIC0wLDAg
KzEsODIgQEANCj4gKy8qDQo+ICsgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRl
cg0KPiArICogIENvcHlyaWdodCAoQykgMjAxMyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJ
bmMuDQo+ICsgKg0KPiArICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3Ry
aWJ1dGUgaXQgYW5kL29yIG1vZGlmeQ0KPiArICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUg
R05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMNCj4gcHVibGlzaGVkIGJ5DQo+ICsgKiAgdGhl
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGljZW5z
ZSwNCj4gb3INCj4gKyAqICAoYXQgeW91ciBvcHRpb24pIGFueSBsYXRlciB2ZXJzaW9uLg0KPiAr
ICoNCj4gKyAqICBHUlVCIGlzIGRpc3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBi
ZSB1c2VmdWwsDQo+ICsgKiAgYnV0IFdJVEhPVVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4g
dGhlIGltcGxpZWQgd2FycmFudHkgb2YNCj4gKyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVT
UyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0UuICBTZWUgdGhlDQo+ICsgKiAgR05VIEdlbmVyYWwg
UHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0YWlscy4NCj4gKyAqDQo+ICsgKiAgWW91IHNob3Vs
ZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljDQo+IExpY2Vu
c2UNCj4gKyAqICBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3QsIHNlZSA8aHR0cDovL3d3dy5nbnUu
b3JnL2xpY2Vuc2VzLz47Lg0KPiArICovDQo+ICsNCj4gKyNpbmNsdWRlIDxncnViL3N5bWJvbC5o
Pg0KPiArI2luY2x1ZGUgPGdydWIvZGwuaD4NCj4gKw0KPiArCS5maWxlCSJzZXRqbXAuUyINCj4g
K0dSVUJfTU9EX0xJQ0VOU0UgIkdQTHYzKyINCj4gKwkudGV4dA0KPiArDQo+ICsjaWYgX19yaXNj
dl94bGVuID09IDY0DQo+ICsjZGVmaW5lIFNUT1JFX0lEWChyZWcsIGlkeCkgICAgIHNkIHJlZywg
KGlkeCo4KShhMCkNCj4gKyNkZWZpbmUgTE9BRF9JRFgocmVnLCBpZHgpICAgICAgbGQgcmVnLCAo
aWR4KjgpKGEwKQ0KPiArI2Vsc2UNCj4gKyNkZWZpbmUgU1RPUkVfSURYKHJlZywgaWR4KSAgICAg
c3cgcmVnLCAoaWR4KjQpKGEwKQ0KPiArI2RlZmluZSBMT0FEX0lEWChyZWcsIGlkeCkgICAgICBs
dyByZWcsIChpZHgqNCkoYTApDQo+ICsjZW5kaWYNCj4gKw0KPiArLyoNCj4gKyAqIGludCBncnVi
X3NldGptcCAoZ3J1Yl9qbXBfYnVmIGVudikNCj4gKyAqLw0KPiArRlVOQ1RJT04oZ3J1Yl9zZXRq
bXApDQo+ICsgICAgICAgIC8qIFByZXNlcnZlIGFsbCBjYWxsZWUtc2F2ZWQgcmVnaXN0ZXJzIGFu
ZCB0aGUgU1AgKi8NCj4gKyAgICAgICAgU1RPUkVfSURYKHMwLCAwKQ0KPiArICAgICAgICBTVE9S
RV9JRFgoczEsIDEpDQo+ICsgICAgICAgIFNUT1JFX0lEWChzMiwgMikNCj4gKyAgICAgICAgU1RP
UkVfSURYKHMzLCAzKQ0KPiArICAgICAgICBTVE9SRV9JRFgoczQsIDQpDQo+ICsgICAgICAgIFNU
T1JFX0lEWChzNSwgNSkNCj4gKyAgICAgICAgU1RPUkVfSURYKHM2LCA2KQ0KPiArICAgICAgICBT
VE9SRV9JRFgoczcsIDcpDQo+ICsgICAgICAgIFNUT1JFX0lEWChzOCwgOCkNCj4gKyAgICAgICAg
U1RPUkVfSURYKHM5LCA5KQ0KPiArICAgICAgICBTVE9SRV9JRFgoczEwLCAxMCkNCj4gKyAgICAg
ICAgU1RPUkVfSURYKHMxMSwgMTEpDQo+ICsgICAgICAgIFNUT1JFX0lEWChyYSwgMTIpDQo+ICsg
ICAgICAgIFNUT1JFX0lEWChzcCwgMTMpDQo+ICsgICAgICAgIGxpICBhMCwgMA0KPiArICAgICAg
ICByZXQNCj4gKw0KPiArLyoNCj4gKyAqIGludCBncnViX2xvbmdqbXAgKGdydWJfam1wX2J1ZiBl
bnYsIGludCB2YWwpDQo+ICsgKi8NCj4gK0ZVTkNUSU9OKGdydWJfbG9uZ2ptcCkNCj4gKyAgICAg
ICAgTE9BRF9JRFgoczAsIDApDQo+ICsgICAgICAgIExPQURfSURYKHMxLCAxKQ0KPiArICAgICAg
ICBMT0FEX0lEWChzMiwgMikNCj4gKyAgICAgICAgTE9BRF9JRFgoczMsIDMpDQo+ICsgICAgICAg
IExPQURfSURYKHM0LCA0KQ0KPiArICAgICAgICBMT0FEX0lEWChzNSwgNSkNCj4gKyAgICAgICAg
TE9BRF9JRFgoczYsIDYpDQo+ICsgICAgICAgIExPQURfSURYKHM3LCA3KQ0KPiArICAgICAgICBM
T0FEX0lEWChzOCwgOCkNCj4gKyAgICAgICAgTE9BRF9JRFgoczksIDkpDQo+ICsgICAgICAgIExP
QURfSURYKHMxMCwgMTApDQo+ICsgICAgICAgIExPQURfSURYKHMxMSwgMTEpDQo+ICsgICAgICAg
IExPQURfSURYKHJhLCAxMikNCj4gKyAgICAgICAgTE9BRF9JRFgoc3AsIDEzKQ0KPiArDQo+ICsg
ICAgICAgIC8qIE1vdmUgdGhlIHJldHVybiB2YWx1ZSBpbiBwbGFjZSwgYnV0IHJldHVybiAxIGlm
IHBhc3NlZCAwLg0KPiAqLw0KPiArICAgICAgICBiZXEgYTEsIHplcm8sIGxvbmdqbXBfMQ0KPiAr
ICAgICAgICBtdiBhMCwgYTENCj4gKyAgICAgICAgcmV0DQo+ICsNCj4gKyAgICAgICAgbG9uZ2pt
cF8xOg0KPiArICAgICAgICBsaSBhMCwgMQ0KPiArICAgICAgICByZXQNCj4gZGlmZiAtLWdpdCBh
L2luY2x1ZGUvZ3J1Yi9yaXNjdjMyL3NldGptcC5oDQo+IGIvaW5jbHVkZS9ncnViL3Jpc2N2MzIv
c2V0am1wLmgNCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQNCj4gaW5kZXggMDAwMDAwMDAwLi43YTBl
ZDA1NDgNCj4gLS0tIC9kZXYvbnVsbA0KPiArKysgYi9pbmNsdWRlL2dydWIvcmlzY3YzMi9zZXRq
bXAuaA0KPiBAQCAtMCwwICsxLDI3IEBADQo+ICsvKg0KPiArICogIEdSVUIgIC0tICBHUmFuZCBV
bmlmaWVkIEJvb3Rsb2FkZXINCj4gKyAqICBDb3B5cmlnaHQgKEMpIDIwMTMgIEZyZWUgU29mdHdh
cmUgRm91bmRhdGlvbiwgSW5jLg0KPiArICoNCj4gKyAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6
IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkNCj4gKyAqICBpdCB1bmRlciB0
aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzDQo+IHB1Ymxpc2hl
ZCBieQ0KPiArICogIHRoZSBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIGVpdGhlciB2ZXJzaW9u
IDMgb2YgdGhlIExpY2Vuc2UsDQo+IG9yDQo+ICsgKiAgKGF0IHlvdXIgb3B0aW9uKSBhbnkgbGF0
ZXIgdmVyc2lvbi4NCj4gKyAqDQo+ICsgKiAgR1JVQiBpcyBkaXN0cmlidXRlZCBpbiB0aGUgaG9w
ZSB0aGF0IGl0IHdpbGwgYmUgdXNlZnVsLA0KPiArICogIGJ1dCBXSVRIT1VUIEFOWSBXQVJSQU5U
WTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVkIHdhcnJhbnR5IG9mDQo+ICsgKiAgTUVSQ0hBTlRB
QklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQT1NFLiAgU2VlIHRoZQ0KPiAr
ICogIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGZvciBtb3JlIGRldGFpbHMuDQo+ICsgKg0K
PiArICogIFlvdSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkgb2YgdGhlIEdOVSBHZW5lcmFs
IFB1YmxpYw0KPiBMaWNlbnNlDQo+ICsgKiAgYWxvbmcgd2l0aCBHUlVCLiAgSWYgbm90LCBzZWUg
PGh0dHA6Ly93d3cuZ251Lm9yZy9saWNlbnNlcy8+Oy4NCj4gKyAqLw0KPiArDQo+ICsjaWZuZGVm
IEdSVUJfU0VUSk1QX0NQVV9IRUFERVINCj4gKyNkZWZpbmUgR1JVQl9TRVRKTVBfQ1BVX0hFQURF
UgkxDQo+ICsNCj4gK3R5cGVkZWYgdW5zaWduZWQgbG9uZyBsb25nIGdydWJfam1wX2J1ZlsxNF07
DQo+ICsNCj4gK2ludCBncnViX3NldGptcCAoZ3J1Yl9qbXBfYnVmIGVudikgUkVUVVJOU19UV0lD
RTsNCj4gK3ZvaWQgZ3J1Yl9sb25nam1wIChncnViX2ptcF9idWYgZW52LCBpbnQgdmFsKSBfX2F0
dHJpYnV0ZV9fDQo+ICgobm9yZXR1cm4pKTsNCj4gKw0KPiArI2VuZGlmIC8qICEgR1JVQl9TRVRK
TVBfQ1BVX0hFQURFUiAqLw0KPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3Jpc2N2NjQvc2V0
am1wLmgNCj4gYi9pbmNsdWRlL2dydWIvcmlzY3Y2NC9zZXRqbXAuaA0KPiBuZXcgZmlsZSBtb2Rl
IDEwMDY0NA0KPiBpbmRleCAwMDAwMDAwMDAuLjdhMGVkMDU0OA0KPiAtLS0gL2Rldi9udWxsDQo+
ICsrKyBiL2luY2x1ZGUvZ3J1Yi9yaXNjdjY0L3NldGptcC5oDQo+IEBAIC0wLDAgKzEsMjcgQEAN
Cj4gKy8qDQo+ICsgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcg0KPiArICog
IENvcHlyaWdodCAoQykgMjAxMyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuDQo+ICsg
Kg0KPiArICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQg
YW5kL29yIG1vZGlmeQ0KPiArICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVy
YWwgUHVibGljIExpY2Vuc2UgYXMNCj4gcHVibGlzaGVkIGJ5DQo+ICsgKiAgdGhlIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGljZW5zZSwNCj4gb3IN
Cj4gKyAqICAoYXQgeW91ciBvcHRpb24pIGFueSBsYXRlciB2ZXJzaW9uLg0KPiArICoNCj4gKyAq
ICBHUlVCIGlzIGRpc3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWws
DQo+ICsgKiAgYnV0IFdJVEhPVVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxp
ZWQgd2FycmFudHkgb2YNCj4gKyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQ
QVJUSUNVTEFSIFBVUlBPU0UuICBTZWUgdGhlDQo+ICsgKiAgR05VIEdlbmVyYWwgUHVibGljIExp
Y2Vuc2UgZm9yIG1vcmUgZGV0YWlscy4NCj4gKyAqDQo+ICsgKiAgWW91IHNob3VsZCBoYXZlIHJl
Y2VpdmVkIGEgY29weSBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljDQo+IExpY2Vuc2UNCj4gKyAq
ICBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3QsIHNlZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vu
c2VzLz47Lg0KPiArICovDQo+ICsNCj4gKyNpZm5kZWYgR1JVQl9TRVRKTVBfQ1BVX0hFQURFUg0K
PiArI2RlZmluZSBHUlVCX1NFVEpNUF9DUFVfSEVBREVSCTENCj4gKw0KPiArdHlwZWRlZiB1bnNp
Z25lZCBsb25nIGxvbmcgZ3J1Yl9qbXBfYnVmWzE0XTsNCj4gKw0KPiAraW50IGdydWJfc2V0am1w
IChncnViX2ptcF9idWYgZW52KSBSRVRVUk5TX1RXSUNFOw0KPiArdm9pZCBncnViX2xvbmdqbXAg
KGdydWJfam1wX2J1ZiBlbnYsIGludCB2YWwpIF9fYXR0cmlidXRlX18NCj4gKChub3JldHVybikp
Ow0KPiArDQo+ICsjZW5kaWYgLyogISBHUlVCX1NFVEpNUF9DUFVfSEVBREVSICovDQo=

