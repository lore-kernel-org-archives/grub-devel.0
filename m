Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a6YOs-0004l8-Lq
	for mharc-grub-devel@gnu.org; Wed, 09 Dec 2015 01:38:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37491)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a6YOp-0004kJ-JQ
	for grub-devel@gnu.org; Wed, 09 Dec 2015 01:38:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a6YOl-0000kV-HN
	for grub-devel@gnu.org; Wed, 09 Dec 2015 01:38:51 -0500
Received: from g9t5008.houston.hp.com ([15.240.92.66]:55982)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a6YOl-0000k4-BZ
	for grub-devel@gnu.org; Wed, 09 Dec 2015 01:38:47 -0500
Received: from G4W6310.americas.hpqcorp.net (g4w6310.houston.hp.com
	[16.210.26.217]) (using TLSv1 with cipher AES128-SHA (128/128 bits))
	(No client certificate requested)
	by g9t5008.houston.hp.com (Postfix) with ESMTPS id 5946E43
	for <grub-devel@gnu.org>; Wed,  9 Dec 2015 06:38:40 +0000 (UTC)
Received: from G4W6305.americas.hpqcorp.net (16.210.26.230) by
	G4W6310.americas.hpqcorp.net (16.210.26.217) with Microsoft SMTP Server
	(TLS) id 14.3.169.1; Wed, 9 Dec 2015 06:37:09 +0000
Received: from G4W3202.americas.hpqcorp.net ([169.254.2.121]) by
	G4W6305.americas.hpqcorp.net ([16.210.26.230]) with mapi id
	14.03.0169.001; Wed, 9 Dec 2015 06:37:09 +0000
From: "Elliott, Robert (Persistent Memory)" <elliott@hpe.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: grub causing NVDIMMs to be treated as normal memory
Thread-Topic: grub causing NVDIMMs to be treated as normal memory
Thread-Index: AdEnEv4ZO4jvy+DnQlWufTVf1E4tUgAnUHKAAAnkrsAACLuxgAADia6AABiULYAADHEZMAAKtRmAAASarWAACmqRAAAnX7xgARQHG8AA+qPzgAAaxO6A
Date: Wed, 9 Dec 2015 06:37:08 +0000
Message-ID: <94D0CD8314A33A4D9D801C0FE68B40295BE8BA9F@G4W3202.americas.hpqcorp.net>
References: <94D0CD8314A33A4D9D801C0FE68B40295BE539AF@G9W0745.americas.hpqcorp.net>
	<5655FFC3.9030603@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE5549A@G9W0745.americas.hpqcorp.net>
	<56567CC3.3040405@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE55713@G9W0745.americas.hpqcorp.net>
	<56573973.9060806@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE56257@G9W0745.americas.hpqcorp.net>
	<5657D4CD.7060205@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE575A4@G9W0745.americas.hpqcorp.net>
	<5658399A.8020101@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE58183@G9W0745.americas.hpqcorp.net>
	<94D0CD8314A33A4D9D801C0FE68B40295BE7E188@G4W3202.americas.hpqcorp.net>
	<5667103F.30304@gmail.com>
In-Reply-To: <5667103F.30304@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [16.216.65.176]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 15.240.92.66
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
X-List-Received-Date: Wed, 09 Dec 2015 06:38:53 -0000

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogZ3J1Yi1kZXZlbC1ib3Vu
Y2VzK2VsbGlvdHQ9aHAuY29tQGdudS5vcmcgW21haWx0bzpncnViLWRldmVsLQ0KPiBib3VuY2Vz
K2VsbGlvdHQ9aHAuY29tQGdudS5vcmddIE9uIEJlaGFsZiBPZiBBbmRyZWkgQm9yemVua292DQo+
IFNlbnQ6IFR1ZXNkYXksIERlY2VtYmVyIDA4LCAyMDE1IDExOjE2IEFNDQo+IFRvOiBncnViLWRl
dmVsQGdudS5vcmcNCj4gU3ViamVjdDogUmU6IGdydWIgY2F1c2luZyBOVkRJTU1zIHRvIGJlIHRy
ZWF0ZWQgYXMgbm9ybWFsIG1lbW9yeQ0KPiANCj4gMDMuMTIuMjAxNSAyMDo1MCwgRWxsaW90dCwg
Um9iZXJ0IChQZXJzaXN0ZW50IE1lbW9yeSkg0L/QuNGI0LXRgjoNCj4gPiBGcm9tIGJkMTMwOThl
ODA0MjI0NDRkNjBlMDhjYjg1NjA5M2JmNjcxZGYyYmYgTW9uIFNlcCAxNyAwMDowMDowMA0KPiAy
MDAxDQo+ID4gRnJvbTogUm9iZXJ0IEVsbGlvdHQgPGVsbGlvdHRAaHBlLmNvbT4NCj4gPiBEYXRl
OiBUaHUsIDMgRGVjIDIwMTUgMTE6Mzg6MzYgLTA2MDANCj4gPiBTdWJqZWN0OiBbUEFUQ0ggMS80
XSBUcmFuc2xhdGUgVUVGSSBwZXJzaXN0ZW50IG1lbW9yeSB0eXBlDQo+ID4gTUlNRS1WZXJzaW9u
OiAxLjANCj4gPiBDb250ZW50LVR5cGU6IHRleHQvcGxhaW47IGNoYXJzZXQ9VVRGLTgNCj4gPiBD
b250ZW50LVRyYW5zZmVyLUVuY29kaW5nOiA4Yml0DQo+ID4NCj4gPiBEZWZpbmUNCj4gPiAqIEdS
VUJfRUZJX1BFUlNJU1RFTlRfTUVNT1JZIChVRUZJIG1lbW9yeSBtYXAgdHlwZSAxNCkgcGVyIFVF
RkkgMi41DQo+ID4gKiBHUlVCX0VGSV9QTUVNIChFODIwIHR5cGUgNykgcGVyIEFDUEkgMy4wDQo+
ID4gKiBHUlVCX0VGSV9QUkFNIChFODIwIHVub2ZmaWNpYWwgdHlwZSAxMikgcGVyIEFDUEkgMy4w
DQo+ID4NCj4gDQo+IFdlbGwsIEFDUEkgdGFsa3MgYWJvdXQgQWRkcmVzc1JhbmdlUGVyc2lzdGVu
dE1lbW9yeSBhbmQgIk9FTQ0KPiBkZWZpbmVkIi4gTGV0J3Mgbm90IGNvbmZ1c2UgZnV0dXJlIGhh
Y2tlcnMuDQo+IA0KPiBHUlVCX01FTU9SWV9QRVJTSVNURU5UDQo+IEdSVUJfTUVNT1JZX1BFUlNJ
U1RFTlRfTEVHQUNZDQo+IA0KPiBtYWtlcyB0aGVtIG9idmlvdXM7IFBNRU0gYW5kIFBSQU0gbm90
LiBOZWl0aGVyIFBNRU0gbm9yIFBSQU0gYXJlDQo+IGZvdW5kIGluIEFDUEkgc3BlYy4NCg0KSSBs
aWtlIHRoYXQuDQoNCj4gPiBhbmQgdHJhbnNsYXRlIEdSVUJfRUZJX1BFUlNJU1RFTlRfTUVNT1JZ
IHRvIEdSVUJfRUZJX1BNRU0gaW4NCj4gPiBncnViX2VmaV9tbWFwX2l0ZXJhdGUoKS4NCj4gPg0K
PiA+IEluY2x1ZGVzDQo+ID4gKiBhZGRpbmcgdGhlIEU4MjAgbmFtZXMgdG8gbHNtbWFwDQo+ID4g
KiBoYW5kbGluZyB0aGUgRTgyMCB0eXBlcyBpbiBtYWtlX2VmaV9tZW10eXBlKCkNCj4gPg0KPiA+
IFN1Z2dlc3RlZC1ieTogVmxhZGltaXIgJ9Cf4oCgLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28N
Cj4gPHBoY29kZXJAZ21haWwuY29tPg0KPiA+IFN1Z2dlc3RlZC1ieTogQW5kcmVpIEJvcnplbmtv
diA8YXJ2aWRqYWFyQGdtYWlsLmNvbT4NCj4gPiAtLS0NCj4gPiAgZ3J1Yi1jb3JlL2NvbW1hbmRz
L2xzbW1hcC5jIHwgIDIgKysNCj4gPiAgZ3J1Yi1jb3JlL21tYXAvZWZpL21tYXAuYyAgIHwgMTEg
KysrKysrKysrKysNCj4gPiAgaW5jbHVkZS9ncnViL2VmaS9hcGkuaCAgICAgIHwgIDEgKw0KPiA+
ICBpbmNsdWRlL2dydWIvbWVtb3J5LmggICAgICAgfCAgMiArKw0KPiA+ICA0IGZpbGVzIGNoYW5n
ZWQsIDE2IGluc2VydGlvbnMoKykNCj4gPg0KPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29t
bWFuZHMvbHNtbWFwLmMgYi9ncnViLQ0KPiBjb3JlL2NvbW1hbmRzL2xzbW1hcC5jDQo+ID4gaW5k
ZXggNGI1MDRmZC4uMWZmNzI3NiAxMDA2NDQNCj4gPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMv
bHNtbWFwLmMNCj4gPiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMvbHNtbWFwLmMNCj4gPiBAQCAt
MzcsNiArMzcsOCBAQCBzdGF0aWMgY29uc3QgY2hhciAqbmFtZXNbXSA9DQo+ID4gICAgICAgICBp
cyByZXF1aXJlZCB0byBzYXZlIGFjY3Jvc3MgaGliZXJuYXRpb25zLiAgKi8NCj4gPiAgICAgIFtH
UlVCX01FTU9SWV9OVlNdID0gTl8oIkFDUEkgbm9uLXZvbGF0aWxlIHN0b3JhZ2UgUkFNIiksDQo+
ID4gICAgICBbR1JVQl9NRU1PUllfQkFEUkFNXSA9IE5fKCJmYXVsdHkgUkFNIChCYWRSQU0pIiks
DQo+ID4gKyAgICBbR1JVQl9NRU1PUllfUE1FTV0gPSBOXygicGVyc2lzdGVudCBtZW1vcnkiKSwN
Cj4gPiArICAgIFtHUlVCX01FTU9SWV9QUkFNXSA9IE5fKCJwZXJzaXN0ZW50IG1lbW9yeSAobGVn
YWN5KSIpLA0KPiANCj4gdmlzdWFsbHkgInBlcnNpc3RlbnQgUkFNIiBhbmQgInBlcnNpc3RlbnQg
UkFNIChsZWdhY3kpIiBhbGlnbnMgYmV0dGVyDQo+IHdpdGggc3Vycm91bmRpbmcgdGV4dC4NCg0K
VGhhdCdkIGJlIE9LLCBzaW5jZSBpdCBpcyBkZWZpbmVkIGFzICJieXRlLWFjY2Vzc2libGUiLCB3
aGljaCBoYXMgDQp0aGUgc2FtZSBtZWFuaW5nIGFzIHRoZSBSIGluIHJhbmRvbSBhY2Nlc3MgbWVt
b3J5Lg0KDQpCYXNlZCBvbiBHb29nbGUgaGl0cywgdGhvdWdoLiBpdCdzIGEgbXVjaCBsZXNzIHBv
cHVsYXIgdGVybToNCiogIlBlcnNpc3RlbnQgbWVtb3J5IiBoYXMgMjI0MDAwIGhpdHMgDQoqICJQ
ZXJzaXN0ZW50IFJBTSIgaGFzIDczODAgaGl0cw0KDQo+IFJlZ2FyZGluZyBlZmllbXUgLSB0aGlz
IGlzIHVzZWQgaW4gb25lIHZlcnkgc3BlY2lmaWMgY2FzZSAtIHRvIGJvb3QNCj4gT1MgWCBrZXJu
ZWwgb3V0IG9mIENTTSBlbXVsYXRpb24uIEl0IGlzIHVubGlrZWx5IHdlJ2xsIHNlZSBwZXJzaXN0
ZW50DQo+IG1lbW9yeSBvbiBhbnkgcGxhdGZvcm0gd2hlcmUgaXQgaXMgc3RpbGwgbmVlZGVkOyBJ
IGRvdWJ0IGFueW9uZSBjYW4NCj4gYWN0dWFsbHkgdGVzdCBpdCwgc28gaXQgaXMgcHJvYmFibHkg
YmV0dGVyIHRvIGxlYXZlIGl0IGFzIGlzLg0KDQpJIGRvbid0IG1pbmQgZHJvcHBpbmcgdGhlIHBl
cnNpc3RlbnQgLT4gcGVyc2lzdGVudCB0cmFuc2xhdGlvbg0KZ2l2ZW4gdGhhdCBsaW1pdGVkIHVz
ZSBjYXNlLiAgSSB0aGluayB3ZSBzaG91bGQgY29udGludWUgdG8gZml4DQp0aGUgc3BlY2lhbCBo
YW5kbGluZyBvZiBNQVhfTUVNT1JZX1RZUEUsIHRob3VnaCwgc2luY2UgdGhlIHZhbHVlDQptYXkg
Y2hhbmdlIG92ZXIgdGltZSwgYW5kIGl0IHdvdWxkbid0IG1ha2Ugc2Vuc2UgZm9yIHRoaXMNCnRy
YW5zbGF0aW9uIHRvIGNoYW5nZS4NCg0KV2hhdCBkbyB5b3UgdGhpbmsgYWJvdXQgdGhlIDIuMDMg
dGFnIGlkZWE/DQoNCkknbGwgcG9zdCBhIHYyIHNlcmllcyB0b21vcnJvdy4NCg0K

