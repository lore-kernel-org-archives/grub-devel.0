Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aA5J3-0006dz-Fy
	for mharc-grub-devel@gnu.org; Fri, 18 Dec 2015 19:23:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41141)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1aA5J0-0006cs-K4
	for grub-devel@gnu.org; Fri, 18 Dec 2015 19:23:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1aA5Ix-000872-Bh
	for grub-devel@gnu.org; Fri, 18 Dec 2015 19:23:26 -0500
Received: from g9t5009.houston.hp.com ([15.240.92.67]:34647)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1aA5Ix-00082D-7K
	for grub-devel@gnu.org; Fri, 18 Dec 2015 19:23:23 -0500
Received: from G4W9120.americas.hpqcorp.net (g4w9120.houston.hp.com
	[16.210.21.15]) (using TLSv1.2 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by g9t5009.houston.hp.com (Postfix) with ESMTPS id 5990A43
	for <grub-devel@gnu.org>; Sat, 19 Dec 2015 00:23:15 +0000 (UTC)
Received: from G4W9120.americas.hpqcorp.net (2002:10eb:26f0::10eb:26f0) by
	G4W9120.americas.hpqcorp.net (2002:10eb:26f0::10eb:26f0) with Microsoft
	SMTP Server (TLS) id 15.0.1076.9; Sat, 19 Dec 2015 00:22:18 +0000
Received: from G4W6306.americas.hpqcorp.net (16.210.26.231) by
	G4W9120.americas.hpqcorp.net (16.210.21.15) with Microsoft SMTP Server
	(TLS)
	id 15.0.1076.9 via Frontend Transport; Sat, 19 Dec 2015 00:22:18 +0000
Received: from G9W0745.americas.hpqcorp.net ([169.254.3.144]) by
	G4W6306.americas.hpqcorp.net ([16.210.26.231]) with mapi id
	14.03.0169.001; Sat, 19 Dec 2015 00:22:18 +0000
From: "Elliott, Robert (Persistent Memory)" <elliott@hpe.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: [PATCH v2] lsefimmap: support persistent memory and other UEFI
	2.5 features
Thread-Topic: [PATCH v2] lsefimmap: support persistent memory and other UEFI
	2.5 features
Thread-Index: AQHROPcb/Z9WFjW+BEmaK8rpAxXFI57Pg+ZQ
Date: Sat, 19 Dec 2015 00:22:17 +0000
Message-ID: <94D0CD8314A33A4D9D801C0FE68B40295BEC2A30@G9W0745.americas.hpqcorp.net>
References: <1450371212-5097-1-git-send-email-elliott@hpe.com>
	<5672F991.2000002@gmail.com>
In-Reply-To: <5672F991.2000002@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [16.210.48.36]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 15.240.92.67
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 19 Dec 2015 00:23:27 -0000

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IGdydWItZGV2ZWwtYm91bmNl
cytlbGxpb3R0PWhwLmNvbUBnbnUub3JnIFttYWlsdG86Z3J1Yi1kZXZlbC0NCj4gYm91bmNlcytl
bGxpb3R0PWhwLmNvbUBnbnUub3JnXSBPbiBCZWhhbGYgT2YgQW5kcmVpIEJvcnplbmtvdg0KPiBT
ZW50OiBUaHVyc2RheSwgRGVjZW1iZXIgMTcsIDIwMTUgMTI6MDYgUE0NCj4gVG86IGdydWItZGV2
ZWxAZ251Lm9yZw0KPiBTdWJqZWN0OiBSZTogW1BBVENIIHYyXSBsc2VmaW1tYXA6IHN1cHBvcnQg
cGVyc2lzdGVudCBtZW1vcnkgYW5kIG90aGVyDQo+IFVFRkkgMi41IGZlYXR1cmVzDQo+IA0KPiA+
IDIuIERlY29kZSB0aGUgbWVtb3J5IGF0dHJpYnV0ZXMgdGhhdCB3ZXJlIGFkZGVkIGluIFVFRkkg
Mi41Og0KPiA+ICogTlYgKG5vbi12b2xhdGlsZSkNCj4gDQo+IE91dCBvZiBjdXJpb3NpdHkgLSB3
aGF0IGlzIHRoZSBkaWZmZXJlbmNlIGJldHdlZW4gdGhpcyBhbmQgcGVyc2lzdGVudD8NCj4gVGhl
eSBzb3VuZCBtb3N0bHkgdGhlIHNhbWUgdG8gbWUuDQoNCkdvb2QgcXVlc3Rpb24sIGFuZCBvbmUg
dGhhdCB3ZSd2ZSBiZWVuIHJldmlzaXRpbmcgYXMgd2UgcG9uZGVyDQp3YXlzIHRvIHdvcmthcm91
bmQgdGhlIGJ1ZyBpbiBncnViLTIuMDAgdG8gMi4wMiB0aGF0IG1hcHBlZA0KRWZpUGVyc2lzdGVu
dE1lbW9yeSAodHlwZSAxNCkgaW50byBFODIwIEFkZHJlc3NSYW5nZU1lbW9yeQ0KKHR5cGUgMSku
DQoNCk9uZSBkaWZmZXJlbmNlIGlzIHRoYXQgdGhlIE5WIGF0dHJpYnV0ZSBjYW4gYmUgcmVwb3J0
ZWQgd2l0aA0KYW55IHR5cGUuICBJdCBjb3VsZCBiZSByZXBvcnRlZCB3aXRoIEVmaUNvbnZlbnRp
b25hbE1lbW9yeSwNCkVmaVJlc2VydmVkTWVtb3J5VHlwZSwgRWZpUGFsQ29kZSwgZXRjLg0KDQpG
b3IgZXhhbXBsZSwgdGhlIE5WIGF0dHJpYnV0ZSBjb3VsZCBiZSBkZWZpbmVkIGFzIG1lYW5pbmcg
dGhhdCANCnRoZSBPUyBzaG91bGQgbm90IHNhdmUgYW5kIHJlc3RvcmUgdGhhdCByZWdpb24gZHVy
aW5nIHRoZSBTNA0Kc2xlZXAgc3RhdGUsIGV2ZW4gaWYgaXQncyBhIHJlZ2lvbiBsaWtlIEVmaUNv
bnZlbnRpb25hbE1lbW9yeQ0KZm9yIHdoaWNoIHRoYXQgaXMgbm9ybWFsbHkgcmVxdWlyZWQsIGJl
Y2F1c2UgaGFyZHdhcmUgYWxyZWFkeQ0KZG9lcyBzbyAoaXQncyBub3QgZGVmaW5lZCB0aGF0IHdh
eSB5ZXQsIGJ1dCBjb3VsZCBiZSkuDQoNCldlJ3JlIGNvbnRlbXBsYXRpbmcgcmVwb3J0aW5nIHBl
cnNpc3RlbnQgbWVtb3J5IGFzOg0KICAgIEVmaVJlc2VydmVkTWVtb3J5VHlwZSB3aXRoIHRoZSBO
ViBhdHRyaWJ1dGUNCnJhdGhlciB0aGFuIEVmaVBlcnNpc3RlbnRNZW1vcnksIHdoaWNoIGFwcGVh
cnMgc2FmZSBmb3IgDQphbGwgdmVyc2lvbnMgb2YgZ3J1Yi4NCg0KLS0tDQpSb2JlcnQgRWxsaW90
dCwgSFBFIFBlcnNpc3RlbnQgTWVtb3J5DQoNCg==

