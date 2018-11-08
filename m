Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gKtVj-0002en-6J
	for mharc-grub-devel@gnu.org; Thu, 08 Nov 2018 18:14:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57128)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=8439eeaa9=Alistair.Francis@wdc.com>)
	id 1gKt60-00065i-DI
	for grub-devel@gnu.org; Thu, 08 Nov 2018 17:48:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=8439eeaa9=Alistair.Francis@wdc.com>)
	id 1gKt5w-000329-NT
	for grub-devel@gnu.org; Thu, 08 Nov 2018 17:48:16 -0500
Received: from esa6.hgst.iphmx.com ([216.71.154.45]:9821)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=8439eeaa9=Alistair.Francis@wdc.com>)
	id 1gKt5w-000308-DD
	for grub-devel@gnu.org; Thu, 08 Nov 2018 17:48:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
	d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
	t=1541717292; x=1573253292;
	h=from:to:cc:subject:date:message-id:references:
	in-reply-to:content-id:content-transfer-encoding: mime-version;
	bh=hbqxk+fvglw71dlZxbr3D/V2EUCZZF3Yew+eZpNb5G0=;
	b=mQOFw5haq24Qw3i3vceyrTa6lK8KVA0pP6NEguG4OSYv/j4IrYzCV3JM
	OJhGdN7ZOQtSIZ+flFm7REA2wnPK2OlNQ/fm/DZbhoTHy2gSvWzGmRf0P
	4Vz8YnQqfr+YqxW6wKy0JDpYkg/rn1cizjR1isUNrQPBDrpIyRoRKQpjV
	MMhPBu91quh3qj8Z2pjz6jmPx6Erv0AbF2RB3phIbw2Qf/N5yy9ZjzqrV
	GfNgzOKR3qzc/a2u4THBEZicrpH75xsYToFCoqyFs20Ei4DIxNjtrpj7Q
	R5zWo22+D9vv1WpvA67EG6nh62+s6HbqaXLzU5IKQYQh7oK6JsA60tUsy g==;
X-IronPort-AV: E=Sophos;i="5.54,481,1534780800"; d="scan'208";a="95546158"
Received: from mail-by2nam01lp0184.outbound.protection.outlook.com (HELO
	NAM01-BY2-obe.outbound.protection.outlook.com) ([216.32.181.184])
	by ob1.hgst.iphmx.com with ESMTP; 09 Nov 2018 06:48:10 +0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sharedspace.onmicrosoft.com; s=selector1-wdc-com;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=hbqxk+fvglw71dlZxbr3D/V2EUCZZF3Yew+eZpNb5G0=;
	b=hTuZF/vykFTDySWsBdLNnvEbgjTL03bNESkEnTAodsO4sp1oboUxMRxM7QDssAZ7EOy5Ny1Ep56Rh6QYsqMVFpWLoiGAl3b02ZT1mGm5up1aeX9lPKvtaEMpBydK6/KcapbzcyzAX5it67A9qwur5v3xUzmA8jnjQutTuTPsLXg=
Received: from MWHPR04MB0401.namprd04.prod.outlook.com (10.173.48.18) by
	MWHPR04MB0736.namprd04.prod.outlook.com (10.172.167.149) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.1294.28; Thu, 8 Nov 2018 22:48:08 +0000
Received: from MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::4853:2cc0:27bc:a62e]) by
	MWHPR04MB0401.namprd04.prod.outlook.com
	([fe80::4853:2cc0:27bc:a62e%12]) with mapi id 15.20.1294.034;
	Thu, 8 Nov 2018 22:48:08 +0000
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
Subject: Re: [PATCH 2/9] PE: Add RISC-V definitions
Thread-Topic: [PATCH 2/9] PE: Add RISC-V definitions
Thread-Index: AQHUdfpedTmv0FJTX0q5FLbcZRoHwaVGfkaA
Date: Thu, 8 Nov 2018 22:48:08 +0000
Message-ID: <6fc083028821a5aed31bd669f90b64846333be7b.camel@wdc.com>
References: <20181106175837.9083-1-agraf@suse.de>
	<20181106175837.9083-3-agraf@suse.de>
In-Reply-To: <20181106175837.9083-3-agraf@suse.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=Alistair.Francis@wdc.com; 
x-originating-ip: [199.255.44.250]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; MWHPR04MB0736;
	6:MHd2ErC4b0pq7SJTumdZObiaGSsTpy+/Sz9kWufZ/wDvhhaP/s+ftn6oTeZr6+o/NdIO5akSRG72e6dinTfft8iXZ9BHJDpxCMNoMhZephTVjdxgH7nDmagFUkkNrVc5BI0rHuQWSYwmH0HOzFfSnxmCn/SqegYbyoD6eYMdF+ZX/HF/Pc5W/L7LvF+RGYVjwPnLuX6uqQQkyQhuWTdEPHTPk8EDZyVeTR7sme6oJoKzG/bOrB6srlcPftBboh/ZPV2o6e0Q/B6fRWCUYlPzvCPljlj9YzeYwLumh/FVhS1IsVGz1OqEqozm4+DYnolMvLDWE/M2OBt3BzWgsl2OP/SEBwHbdyaUUfNMWplxVLZkz2cirGEz/MqGN0F57batYmswQ4Zi4/WUGEpOxU3c2LdgKIhGgy0Vb1vU2eDWyjJnr1lyY3HVL8GGUA6m9ZZtwQSIsCnHBIqZ4AbXW/qK1A==;
	5:ZS1Zj6WAiQFQO6O+wFw27GvLic9Ntjy6QSKDRhJtmY2Wap/lg5TLCSNpuMwCsgjilHnfErrZYYVJh34/DCWrKYq6F2PsmALdGw7xQgpgE/43MFtlRm7i3D0FIJtRnJzz4T6IO+W16YTXcIXUbQE7OR3cJs0K/Q8s3mKt6jRsMWE=;
	7:RjNZGox4KpruCBmCP0uwC6mDpkjDc2ajfQWux6SZRhGimsuf/M68V+eC4RrAQkNDeJocCLxfvQa1+sEWBFp7sft5P6ouKGO4Us8rTfmIZeDFZC4+rYi2jrY2xWwYxWWPrM/COEwr36rY/jI+PHhSIA==
x-ms-exchange-antispam-srfa-diagnostics: SOS;SOR;
x-ms-office365-filtering-correlation-id: b091ea34-8039-4bf6-4d01-08d645cc412d
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: BCL:0; PCL:0;
	RULEID:(7020095)(4652040)(8989299)(5600074)(711020)(4618075)(4534185)(4627221)(201703031133081)(201702281549075)(8990200)(2017052603328)(7153060)(7193020);
	SRVR:MWHPR04MB0736; 
x-ms-traffictypediagnostic: MWHPR04MB0736:
wdcipoutbound: EOP-TRUE
x-microsoft-antispam-prvs: <MWHPR04MB07367EC9DB6C8A253F1F264E90C50@MWHPR04MB0736.namprd04.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:;
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(8211001083)(6040522)(2401047)(8121501046)(5005006)(3002001)(10201501046)(3231382)(944501410)(52105095)(93006095)(93001095)(6055026)(148016)(149066)(150057)(6041310)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(20161123562045)(20161123560045)(20161123558120)(20161123564045)(201708071742011)(7699051)(76991095);
	SRVR:MWHPR04MB0736; BCL:0; PCL:0; RULEID:; SRVR:MWHPR04MB0736; 
x-forefront-prvs: 0850800A29
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(346002)(136003)(376002)(366004)(39860400002)(396003)(199004)(189003)(6486002)(575784001)(6116002)(229853002)(99286004)(6246003)(105586002)(72206003)(6506007)(76176011)(81156014)(476003)(97736004)(8936002)(39060400002)(81166006)(66066001)(8676002)(6512007)(25786009)(6436002)(106356001)(3846002)(316002)(86362001)(4326008)(478600001)(53936002)(71190400001)(54906003)(14454004)(2906002)(110136005)(71200400001)(305945005)(256004)(118296001)(7736002)(5660300001)(102836004)(7416002)(11346002)(36756003)(2616005)(486006)(26005)(446003)(186003)(2900100001)(68736007)(2501003);
	DIR:OUT; SFP:1102; SCL:1; SRVR:MWHPR04MB0736;
	H:MWHPR04MB0401.namprd04.prod.outlook.com; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; A:1; MX:1; 
x-microsoft-antispam-message-info: X2frISR1+JSW3EITzBnkqRTb6AMGaa5+1T7C18suLTx0Y5HmBvwqEGo8QS1XCMLi0OnOCoTBlCBj2+ZWY23+UHtK1116B6JxU0I2giApzPJPOlrLnExK39Rm1kiNstEAQtU0WqjcNEDo6fZoMOCiYt3uvzhzFjYF3YLL08f6wofhdms+uTD1tEKPwkbDvWLdp9k7rx92XO80Af6HeSTF0jFb8KA3Ag/fQQSMHQIwQbU7JLdM/SbXxFsssiniR4rFrXVrctufP4yNJpTlA+ruGJcW5/jCP9aMd9vVCTuUiVols6Nzkx2jOz14Uw7GWyRttW7nwSg588IgYt5nvyjfPGqx2e8oHOAzLxR9raWZsiI=
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="utf-8"
Content-ID: <3A3D9A78615895418E22C2099D2B5366@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b091ea34-8039-4bf6-4d01-08d645cc412d
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Nov 2018 22:48:08.6645 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR04MB0736
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 216.71.154.45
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
X-List-Received-Date: Thu, 08 Nov 2018 22:48:17 -0000

T24gVHVlLCAyMDE4LTExLTA2IGF0IDE4OjU4ICswMTAwLCBBbGV4YW5kZXIgR3JhZiB3cm90ZToN
Cj4gVGhlIFBFIGZvcm1hdCBkZWZpbmVzIG1hZ2ljIG51bWJlcnMgYXMgd2VsbCBhcyByZWxvY2F0
aW9uIGlkZW50aWZpZXJzDQo+IGZvcg0KPiBSSVNDLVYuIEFkZCB0aGVtIHRvIG91ciBpbmNsdWRl
IGZpbGUsIHNvIHdlIGNhbiBtYWtlIHVzZSBvZiB0aGVtLg0KPiANCj4gU2lnbmVkLW9mZi1ieTog
QWxleGFuZGVyIEdyYWYgPGFncmFmQHN1c2UuZGU+DQoNClJldmlld2VkLWJ5OiBBbGlzdGFpciBG
cmFuY2lzIDxhbGlzdGFpci5mcmFuY2lzQHdkYy5jb20+DQoNCkFsaXN0YWlyDQoNCj4gLS0tDQo+
ICBpbmNsdWRlL2dydWIvZWZpL3BlMzIuaCB8IDUgKysrKysNCj4gIDEgZmlsZSBjaGFuZ2VkLCA1
IGluc2VydGlvbnMoKykNCj4gDQo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZWZpL3BlMzIu
aCBiL2luY2x1ZGUvZ3J1Yi9lZmkvcGUzMi5oDQo+IGluZGV4IDdkNDQ3MzJkMi4uZDEzNTllYjY2
IDEwMDY0NA0KPiAtLS0gYS9pbmNsdWRlL2dydWIvZWZpL3BlMzIuaA0KPiArKysgYi9pbmNsdWRl
L2dydWIvZWZpL3BlMzIuaA0KPiBAQCAtNzAsNiArNzAsOCBAQCBzdHJ1Y3QgZ3J1Yl9wZTMyX2Nv
ZmZfaGVhZGVyDQo+ICAjZGVmaW5lIEdSVUJfUEUzMl9NQUNISU5FX1g4Nl82NAkJMHg4NjY0DQo+
ICAjZGVmaW5lIEdSVUJfUEUzMl9NQUNISU5FX0FSTVRIVU1CX01JWEVECTB4MDFjMg0KPiAgI2Rl
ZmluZSBHUlVCX1BFMzJfTUFDSElORV9BUk02NAkJCTB4QUE2NA0KPiArI2RlZmluZSBHUlVCX1BF
MzJfTUFDSElORV9SSVNDVjMyCQkweDUwMzINCj4gKyNkZWZpbmUgR1JVQl9QRTMyX01BQ0hJTkVf
UklTQ1Y2NAkJMHg1MDY0DQo+ICANCj4gICNkZWZpbmUgR1JVQl9QRTMyX1JFTE9DU19TVFJJUFBF
RAkJMHgwMDAxDQo+ICAjZGVmaW5lIEdSVUJfUEUzMl9FWEVDVVRBQkxFX0lNQUdFCQkweDAwMDIN
Cj4gQEAgLTI4MSw5ICsyODMsMTIgQEAgc3RydWN0IGdydWJfcGUzMl9maXh1cF9ibG9jaw0KPiAg
I2RlZmluZSBHUlVCX1BFMzJfUkVMX0JBU0VEX0hJR0hBREoJNA0KPiAgI2RlZmluZSBHUlVCX1BF
MzJfUkVMX0JBU0VEX01JUFNfSk1QQUREUiA1DQo+ICAjZGVmaW5lIEdSVUJfUEUzMl9SRUxfQkFT
RURfQVJNX01PVjMyQSAgNQ0KPiArI2RlZmluZSBHUlVCX1BFMzJfUkVMX0JBU0VEX1JJU0NWX0hJ
MjAJNQ0KPiAgI2RlZmluZSBHUlVCX1BFMzJfUkVMX0JBU0VEX1NFQ1RJT04JNg0KPiAgI2RlZmlu
ZSBHUlVCX1BFMzJfUkVMX0JBU0VEX1JFTAkJNw0KPiAgI2RlZmluZSBHUlVCX1BFMzJfUkVMX0JB
U0VEX0FSTV9NT1YzMlQgIDcNCj4gKyNkZWZpbmUgR1JVQl9QRTMyX1JFTF9CQVNFRF9SSVNDVl9M
T1cxMkkgNw0KPiArI2RlZmluZSBHUlVCX1BFMzJfUkVMX0JBU0VEX1JJU0NWX0xPVzEyUyA4DQo+
ICAjZGVmaW5lIEdSVUJfUEUzMl9SRUxfQkFTRURfSUE2NF9JTU02NAk5DQo+ICAjZGVmaW5lIEdS
VUJfUEUzMl9SRUxfQkFTRURfRElSNjQJMTANCj4gICNkZWZpbmUgR1JVQl9QRTMyX1JFTF9CQVNF
RF9ISUdIM0FESgkxMQ0K

