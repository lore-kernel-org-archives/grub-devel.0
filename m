Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1isILY-0004MZ-Pg
	for mharc-grub-devel@gnu.org; Thu, 16 Jan 2020 22:30:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:58928)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <clin@suse.com>) id 1isILV-0004MS-ES
 for grub-devel@gnu.org; Thu, 16 Jan 2020 22:30:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <clin@suse.com>) id 1isILT-0005yq-6W
 for grub-devel@gnu.org; Thu, 16 Jan 2020 22:30:52 -0500
Received: from m9a0013g.houston.softwaregrp.com ([15.124.64.91]:42965)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <clin@suse.com>) id 1isILT-0005du-07
 for grub-devel@gnu.org; Thu, 16 Jan 2020 22:30:51 -0500
Received: FROM m9a0013g.houston.softwaregrp.com (15.121.0.191) BY
 m9a0013g.houston.softwaregrp.com WITH ESMTP; 
 Fri, 17 Jan 2020 03:30:05 +0000
Received: from M4W0334.microfocus.com (2002:f78:1192::f78:1192) by
 M9W0068.microfocus.com (2002:f79:bf::f79:bf) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10; Fri, 17 Jan 2020 03:20:55 +0000
Received: from NAM04-CO1-obe.outbound.protection.outlook.com (15.124.8.12) by
 M4W0334.microfocus.com (15.120.17.146) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10 via Frontend Transport; Fri, 17 Jan 2020 03:20:54 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=UyR9aYoN7WBPz8uod/6qZuuUJBUhA12E1MM/T32Ik8VsgEDXMgvJmuZeIhIDgxF9jgsm4fUJjJuf4IUUmb9JccNvxT3bWoGdedLzVZ+wItrE9HnBlukl6tIA1RSgXceeOrPkG4jJ/xY8BMtFpUcHeW0heFFeH5sMEfHClFLut2+uHkLp7SQKsJb/JmqTcrcd/ZO3632LWJ7nXMiWLCNnI5YQg31evrgFB4/ss61WjhbVq4WcPxTTidlu14p37+SjmdgEbPh9g/SZRjS8loVwnYFEIez7wCN+ovGXmY8SiaV4Y1UZVqYRpb5dXHdM9z4cvpUHxCv/SuapvPbCzbA8uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cUhh6hLQuXhW7FpQ5uIdkryu8SZlI83PzWChdsQHCyY=;
 b=Plq3J/Chma/fk58mL1ivKbEqJhDuG096wbf7G3X0Fk5gQ5t64l3kY+1rRww8QUkrpfzaR2JWBaQsLUg5STjnRxfjAE6bVKe9G5/LKG+Odgb29wllXE9X3hOEBppyWmTh3fgXZ3S9KlB0w21DTexnWI4bc0khwmZ4Hk5G7rYoArFDtdJOX2EYK9vIu3sTD9e+mycLkEivSxsFRSm0nkAONsu6zK1GJlJC7sEPsPUptkwJIveKUmeGlD/Z8Ifokgadv1gKxbI9ZxG+wmbh8j/v6GLucojZPJGJdJNWD0jPjuFETP2Gb6hiA4AR2VBR1J/rvGJ4ynCXGTh8vEuFgAE5BQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Received: from SN1PR18MB2126.namprd18.prod.outlook.com (52.132.196.157) by
 SN1PR18MB2336.namprd18.prod.outlook.com (52.132.200.25) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.2644.20; Fri, 17 Jan 2020 03:20:53 +0000
Received: from SN1PR18MB2126.namprd18.prod.outlook.com
 ([fe80::68a8:34cd:7c1c:f49d]) by SN1PR18MB2126.namprd18.prod.outlook.com
 ([fe80::68a8:34cd:7c1c:f49d%3]) with mapi id 15.20.2644.015; Fri, 17 Jan 2020
 03:20:53 +0000
Received: from linux-o6r3 (60.251.47.115) by
 HK0PR03CA0107.apcprd03.prod.outlook.com (2603:1096:203:b0::23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.2644.19 via Frontend Transport; Fri, 17 Jan 2020 03:20:51 +0000
From: Chester Lin <clin@suse.com>
To: Alexander Graf <agraf@csgraf.de>
CC: Atish Patra <Atish.Patra@wdc.com>, "grub-devel@gnu.org"
 <grub-devel@gnu.org>, "daniel.kiper@oracle.com" <daniel.kiper@oracle.com>,
 Alistair Francis <Alistair.Francis@wdc.com>, Anup Patel <Anup.Patel@wdc.com>, 
 "leif@nuviainc.com" <leif@nuviainc.com>
Subject: Re: [PATCH 0/2] Implement a grub loader for RISC-V LINUX
Thread-Topic: [PATCH 0/2] Implement a grub loader for RISC-V LINUX
Thread-Index: AQHVzFa8zcyIaoh2Ak67s+TcwOygK6ftMhuAgAATB4CAAAO1gIAA6KyA
Date: Fri, 17 Jan 2020 03:20:53 +0000
Message-ID: <20200117032041.GA2415@linux-o6r3>
References: <20200116102106.25136-1-clin@suse.com>
 <7c83c37a-dcf7-a45f-0d9a-bc0afa2d0841@csgraf.de>
 <58767C06-7D5E-4A7B-A5C0-B6D7C88FC572@wdc.com>
 <01bde326-ee53-e5c8-529a-60f17fe61a32@csgraf.de>
In-Reply-To: <01bde326-ee53-e5c8-529a-60f17fe61a32@csgraf.de>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-clientproxiedby: HK0PR03CA0107.apcprd03.prod.outlook.com
 (2603:1096:203:b0::23) To SN1PR18MB2126.namprd18.prod.outlook.com
 (2603:10b6:802:29::29)
authentication-results: spf=none (sender IP is ) smtp.mailfrom=clin@suse.com; 
x-ms-exchange-messagesentrepresentingtype: 1
x-originating-ip: [60.251.47.115]
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: c4de714b-5401-49e4-8063-08d79afc423b
x-ms-traffictypediagnostic: SN1PR18MB2336:
x-microsoft-antispam-prvs: <SN1PR18MB233606BD7A15CC1C0341E4F3AD310@SN1PR18MB2336.namprd18.prod.outlook.com>
x-ms-oob-tlc-oobclassifiers: OLM:10000;
x-forefront-prvs: 0285201563
x-forefront-antispam-report: SFV:NSPM;
 SFS:(10019020)(4636009)(366004)(39860400002)(136003)(396003)(346002)(376002)(199004)(189003)(33656002)(54906003)(55236004)(2906002)(9686003)(55016002)(53546011)(316002)(5660300002)(6496006)(52116002)(1076003)(86362001)(64756008)(4326008)(66556008)(478600001)(186003)(66946007)(16526019)(8936002)(71200400001)(26005)(81166006)(66476007)(81156014)(66446008)(33716001)(956004)(6916009)(8676002);
 DIR:OUT; SFP:1102; SCL:1; SRVR:SN1PR18MB2336;
 H:SN1PR18MB2126.namprd18.prod.outlook.com; FPR:; SPF:None; LANG:en;
 PTR:InfoNoRecords; A:1; MX:1; 
received-spf: None (protection.outlook.com: suse.com does not designate
 permitted sender hosts)
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: G5fD5aPEDfZhjL8FOl0U7uSZ4oWgDH9NKo0+qerfQ+ekJwSEz42G+C335O4oQ9w9Bz1IeC4of31Cpv2bl8FJaT3o+06qLH1AicRGLW4W1+9gi7ACE58ndwoU5abcDL0iy8hO1e6wau84R5nOuxTNCVyRtz7amYbS9ivvl6dsIG2+PLrvRbSd9Op3Rr8HSRQZPkB0/5fpJEcagoPwXyf6dKtPp/0jH2mQXhHssyHdoApR4UojOz444ORStRfjXb8npWOOiybhfvyhEcY4QusVNO+WtmIh+MbVHLCL/Tr59yfBFycP2I+pEx6mKi7USwNUSDbhqfSBw0TKMqDoBBAGDCpPo/PKtTJLg3DLw2byoyxxNrZU/V5OFRhpQe5K0FWAXnadvmIEyyS8GVPdGD3urKuVxyLzUHOsyBYokGJB0nM5VeoUNqTh+gHGtDpaBRVq
x-ms-exchange-transport-forked: True
Content-Type: text/plain; charset="utf-8"
Content-ID: <9619278DD9F97B4EB59DB0325AC35547@namprd18.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-MS-Exchange-CrossTenant-Network-Message-Id: c4de714b-5401-49e4-8063-08d79afc423b
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Jan 2020 03:20:53.4343 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 856b813c-16e5-49a5-85ec-6f081e13b527
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Hplt3eRDfQOi1jPi5Ol2S4dpp+JUmzuDqmLPuDMxdx6spMwGAhci3dTyowUaVDbY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN1PR18MB2336
X-OriginatorOrg: suse.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 15.124.64.91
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
X-List-Received-Date: Fri, 17 Jan 2020 03:30:55 -0000

SGkgQWxleCwgQXRpc2ggYW5kIEFudXAsDQoNCk9uIFRodSwgSmFuIDE2LCAyMDIwIGF0IDAyOjI3
OjU1UE0gKzAxMDAsIEFsZXhhbmRlciBHcmFmIHdyb3RlOg0KPiANCj4gT24gMTYuMDEuMjAgMTQ6
MTQsIEF0aXNoIFBhdHJhIHdyb3RlOg0KPiA+IA0KPiA+IFNlbnQgZnJvbSBteSBpUGhvbmUNCj4g
PiANCj4gPiA+IE9uIEphbiAxNiwgMjAyMCwgYXQgMTA6MDYgUE0sIEFsZXhhbmRlciBHcmFmIDxh
Z3JhZkBjc2dyYWYuZGU+IHdyb3RlOg0KPiA+ID4gDQo+ID4gPiDvu79IaSBDaGVzdGVyLA0KPiA+
ID4gDQo+ID4gPiA+IE9uIDE2LjAxLjIwIDExOjIxLCBDaGVzdGVyIExpbiB3cm90ZToNCj4gPiA+
ID4gSW1wbGVtZW50IGFuIGluaXRpYWwgdmVyc2lvbiBvZiByaXNjdiBsb2FkZXIgYW5kIHJlbGF0
ZWQgY29tbWFuZHMgdG8gbG9hZA0KPiA+ID4gPiBhbmQgcnVuIGxpbnV4IGtlcm5lbCBhbmQgaW5p
dHJkIG9uIFJJU0MtVi4gSSB0ZXN0ZWQgdGhpcyBzZXJpZXMgYmFzZWQgb24NCj4gPiA+ID4gdGhl
IGZvbGxvd2luZyBjb25maWd1cmF0aW9uOg0KPiA+ID4gPiANCj4gPiA+ID4gICAgLSBRRU1VIDQu
Mi41MCAobWFjaGluZTogdmlydCkNCj4gPiA+ID4gICAgLSBPcGVuU0JJIHYwLjUtNTENCj4gPiA+
ID4gICAgLSBVLUJvb3QgMjAyMC4wMS1yYzUNCj4gPiA+ID4gICAgLSBncnViIDIuMDQNCj4gPiA+
ID4gICAgLSBsaW51eC1rZXJuZWwgdjUuNA0KPiA+ID4gPiAgICAtIG9wZW5TVVNFLVR1bWJsZXdl
ZWQtMjAxOTExMDMNCj4gPiA+IA0KPiA+ID4gVGhhbmtzIGEgbG90IGZvciB0YWNrbGluZyB0aGlz
IHByb2JsZW0gLSBpdCdzIGJlZW4gb24gdGhlIGJhY2sgYnVybmVyIGZvciB3YXkgdG9vIGxvbmcg
OikuIFVuZm9ydHVuYXRlbHkgdGhpcyBwYXRjaCBzZXQgbG9hZHMgZ3J1YiB2aWEgVUVGSSwgYnV0
IHRoZW4gZG9lcyBub3QgZXhlY3V0ZSBMaW51eCB1c2luZyB0aGUgVUVGSSBwcm90b2NvbC4gV2hp
bGUgdGhhdCdzIGEgbmljZSBoYWNrIGZvciBzdGFydGVycywgaXQgc2V2ZXJlbHkgbGltaXRzIHRo
ZSBleHRlbnNpYmlsaXR5IG9mIHRoZSBib290IGZsb3cgZ29pbmcgZm9yd2FyZC4NCj4gPiA+IA0K
PiA+ID4gSUlSQyBlaXRoZXIgQW51cCBvciBBdGlzaCB3YW50ZWQgdG8gd29yayBvbiBhIFVFRkkg
Ym9vdCBzdHViIGZvciBMaW51eC4gV2UgY291bGQgdGhlbiBqdXN0IHVuaWZ5IHRoZSBBUk0gYW5k
IFJJU0MtViBVRUZJIGJvb3QgcGF0aHMgaW4gZ3J1YiBhbmQgdXNlIHRoYXQgY29tbW9uIGNvZGUg
dG8gcnVuIExpbnV4IHZpYSB0aGUgVUVGSSBzdHViLg0KPiA+ID4gDQo+ID4gPiANCj4gPiBZZXMu
IEkgYW0gd29ya2luZyBvbiBpdC4gSW4gZmFjdCwgSSBnb3QgTGludXgga2VybmVsIGJvb3Rpbmcg
dmlhIGJvb3RlZmkgY29tbWFuZCBsYXN0IHdlZWsuIEkgaGF2ZSB0cmllZCB0byB1c2UgYXMgbXVj
aCBhcyBBUk0gc3R1YiBjb2RlIHBvc3NpYmxlIHdoaWNoIHdpbGwgaGVscCBpbiB1bmlmeWluZyB0
aGVtIGluIGZ1dHVyZS4NCj4gPiANCj4gPiBJIGFtIHlldCB0byBhZGQgVUVGSSBydW4gdGltZSBz
ZXJ2aWNlcy4gQnV0IEkgd2FzIHRoaW5raW5nIHRvIHBvc3QgYSBSRkMgc2VyaWVzIHdpdGggRUZJ
IHN0dWIgY29kZSBmaXJzdCBhbmQgd29yayBvbiBydW4gdGltZSBzZXJ2aWNlcyBhZnRlciB0aGF0
LiBMZXQgbWUga25vdyBpZiB5b3UgdGhpbmsgdGhhdOKAmXMgbm90IGEgZ29vZCBpZGVhLg0KPiAN
Cj4gDQo+IEkgdGhpbmsgdGhhdCdzIGEgZ3JlYXQgaWRlYS4gSXQgd2lsbCBhbHNvIHVuYmxvY2sg
YW55IHdvcmsgdG8gbW92ZSB0aGlzDQo+IHBhdGNoIHRvIGJvb3QgdXNpbmcgdGhlIFVFRkkgcHJv
dG9jb2wuDQo+IA0KPiANCj4gQWxleA0KPiANCg0KSXQncyBhIGh1Z2UgcHJvZ3Jlc3MhIHRoYW5r
IHlvdSBmb3IgbGV0dGluZyBtZSBrbm93IGFib3V0IHRoaXMgZ3JlYXQgbmV3cy4gQlRXLA0KaXQg
c2VlbXMgdGhhdCB1LWJvb3QgdXNlcyBhIHNwZWNpZmljIGFwcHJvYWNoIHRvIHVuYmxvY2sgbm9u
LWJvb3QgaGFydHMgd2hpY2ggYXJlDQpsb29wZWQgYnkgdGhlIHdmaSBjb21tYW5kLiBJIHdvbmRl
ciBpZiB3ZSBoYXZlIGFueSBwbGFuIHRvIG1vdmUgdGhpcyBvcGVyYXRpb24NCnRvIHRoZSBPUyBz
aWRlPyBGb3IgZXhhbXBsZSwgbGV0IG5vbi1ib290IGhhcnRzIGtlZXAgd2FpdGluZyB1bnRpbCBs
aW51eCBrZXJuZWwNCnVuYmxvY2tzIHRoZW0uIEl0IHNlZW1zIHRoYXQgSFNNIChIYXJ0IFN0YXRl
IE1hbmFnbWVudCBFeHRlbnNpb24pIGlzIHN0aWxsIHVuZGVyDQpkZXZlbG9wbWVudCwgd291bGQg
d2UgcmVseSBvbiB0aGlzIGV4dGVuc2lvbiB0byBpbXBsZW1lbnQgQ1BVIG9ubGluZS9vZmZsaW5l
DQpmdW5jdGlvbnMgZm9yIFJJU0MtVj8NCg0KSSByYWlzZSB0aGlzIHF1ZXN0aW9uIGJlY2F1c2Ug
SSB0aGluayBpdCBjb3VsZCBiZSBjb21wbGljYXRlZCBmb3IgZ3J1YiB0byBtYW5hZ2UNCm5vbi1i
b290IGhhcnRzIHdoaWNoIGFyZSBibG9ja2VkIGluIHUtYm9vdCBzdGFnZSBpZiBubyBnZW5lcmFs
IGRhdGEgc3RydWN0dXJlIG9yDQpib290dGltZSBzZXJ2aWNlIHByb3ZpZGVkIGJ5IHRoZSBwcmV2
aW91cyBib290bG9hZGVyIFtlLmcsIHUtYm9vdCBvciBVRUZJIEZXXS4NCk90aGVyd2lzZSB0aGUg
ZWZpLWNhbGwgc3RhcnRfaW1hZ2Ugc2hvdWxkIHNwZWNpZmljYWxseSBoYW5kbGUgaXQgYnV0IHRo
YXQgYWxzbw0KbWVhbnMgVUVGSSBvciBvdGhlciBraW5kcyBvZiBib290bG9hZGVyIG11c3QgZm9s
bG93IGl0IGFzIHdlbGwuDQoNClRoYW5rcyBmb3IgeW91ciBwYXRpZW5jZSwNCkNoZXN0ZXINCg==

