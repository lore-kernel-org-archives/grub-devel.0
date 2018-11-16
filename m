Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gNmHc-0001mq-Dk
	for mharc-grub-devel@gnu.org; Fri, 16 Nov 2018 17:08:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40440)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=8518b3bb9=Alistair.Francis@wdc.com>)
	id 1gNmHa-0001ma-Pe
	for grub-devel@gnu.org; Fri, 16 Nov 2018 17:08:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=8518b3bb9=Alistair.Francis@wdc.com>)
	id 1gNmHX-0001hR-Kq
	for grub-devel@gnu.org; Fri, 16 Nov 2018 17:08:10 -0500
Received: from esa4.hgst.iphmx.com ([216.71.154.42]:44518)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=8518b3bb9=Alistair.Francis@wdc.com>)
	id 1gNmHV-0001UL-Jy
	for grub-devel@gnu.org; Fri, 16 Nov 2018 17:08:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
	d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
	t=1542406086; x=1573942086;
	h=from:to:cc:subject:date:message-id:references:
	in-reply-to:content-id:content-transfer-encoding: mime-version;
	bh=vDYCBeGC502XCIFtxHe0ELbjBMSwBA8BSam6se7SZP8=;
	b=IyN9N6wJkZPEJuLGSWBKqnadYua/3n06KqI2n2hqs4I9K2rieZG3XEh/
	mwddlwJkNtwdzUQUGH2Jhxva/cwAQGXav2EZk8MDXZZ4zQ6qWuPqqBXHB
	jwG/3yH80amSN2d342f2w41o3EiaoVSVywURmeYI2/pUFarXo+896MEZ/
	sChLgdOf3WnIH/dBKlyVNA3uwsefSnHMiavvpwrEN9lc3GHZdAjU2bxWM
	Xpk2Sj/BG6l5/wap+bT8YxlNa7q9pYVY7llFnefxpQA/mzkRtAnI4Hsha
	yeECGmCbk71r/gUUM4GRpSINFYBeIxdY+/Kq5WBcLUv8vVxllLOuzGE/d Q==;
X-IronPort-AV: E=Sophos;i="5.54,499,1534780800"; d="scan'208";a="94453435"
Received: from mail-dm3nam05lp0120.outbound.protection.outlook.com (HELO
	NAM05-DM3-obe.outbound.protection.outlook.com) ([216.32.181.120])
	by ob1.hgst.iphmx.com with ESMTP; 17 Nov 2018 06:08:03 +0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sharedspace.onmicrosoft.com; s=selector1-wdc-com;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=vDYCBeGC502XCIFtxHe0ELbjBMSwBA8BSam6se7SZP8=;
	b=Gd5zuvdDTroWQcSQbuAOH5eA9AIEggaJjKybLJFAdSW3Lq2aPF5J4zT1Myh45BtNtjoNakoLyh+XHvwNlR4yJjSBsahHrWiIfFv/POAbDuQj3pTx8EM8MjSDcARhgchsYJWXDGkHLHpTN59NHoxLB4TXkcv8hKYd/VcwmSD6xL8=
Received: from MWHPR04MB0401.namprd04.prod.outlook.com (10.173.48.18) by
	MWHPR04MB0976.namprd04.prod.outlook.com (10.174.249.165) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.1294.26; Fri, 16 Nov 2018 22:07:58 +0000
Received: from MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::4853:2cc0:27bc:a62e]) by
	MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::4853:2cc0:27bc:a62e%12]) with mapi id 15.20.1294.045;
	Fri, 16 Nov 2018 22:07:58 +0000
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
Subject: Re: [PATCH v3 10/10] fdt: Add device tree file type
Thread-Topic: [PATCH v3 10/10] fdt: Add device tree file type
Thread-Index: AQHUfD9eFFiNUk/mekuwTEmqRU320aVS+SYA
Date: Fri, 16 Nov 2018 22:07:57 +0000
Message-ID: <f4f14ea740d03080caac2f374ef75d5fddc53317.camel@wdc.com>
References: <20181114172739.51640-1-agraf@suse.de>
	<20181114172739.51640-11-agraf@suse.de>
In-Reply-To: <20181114172739.51640-11-agraf@suse.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [199.255.44.250]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; MWHPR04MB0976;
	6:RtpEXai9HNR2ZrrLc2+JBIga4PsOdAQjj5lEkST4mvwS5mjiBmJO/qWvpS3OWDWsHT0g/iC7UzfRK99TZ5ZPuccpyL+/5vShw1HY7xNh1LvfccTprhDxSmIuDDJub0ug82ARn6e67wyjFkFDsO1kCaG1b6RK4WkbdAMV2C1ZMxFjF6kaGkyi7QtEE/1sjXe3I+zLPSn5moQnbsNzWIy9N8rr6voIKWXi96AQFixfUKO15AaQishkLG/yJ5FbqkkJA8Zx86Wwi3yNjmYxzXErgIV/mxeBVUFT01XkTYY/y6bohzq8bdh/+vTVZSLdhFzMYRTMeBXE0R/oWHY5rOvE/H5eOepbrgFCvax1q8qvaN2TWFyz+/cfQ5dPrgTT4I30CKSMU5E/iN+DKLTrT0HuLgk+INQIdLwqVqliuPAQT9iDII0J0ee4wzs2ecmik+3ijXBI05JObJXbGGf9GpXVow==;
	5:qHMp9HxLVFuoN2J74oPgZJ+7dNmVP9b8puprk8hkaU9htVToDtt9mMDamNA72F1YwcEqL7D46MCXlazBPTG3kLiU+8bGgVvhqDWm6RdHrC8mXUwwbZJKSwOaqQix2NdaH7BcSWmMQVDeomUloLyqD76MOa/jz4TdO67ehkvnMF0=;
	7:8sxZTB/t0TpiAO610/y7dOqSfJ9c+EsaOGH1lygfnYYjtvxDj2PIcnCBcPahnaLLcMVmGzHGBaEc99d4laQLaB0Mb9Ay5/b2CboK19S/BjKcZESaErqS6E+WHGJr7chNPPeDOv8W2ut3I+JqbrPILw==
x-ms-exchange-antispam-srfa-diagnostics: SOS;SOR;
x-ms-office365-filtering-correlation-id: e4c4fcfb-0ed8-4a68-63c0-08d64c0ff785
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: BCL:0; PCL:0;
	RULEID:(2390098)(7020095)(4652040)(8989299)(5600074)(711020)(4618075)(4534185)(4627221)(201703031133081)(201702281549075)(8990200)(2017052603328)(7153060)(7193020);
	SRVR:MWHPR04MB0976; 
x-ms-traffictypediagnostic: MWHPR04MB0976:
wdcipoutbound: EOP-TRUE
x-microsoft-antispam-prvs: <MWHPR04MB0976B3171AEACE7502D7D6BE90DD0@MWHPR04MB0976.namprd04.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:;
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(8211001083)(6040522)(2401047)(8121501046)(5005006)(93006095)(93001095)(3002001)(3231415)(944501410)(52105112)(10201501046)(6055026)(148016)(149066)(150057)(6041310)(20161123558120)(20161123562045)(20161123560045)(20161123564045)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(201708071742011)(7699051)(76991095);
	SRVR:MWHPR04MB0976; BCL:0; PCL:0; RULEID:; SRVR:MWHPR04MB0976; 
x-forefront-prvs: 0858FF8026
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(366004)(396003)(136003)(39860400002)(376002)(346002)(199004)(189003)(6436002)(476003)(4326008)(8936002)(81166006)(8676002)(486006)(97736004)(53936002)(81156014)(36756003)(4001150100001)(105586002)(2906002)(76176011)(11346002)(106356001)(5660300001)(72206003)(6246003)(229853002)(446003)(2616005)(66066001)(478600001)(2900100001)(6486002)(86362001)(71190400001)(7416002)(256004)(71200400001)(186003)(25786009)(110136005)(54906003)(118296001)(7736002)(14454004)(575784001)(102836004)(14444005)(39060400002)(6116002)(316002)(68736007)(305945005)(3846002)(2501003)(6512007)(6506007)(26005)(6346003)(99286004);
	DIR:OUT; SFP:1102; SCL:1; SRVR:MWHPR04MB0976;
	H:MWHPR04MB0401.namprd04.prod.outlook.com; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; A:1; MX:1; 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=Alistair.Francis@wdc.com; 
x-microsoft-antispam-message-info: eTo66BHlSeiQ5eDFKLv4v+XfVpbibd7LipeyJHzFMC2yaXSTz+g1TuCDvJduekgFDDEnouZ6jlmyo8jQxsJOPpKxTu5G4PcJo+mBwBPUVkolhIkKV4W4meJh5lUhZSUjn1iHDYjmzJtE7McZuroLm4v0w2YrgD2QUVelqVxNgivvNR8A1rpf90d2uye3755kEf6xs2CrFscDmwiwOf+MFprFq7y6EFo8gAOJ9XIgrqmRVTKoY/mR5w2VkYa6WHQDU+jP1LOlUgkxtb+Zqw3b0rSMRcmJ9/F7SaDmGZKVpbmKrSYa+k7H3X6qwTaSR0rEkTmPyFm9YN7CzW30jTWfOuXoxQEVKWRlenBDbGl6/QU=
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="utf-8"
Content-ID: <2F6D9267E806D94DA05CE0A1B88AE4CB@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4c4fcfb-0ed8-4a68-63c0-08d64c0ff785
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Nov 2018 22:07:57.8987 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR04MB0976
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 216.71.154.42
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
X-List-Received-Date: Fri, 16 Nov 2018 22:08:11 -0000

T24gV2VkLCAyMDE4LTExLTE0IGF0IDE4OjI3ICswMTAwLCBBbGV4YW5kZXIgR3JhZiB3cm90ZToN
Cj4gV2Ugbm93IGhhdmUgc2lnbmF0dXJlIGNoZWNrIGxvZ2ljIGluIGdydWIgd2hpY2ggYWxsb3dz
IHVzIHRvIHRyZWF0DQo+IGZpbGVzIGRpZmZlcmVudGx5IGRlcGVuZGluZyBvbiB0aGVpciBmaWxl
IHR5cGUuDQo+IA0KPiBNYXJrIGEgbG9hZGVkIGRldmljZSB0cmVlIGFzIHN1Y2ggYW5kIHRyZWF0
IGl0IGxpa2UgYW4gb3ZlcmxheWVkIEFDUEkNCj4gdGFibGUuIEJvdGggZGVzY3JpYmUgaGFyZHdh
cmUsIHNvIEkgc3VwcG9zZSB0aGVpciB0aHJlYXQgbGV2ZWwgaXMgdGhlDQo+IHNhbWUuDQo+IA0K
PiBTaWduZWQtb2ZmLWJ5OiBBbGV4YW5kZXIgR3JhZiA8YWdyYWZAc3VzZS5kZT4NCg0KUmV2aWV3
ZWQtYnk6IEFsaXN0YWlyIEZyYW5jaXMgPGFsaXN0YWlyLmZyYW5jaXNAd2RjLmNvbT4NCg0KQWxp
c3RhaXINCg0KPiAtLS0NCj4gIGdydWItY29yZS9jb21tYW5kcy9lZmkvc2hpbV9sb2NrLmMgfCAx
ICsNCj4gIGdydWItY29yZS9sb2FkZXIvZWZpL2ZkdC5jICAgICAgICAgfCAyICstDQo+ICBpbmNs
dWRlL2dydWIvZmlsZS5oICAgICAgICAgICAgICAgIHwgMiArKw0KPiAgMyBmaWxlcyBjaGFuZ2Vk
LCA0IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvY29tbWFuZHMvZWZpL3NoaW1fbG9jay5jIGIvZ3J1Yi0NCj4gY29yZS9jb21tYW5kcy9l
Zmkvc2hpbV9sb2NrLmMNCj4gaW5kZXggMDEyNDZiMGZjLi45MGRjY2IwYzcgMTAwNjQ0DQo+IC0t
LSBhL2dydWItY29yZS9jb21tYW5kcy9lZmkvc2hpbV9sb2NrLmMNCj4gKysrIGIvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL2VmaS9zaGltX2xvY2suYw0KPiBAQCAtODEsNiArODEsNyBAQCBzaGltX2xvY2tf
aW5pdCAoZ3J1Yl9maWxlX3QgaW8sIGVudW0gZ3J1Yl9maWxlX3R5cGUNCj4gdHlwZSwNCj4gICAg
ICAgIC8qIEZhbGwgdGhyb3VnaC4gKi8NCj4gIA0KPiAgICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVf
QUNQSV9UQUJMRToNCj4gKyAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0RFVklDRV9UUkVFOg0KPiAg
ICAgICAgKmZsYWdzID0gR1JVQl9WRVJJRllfRkxBR1NfREVGRVJfQVVUSDsNCj4gIA0KPiAgICAg
ICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7DQo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVy
L2VmaS9mZHQuYyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2ZkdC5jDQo+IGluZGV4IGE0YzZlODAz
Ni4uZDhlYmU2NDhlIDEwMDY0NA0KPiAtLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9mZHQuYw0K
PiArKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9mZHQuYw0KPiBAQCAtMTIzLDcgKzEyMyw3IEBA
IGdydWJfY21kX2RldmljZXRyZWUgKGdydWJfY29tbWFuZF90IGNtZA0KPiBfX2F0dHJpYnV0ZV9f
ICgodW51c2VkKSksDQo+ICAgICAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsNCj4gICAgICB9DQo+
ICANCj4gLSAgZHRiID0gZ3J1Yl9maWxlX29wZW4gKGFyZ3ZbMF0pOw0KPiArICBkdGIgPSBncnVi
X2ZpbGVfb3BlbiAoYXJndlswXSwgR1JVQl9GSUxFX1RZUEVfREVWSUNFX1RSRUUpOw0KPiAgICBp
ZiAoIWR0YikNCj4gICAgICBnb3RvIG91dDsNCj4gIA0KPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9n
cnViL2ZpbGUuaCBiL2luY2x1ZGUvZ3J1Yi9maWxlLmgNCj4gaW5kZXggMTlkZGE2N2Y2Li5iOGZi
MTMwMTcgMTAwNjQ0DQo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9maWxlLmgNCj4gKysrIGIvaW5jbHVk
ZS9ncnViL2ZpbGUuaA0KPiBAQCAtOTMsNiArOTMsOCBAQCBlbnVtIGdydWJfZmlsZV90eXBlDQo+
ICAgICAgR1JVQl9GSUxFX1RZUEVfRklMRV9JRCwNCj4gICAgICAvKiBGaWxlIGhvbGRpbmcgQUNQ
SSB0YWJsZS4gICovDQo+ICAgICAgR1JVQl9GSUxFX1RZUEVfQUNQSV9UQUJMRSwNCj4gKyAgICAv
KiBGaWxlIGhvbGRpbmcgRGV2aWNlIFRyZWUuICAqLw0KPiArICAgIEdSVUJfRklMRV9UWVBFX0RF
VklDRV9UUkVFLA0KPiAgICAgIC8qIEZpbGUgd2UgaW50ZW5kIHNob3cgdG8gdXNlci4gICovDQo+
ICAgICAgR1JVQl9GSUxFX1RZUEVfQ0FULA0KPiAgICAgIEdSVUJfRklMRV9UWVBFX0hFWENBVCwN
Cg==

