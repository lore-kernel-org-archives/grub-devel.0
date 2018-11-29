Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gSVxh-0005lr-Rg
	for mharc-grub-devel@gnu.org; Thu, 29 Nov 2018 18:43:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36776)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=86404fb9d=Alistair.Francis@wdc.com>)
	id 1gSVxf-0005lR-Gd
	for grub-devel@gnu.org; Thu, 29 Nov 2018 18:43:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=86404fb9d=Alistair.Francis@wdc.com>)
	id 1gSVxb-0003ua-GB
	for grub-devel@gnu.org; Thu, 29 Nov 2018 18:43:11 -0500
Received: from esa3.hgst.iphmx.com ([216.71.153.141]:28768)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=86404fb9d=Alistair.Francis@wdc.com>)
	id 1gSVxb-0003ta-1y
	for grub-devel@gnu.org; Thu, 29 Nov 2018 18:43:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
	d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
	t=1543534988; x=1575070988;
	h=from:to:cc:subject:date:message-id:references:
	in-reply-to:content-id:content-transfer-encoding: mime-version;
	bh=OLnLi1p8CnDe8oVfMm1QPQU2fexRFz7lLRI8YoJAjYM=;
	b=dzOAsLEZPkZF5fyZoxk7pgZ1HQDkMnT4P3IJt1Vk54IA4531AcupNavW
	RUhlFKlT1722nWTwf01zXKm5c9TbI4a4hsG1yJeOln1hK+ZIP+v5oHahD
	6Hpjfu1CScEz6tR2aFzYp0/SJm8XQ84KrgepFukCXOPm771FXMVx2MkHr
	2HGDvBQWJ2KGVn8J6Xx359LVYTmyOohk3jqqpNdz3efShTCCYvNg63yOX
	tnQl1Sa+OcLyHWnPzMLN/EmNjnpbHwMqjSSP+JoCwn3Jf/fwJKnGevsS3
	3mjbv6Nj3Yj5deEeLOndapVORs6hyQbYA5YXZIPvZlIzJPeQWg5CSShNe Q==;
X-IronPort-AV: E=Sophos;i="5.56,296,1539619200"; d="scan'208";a="100281312"
Received: from mail-co1nam03lp2059.outbound.protection.outlook.com (HELO
	NAM03-CO1-obe.outbound.protection.outlook.com) ([104.47.40.59])
	by ob1.hgst.iphmx.com with ESMTP; 30 Nov 2018 07:43:04 +0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sharedspace.onmicrosoft.com; s=selector1-wdc-com;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=OLnLi1p8CnDe8oVfMm1QPQU2fexRFz7lLRI8YoJAjYM=;
	b=er/vGBQcP4JQ0IrFTdp6xvS6RzSlE0eEIsgO9nl1R/UMlOeNeW4it2lJsuZmKCIcaKIR/z3lHlx+fMsWHrqYTfADYdmnMJWCzaInD1TbAiCbdw/G6z+bf53WEegzpR3AD23KxRlBJcS4ouRmLPI39WO0zFS5L/b7M/25Tc+yzvA=
Received: from MWHPR04MB0401.namprd04.prod.outlook.com (10.173.48.18) by
	MWHPR04MB0897.namprd04.prod.outlook.com (10.174.174.143) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.1382.18; Thu, 29 Nov 2018 23:43:00 +0000
Received: from MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::d13d:19d3:fc93:2ec5]) by
	MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::d13d:19d3:fc93:2ec5%9]) with mapi id 15.20.1382.020;
	Thu, 29 Nov 2018 23:42:59 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>, "agraf@suse.de" <agraf@suse.de>
CC: "pjones@redhat.com" <pjones@redhat.com>, "paul.walmsley@sifive.com"
	<paul.walmsley@sifive.com>, "bmeng.cn@gmail.com" <bmeng.cn@gmail.com>, 
	"greentime@andestech.com" <greentime@andestech.com>, "schwab@suse.de"
	<schwab@suse.de>, "lukas.auer@aisec.fraunhofer.de"
	<lukas.auer@aisec.fraunhofer.de>, "leif.lindholm@linaro.org"
	<leif.lindholm@linaro.org>, "mchang@suse.com" <mchang@suse.com>,
	"david.abdurachmanov@gmail.com" <david.abdurachmanov@gmail.com>,
	Atish Patra
	<Atish.Patra@wdc.com>, "rickchen36@gmail.com" <rickchen36@gmail.com>
Subject: Re: [PATCH v4 10/10] fdt: Treat device tree file type like ACPI
Thread-Topic: [PATCH v4 10/10] fdt: Treat device tree file type like ACPI
Thread-Index: AQHUhRf2+vsEbgKXe02AVmzNbaBQnqVncFMA
Date: Thu, 29 Nov 2018 23:42:58 +0000
Message-ID: <e7ef0266445c71395d25d31ceb9d7c11a4e2b8a3.camel@wdc.com>
References: <20181125233815.56392-1-agraf@suse.de>
	<20181125233815.56392-11-agraf@suse.de>
In-Reply-To: <20181125233815.56392-11-agraf@suse.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=Alistair.Francis@wdc.com; 
x-originating-ip: [199.255.44.171]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; MWHPR04MB0897;
	6:W1qZukt7SLGiL19pNJTZxQf3dh1bnI19j2+gCR0ltS4lMCsdQc372OKkDVSrEd/BUEuUNMvqk5MbEFTcBzRc5Q+mlp/NZ+MvY/EC/PxETikLsV2Hy9s2sQHk/WjfnbgHTwUpVO9egiN9jl+wdJRAp7G7IBJt1KIrOLNpaz+aq2TxSJxZOAZyrDl1IDz3P/Wg743QUyLWCNemFVcCg3naUn6PF/SWdQ1knHcrz10iLvnrwWUj6+Y/U345mIqYngQmqJcgteXPHcO2osFj+LdGr2yYnHCk6kiyyu4gLhRAqZQ2fECPO0+6oxnH9M1Y946v4KnYBsdWrNT6XXs/9vYcp9yNGUkG0idV1anZrXdUrPgOWMrywbqgT92jhHm7yaqdGhNvPhfjvtVpzjIw173t2jrsAJNsmBiRD+NrV7xkrnjr1c2fkpVQ/pjIKJRbrqKuRbIAmbgDq3sUuDpT4IRjNw==;
	5:kMAfRGfIyCnSrc5uM0dBGcSIvm3PRbwVMqzcZCmVwOC9Fx2fIdQB8VnbyN9BTvPsg5n2OeUDm6Pxuew8mU+vAmmVyQcYzTJ+iiZ3+9kNee/8j3Zu2Sxa6HgXThDXJL2spZyq1CE2MqVda+eeDWB4BX0UOsWCN99ErCGpPL22cd0=;
	7:Z4r1dzFP1cubgAH+VwhK4khHbQkBRuaj1lcTv8oPOmikNm/8jlqdUmhRo8yXVqewnRqfAmdd7TBWvjmeBUpZRBtrptyxMslfg/yEhRFhcp+YHuIlDkZGux/eS6Uyi99EzCNDbdwk8cr146IaC9jt0g==
x-ms-exchange-antispam-srfa-diagnostics: SOS;SOR;
x-ms-office365-filtering-correlation-id: b86332ce-167e-4c3f-4d0a-08d656546503
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: BCL:0; PCL:0;
	RULEID:(2390098)(7020095)(4652040)(8989299)(4534185)(4627221)(201703031133081)(201702281549075)(8990200)(5600074)(711020)(4618075)(2017052603328)(7153060)(7193020);
	SRVR:MWHPR04MB0897; 
x-ms-traffictypediagnostic: MWHPR04MB0897:
wdcipoutbound: EOP-TRUE
x-microsoft-antispam-prvs: <MWHPR04MB089701B95573C3187492D55690D20@MWHPR04MB0897.namprd04.prod.outlook.com>
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(8211001083)(6040522)(2401047)(8121501046)(5005006)(10201501046)(3231453)(999002)(944501410)(52105112)(3002001)(93006095)(93001095)(6055026)(148016)(149066)(150057)(6041310)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(20161123564045)(20161123558120)(20161123562045)(20161123560045)(201708071742011)(7699051)(76991095);
	SRVR:MWHPR04MB0897; BCL:0; PCL:0; RULEID:; SRVR:MWHPR04MB0897; 
x-forefront-prvs: 0871917CDA
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(376002)(136003)(366004)(346002)(396003)(39860400002)(189003)(199004)(86362001)(3846002)(2501003)(53936002)(4001150100001)(97736004)(575784001)(6246003)(54906003)(478600001)(36756003)(14454004)(110136005)(6512007)(72206003)(256004)(14444005)(316002)(102836004)(25786009)(26005)(6506007)(7736002)(305945005)(66066001)(7416002)(186003)(71200400001)(71190400001)(99286004)(11346002)(2616005)(5660300001)(446003)(8676002)(105586002)(81156014)(106356001)(486006)(81166006)(476003)(8936002)(76176011)(4326008)(6486002)(39060400002)(229853002)(6436002)(2906002)(118296001)(6116002)(68736007);
	DIR:OUT; SFP:1102; SCL:1; SRVR:MWHPR04MB0897;
	H:MWHPR04MB0401.namprd04.prod.outlook.com; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; MX:1; A:1; 
x-microsoft-antispam-message-info: e1r3sVklUH8dqw9f/XDEbW4j4Tsh7yWo1/kJHmYZ7ovlwXdnZ8tBn1EwmVCkQHS7dGzj/K8x7ZROE3bNzKonUya5SzkrIwsAJvDaZ0qsjkg0X3g4E+hXUSX0wpyc7coqDHRQ8itU8D++40qHmGz/s5q8winyCVSMwL80DqhF8vv/AkhvIBJDUfNzBmcu/FBsYNBMxgfX107SiCd0BZjdR5ZenNnP6uRB0uYiWkRRPGAev4xz2UdUBkGZ3I0VJJ5bzkxbx/UAwpXP2BzbM2Q43JwjP6DhYvzz7cXdt55Y5ya4LLnTk0eiIAQZzfOscNto0nyExIAP7YS9Q+mA7iOM0l2muueswagiesm1gH1/4qI=
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="utf-8"
Content-ID: <904EB826866BF74D87352246A5E76269@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b86332ce-167e-4c3f-4d0a-08d656546503
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Nov 2018 23:42:58.9869 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR04MB0897
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 216.71.153.141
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
X-List-Received-Date: Thu, 29 Nov 2018 23:43:12 -0000

T24gTW9uLCAyMDE4LTExLTI2IGF0IDAwOjM4ICswMTAwLCBBbGV4YW5kZXIgR3JhZiB3cm90ZToN
Cj4gV2Ugbm93IGhhdmUgc2lnbmF0dXJlIGNoZWNrIGxvZ2ljIGluIGdydWIgd2hpY2ggYWxsb3dz
IHVzIHRvIHRyZWF0DQo+IGZpbGVzIGRpZmZlcmVudGx5IGRlcGVuZGluZyBvbiB0aGVpciBmaWxl
IHR5cGUuDQo+IA0KPiBUcmVhdCBhIGxvYWRlZCBkZXZpY2UgdHJlZSBsaWtlIGFuIG92ZXJsYXll
ZCBBQ1BJIHRhYmxlLg0KPiBCb3RoIGRlc2NyaWJlIGhhcmR3YXJlLCBzbyBJIHN1cHBvc2UgdGhl
aXIgdGhyZWF0IGxldmVsIGlzIHRoZSBzYW1lLg0KPiANCj4gU2lnbmVkLW9mZi1ieTogQWxleGFu
ZGVyIEdyYWYgPGFncmFmQHN1c2UuZGU+DQoNClJldmlld2VkLWJ5OiBBbGlzdGFpciBGcmFuY2lz
IDxhbGlzdGFpci5mcmFuY2lzQHdkYy5jb20+DQoNCkFsaXN0YWlyDQoNCj4gDQo+IC0tLQ0KPiAN
Cj4gdjMgLT4gdjQ6DQo+IA0KPiAgIC0gUmViYXNlIG9udG8gY3VycmVudCBnaXQgbWFzdGVyDQo+
IC0tLQ0KPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9zaGltX2xvY2suYyB8IDEgKw0KPiAgaW5j
bHVkZS9ncnViL2ZpbGUuaCAgICAgICAgICAgICAgICB8IDQgKystLQ0KPiAgMiBmaWxlcyBjaGFu
Z2VkLCAzIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9zaGltX2xvY2suYyBiL2dydWItDQo+IGNvcmUvY29tbWFu
ZHMvZWZpL3NoaW1fbG9jay5jDQo+IGluZGV4IDAxMjQ2YjBmYy4uODM1NjhjYjJiIDEwMDY0NA0K
PiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL3NoaW1fbG9jay5jDQo+ICsrKyBiL2dydWIt
Y29yZS9jb21tYW5kcy9lZmkvc2hpbV9sb2NrLmMNCj4gQEAgLTgxLDYgKzgxLDcgQEAgc2hpbV9s
b2NrX2luaXQgKGdydWJfZmlsZV90IGlvLCBlbnVtIGdydWJfZmlsZV90eXBlDQo+IHR5cGUsDQo+
ICAgICAgICAvKiBGYWxsIHRocm91Z2guICovDQo+ICANCj4gICAgICBjYXNlIEdSVUJfRklMRV9U
WVBFX0FDUElfVEFCTEU6DQo+ICsgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9ERVZJQ0VfVFJFRV9J
TUFHRToNCj4gICAgICAgICpmbGFncyA9IEdSVUJfVkVSSUZZX0ZMQUdTX0RFRkVSX0FVVEg7DQo+
ICANCj4gICAgICAgIHJldHVybiBHUlVCX0VSUl9OT05FOw0KPiBkaWZmIC0tZ2l0IGEvaW5jbHVk
ZS9ncnViL2ZpbGUuaCBiL2luY2x1ZGUvZ3J1Yi9maWxlLmgNCj4gaW5kZXggOWFhZTQ2MzU1Li44
YzliZjVlNWQgMTAwNjQ0DQo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9maWxlLmgNCj4gKysrIGIvaW5j
bHVkZS9ncnViL2ZpbGUuaA0KPiBAQCAtNjksOCArNjksNiBAQCBlbnVtIGdydWJfZmlsZV90eXBl
DQo+ICANCj4gICAgICBHUlVCX0ZJTEVfVFlQRV9FRklfQ0hBSU5MT0FERURfSU1BR0UsDQo+ICAN
Cj4gLSAgICBHUlVCX0ZJTEVfVFlQRV9ERVZJQ0VfVFJFRV9JTUFHRSwNCj4gLQ0KPiAgICAgIC8q
IEZpbGUgaG9sZGluZyBzaWduYXR1cmUuICAqLw0KPiAgICAgIEdSVUJfRklMRV9UWVBFX1NJR05B
VFVSRSwNCj4gICAgICAvKiBGaWxlIGhvbGRpbmcgcHVibGljIGtleSB0byB2ZXJpZnkgc2lnbmF0
dXJlIG9uY2UuICAqLw0KPiBAQCAtOTUsNiArOTMsOCBAQCBlbnVtIGdydWJfZmlsZV90eXBlDQo+
ICAgICAgR1JVQl9GSUxFX1RZUEVfRklMRV9JRCwNCj4gICAgICAvKiBGaWxlIGhvbGRpbmcgQUNQ
SSB0YWJsZS4gICovDQo+ICAgICAgR1JVQl9GSUxFX1RZUEVfQUNQSV9UQUJMRSwNCj4gKyAgICAv
KiBGaWxlIGhvbGRpbmcgRGV2aWNlIFRyZWUuICAqLw0KPiArICAgIEdSVUJfRklMRV9UWVBFX0RF
VklDRV9UUkVFX0lNQUdFLA0KPiAgICAgIC8qIEZpbGUgd2UgaW50ZW5kIHNob3cgdG8gdXNlci4g
ICovDQo+ICAgICAgR1JVQl9GSUxFX1RZUEVfQ0FULA0KPiAgICAgIEdSVUJfRklMRV9UWVBFX0hF
WENBVCwNCg==

