Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gtiZ0-0003hM-AI
	for mharc-grub-devel@gnu.org; Tue, 12 Feb 2019 19:38:10 -0500
Received: from eggs.gnu.org ([209.51.188.92]:51328)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=940cf16c8=Alistair.Francis@wdc.com>)
	id 1gtiYy-0003hG-5h
	for grub-devel@gnu.org; Tue, 12 Feb 2019 19:38:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=940cf16c8=Alistair.Francis@wdc.com>)
	id 1gtiYw-0003O2-SE
	for grub-devel@gnu.org; Tue, 12 Feb 2019 19:38:08 -0500
Received: from esa6.hgst.iphmx.com ([216.71.154.45]:50410)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=940cf16c8=Alistair.Francis@wdc.com>)
	id 1gtiYw-0003IZ-3d
	for grub-devel@gnu.org; Tue, 12 Feb 2019 19:38:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
	d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
	t=1550018287; x=1581554287;
	h=from:to:cc:subject:date:message-id:references:
	in-reply-to:content-id:content-transfer-encoding: mime-version;
	bh=Gmex4beAZ9twKGAsdeWJ0jVAJAUFrjEB6MHRE3ZVRUA=;
	b=o0HOO0Iw3HR3JDgZ4cWhPtRH4vq6YnwIAnIf6rPVJLChbGJ+VlgqKBRl
	anT2UlccqIA7Hfc2xOyAkdfUiTjutKOC6BWse/NTHf6+LXSGa1mHMMsen
	TLmz1/nkiyn6mqZ+3D4/bYihDyesv11Z4lbKhU92a9PpXy+qiuqxFwI5Y
	uj4BuSMZtCgYlADtCIHMJr0bEr0APQptweyK/dqEE0breZ9ENwrGgKJth
	N25BzjqDPpJCcIIvCI4mqD8JzVN+/jlDLEsLynqF2KkX5sH0kDG6++3Y3
	azdQSR+EAYT8r9/PjgxU8aYAPySXIWs+3P6nrem2pAp52RD/TegvlKlMc w==;
X-IronPort-AV: E=Sophos;i="5.58,364,1544457600"; d="scan'208";a="102836058"
Received: from mail-sn1nam02lp2051.outbound.protection.outlook.com (HELO
	NAM02-SN1-obe.outbound.protection.outlook.com) ([104.47.36.51])
	by ob1.hgst.iphmx.com with ESMTP; 13 Feb 2019 08:37:28 +0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sharedspace.onmicrosoft.com; s=selector1-wdc-com;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=Gmex4beAZ9twKGAsdeWJ0jVAJAUFrjEB6MHRE3ZVRUA=;
	b=i7P7I/kAmSA30y28DENn0kj16MDAj3hp+Iic34+FiUxeyiQ18eETRvl07prG45TthzFSAQUZrrIZgKocCD7Ntt04+P44WRWvzDOvEeQFftXs9xcfnt0l9Q2MVESkwK6+b3uz1Z+erB+DqaB995tOLwPexMojTJtxetohGow2mEU=
Received: from MWHPR04MB0401.namprd04.prod.outlook.com (10.173.48.18) by
	MWHPR04MB0369.namprd04.prod.outlook.com (10.173.48.10) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.1601.21; Wed, 13 Feb 2019 00:37:25 +0000
Received: from MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::f55c:272b:6401:1b8c]) by
	MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::f55c:272b:6401:1b8c%10]) with mapi id 15.20.1601.023;
	Wed, 13 Feb 2019 00:37:25 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>, "agraf@suse.de" <agraf@suse.de>
CC: "pjones@redhat.com" <pjones@redhat.com>, "paul.walmsley@sifive.com"
	<paul.walmsley@sifive.com>, "dkiper@net-space.pl" <dkiper@net-space.pl>,
	"bmeng.cn@gmail.com" <bmeng.cn@gmail.com>, "greentime@andestech.com"
	<greentime@andestech.com>, "schwab@suse.de" <schwab@suse.de>,
	"mchang@suse.com" <mchang@suse.com>, "leif.lindholm@linaro.org"
	<leif.lindholm@linaro.org>, "lukas.auer@aisec.fraunhofer.de"
	<lukas.auer@aisec.fraunhofer.de>, "david.abdurachmanov@gmail.com"
	<david.abdurachmanov@gmail.com>, Atish Patra <Atish.Patra@wdc.com>,
	"rickchen36@gmail.com" <rickchen36@gmail.com>
Subject: Re: [PATCH v6 06/11] RISC-V: Add Linux load logic
Thread-Topic: [PATCH v6 06/11] RISC-V: Add Linux load logic
Thread-Index: AQHUwr4i5IDKt+UYykKKLPYWlug2v6Xc4wMA
Date: Wed, 13 Feb 2019 00:37:25 +0000
Message-ID: <a98a20827ee384fde6d1d75adc1c5d48c30208cc.camel@wdc.com>
References: <20190212103108.56963-1-agraf@suse.de>
	<20190212103108.56963-7-agraf@suse.de>
In-Reply-To: <20190212103108.56963-7-agraf@suse.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=Alistair.Francis@wdc.com; 
x-originating-ip: [199.255.44.250]
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: 3f0fab9f-a71d-4fb3-3033-08d6914b6cc7
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: BCL:0; PCL:0;
	RULEID:(2390118)(7020095)(4652040)(8989299)(4534185)(4627221)(201703031133081)(201702281549075)(8990200)(5600110)(711020)(4605077)(4618075)(2017052603328)(7153060)(7193020);
	SRVR:MWHPR04MB0369; 
x-ms-traffictypediagnostic: MWHPR04MB0369:
x-ms-exchange-purlcount: 1
wdcipoutbound: EOP-TRUE
x-microsoft-exchange-diagnostics: =?utf-8?B?MTtNV0hQUjA0TUIwMzY5OzIzOnpJVzlGV1RjcDlTRTlMd2EwYlJiTk1uTGt6?=
	=?utf-8?B?Q21tblRzRmh4ZGZXeEFBNkQ1QUdwVFl5MlRjNHMzempMeDh0eVA5bXo2dFVz?=
	=?utf-8?B?SUxQRTFrcDhOK0g4bDBRcThNNWc4UHJDWngzZFpCOE1sNHIydjAzYVVRb01X?=
	=?utf-8?B?WkV0bXlxUktheVlrUk0rMHRybTZ3bmdCeDZwYUNjRUlzMTVCYktWbHlDVWRD?=
	=?utf-8?B?bVRWQTlDOWV6SmdVMlRKcEovNnZ4d3daOFJxMTF3RmVZQVVwUzhweHdPaGFB?=
	=?utf-8?B?UmRKazQ5NXNhK1ZmUmdPTDB5RmE4NVkzaytxY0x0UzdmQmJYM0lYMGtheWJE?=
	=?utf-8?B?YkE1T3BJNDE0dS95Ym9PTzdsbjV1bE9IQ3NkRERDSWFONGU2OHh5aW5YZWU4?=
	=?utf-8?B?THdLOFpJVUF2SDVTTFpkaS9scHlIeUd2UnZoalZPUGRkelFvTEYxN25TaFY0?=
	=?utf-8?B?YWdMOTEwQlZmdlNrUVVhbGxrS0lLVW9wTXFBOWwwNE9rM0VZcEs4dXZtandy?=
	=?utf-8?B?L0lXTlQya08zMkdJT2o3YlBxS01UTlY2dU41SW45dmN3bUhyU3k5VVVhRmpX?=
	=?utf-8?B?cmtaa0dIaEhkWC9TbnFkRlNvVml2ZC9FalVDZVBycmV6REhGZUl3OTJuU1RR?=
	=?utf-8?B?ZnBpT3ZvNzVRbHFyZ2R1dkZaQUplM3c2NGJXRjdTVnlXRWFEZWF1WmxkaURn?=
	=?utf-8?B?NTVZamE2dU9UZmkrNWhvY29NS1Q4VWxVZ2NZZDdYeHZkQW1ySzc5SXYyd2tw?=
	=?utf-8?B?MzlnbE9rM1lhYVBDakRUQ0lqekd0V1FVVHF6YnVzd0VnUjlRMi9Pa2dTTnZz?=
	=?utf-8?B?ZlQreEsvN1JjQzBWQUZtNzBXdCtSbUFJQzlBVWVOa1ZKNUM1aDVPWklqOG1q?=
	=?utf-8?B?YWpXeEQxUmdtNDRvbDdCbXc4MzlNME5HdDNnczdDaXU4M1BaRFB6T01rYkRX?=
	=?utf-8?B?c0FaVUhoOVN6VlRjSld4aHNNWDJMVysxNnBDWHh0M09YaW1jVFF5Zk9rOVZ1?=
	=?utf-8?B?SGdMUE1DbGNUeTJENS93Y0ZCTWdlZ1hpczhmY1loUk0zL0UxeDMxazdldUxx?=
	=?utf-8?B?Wkt4elo0OEI2azlVeElwc3lsYnVQcDBrdG9uYUVuRjZqeEJXcDJOSERsL210?=
	=?utf-8?B?SG9iSVE3dXpvVWIzTTMxbjV6UCtRVWg3eVpwY0JQNkxQdDJsdjkzVTM4dWYz?=
	=?utf-8?B?ZUp4VVB2RzNOWWpHaldWQ3ZoUGhkcFkvR3lMbGl4cU81cnl0ZzRwMExkSWVI?=
	=?utf-8?B?RWZYbDUzSjBadUpvbGZIdG85bWtxd0d2NXpza1lmQUhta2ttUFg4dE1PSmxG?=
	=?utf-8?B?MFdIRG1uK0tIUGM1bEE1YmkxNjJ0WkJxbHFBcm9ubEpvQXFiVkYzTS9nQURr?=
	=?utf-8?B?S0o1ZGpMTXpPNEJDeEQ2N2lyeVRsSHV3L3N4SEtoRTZhem1oMFFGQ0hjZDZu?=
	=?utf-8?B?T0lBRjZjQVdJS3p6NFJyMWtCdE1xNXExdG5sZ0lYTXJyc2l0U3ZoSVAwN1Rk?=
	=?utf-8?B?TFdIVEQzUzhGMWMwcGMwUjNSZG52clkwUmdqb2h2L3pEV29YRHVBV3VWWk1j?=
	=?utf-8?B?TUw5eCs4UzFHY1BjVXZSc1dUbHByWDBvbCthVWM3YlRTa2dZby9jejR0cjlq?=
	=?utf-8?B?UFQxQzBlVDlWK1M4dGZkOWMrd01mQURWS0J2N3czYnhhUENtU2pYVGJPUVJj?=
	=?utf-8?Q?ltZHb/pLTl4lfatKCBzj5vmkv/CwfbjG4wbTy7Y?=
x-microsoft-antispam-prvs: <MWHPR04MB03698C34642BA158547B6BD290660@MWHPR04MB0369.namprd04.prod.outlook.com>
x-forefront-prvs: 094700CA91
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(39860400002)(346002)(396003)(366004)(136003)(376002)(199004)(189003)(6436002)(6486002)(229853002)(7416002)(102836004)(99286004)(4326008)(25786009)(478600001)(2906002)(97736004)(6306002)(6512007)(53936002)(2501003)(6246003)(68736007)(106356001)(66066001)(36756003)(81156014)(76176011)(86362001)(8676002)(316002)(105586002)(54906003)(110136005)(81166006)(72206003)(8936002)(476003)(2616005)(446003)(71190400001)(186003)(11346002)(7736002)(6506007)(256004)(14444005)(486006)(71200400001)(3846002)(6116002)(305945005)(26005)(118296001)(14454004)(2004002);
	DIR:OUT; SFP:1102; SCL:1; SRVR:MWHPR04MB0369;
	H:MWHPR04MB0401.namprd04.prod.outlook.com; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; A:1; MX:1; 
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam-message-info: oaKF1wZyKz6lwqwHHDXbJM4gAdJX+HMMYqihKusnp1+5POaH/aUSCpGJ55/jDqEKM/jmxWJwMIkWVaj64ii9hkLXq6zjwuqLMdRRZqBkdYrvQpK6Gb7D/3ISP5eAuWZR0vfElnyGswLKZqQpa0yEyUwARqORzajbckVADZhFR4jLzNEbwblWk7YzLaHF0FYPRn+DwZExG+OPQyWqM7B3pQuluRd/plxRYgiOfojjvIGggSUSRBN8VJEvPPXEWLN8xAJ017oPeaiNqWZHQUTHIdYSdnDzUda47P/CV2N8GOEF739wQOLpvRz9837JID8NL4ObW6Li91GD3YCtrtEomUXuLcSU7113u3dyTAnkEKTdaH82ck+KuIT8WZKnSIrX92zBItaTZDZeHpKS72S+kOz698tMhbwuCHZB8Z9SNb0=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D18EFE9968D3F44A8A324FFE741F7ACC@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f0fab9f-a71d-4fb3-3033-08d6914b6cc7
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Feb 2019 00:37:25.1540 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR04MB0369
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 216.71.154.45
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
X-List-Received-Date: Wed, 13 Feb 2019 00:38:09 -0000

T24gVHVlLCAyMDE5LTAyLTEyIGF0IDExOjMxICswMTAwLCBBbGV4YW5kZXIgR3JhZiB3cm90ZToN
Cj4gV2UgY3VycmVudGx5IG9ubHkgc3VwcG9ydCB0byBydW4gZ3J1YiBvbiBSSVNDLVYgYXMgVUVG
SSBwYXlsb2FkLg0KPiBJZGVhbGx5LA0KPiB3ZSBhbHNvIG9ubHkgd2FudCB0byBzdXBwb3J0IHJ1
bm5pbmcgTGludXggdW5kZXJuZWF0aCBhcyBVRUZJDQo+IHBheWxvYWQuDQo+IA0KPiBQcmVwYXJl
IHRoYXQgd2l0aCBzb21lIExpbnV4IGJvb3Qgc3R1YiBjb2RlLiBPbmNlIHRoZSBhcm02NCB0YXJn
ZXQgaXMNCj4gZ2VuZXJhbGl6ZWQsIHdlIGNhbiBob29rIGludG8gdGhhdCBvbmUgYW5kIGdhaW4g
Ym9vdCBmdW5jdGlvbmFsaXR5Lg0KPiANCj4gU2lnbmVkLW9mZi1ieTogQWxleGFuZGVyIEdyYWYg
PGFncmFmQHN1c2UuZGU+DQoNClJldmlld2VkLWJ5OiBBbGlzdGFpciBGcmFuY2lzIDxhbGlzdGFp
ci5mcmFuY2lzQHdkYy5jb20+DQoNCkFsaXN0YWlyDQoNCj4gDQoNCj4gLS0tDQo+IA0KPiB2MSAt
PiB2MjoNCj4gDQo+ICAgLSBhZGFwdCB0byBuZXcgZ3J1Yl9vcGVuX2ZpbGUoKSBBUEkNCj4gICAt
IGFkYXB0IHRvIG5ldyBncnViX2NyZWF0ZV9sb2FkZXJfY21kbGluZSgpIEFQSQ0KPiANCj4gdjMg
LT4gdjQ6DQo+IA0KPiAgIC0gQ2hhbmdlIGNvcHlyaWdodCBmcm9tIDIwMTMgdG8gMjAxOA0KPiAg
IC0gQ29kaW5nIHN0eWxlIGZpeGVzDQo+IA0KPiB2NCAtPiB2NToNCj4gDQo+ICAgLSBVc2UgR1JV
Ql9FRklfTElOVVhfRkRUX0VYVFJBX1NQQUNFDQo+ICAgLSBGaXggd2hpdGVzcGFjZQ0KPiAgIC0g
cy9mYWlsdXJlL2ZhaWwNCj4gDQo+IHY1IC0+IHY2Og0KPiANCj4gICAtIHJlbW92ZSBtb3N0IGxp
bnV4IGxvZ2ljDQo+IC0tLQ0KPiAgZ3J1Yi1jb3JlL2xvYWRlci9yaXNjdi9saW51eC5jIHwgNTkN
Cj4gKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrDQo+ICBpbmNsdWRl
L2dydWIvcmlzY3YzMi9saW51eC5oICAgfCA0MSArKysrKysrKysrKysrKysrKysrKysrKysrKysr
Kw0KPiAgaW5jbHVkZS9ncnViL3Jpc2N2NjQvbGludXguaCAgIHwgNDMgKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrDQo+ICAzIGZpbGVzIGNoYW5nZWQsIDE0MyBpbnNlcnRpb25zKCspDQo+
ICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xvYWRlci9yaXNjdi9saW51eC5jDQo+ICBj
cmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9ncnViL3Jpc2N2MzIvbGludXguaA0KPiAgY3JlYXRl
IG1vZGUgMTAwNjQ0IGluY2x1ZGUvZ3J1Yi9yaXNjdjY0L2xpbnV4LmgNCj4gDQo+IGRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvbG9hZGVyL3Jpc2N2L2xpbnV4LmMgYi9ncnViLQ0KPiBjb3JlL2xvYWRl
ci9yaXNjdi9saW51eC5jDQo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0DQo+IGluZGV4IDAwMDAwMDAw
MC4uZDE3YzQ4OGUxDQo+IC0tLSAvZGV2L251bGwNCj4gKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9y
aXNjdi9saW51eC5jDQo+IEBAIC0wLDAgKzEsNTkgQEANCj4gKy8qDQo+ICsgKiAgR1JVQiAgLS0g
IEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcg0KPiArICogIENvcHlyaWdodCAoQykgMjAxOCAgRnJl
ZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuDQo+ICsgKg0KPiArICogIEdSVUIgaXMgZnJlZSBz
b2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQ0KPiArICogIGl0
IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMNCj4g
cHVibGlzaGVkIGJ5DQo+ICsgKiAgdGhlIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgZWl0aGVy
IHZlcnNpb24gMyBvZiB0aGUgTGljZW5zZSwNCj4gb3INCj4gKyAqICAoYXQgeW91ciBvcHRpb24p
IGFueSBsYXRlciB2ZXJzaW9uLg0KPiArICoNCj4gKyAqICBHUlVCIGlzIGRpc3RyaWJ1dGVkIGlu
IHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsDQo+ICsgKiAgYnV0IFdJVEhPVVQgQU5Z
IFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFudHkgb2YNCj4gKyAqICBN
RVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0UuICBTZWUg
dGhlDQo+ICsgKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0YWlscy4N
Cj4gKyAqDQo+ICsgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05V
IEdlbmVyYWwgUHVibGljDQo+IExpY2Vuc2UNCj4gKyAqICBhbG9uZyB3aXRoIEdSVUIuICBJZiBu
b3QsIHNlZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz47Lg0KPiArICovDQo+ICsNCj4g
KyNpbmNsdWRlIDxncnViL2NvbW1hbmQuaD4NCj4gKyNpbmNsdWRlIDxncnViL2RsLmg+DQo+ICsj
aW5jbHVkZSA8Z3J1Yi9saWIvY21kbGluZS5oPg0KPiArDQo+ICtHUlVCX01PRF9MSUNFTlNFICgi
R1BMdjMrIik7DQo+ICsNCj4gK3N0YXRpYyBncnViX2Vycl90DQo+ICtncnViX2NtZF9pbml0cmQg
KGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksDQo+ICsJCSBpbnQg
YXJnYyBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksDQo+ICsJCSBjaGFyICphcmd2W10gX19hdHRy
aWJ1dGVfXyAoKHVudXNlZCkpKQ0KPiArew0KPiArICBncnViX2Vycm9yIChHUlVCX0VSUl9OT1Rf
SU1QTEVNRU5URURfWUVULCBOXygiTGludXggbm90IHN1cHBvcnRlZA0KPiB5ZXQiKSk7DQo+ICsN
Cj4gKyAgcmV0dXJuIGdydWJfZXJybm87DQo+ICt9DQo+ICsNCj4gK3N0YXRpYyBncnViX2Vycl90
DQo+ICtncnViX2NtZF9saW51eCAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1
bnVzZWQpKSwNCj4gKwkJaW50IGFyZ2MgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLA0KPiArCQlj
aGFyICphcmd2W10gX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpKQ0KPiArew0KPiArICBncnViX2Vy
cm9yIChHUlVCX0VSUl9OT1RfSU1QTEVNRU5URURfWUVULCBOXygiTGludXggbm90IHN1cHBvcnRl
ZA0KPiB5ZXQiKSk7DQo+ICsNCj4gKyAgcmV0dXJuIGdydWJfZXJybm87DQo+ICt9DQo+ICsNCj4g
K3N0YXRpYyBncnViX2NvbW1hbmRfdCBjbWRfbGludXgsIGNtZF9pbml0cmQ7DQo+ICsNCj4gK0dS
VUJfTU9EX0lOSVQgKGxpbnV4KQ0KPiArew0KPiArICBjbWRfbGludXggPSBncnViX3JlZ2lzdGVy
X2NvbW1hbmQgKCJsaW51eCIsIGdydWJfY21kX2xpbnV4LCAwLA0KPiArCQkJCSAgICAgTl8oIkxv
YWQgTGludXguIikpOw0KPiArICBjbWRfaW5pdHJkID0gZ3J1Yl9yZWdpc3Rlcl9jb21tYW5kICgi
aW5pdHJkIiwgZ3J1Yl9jbWRfaW5pdHJkLCAwLA0KPiArCQkJCSAgICAgIE5fKCJMb2FkIGluaXRy
ZC4iKSk7DQo+ICt9DQo+ICsNCj4gK0dSVUJfTU9EX0ZJTkkgKGxpbnV4KQ0KPiArew0KPiArICBn
cnViX3VucmVnaXN0ZXJfY29tbWFuZCAoY21kX2xpbnV4KTsNCj4gKyAgZ3J1Yl91bnJlZ2lzdGVy
X2NvbW1hbmQgKGNtZF9pbml0cmQpOw0KPiArfQ0KPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnVi
L3Jpc2N2MzIvbGludXguaA0KPiBiL2luY2x1ZGUvZ3J1Yi9yaXNjdjMyL2xpbnV4LmgNCj4gbmV3
IGZpbGUgbW9kZSAxMDA2NDQNCj4gaW5kZXggMDAwMDAwMDAwLi5iOGVkMzk0MDcNCj4gLS0tIC9k
ZXYvbnVsbA0KPiArKysgYi9pbmNsdWRlL2dydWIvcmlzY3YzMi9saW51eC5oDQo+IEBAIC0wLDAg
KzEsNDEgQEANCj4gKy8qDQo+ICsgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRl
cg0KPiArICogIENvcHlyaWdodCAoQykgMjAxOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJ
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
b3JnL2xpY2Vuc2VzLz47Lg0KPiArICovDQo+ICsNCj4gKyNpZm5kZWYgR1JVQl9SSVNDVjMyX0xJ
TlVYX0hFQURFUg0KPiArI2RlZmluZSBHUlVCX1JJU0NWMzJfTElOVVhfSEVBREVSIDENCj4gKw0K
PiArI2RlZmluZSBHUlVCX0xJTlVYX1JJU0NWX01BR0lDX1NJR05BVFVSRSAweDUyNTM0MzU2IC8q
ICdSU0NWJyAqLw0KPiArDQo+ICsvKiBGcm9tIGxpbnV4L0RvY3VtZW50YXRpb24vcmlzY3YvYm9v
dGluZy50eHQgKi8NCj4gK3N0cnVjdCBsaW51eF9yaXNjdl9rZXJuZWxfaGVhZGVyDQo+ICt7DQo+
ICsgIGdydWJfdWludDMyX3QgY29kZTA7CQkvKiBFeGVjdXRhYmxlIGNvZGUgKi8NCj4gKyAgZ3J1
Yl91aW50MzJfdCBjb2RlMTsJCS8qIEV4ZWN1dGFibGUgY29kZSAqLw0KPiArICBncnViX3VpbnQ2
NF90IHRleHRfb2Zmc2V0OwkvKiBJbWFnZSBsb2FkIG9mZnNldCAqLw0KPiArICBncnViX3VpbnQ2
NF90IHJlczA7CQkvKiByZXNlcnZlZCAqLw0KPiArICBncnViX3VpbnQ2NF90IHJlczE7CQkvKiBy
ZXNlcnZlZCAqLw0KPiArICBncnViX3VpbnQ2NF90IHJlczI7CQkvKiByZXNlcnZlZCAqLw0KPiAr
ICBncnViX3VpbnQ2NF90IHJlczM7CQkvKiByZXNlcnZlZCAqLw0KPiArICBncnViX3VpbnQ2NF90
IHJlczQ7CQkvKiByZXNlcnZlZCAqLw0KPiArICBncnViX3VpbnQzMl90IG1hZ2ljOwkJLyogTWFn
aWMgbnVtYmVyLCBsaXR0bGUgZW5kaWFuLA0KPiAiUlNDViIgKi8NCj4gKyAgZ3J1Yl91aW50MzJf
dCBoZHJfb2Zmc2V0OwkvKiBPZmZzZXQgb2YgUEUvQ09GRiBoZWFkZXIgKi8NCj4gK307DQo+ICsN
Cj4gKyMgZGVmaW5lIGxpbnV4X2FyY2hfa2VybmVsX2hlYWRlciBsaW51eF9yaXNjdl9rZXJuZWxf
aGVhZGVyDQo+ICsNCj4gKyNlbmRpZiAvKiAhIEdSVUJfUklTQ1YzMl9MSU5VWF9IRUFERVIgKi8N
Cj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9yaXNjdjY0L2xpbnV4LmgNCj4gYi9pbmNsdWRl
L2dydWIvcmlzY3Y2NC9saW51eC5oDQo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0DQo+IGluZGV4IDAw
MDAwMDAwMC4uMjkxNDBlNDVlDQo+IC0tLSAvZGV2L251bGwNCj4gKysrIGIvaW5jbHVkZS9ncnVi
L3Jpc2N2NjQvbGludXguaA0KPiBAQCAtMCwwICsxLDQzIEBADQo+ICsvKg0KPiArICogIEdSVUIg
IC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXINCj4gKyAqICBDb3B5cmlnaHQgKEMpIDIwMTgg
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLg0KPiArICoNCj4gKyAqICBHUlVCIGlzIGZy
ZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkNCj4gKyAq
ICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFz
DQo+IHB1Ymxpc2hlZCBieQ0KPiArICogIHRoZSBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIGVp
dGhlciB2ZXJzaW9uIDMgb2YgdGhlIExpY2Vuc2UsDQo+IG9yDQo+ICsgKiAgKGF0IHlvdXIgb3B0
aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4NCj4gKyAqDQo+ICsgKiAgR1JVQiBpcyBkaXN0cmlidXRl
ZCBpbiB0aGUgaG9wZSB0aGF0IGl0IHdpbGwgYmUgdXNlZnVsLA0KPiArICogIGJ1dCBXSVRIT1VU
IEFOWSBXQVJSQU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVkIHdhcnJhbnR5IG9mDQo+ICsg
KiAgTUVSQ0hBTlRBQklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQT1NFLiAg
U2VlIHRoZQ0KPiArICogIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGZvciBtb3JlIGRldGFp
bHMuDQo+ICsgKg0KPiArICogIFlvdSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkgb2YgdGhl
IEdOVSBHZW5lcmFsIFB1YmxpYw0KPiBMaWNlbnNlDQo+ICsgKiAgYWxvbmcgd2l0aCBHUlVCLiAg
SWYgbm90LCBzZWUgPGh0dHA6Ly93d3cuZ251Lm9yZy9saWNlbnNlcy8+Oy4NCj4gKyAqLw0KPiAr
DQo+ICsjaWZuZGVmIEdSVUJfUklTQ1Y2NF9MSU5VWF9IRUFERVINCj4gKyNkZWZpbmUgR1JVQl9S
SVNDVjY0X0xJTlVYX0hFQURFUiAxDQo+ICsNCj4gKyNkZWZpbmUgR1JVQl9MSU5VWF9SSVNDVl9N
QUdJQ19TSUdOQVRVUkUgMHg1MjUzNDM1NiAvKiAnUlNDVicgKi8NCj4gKw0KPiArI2RlZmluZSBH
UlVCX0VGSV9QRV9NQUdJQwkweDVBNEQNCj4gKw0KPiArLyogRnJvbSBsaW51eC9Eb2N1bWVudGF0
aW9uL3Jpc2N2L2Jvb3RpbmcudHh0ICovDQo+ICtzdHJ1Y3QgbGludXhfcmlzY3Zfa2VybmVsX2hl
YWRlcg0KPiArew0KPiArICBncnViX3VpbnQzMl90IGNvZGUwOwkJLyogRXhlY3V0YWJsZSBjb2Rl
ICovDQo+ICsgIGdydWJfdWludDMyX3QgY29kZTE7CQkvKiBFeGVjdXRhYmxlIGNvZGUgKi8NCj4g
KyAgZ3J1Yl91aW50NjRfdCB0ZXh0X29mZnNldDsJLyogSW1hZ2UgbG9hZCBvZmZzZXQgKi8NCj4g
KyAgZ3J1Yl91aW50NjRfdCByZXMwOwkJLyogcmVzZXJ2ZWQgKi8NCj4gKyAgZ3J1Yl91aW50NjRf
dCByZXMxOwkJLyogcmVzZXJ2ZWQgKi8NCj4gKyAgZ3J1Yl91aW50NjRfdCByZXMyOwkJLyogcmVz
ZXJ2ZWQgKi8NCj4gKyAgZ3J1Yl91aW50NjRfdCByZXMzOwkJLyogcmVzZXJ2ZWQgKi8NCj4gKyAg
Z3J1Yl91aW50NjRfdCByZXM0OwkJLyogcmVzZXJ2ZWQgKi8NCj4gKyAgZ3J1Yl91aW50MzJfdCBt
YWdpYzsJCS8qIE1hZ2ljIG51bWJlciwgbGl0dGxlIGVuZGlhbiwNCj4gIlJTQ1YiICovDQo+ICsg
IGdydWJfdWludDMyX3QgaGRyX29mZnNldDsJLyogT2Zmc2V0IG9mIFBFL0NPRkYgaGVhZGVyICov
DQo+ICt9Ow0KPiArDQo+ICsjIGRlZmluZSBsaW51eF9hcmNoX2tlcm5lbF9oZWFkZXIgbGludXhf
cmlzY3Zfa2VybmVsX2hlYWRlcg0KPiArDQo+ICsjZW5kaWYgLyogISBHUlVCX1JJU0NWNjRfTElO
VVhfSEVBREVSICovDQo=

