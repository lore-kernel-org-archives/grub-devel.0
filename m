Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gKtVk-0002g2-FU
	for mharc-grub-devel@gnu.org; Thu, 08 Nov 2018 18:14:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58480)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=8439eeaa9=Alistair.Francis@wdc.com>)
	id 1gKt9L-0006KY-HP
	for grub-devel@gnu.org; Thu, 08 Nov 2018 17:51:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=8439eeaa9=Alistair.Francis@wdc.com>)
	id 1gKt97-0006Sy-SK
	for grub-devel@gnu.org; Thu, 08 Nov 2018 17:51:36 -0500
Received: from esa2.hgst.iphmx.com ([68.232.143.124]:21053)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=8439eeaa9=Alistair.Francis@wdc.com>)
	id 1gKt92-0006B9-Eh
	for grub-devel@gnu.org; Thu, 08 Nov 2018 17:51:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
	d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
	t=1541717487; x=1573253487;
	h=from:to:cc:subject:date:message-id:references:
	in-reply-to:content-id:content-transfer-encoding: mime-version;
	bh=tkykdVz2qJAPZtlPA+VTseEoPx9CcRgCTJTv/PGlc8M=;
	b=XiqKKpwkUU93sWijPqNl97oywNi+OxetkNKa8EhwWrVtGO9VlcnG/ZXq
	L+U8SN9CfwXh3fWQ5rePAY0cR9d+IUZrZ/3J/BzHHoW7mpxgsl+4rZSdK
	o7Pijy6oPkkGmrTABUbg7WKHMgBtZs0v07bN0lYQI9FFv4SM8l5uRUj1C
	+rlacB83DOlQHGdKIR9nplO6KC1D51y6TuyV6cGDaIj2ks1FL4p/Flck5
	Q+Y0xTMLE1pZAxX3kc/bW8ktpyNsmaIon7cj2k8n887N8+KiuUxRvMcW2
	Paq3NEeKKIIUWd92duoxFk1B9vUDwt+oS+aPEDmfN47HrN6f494kW1628 g==;
X-IronPort-AV: E=Sophos;i="5.54,481,1534780800"; d="scan'208";a="191585885"
Received: from mail-by2nam05lp0248.outbound.protection.outlook.com (HELO
	NAM05-BY2-obe.outbound.protection.outlook.com) ([216.32.181.248])
	by ob1.hgst.iphmx.com with ESMTP; 09 Nov 2018 06:51:23 +0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sharedspace.onmicrosoft.com; s=selector1-wdc-com;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=tkykdVz2qJAPZtlPA+VTseEoPx9CcRgCTJTv/PGlc8M=;
	b=CXAGvvZnpB0RIH7idL9QdHmJU+1pi/p+LbdtE4tg7yU71rpm9g+hTGDsdURU3foq4JOtlsdy1AqEtqsqiODdw5XIqvVDcFUQUVzDeBwciCizFkWkV6jAjhJxGaYXJZEYVlWPyK1gBpqx9uQ1mC83AT4eqqDissTOBY+u243k/1o=
Received: from MWHPR04MB0401.namprd04.prod.outlook.com (10.173.48.18) by
	MWHPR04MB0288.namprd04.prod.outlook.com (10.169.202.22) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.1294.21; Thu, 8 Nov 2018 22:51:18 +0000
Received: from MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::4853:2cc0:27bc:a62e]) by
	MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::4853:2cc0:27bc:a62e%12]) with mapi id 15.20.1294.034;
	Thu, 8 Nov 2018 22:51:18 +0000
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
Subject: Re: [PATCH 3/9] elf.h: Add RISC-V definitions
Thread-Topic: [PATCH 3/9] elf.h: Add RISC-V definitions
Thread-Index: AQHUdfpcMo9XtP+bgUyPE+t47dwM9KVGfyaA
Date: Thu, 8 Nov 2018 22:51:18 +0000
Message-ID: <a467e76ff24c0fd9b9c593f6d8a14959abb4e849.camel@wdc.com>
References: <20181106175837.9083-1-agraf@suse.de>
	<20181106175837.9083-4-agraf@suse.de>
In-Reply-To: <20181106175837.9083-4-agraf@suse.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=Alistair.Francis@wdc.com; 
x-originating-ip: [199.255.44.250]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; MWHPR04MB0288;
	6:44LyuAKpOGBXcbTSYXSIzlKbkCtxibUUIkb9/i8B5cVNN/MRGY7CHhMsXSTxov/EO1N2UTEBl2JiHfuFVX/NTxLXLnrIi10OU2rJdFZF400HWs8MtImaQL2oyAlLw2vOOfrqtTcU0q0O+43KJb/inUuS77rTgy0pDmf1u3vBfAOPwZVnYO1u2QhKqiIKThlRS5qELBmjmfml7rnQcwk1dLnTQ19wPhaCNnO+XU56nQqjLUG/9eEdTKDXa8nNFsatgksdpuCqnikmqZ8RNyxTwLVH9dvP5qlQQxIyOcPNtaOvT/w4VeG5S3YWNcGb97oIz6Eyz0y7zgb0+VDviqHeVP7KFgcUV+CgfgyMOIA2rJTE7S+TCsqrZJg/5PvMnn0O8rBUnhMBk57BTwvETBegpBkG26NWJlT/kA0bjmlYs62ry5Y7I3Gs4ibiOYRIaW+OI4XmfpP1OBAzGACPwUrmpw==;
	5:lmz8bmShMwzxmUrHvTjKf1k8vrzSnkZuHfCsqarpmFgp9XNK30tESOM5xQbc/3YnbOp83Wa3uFLYO3I4mPdcBHIE50igJbRLoAWKxOV6bXKd5rKieKhXGQD0kN4uLaL8UPx85/IuD2EoI/J4Xk+S2NOYMa3Ic3e2O+IITsxGtJ4=;
	7:1j0UVruz550T0Uw9MrtJQOulLlybucHDWFq8dULr/IZcntWRDETP0xRUQnmdKqVK8hmp9dZGRIby3ZaEkE4zdmhYvC12LAZBOd6BHAP+3B7YS+Ldl8GcwrRNg/8cO0N+MgrATkah0C1TI+YiosN7nA==
x-ms-exchange-antispam-srfa-diagnostics: SOS;SOR;
x-ms-office365-filtering-correlation-id: c5fcd38c-dfd5-4687-bd59-08d645ccb214
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: BCL:0; PCL:0;
	RULEID:(7020095)(4652040)(8989299)(5600074)(711020)(4618075)(4534185)(4627221)(201703031133081)(201702281549075)(8990200)(2017052603328)(7153060)(7193020);
	SRVR:MWHPR04MB0288; 
x-ms-traffictypediagnostic: MWHPR04MB0288:
wdcipoutbound: EOP-TRUE
x-microsoft-antispam-prvs: <MWHPR04MB028819CDC24DDD59CB3A561490C50@MWHPR04MB0288.namprd04.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:;
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(8211001083)(6040522)(2401047)(8121501046)(5005006)(3231382)(944501410)(52105095)(3002001)(10201501046)(93006095)(93001095)(6055026)(148016)(149066)(150057)(6041310)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(20161123562045)(20161123564045)(20161123558120)(20161123560045)(201708071742011)(7699051)(76991095);
	SRVR:MWHPR04MB0288; BCL:0; PCL:0; RULEID:; SRVR:MWHPR04MB0288; 
x-forefront-prvs: 0850800A29
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(346002)(376002)(396003)(366004)(39860400002)(136003)(199004)(189003)(14454004)(229853002)(5660300001)(76176011)(81166006)(2501003)(71200400001)(81156014)(71190400001)(6486002)(8936002)(6116002)(97736004)(8676002)(3846002)(2906002)(478600001)(66066001)(7416002)(102836004)(110136005)(54906003)(6436002)(316002)(68736007)(118296001)(305945005)(106356001)(7736002)(36756003)(86362001)(486006)(476003)(72206003)(25786009)(6512007)(256004)(2900100001)(105586002)(6246003)(446003)(186003)(26005)(99286004)(11346002)(53936002)(6506007)(39060400002)(4326008)(2616005);
	DIR:OUT; SFP:1102; SCL:1; SRVR:MWHPR04MB0288;
	H:MWHPR04MB0401.namprd04.prod.outlook.com; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; A:1; MX:1; 
x-microsoft-antispam-message-info: ZzucWlGPTCCmIn/6lPPmXlkZu+ylJhBOtF7M8q5aDPBOK8kWTNCZphiFpBy61yE5hLO4x57s6iWrBEvDCcckkXRM9EMIVHQ2NSyGWb32Ao5Sf/lAHQu5R0YruclB4z+tNsz3b09a46KbX8l4u5zcPGjqgjjQ4uOevNXiOxtXl970MPEioqIn4taC4C+RykFJTxKA6mx9fIL3usKSB1nqO/RfMcQFKzwpiVJBIrn+xT5N8lLOqzrghfoj4yHyRfVC0sBRgn8Tgw3tQ33sdlln0bsbfYSxHbqOX+zKL6MKeBn7arJFWAjxp8k6LlMMO8CLRGASWBlJFamZ3n/+4/SDQJYY/Euu2Er1y/YCTF6IMcY=
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="utf-8"
Content-ID: <5E295A24A2E4F2479134A2835442DA19@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5fcd38c-dfd5-4687-bd59-08d645ccb214
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Nov 2018 22:51:18.0350 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR04MB0288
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
X-List-Received-Date: Thu, 08 Nov 2018 22:51:46 -0000

T24gVHVlLCAyMDE4LTExLTA2IGF0IDE4OjU4ICswMTAwLCBBbGV4YW5kZXIgR3JhZiB3cm90ZToN
Cj4gVGhlIFJJU0MtViBBQkkgZG9jdW1lbnQgb3V0bGluZXMgRUxGIGhlYWRlciBzdHJ1Y3R1cmUg
YW5kIHJlbG9jYXRpb24NCj4gaW5mb3JtYXRpb24uIFB1bGwgdGhlIHJlc3BlY3RpdmUgbWFnaWMg
bnVtYmVycyBpbnRvIG91ciBlbGYgaGVhZGVyDQo+IHNvIHdlIGNhbiBtYWtlIHVzZSBvZiB0aGVt
Lg0KPiANCj4gU2lnbmVkLW9mZi1ieTogQWxleGFuZGVyIEdyYWYgPGFncmFmQHN1c2UuZGU+DQoN
ClJldmlld2VkLWJ5OiBBbGlzdGFpciBGcmFuY2lzIDxhbGlzdGFpci5mcmFuY2lzQHdkYy5jb20+
DQoNCkFsaXN0YWlyDQoNCj4gLS0tDQo+ICBpbmNsdWRlL2dydWIvZWxmLmggfCA1OQ0KPiArKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysNCj4gIDEg
ZmlsZSBjaGFuZ2VkLCA1OSBpbnNlcnRpb25zKCspDQo+IA0KPiBkaWZmIC0tZ2l0IGEvaW5jbHVk
ZS9ncnViL2VsZi5oIGIvaW5jbHVkZS9ncnViL2VsZi5oDQo+IGluZGV4IGM4NDkyZjlkYy4uNzZj
NmE1YTAyIDEwMDY0NA0KPiAtLS0gYS9pbmNsdWRlL2dydWIvZWxmLmgNCj4gKysrIGIvaW5jbHVk
ZS9ncnViL2VsZi5oDQo+IEBAIC0yNDcsNiArMjQ3LDcgQEAgdHlwZWRlZiBzdHJ1Y3QNCj4gICNk
ZWZpbmUgRU1fWFRFTlNBCTk0CQkvKiBUZW5zaWxpY2EgWHRlbnNhDQo+IEFyY2hpdGVjdHVyZSAq
Lw0KPiAgI2RlZmluZSBFTV9OVU0JCTk1DQo+ICAjZGVmaW5lIEVNX0FBUkNINjQJMTgzCQkvKiBB
Uk0gNjQtYml0IGFyY2hpdGVjdHVyZSAqLw0KPiArI2RlZmluZSBFTV9SSVNDVgkyNDMJCS8qIFJJ
U0MtViAqLw0KPiAgDQo+ICAvKiBJZiBpdCBpcyBuZWNlc3NhcnkgdG8gYXNzaWduIG5ldyB1bm9m
ZmljaWFsIEVNXyogdmFsdWVzLCBwbGVhc2UNCj4gICAgIHBpY2sgbGFyZ2UgcmFuZG9tIG51bWJl
cnMgKDB4ODUyMywgMHhhN2YyLCBldGMuKSB0byBtaW5pbWl6ZSB0aGUNCj4gQEAgLTI0NzMsNiAr
MjQ3NCw2NCBAQCB0eXBlZGVmIEVsZjMyX0FkZHIgRWxmMzJfQ29uZmxpY3Q7DQo+ICANCj4gICNk
ZWZpbmUgUl9YODZfNjRfTlVNCQkyNA0KPiAgDQo+ICsvKiBSSVNDLVYgcmVsb2NhdGlvbnMgKi8N
Cj4gKyNkZWZpbmUgUl9SSVNDVl9OT05FICAgICAgICAgICAgMA0KPiArI2RlZmluZSBSX1JJU0NW
XzMyICAgICAgICAgICAgICAxDQo+ICsjZGVmaW5lIFJfUklTQ1ZfNjQgICAgICAgICAgICAgIDIN
Cj4gKyNkZWZpbmUgUl9SSVNDVl9SRUxBVElWRSAgICAgICAgMw0KPiArI2RlZmluZSBSX1JJU0NW
X0NPUFkgICAgICAgICAgICA0DQo+ICsjZGVmaW5lIFJfUklTQ1ZfSlVNUF9TTE9UICAgICAgIDUN
Cj4gKyNkZWZpbmUgUl9SSVNDVl9UTFNfRFRQTU9EMzIgICAgNg0KPiArI2RlZmluZSBSX1JJU0NW
X1RMU19EVFBNT0Q2NCAgICA3DQo+ICsjZGVmaW5lIFJfUklTQ1ZfVExTX0RUUFJFTDMyICAgIDgN
Cj4gKyNkZWZpbmUgUl9SSVNDVl9UTFNfRFRQUkVMNjQgICAgOQ0KPiArI2RlZmluZSBSX1JJU0NW
X1RMU19UUFJFTDMyICAgICAxMA0KPiArI2RlZmluZSBSX1JJU0NWX1RMU19UUFJFTDY0ICAgICAx
MQ0KPiArDQo+ICsjZGVmaW5lIFJfUklTQ1ZfQlJBTkNIICAgICAgICAgIDE2DQo+ICsjZGVmaW5l
IFJfUklTQ1ZfSkFMICAgICAgICAgICAgIDE3DQo+ICsjZGVmaW5lIFJfUklTQ1ZfQ0FMTCAgICAg
ICAgICAgIDE4DQo+ICsjZGVmaW5lIFJfUklTQ1ZfQ0FMTF9QTFQgICAgICAgIDE5DQo+ICsjZGVm
aW5lIFJfUklTQ1ZfR09UX0hJMjAgICAgICAgIDIwDQo+ICsjZGVmaW5lIFJfUklTQ1ZfVExTX0dP
VF9ISTIwICAgIDIxDQo+ICsjZGVmaW5lIFJfUklTQ1ZfVExTX0dEX0hJMjAgICAgIDIyDQo+ICsj
ZGVmaW5lIFJfUklTQ1ZfUENSRUxfSEkyMCAgICAgIDIzDQo+ICsjZGVmaW5lIFJfUklTQ1ZfUENS
RUxfTE8xMl9JICAgIDI0DQo+ICsjZGVmaW5lIFJfUklTQ1ZfUENSRUxfTE8xMl9TICAgIDI1DQo+
ICsjZGVmaW5lIFJfUklTQ1ZfSEkyMCAgICAgICAgICAgIDI2DQo+ICsjZGVmaW5lIFJfUklTQ1Zf
TE8xMl9JICAgICAgICAgIDI3DQo+ICsjZGVmaW5lIFJfUklTQ1ZfTE8xMl9TICAgICAgICAgIDI4
DQo+ICsjZGVmaW5lIFJfUklTQ1ZfVFBSRUxfSEkyMCAgICAgIDI5DQo+ICsjZGVmaW5lIFJfUklT
Q1ZfVFBSRUxfTE8xMl9JICAgIDMwDQo+ICsjZGVmaW5lIFJfUklTQ1ZfVFBSRUxfTE8xMl9TICAg
IDMxDQo+ICsjZGVmaW5lIFJfUklTQ1ZfVFBSRUxfQUREICAgICAgIDMyDQo+ICsjZGVmaW5lIFJf
UklTQ1ZfQUREOCAgICAgICAgICAgIDMzDQo+ICsjZGVmaW5lIFJfUklTQ1ZfQUREMTYgICAgICAg
ICAgIDM0DQo+ICsjZGVmaW5lIFJfUklTQ1ZfQUREMzIgICAgICAgICAgIDM1DQo+ICsjZGVmaW5l
IFJfUklTQ1ZfQURENjQgICAgICAgICAgIDM2DQo+ICsjZGVmaW5lIFJfUklTQ1ZfU1VCOCAgICAg
ICAgICAgIDM3DQo+ICsjZGVmaW5lIFJfUklTQ1ZfU1VCMTYgICAgICAgICAgIDM4DQo+ICsjZGVm
aW5lIFJfUklTQ1ZfU1VCMzIgICAgICAgICAgIDM5DQo+ICsjZGVmaW5lIFJfUklTQ1ZfU1VCNjQg
ICAgICAgICAgIDQwDQo+ICsjZGVmaW5lIFJfUklTQ1ZfR05VX1ZUSU5IRVJJVCAgIDQxDQo+ICsj
ZGVmaW5lIFJfUklTQ1ZfR05VX1ZURU5UUlkgICAgIDQyDQo+ICsjZGVmaW5lIFJfUklTQ1ZfQUxJ
R04gICAgICAgICAgIDQzDQo+ICsjZGVmaW5lIFJfUklTQ1ZfUlZDX0JSQU5DSCAgICAgIDQ0DQo+
ICsjZGVmaW5lIFJfUklTQ1ZfUlZDX0pVTVAgICAgICAgIDQ1DQo+ICsjZGVmaW5lIFJfUklTQ1Zf
TFVJICAgICAgICAgICAgIDQ2DQo+ICsjZGVmaW5lIFJfUklTQ1ZfR1BSRUxfSSAgICAgICAgIDQ3
DQo+ICsjZGVmaW5lIFJfUklTQ1ZfR1BSRUxfUyAgICAgICAgIDQ4DQo+ICsjZGVmaW5lIFJfUklT
Q1ZfVFBSRUxfSSAgICAgICAgIDQ5DQo+ICsjZGVmaW5lIFJfUklTQ1ZfVFBSRUxfUyAgICAgICAg
IDUwDQo+ICsjZGVmaW5lIFJfUklTQ1ZfUkVMQVggICAgICAgICAgIDUxDQo+ICsjZGVmaW5lIFJf
UklTQ1ZfU1VCNiAgICAgICAgICAgIDUyDQo+ICsjZGVmaW5lIFJfUklTQ1ZfU0VUNiAgICAgICAg
ICAgIDUzDQo+ICsjZGVmaW5lIFJfUklTQ1ZfU0VUOCAgICAgICAgICAgIDU0DQo+ICsjZGVmaW5l
IFJfUklTQ1ZfU0VUMTYgICAgICAgICAgIDU1DQo+ICsjZGVmaW5lIFJfUklTQ1ZfU0VUMzIgICAg
ICAgICAgIDU2DQo+ICsjZGVmaW5lIFJfUklTQ1ZfMzJfUENSRUwgICAgICAgIDU3DQo+ICsNCj4g
Kw0KPiAgI2lmZGVmIEdSVUJfVEFSR0VUX1dPUkRTSVpFDQo+ICAjaWYgR1JVQl9UQVJHRVRfV09S
RFNJWkUgPT0gMzINCj4gIA0K

