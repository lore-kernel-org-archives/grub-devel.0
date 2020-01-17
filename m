Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1isNrq-000196-V7
	for mharc-grub-devel@gnu.org; Fri, 17 Jan 2020 04:24:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:48159)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <prvs=278b930dc=Atish.Patra@wdc.com>)
 id 1isNrn-00015s-2N
 for grub-devel@gnu.org; Fri, 17 Jan 2020 04:24:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <prvs=278b930dc=Atish.Patra@wdc.com>)
 id 1isNrl-0003jl-EE
 for grub-devel@gnu.org; Fri, 17 Jan 2020 04:24:34 -0500
Received: from esa2.hgst.iphmx.com ([68.232.143.124]:44883)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <prvs=278b930dc=Atish.Patra@wdc.com>)
 id 1isNrk-0003f4-Kn
 for grub-devel@gnu.org; Fri, 17 Jan 2020 04:24:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1579253081; x=1610789081;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=ogRFa254liXXXJZUgVC05jniub4QwAHokXUPyfobWJE=;
 b=fqAl3T1TZ/dJAcvAhJKndgtVCUKZrVKA4RjVJPT3ndhenau0PG+K8sPU
 dym5/1TKMr1Nj3wnwGv4aD1qfgru0sLcCaZxw+I3+fjzeDjafqhK37eW9
 OZFf3fTfhOJpR5TVoOgIIxxPsWiwfg8SOTVBS2ETfJ2/OxzNQIL9/tQhP
 TeCsA+bMYgNvvH7vrzvrTtum5Z7kb1g2H55w/5aVR4wxYSC+wmBwHv5o6
 3V8/t1J3MsgRKeyLjqQf5FsQi0UppmRepQlujcFnqSqWn1Mn3ofEcK4CC
 f316PwjVDJi0W6fRQhjfrWPAPosD2gJ1G4MtV0h7oUh2fhDbVEs6I1tA3 g==;
IronPort-SDR: 7cFDi5qwsjRR8umxLk6+oQUW6y6460sli0e6OdYiVWCs6a7uuwM3bmmgYSJN8aBbo7tHtk4Nnp
 xSoXXVxZzBGinYaFD4t8UqB08vMR45RS7/e4jWKpOCbuLpiB+2qGUkTm8tj3gCUOTOD+SG3MOB
 YUsvM4/wOw8oDlP59gsRqbNA6Qrevmn2g9wUw6VFsAxF3SNyJ1NE+qjXzjJoLKQ8OnwR6fPe6X
 wXDYJY/oCgrXKKI5klcevNzcwGAwetuK7xcRDrI2jS9NHTbfMxzWMEHyKVj8toceVVTrUC8efH
 bzo=
X-IronPort-AV: E=Sophos;i="5.70,329,1574092800"; d="scan'208";a="229447545"
Received: from mail-bn8nam12lp2173.outbound.protection.outlook.com (HELO
 NAM12-BN8-obe.outbound.protection.outlook.com) ([104.47.55.173])
 by ob1.hgst.iphmx.com with ESMTP; 17 Jan 2020 17:24:32 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=OUtLlQOjRm+Z3StOoeXPknuSSEdxwtuTAN4gYAzzLqtYyjUOfCxsTxh/M1P69g35izrhqLOnJC/aPdgW90QPhy64B3SeOoUKnKMOXPVnHUBosJxrpdZHlazczjAb4XUbx/r7Y9rAdtF8ReJxWy8kD4G5iRwywBfQ7s3Hbk5NIGwrKYEwTyjEzSoj/er0D4Lt65xk1XIV+Tds6KCLqPE96Xt5lwAtgzgNZE/TrzFDfwkh4uXSu8fJmk29FI6DqjnMJPB0UhNDUy7Gg2YLijqlyJLRPdZrEGQGiENUyObYEbXj0EOSezuk6rh8bNei1dnrEbOAsgtvH68LuKZXrJs7uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ogRFa254liXXXJZUgVC05jniub4QwAHokXUPyfobWJE=;
 b=CG92P3sDu+zymaFGYwAZjEfOGvO0a6rcrGdssKQVVdU2yB2JAgRbbP2CeKgBKbDymj5Gf6jhsXxZCwieQjFsLNKUehZZ1915wOw090ch5BK0dxxpFvezIhFFFp55kjV05VMiSWvKvuuNTHyjxEI8y6O/IuiP4793AVnPz5C+7XACnjHFFwxveCP9QZWdrAi+fataZP9OV+/jhDy5F5911l8oyLVm5M3hty5pNgey0dXIoVOAGTzRBK5//yvFkq7xn/Unb++iE3neIpgnKc+vv47+s9ZiMmLdOUH4Xhccn8LW1ODNQkh3jBEBXuuUpyYdrfavPOl/at4QMDb1Hb7qEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ogRFa254liXXXJZUgVC05jniub4QwAHokXUPyfobWJE=;
 b=pqyWxHUFBIt5Y8eC90HGvfplwSyukreMhC1+24/VTjLUOS8XBsOHcEjnNt2GcxBFdGO6u9TR+AyCTakHZPUtGCF3jbH9ed2JQEFjgvI4I0RYLYKtZaiO1UBeO/bBtSaLFmqG3geQkl3v3Jdpa11M7GDyqoS0KZOKsAd/0g8eGsk=
Received: from BYAPR04MB3990.namprd04.prod.outlook.com (52.135.215.29) by
 BYAPR04MB4920.namprd04.prod.outlook.com (52.135.232.213) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.2644.23; Fri, 17 Jan 2020 09:24:25 +0000
Received: from BYAPR04MB3990.namprd04.prod.outlook.com
 ([fe80::fd01:e357:2522:2221]) by BYAPR04MB3990.namprd04.prod.outlook.com
 ([fe80::fd01:e357:2522:2221%6]) with mapi id 15.20.2644.015; Fri, 17 Jan 2020
 09:24:24 +0000
From: Atish Patra <Atish.Patra@wdc.com>
To: "clin@suse.com" <clin@suse.com>, "agraf@csgraf.de" <agraf@csgraf.de>
CC: "daniel.kiper@oracle.com" <daniel.kiper@oracle.com>, Alistair Francis
 <Alistair.Francis@wdc.com>, "grub-devel@gnu.org" <grub-devel@gnu.org>, Anup
 Patel <Anup.Patel@wdc.com>, "leif@nuviainc.com" <leif@nuviainc.com>
Subject: Re: [PATCH 0/2] Implement a grub loader for RISC-V LINUX
Thread-Topic: [PATCH 0/2] Implement a grub loader for RISC-V LINUX
Thread-Index: AQHVzGVrMLM2uGG1pk+4hzprvgHXB6ftRQYJgAADtICAAOi6gIAAZY2A
Date: Fri, 17 Jan 2020 09:24:23 +0000
Message-ID: <49e27c72a34b17d06b21a4ffb3dbb88b9c97ef0f.camel@wdc.com>
References: <20200116102106.25136-1-clin@suse.com>
 <7c83c37a-dcf7-a45f-0d9a-bc0afa2d0841@csgraf.de>
 <58767C06-7D5E-4A7B-A5C0-B6D7C88FC572@wdc.com>
 <01bde326-ee53-e5c8-529a-60f17fe61a32@csgraf.de>
 <20200117032041.GA2415@linux-o6r3>
In-Reply-To: <20200117032041.GA2415@linux-o6r3>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
 smtp.mailfrom=Atish.Patra@wdc.com; 
x-originating-ip: [49.255.248.186]
x-ms-publictraffictype: Email
x-ms-office365-filtering-ht: Tenant
x-ms-office365-filtering-correlation-id: d362d4fe-c50b-43ff-6639-08d79b2f0b05
x-ms-traffictypediagnostic: BYAPR04MB4920:
x-ms-exchange-transport-forked: True
x-microsoft-antispam-prvs: <BYAPR04MB4920958972C630C039796B57FA310@BYAPR04MB4920.namprd04.prod.outlook.com>
wdcipoutbound: EOP-TRUE
x-ms-oob-tlc-oobclassifiers: OLM:10000;
x-forefront-prvs: 0285201563
x-forefront-antispam-report: SFV:NSPM;
 SFS:(10019020)(4636009)(346002)(376002)(366004)(396003)(39860400002)(136003)(189003)(199004)(6486002)(36756003)(6512007)(186003)(53546011)(2616005)(26005)(2906002)(5660300002)(6506007)(8936002)(81166006)(81156014)(8676002)(316002)(110136005)(54906003)(66446008)(64756008)(478600001)(66556008)(71200400001)(86362001)(76116006)(66476007)(91956017)(4326008)(66946007);
 DIR:OUT; SFP:1102; SCL:1; SRVR:BYAPR04MB4920;
 H:BYAPR04MB3990.namprd04.prod.outlook.com; FPR:; SPF:None; LANG:en;
 PTR:InfoNoRecords; MX:1; A:1; 
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: qXtaJt0zpFFCbh7j05Wfo6rtZ2Yow/iccPaUCibb/HIGqRt/BlqsTy14dLkLoRkcPr4gUEUvYeWPJ2kq2q69QeXfAYMLl0GMsi+wtKvQxxeYKCN3w0t9N0ZrPJSNvi7baowW7VlcVDgbz+32uLnYbEO1gGkj6nIC21DOp0u8vucH3oApRmXvX+ab+xPy+g6JbaGJ08cY1XSVeyEhCGdN/zAUeLA+QNhBEMYRqWcf+LDDSuBIzTVBef3etLFbt/1+3n4p80VVbjPUHgzdAYV1kE0RZQbef/GdVFvQEbqNAwo1xN3+b19XP0xi+7Gun4ThUWvD6hV5K6nBDcutMyEeItZDYHg4zniS7LRakXk9YEv/zqoHCGq3SKrf70ijcD9R+gSnWuihq6GIrmZ/ett2N2BLjQrefWT1YZ3NmUp5o5CYCEZifMtdpc3jrXz3u8dM
Content-Type: text/plain; charset="utf-8"
Content-ID: <3ED2DA0E3BD3CF409DB1C602DD88E177@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d362d4fe-c50b-43ff-6639-08d79b2f0b05
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Jan 2020 09:24:24.5576 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HuJRB9HGjyVzOpa6e7tG2MxmqIp5yitD3ZqO0tC8hXGbsCTjzOiohxoMBmjNXGqXWodNIeXwZiRCBpGJNa6b0A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR04MB4920
X-detected-operating-system: by eggs.gnu.org: FreeBSD 9.x [fuzzy]
X-Received-From: 68.232.143.124
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 17 Jan 2020 09:24:36 -0000

T24gRnJpLCAyMDIwLTAxLTE3IGF0IDAzOjIwICswMDAwLCBDaGVzdGVyIExpbiB3cm90ZToNCj4g
SGkgQWxleCwgQXRpc2ggYW5kIEFudXAsDQo+IA0KPiBPbiBUaHUsIEphbiAxNiwgMjAyMCBhdCAw
MjoyNzo1NVBNICswMTAwLCBBbGV4YW5kZXIgR3JhZiB3cm90ZToNCj4gPiBPbiAxNi4wMS4yMCAx
NDoxNCwgQXRpc2ggUGF0cmEgd3JvdGU6DQo+ID4gPiBTZW50IGZyb20gbXkgaVBob25lDQo+ID4g
PiANCj4gPiA+ID4gT24gSmFuIDE2LCAyMDIwLCBhdCAxMDowNiBQTSwgQWxleGFuZGVyIEdyYWYg
PGFncmFmQGNzZ3JhZi5kZT4NCj4gPiA+ID4gd3JvdGU6DQo+ID4gPiA+IA0KPiA+ID4gPiDvu79I
aSBDaGVzdGVyLA0KPiA+ID4gPiANCj4gPiA+ID4gPiBPbiAxNi4wMS4yMCAxMToyMSwgQ2hlc3Rl
ciBMaW4gd3JvdGU6DQo+ID4gPiA+ID4gSW1wbGVtZW50IGFuIGluaXRpYWwgdmVyc2lvbiBvZiBy
aXNjdiBsb2FkZXIgYW5kIHJlbGF0ZWQNCj4gPiA+ID4gPiBjb21tYW5kcyB0byBsb2FkDQo+ID4g
PiA+ID4gYW5kIHJ1biBsaW51eCBrZXJuZWwgYW5kIGluaXRyZCBvbiBSSVNDLVYuIEkgdGVzdGVk
IHRoaXMNCj4gPiA+ID4gPiBzZXJpZXMgYmFzZWQgb24NCj4gPiA+ID4gPiB0aGUgZm9sbG93aW5n
IGNvbmZpZ3VyYXRpb246DQo+ID4gPiA+ID4gDQo+ID4gPiA+ID4gICAgLSBRRU1VIDQuMi41MCAo
bWFjaGluZTogdmlydCkNCj4gPiA+ID4gPiAgICAtIE9wZW5TQkkgdjAuNS01MQ0KPiA+ID4gPiA+
ICAgIC0gVS1Cb290IDIwMjAuMDEtcmM1DQo+ID4gPiA+ID4gICAgLSBncnViIDIuMDQNCj4gPiA+
ID4gPiAgICAtIGxpbnV4LWtlcm5lbCB2NS40DQo+ID4gPiA+ID4gICAgLSBvcGVuU1VTRS1UdW1i
bGV3ZWVkLTIwMTkxMTAzDQo+ID4gPiA+IA0KPiA+ID4gPiBUaGFua3MgYSBsb3QgZm9yIHRhY2ts
aW5nIHRoaXMgcHJvYmxlbSAtIGl0J3MgYmVlbiBvbiB0aGUgYmFjaw0KPiA+ID4gPiBidXJuZXIg
Zm9yIHdheSB0b28gbG9uZyA6KS4gVW5mb3J0dW5hdGVseSB0aGlzIHBhdGNoIHNldCBsb2Fkcw0K
PiA+ID4gPiBncnViIHZpYSBVRUZJLCBidXQgdGhlbiBkb2VzIG5vdCBleGVjdXRlIExpbnV4IHVz
aW5nIHRoZSBVRUZJDQo+ID4gPiA+IHByb3RvY29sLiBXaGlsZSB0aGF0J3MgYSBuaWNlIGhhY2sg
Zm9yIHN0YXJ0ZXJzLCBpdCBzZXZlcmVseQ0KPiA+ID4gPiBsaW1pdHMgdGhlIGV4dGVuc2liaWxp
dHkgb2YgdGhlIGJvb3QgZmxvdyBnb2luZyBmb3J3YXJkLg0KPiA+ID4gPiANCj4gPiA+ID4gSUlS
QyBlaXRoZXIgQW51cCBvciBBdGlzaCB3YW50ZWQgdG8gd29yayBvbiBhIFVFRkkgYm9vdCBzdHVi
DQo+ID4gPiA+IGZvciBMaW51eC4gV2UgY291bGQgdGhlbiBqdXN0IHVuaWZ5IHRoZSBBUk0gYW5k
IFJJU0MtViBVRUZJDQo+ID4gPiA+IGJvb3QgcGF0aHMgaW4gZ3J1YiBhbmQgdXNlIHRoYXQgY29t
bW9uIGNvZGUgdG8gcnVuIExpbnV4IHZpYQ0KPiA+ID4gPiB0aGUgVUVGSSBzdHViLg0KPiA+ID4g
PiANCj4gPiA+ID4gDQo+ID4gPiBZZXMuIEkgYW0gd29ya2luZyBvbiBpdC4gSW4gZmFjdCwgSSBn
b3QgTGludXgga2VybmVsIGJvb3RpbmcgdmlhDQo+ID4gPiBib290ZWZpIGNvbW1hbmQgbGFzdCB3
ZWVrLiBJIGhhdmUgdHJpZWQgdG8gdXNlIGFzIG11Y2ggYXMgQVJNDQo+ID4gPiBzdHViIGNvZGUg
cG9zc2libGUgd2hpY2ggd2lsbCBoZWxwIGluIHVuaWZ5aW5nIHRoZW0gaW4gZnV0dXJlLg0KPiA+
ID4gDQo+ID4gPiBJIGFtIHlldCB0byBhZGQgVUVGSSBydW4gdGltZSBzZXJ2aWNlcy4gQnV0IEkg
d2FzIHRoaW5raW5nIHRvDQo+ID4gPiBwb3N0IGEgUkZDIHNlcmllcyB3aXRoIEVGSSBzdHViIGNv
ZGUgZmlyc3QgYW5kIHdvcmsgb24gcnVuIHRpbWUNCj4gPiA+IHNlcnZpY2VzIGFmdGVyIHRoYXQu
IExldCBtZSBrbm93IGlmIHlvdSB0aGluayB0aGF04oCZcyBub3QgYSBnb29kDQo+ID4gPiBpZGVh
Lg0KPiA+IA0KPiA+IEkgdGhpbmsgdGhhdCdzIGEgZ3JlYXQgaWRlYS4gSXQgd2lsbCBhbHNvIHVu
YmxvY2sgYW55IHdvcmsgdG8gbW92ZQ0KPiA+IHRoaXMNCj4gPiBwYXRjaCB0byBib290IHVzaW5n
IHRoZSBVRUZJIHByb3RvY29sLg0KPiA+IA0KPiA+IA0KPiA+IEFsZXgNCj4gPiANCj4gDQo+IEl0
J3MgYSBodWdlIHByb2dyZXNzISB0aGFuayB5b3UgZm9yIGxldHRpbmcgbWUga25vdyBhYm91dCB0
aGlzIGdyZWF0DQo+IG5ld3MuIEJUVywNCj4gaXQgc2VlbXMgdGhhdCB1LWJvb3QgdXNlcyBhIHNw
ZWNpZmljIGFwcHJvYWNoIHRvIHVuYmxvY2sgbm9uLWJvb3QNCj4gaGFydHMgd2hpY2ggYXJlDQo+
IGxvb3BlZCBieSB0aGUgd2ZpIGNvbW1hbmQuIEkgd29uZGVyIGlmIHdlIGhhdmUgYW55IHBsYW4g
dG8gbW92ZSB0aGlzDQo+IG9wZXJhdGlvbg0KPiB0byB0aGUgT1Mgc2lkZT8gRm9yIGV4YW1wbGUs
IGxldCBub24tYm9vdCBoYXJ0cyBrZWVwIHdhaXRpbmcgdW50aWwNCj4gbGludXgga2VybmVsDQo+
IHVuYmxvY2tzIHRoZW0uIEl0IHNlZW1zIHRoYXQgSFNNIChIYXJ0IFN0YXRlIE1hbmFnbWVudCBF
eHRlbnNpb24pIGlzDQo+IHN0aWxsIHVuZGVyDQo+IGRldmVsb3BtZW50LCB3b3VsZCB3ZSByZWx5
IG9uIHRoaXMgZXh0ZW5zaW9uIHRvIGltcGxlbWVudCBDUFUNCj4gb25saW5lL29mZmxpbmUNCj4g
ZnVuY3Rpb25zIGZvciBSSVNDLVY/DQo+IA0KDQpZZXMuIEkgYW0gY3VycmVudGx5IHdvcmtpbmcg
b24gSFNNIGV4dGVuc2lvbiBpbiBMaW51eC4gT3BlblNCSQ0KaW1wbGVtZW50YXRpb24gaXMgZG9u
ZS4NCg0KDQo+IEkgcmFpc2UgdGhpcyBxdWVzdGlvbiBiZWNhdXNlIEkgdGhpbmsgaXQgY291bGQg
YmUgY29tcGxpY2F0ZWQgZm9yDQo+IGdydWIgdG8gbWFuYWdlDQo+IG5vbi1ib290IGhhcnRzIHdo
aWNoIGFyZSBibG9ja2VkIGluIHUtYm9vdCBzdGFnZSBpZiBubyBnZW5lcmFsIGRhdGENCj4gc3Ry
dWN0dXJlIG9yDQo+IGJvb3R0aW1lIHNlcnZpY2UgcHJvdmlkZWQgYnkgdGhlIHByZXZpb3VzIGJv
b3Rsb2FkZXIgW2UuZywgdS1ib290IG9yDQo+IFVFRkkgRlddLg0KPiBPdGhlcndpc2UgdGhlIGVm
aS1jYWxsIHN0YXJ0X2ltYWdlIHNob3VsZCBzcGVjaWZpY2FsbHkgaGFuZGxlIGl0IGJ1dA0KPiB0
aGF0IGFsc28NCj4gbWVhbnMgVUVGSSBvciBvdGhlciBraW5kcyBvZiBib290bG9hZGVyIG11c3Qg
Zm9sbG93IGl0IGFzIHdlbGwuDQo+IA0KDQpXaXRoIEhTTSwgc2luZ2xlIGNvcmUgd2lsbCBib290
IGFsbCB0aGUgd2F5IHRvIExpbnV4IGFuZCBicmluZyB1cCBhbGwNCnRoZSBvdGhlciBoYXJ0cyB2
aWEgaHNtIGNhbGxzIGZyb20gT3BlblNCSS4gVGhlcmUgd2lsbCBiZSBvbmx5IHNpbmdsZQ0KaGFy
dCBhdmFpbGFibGUgaW4gVS1Cb290IGR1cmluZyBib290aW5nLiBBcyBhIHJlc3VsdCwgZ3J1YiB3
b24ndCBuZWVkDQp0byBtYW5hZ2Ugbm9uLWJvb3QgaGFydHMuDQoNCk15IGN1cnJlbnQgcGxhbiBp
cyB0byBzZW5kIEhTTSBwYXRjaGVzIGZpcnN0IGFuZCBzZW5kIEVGSSBzdHViIHBhdGNoZXMNCm9u
Y2UgSSB0ZXN0IHRoZW0gb24gdG9wIG9mIEhTTSBzZXJpZXMgdG8gYm9vdCBhbGwgdGhlIGhhcnRz
Lg0KDQo+IFRoYW5rcyBmb3IgeW91ciBwYXRpZW5jZSwNCj4gQ2hlc3Rlcg0KDQotLSANClJlZ2Fy
ZHMsDQpBdGlzaA0K

