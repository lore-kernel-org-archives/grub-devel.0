Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gtibg-0004QM-ME
	for mharc-grub-devel@gnu.org; Tue, 12 Feb 2019 19:40:56 -0500
Received: from eggs.gnu.org ([209.51.188.92]:51661)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=940cf16c8=Alistair.Francis@wdc.com>)
	id 1gtibe-0004PL-QC
	for grub-devel@gnu.org; Tue, 12 Feb 2019 19:40:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=940cf16c8=Alistair.Francis@wdc.com>)
	id 1gtibc-0004g0-JH
	for grub-devel@gnu.org; Tue, 12 Feb 2019 19:40:54 -0500
Received: from esa2.hgst.iphmx.com ([68.232.143.124]:3195)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=940cf16c8=Alistair.Francis@wdc.com>)
	id 1gtibV-0004Wc-F2
	for grub-devel@gnu.org; Tue, 12 Feb 2019 19:40:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
	d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
	t=1550018450; x=1581554450;
	h=from:to:cc:subject:date:message-id:references:
	in-reply-to:content-id:content-transfer-encoding: mime-version;
	bh=8AiwOezDhewdCDfxm2VZuJderoE4rF7JThM1RxiIi2U=;
	b=BJlUM8/W3iRi52AiUhMgZ8b9MxmCYqDwL6hei/MTEb7TOvZ/6yYnfCg2
	Em1PLKFx05J222XzYHjaG2BZDF1BNtdv2sNPQhfzHOSY0N+NyEdpWbO38
	pF+J6uDpSuz2FltRe1SouVlBjlMMa7dUEQEIih5JFioGR4sILgoN9CJSL
	t7VkSfnMy3CtSyvjjzctGoAD7ZErHwvi363TmKWcyH+8Httu/xxiN35Hc
	FwhpnhNDxUC/mDAJ+raqBhsVi8Xg5vSLq3EAgFgU9YIaeQrAMoc9GJCpW
	jTBfCUpzzxS6XFwjHIFrKH8+Dr5YnrwIyu8uMLMeskHURZI4V23Kgn0hK A==;
X-IronPort-AV: E=Sophos;i="5.58,364,1544457600"; d="scan'208";a="199265107"
Received: from mail-sn1nam04lp2058.outbound.protection.outlook.com (HELO
	NAM04-SN1-obe.outbound.protection.outlook.com) ([104.47.44.58])
	by ob1.hgst.iphmx.com with ESMTP; 13 Feb 2019 08:40:39 +0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sharedspace.onmicrosoft.com; s=selector1-wdc-com;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=8AiwOezDhewdCDfxm2VZuJderoE4rF7JThM1RxiIi2U=;
	b=bpuRkihv4QiubwYXi1v6RxwK396yBCbAw/J5dLhCpBAunpyOIn+JmI1DDpnVkv1qkOpHG0WWq8Wq+kNgh5wUgQiA0TgJsptFEL3JCFCnuDYZXKvx5pgmPimwlSaKI14CZEJ9sBQWuePfqExpbuQ2C1qu3l9IVtkRtjTtAiLuE6Y=
Received: from MWHPR04MB0401.namprd04.prod.outlook.com (10.173.48.18) by
	MWHPR04MB0369.namprd04.prod.outlook.com (10.173.48.10) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.1601.21; Wed, 13 Feb 2019 00:40:20 +0000
Received: from MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::f55c:272b:6401:1b8c]) by
	MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::f55c:272b:6401:1b8c%10]) with mapi id 15.20.1601.023;
	Wed, 13 Feb 2019 00:40:20 +0000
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
Subject: Re: [PATCH v6 11/11] fdt: Treat device tree file type like ACPI
Thread-Topic: [PATCH v6 11/11] fdt: Treat device tree file type like ACPI
Thread-Index: AQHUwr4eZKkg6R7a5EegUBnWHdCjXKXc49UA
Date: Wed, 13 Feb 2019 00:40:20 +0000
Message-ID: <b18f07df785c820995d1420b510ff9154cc318d2.camel@wdc.com>
References: <20190212103108.56963-1-agraf@suse.de>
	<20190212103108.56963-12-agraf@suse.de>
In-Reply-To: <20190212103108.56963-12-agraf@suse.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=Alistair.Francis@wdc.com; 
x-originating-ip: [199.255.44.250]
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: 9243313b-5147-4fd1-f001-08d6914bd57b
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: BCL:0; PCL:0;
	RULEID:(2390118)(7020095)(4652040)(8989299)(4534185)(4627221)(201703031133081)(201702281549075)(8990200)(5600110)(711020)(4605077)(4618075)(2017052603328)(7153060)(7193020);
	SRVR:MWHPR04MB0369; 
x-ms-traffictypediagnostic: MWHPR04MB0369:
wdcipoutbound: EOP-TRUE
x-microsoft-exchange-diagnostics: =?utf-8?B?MTtNV0hQUjA0TUIwMzY5OzIzOjNKM0Z3VS9WMCtUc1pnbStPMGJNYkpTVXB3?=
	=?utf-8?B?a29CS25McGpTOXlwQkg2VnVpOVFLQUpvWHBYV0ZheTJYLzQ1T3dyNVlWcVF3?=
	=?utf-8?B?QkxWUkc2RGhZR3Z5Z1pjb2Q2L0plajEyd1Y1MFN4eWNXUWZHd0s5dXhMOHIx?=
	=?utf-8?B?NmREdEpNbFpydko4b3RlZTA1SFlEejU0aUdvYTZuZW5ueXVVMkZkWTNiRGlJ?=
	=?utf-8?B?cnJ3RmYrK2kvWGMzTzdUbE1KclBkN1VhZXo0WEM3LzRRZU1SUUhmeVZzeXh2?=
	=?utf-8?B?SVQwT2w3bmZoS2VRMGYvUkJqbmZvbTJja2ZBQm1MTFhYemhqMkNaaWtJVnQw?=
	=?utf-8?B?R3d2ZVFMQVpZNnBJdGplSmVkR29RdnFVdHo0ajdlbGp4WHNkU2dZRTZCTGhu?=
	=?utf-8?B?QlBEamRVK2J4YjdMZFBKRURvYnh1bUpuRThuUzdBNHFjckRaR0lDRDc1dGF3?=
	=?utf-8?B?ZXo4dkVlamMzUGpUenJYSk5UWi95NFYwSGc4ZW5HYndlakdad2RMdGg3c2R2?=
	=?utf-8?B?TVhTK1hMR0xoK3R5R2hQeU5sL2FsWlZoVC9NMmdpQjRmemtoT2t5S29BWlpr?=
	=?utf-8?B?Z1NYNzZZMXE3VlUxSXBXQzNqbnUzNnp0eVkzUEdHUkprOWJkNHZyZ0l0MFdO?=
	=?utf-8?B?NGtmVlpZYW9ycXUxMlZwMCtEbThzRHRqREp3T3FDUGhBUmlrZkFBOWpqaVdj?=
	=?utf-8?B?WkwvYUM1dVRYbmoyTEFYekhFOEVFemVDYlNSWkJVTnU1S05SNFV1N3pDVk5G?=
	=?utf-8?B?azg3all4SUVLK2lUU25tQytBMy9IY1dhTHRPN0Rab202RDNnWjZvZVVuUWNw?=
	=?utf-8?B?TTJwSkVFVFhxUUFqNWdPSWYvYlJrK2NaUEh4VW9iNlJuaEdqQVJ5ZDRRc1JP?=
	=?utf-8?B?MlN2SFdxU1VyQk5EMlUzYi9vUTlLU3J1ek9JWTU1NWJwZ0liYkZMRC90a2Jn?=
	=?utf-8?B?UG9maFVnVFlGZVlxUWdSZjREMk5TaU0vWkhhRjVpQjZSRWhsMW4rWlJmSDVj?=
	=?utf-8?B?d0hEcWNCWU4waHkxZlZTcUVHRyt0blBzY2gzT2ZPdnpTcWdBbVRjRkN4U29s?=
	=?utf-8?B?dkVPMzdqMXk3VDVEUDN5OUtHcTM3cEx2MVJUQ2hobmIrMlc2WXJFSm5uMUNk?=
	=?utf-8?B?UXB4WTZJay9DcllvcFNCOG5KUWk4QTRDeG9LMHlKYi9ULy9qUjBqV1NBY1E1?=
	=?utf-8?B?YW1Ta1AzQjV0MllHSWpEWGM2Mi9JU3RLV0JqMHo3dkVvUmg4QWw1NXlXTnBO?=
	=?utf-8?B?ek5MUk43RU4zOGUyU3BRcVdNaExwYUZtbEd0eGdibzVUVzgvZ2Y0ejhnSlV3?=
	=?utf-8?B?RFJ0aDRNUFpmczkxekZkV3o2Mzc2SEdZT0N3R0pUaEZOWGdNR2VOYXhLT1k4?=
	=?utf-8?B?N2x4bWxITWVkcGd2elNWc3lHQjRmRVA5cHhOZDRYZXcrSTVZdDhGNXlaQ3A0?=
	=?utf-8?B?S0xZYWdvOTFuSGorcW9YVlhUaW9ZNk5SRXRwWnRPdlVaNmY2dUo1SlFJY1lV?=
	=?utf-8?B?OS9KVnI4eG5PbzI1ZXhwWE5hSVJVMHFQNkRrdUMxMDFwZG5IMyt5M1dJV0k0?=
	=?utf-8?B?SkZ3VXcvMDhDOHNCQ3MrcTNicE8rVW9GUGJlVEN4cHI1RUprUERXUWVEVHVI?=
	=?utf-8?B?RnIwUXdsQTBjek45eUpHVHV2WHZ4dkM2TWt1UzN4bVZObTZIMzV4Y0pBdFc2?=
	=?utf-8?Q?hALYKh5R0EubFG/F6k=3D?=
x-microsoft-antispam-prvs: <MWHPR04MB0369D3A07C8B626418D6910A90660@MWHPR04MB0369.namprd04.prod.outlook.com>
x-forefront-prvs: 094700CA91
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(39860400002)(346002)(396003)(366004)(136003)(376002)(199004)(189003)(6436002)(6486002)(229853002)(7416002)(102836004)(99286004)(4326008)(25786009)(478600001)(2906002)(97736004)(6512007)(53936002)(2501003)(6246003)(68736007)(106356001)(66066001)(36756003)(81156014)(76176011)(86362001)(8676002)(316002)(105586002)(54906003)(110136005)(81166006)(72206003)(8936002)(476003)(2616005)(446003)(71190400001)(186003)(11346002)(7736002)(6506007)(256004)(14444005)(486006)(71200400001)(3846002)(6116002)(305945005)(26005)(118296001)(14454004);
	DIR:OUT; SFP:1102; SCL:1; SRVR:MWHPR04MB0369;
	H:MWHPR04MB0401.namprd04.prod.outlook.com; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; A:1; MX:1; 
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam-message-info: n0751OtVaxTMEwLQvRti2/j8nxUQ0wBvvu8gPJseKnrDdXeekeq9B91JmP/vcMiD78N5sDNRlpE/MOcVhHS+qjTqKvGDRMg6qf9g1ENIGMfBi0naftRgiQFKsxwi3/ryeWh3i8v3fSJfzUATEYcpoUrMqsJV3SnmqWWYOPhaLKULp4LlCmn2e2zlz68gr5++cFOG9dW10tLVmDeqNN7n4vWAdsQVoNr8Rw3rN5KwH8Rp02q5f9lvcVXb4YbfRDLdeehVJJ6e+9yGawYgKDtgT25NybGZInqgT7jRYJOw7sdLoWi15RAi0t4eVLDwQPuSZftrWj8Ad49rJYqD0jps2xmGwmDDGCrhlW8YT1DnTD5FbhzudZtgg5xYl9a0PG88RjhliV5pP+xg++CyCQ95e68iE/7k6v4Woz8w+BsouSs=
Content-Type: text/plain; charset="utf-8"
Content-ID: <42CE058DE3DFFB408428960319B7E029@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9243313b-5147-4fd1-f001-08d6914bd57b
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Feb 2019 00:40:20.8556 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR04MB0369
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 68.232.143.124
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
X-List-Received-Date: Wed, 13 Feb 2019 00:40:55 -0000

T24gVHVlLCAyMDE5LTAyLTEyIGF0IDExOjMxICswMTAwLCBBbGV4YW5kZXIgR3JhZiB3cm90ZToN
Cj4gV2Ugbm93IGhhdmUgc2lnbmF0dXJlIGNoZWNrIGxvZ2ljIGluIGdydWIgd2hpY2ggYWxsb3dz
IHVzIHRvIHRyZWF0DQo+IGZpbGVzIGRpZmZlcmVudGx5IGRlcGVuZGluZyBvbiB0aGVpciBmaWxl
IHR5cGUuDQo+IA0KPiBUcmVhdCBhIGxvYWRlZCBkZXZpY2UgdHJlZSBsaWtlIGFuIG92ZXJsYXll
ZCBBQ1BJIHRhYmxlLg0KPiBCb3RoIGRlc2NyaWJlIGhhcmR3YXJlLCBzbyBJIHN1cHBvc2UgdGhl
aXIgdGhyZWF0IGxldmVsIGlzIHRoZSBzYW1lLg0KPiANCj4gU2lnbmVkLW9mZi1ieTogQWxleGFu
ZGVyIEdyYWYgPGFncmFmQHN1c2UuZGU+DQo+IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRh
bmllbC5raXBlckBvcmFjbGUuY29tPg0KDQpSZXZpZXdlZC1ieTogQWxpc3RhaXIgRnJhbmNpcyA8
YWxpc3RhaXIuZnJhbmNpc0B3ZGMuY29tPg0KDQpBbGlzdGFpcg0KDQo+IA0KPiAtLS0NCj4gDQo+
IHYzIC0+IHY0Og0KPiANCj4gICAtIFJlYmFzZSBvbnRvIGN1cnJlbnQgZ2l0IG1hc3Rlcg0KPiAt
LS0NCj4gIGdydWItY29yZS9jb21tYW5kcy9lZmkvc2hpbV9sb2NrLmMgfCAxICsNCj4gIGluY2x1
ZGUvZ3J1Yi9maWxlLmggICAgICAgICAgICAgICAgfCA0ICsrLS0NCj4gIDIgZmlsZXMgY2hhbmdl
ZCwgMyBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9jb21tYW5kcy9lZmkvc2hpbV9sb2NrLmMgYi9ncnViLQ0KPiBjb3JlL2NvbW1hbmRz
L2VmaS9zaGltX2xvY2suYw0KPiBpbmRleCAwMTI0NmIwZmMuLjgzNTY4Y2IyYiAxMDA2NDQNCj4g
LS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9zaGltX2xvY2suYw0KPiArKysgYi9ncnViLWNv
cmUvY29tbWFuZHMvZWZpL3NoaW1fbG9jay5jDQo+IEBAIC04MSw2ICs4MSw3IEBAIHNoaW1fbG9j
a19pbml0IChncnViX2ZpbGVfdCBpbywgZW51bSBncnViX2ZpbGVfdHlwZQ0KPiB0eXBlLA0KPiAg
ICAgICAgLyogRmFsbCB0aHJvdWdoLiAqLw0KPiAgDQo+ICAgICAgY2FzZSBHUlVCX0ZJTEVfVFlQ
RV9BQ1BJX1RBQkxFOg0KPiArICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfREVWSUNFX1RSRUVfSU1B
R0U6DQo+ICAgICAgICAqZmxhZ3MgPSBHUlVCX1ZFUklGWV9GTEFHU19ERUZFUl9BVVRIOw0KPiAg
DQo+ICAgICAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsNCj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUv
Z3J1Yi9maWxlLmggYi9pbmNsdWRlL2dydWIvZmlsZS5oDQo+IGluZGV4IGNiYmQyOTQ2NS4uMzE1
Njc0ODNjIDEwMDY0NA0KPiAtLS0gYS9pbmNsdWRlL2dydWIvZmlsZS5oDQo+ICsrKyBiL2luY2x1
ZGUvZ3J1Yi9maWxlLmgNCj4gQEAgLTc0LDggKzc0LDYgQEAgZW51bSBncnViX2ZpbGVfdHlwZQ0K
PiAgDQo+ICAgICAgR1JVQl9GSUxFX1RZUEVfRUZJX0NIQUlOTE9BREVEX0lNQUdFLA0KPiAgDQo+
IC0gICAgR1JVQl9GSUxFX1RZUEVfREVWSUNFX1RSRUVfSU1BR0UsDQo+IC0NCj4gICAgICAvKiBG
aWxlIGhvbGRpbmcgc2lnbmF0dXJlLiAgKi8NCj4gICAgICBHUlVCX0ZJTEVfVFlQRV9TSUdOQVRV
UkUsDQo+ICAgICAgLyogRmlsZSBob2xkaW5nIHB1YmxpYyBrZXkgdG8gdmVyaWZ5IHNpZ25hdHVy
ZSBvbmNlLiAgKi8NCj4gQEAgLTEwMCw2ICs5OCw4IEBAIGVudW0gZ3J1Yl9maWxlX3R5cGUNCj4g
ICAgICBHUlVCX0ZJTEVfVFlQRV9GSUxFX0lELA0KPiAgICAgIC8qIEZpbGUgaG9sZGluZyBBQ1BJ
IHRhYmxlLiAgKi8NCj4gICAgICBHUlVCX0ZJTEVfVFlQRV9BQ1BJX1RBQkxFLA0KPiArICAgIC8q
IEZpbGUgaG9sZGluZyBEZXZpY2UgVHJlZS4gICovDQo+ICsgICAgR1JVQl9GSUxFX1RZUEVfREVW
SUNFX1RSRUVfSU1BR0UsDQo+ICAgICAgLyogRmlsZSB3ZSBpbnRlbmQgc2hvdyB0byB1c2VyLiAg
Ki8NCj4gICAgICBHUlVCX0ZJTEVfVFlQRV9DQVQsDQo+ICAgICAgR1JVQl9GSUxFX1RZUEVfSEVY
Q0FULA0K

