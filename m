Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a1kCL-0004mH-OP
	for mharc-grub-devel@gnu.org; Wed, 25 Nov 2015 19:14:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56927)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a1kCJ-0004mA-R1
	for grub-devel@gnu.org; Wed, 25 Nov 2015 19:14:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a1kCG-0003kg-Jx
	for grub-devel@gnu.org; Wed, 25 Nov 2015 19:14:03 -0500
Received: from g9t5008.houston.hp.com ([15.240.92.66]:60659)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a1kCG-0003jH-DN
	for grub-devel@gnu.org; Wed, 25 Nov 2015 19:14:00 -0500
Received: from G9W0364.americas.hpqcorp.net (g9w0364.houston.hp.com
	[16.216.193.45]) (using TLSv1 with cipher AES128-SHA (128/128 bits))
	(No client certificate requested)
	by g9t5008.houston.hp.com (Postfix) with ESMTPS id DCA2F62;
	Thu, 26 Nov 2015 00:13:53 +0000 (UTC)
Received: from G4W6301.americas.hpqcorp.net (16.210.26.226) by
	G9W0364.americas.hpqcorp.net (16.216.193.45) with Microsoft SMTP Server
	(TLS) id 14.3.169.1; Thu, 26 Nov 2015 00:12:10 +0000
Received: from G9W0745.americas.hpqcorp.net ([169.254.3.144]) by
	G4W6301.americas.hpqcorp.net ([16.210.26.226]) with mapi id
	14.03.0169.001; Thu, 26 Nov 2015 00:12:10 +0000
From: "Elliott, Robert (Persistent Memory)" <elliott@hpe.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>, The development of GNU GRUB
	<grub-devel@gnu.org>,
	"dan.j.williams@intel.com" <dan.j.williams@intel.com>, 
	"linux-nvdimm@lists.01.org" <linux-nvdimm@lists.01.org>
Subject: RE: grub causing NVDIMMs to be treated as normal memory
Thread-Topic: grub causing NVDIMMs to be treated as normal memory
Thread-Index: AdEnEv4ZO4jvy+DnQlWufTVf1E4tUgAnUHKAAAnkrsA=
Date: Thu, 26 Nov 2015 00:12:09 +0000
Message-ID: <94D0CD8314A33A4D9D801C0FE68B40295BE5549A@G9W0745.americas.hpqcorp.net>
References: <94D0CD8314A33A4D9D801C0FE68B40295BE539AF@G9W0745.americas.hpqcorp.net>
	<5655FFC3.9030603@gmail.com>
In-Reply-To: <5655FFC3.9030603@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [16.210.48.36]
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
X-List-Received-Date: Thu, 26 Nov 2015 00:14:05 -0000

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTGludXgtbnZkaW1tIFtt
YWlsdG86bGludXgtbnZkaW1tLWJvdW5jZXNAbGlzdHMuMDEub3JnXSBPbg0KPiBCZWhhbGYgT2Yg
QW5kcmVpIEJvcnplbmtvdg0KPiBTZW50OiBXZWRuZXNkYXksIE5vdmVtYmVyIDI1LCAyMDE1IDEy
OjM3IFBNDQo+IFRvOiBUaGUgZGV2ZWxvcG1lbnQgb2YgR05VIEdSVUIgPGdydWItZGV2ZWxAZ251
Lm9yZz47DQo+IGRhbi5qLndpbGxpYW1zQGludGVsLmNvbTsgbGludXgtbnZkaW1tQGxpc3RzLjAx
Lm9yZw0KPiBTdWJqZWN0OiBSZTogZ3J1YiBjYXVzaW5nIE5WRElNTXMgdG8gYmUgdHJlYXRlZCBh
cyBub3JtYWwgbWVtb3J5DQo+IA0KPiAyNS4xMS4yMDE1IDAyOjUyLCBFbGxpb3R0LCBSb2JlcnQg
KFBlcnNpc3RlbnQgTWVtb3J5KSDQv9C40YjQtdGCOg0KPiA+IFdlJ3ZlIG5vdGljZWQgdGhhdCBz
b21lIGNvbWJpbmF0aW9ucyBvZiBncnViIGFuZCBvbGQgbGludXgga2VybmVscw0KPiA+DQo+ID4g
ZW5kIHVwIGludGVycHJldGluZyB0aGUgVUVGSSBtZW1vcnkgbWFwIEVmaVBlcnNpc3RlbnRNZW1v
cnkgdHlwZSAxNA0KPiA+IChmb3JtZXJseSBhIHJlc2VydmVkIHZhbHVlKSBhcyByZWd1bGFyIG1l
bW9yeSBpbiB0aGUgbGludXggZTgyMA0KPiA+IHRhYmxlLCBjYXVzaW5nIHNpbGVudCBkYXRhIGNv
cnJ1cHRpb24gb24gdGhlIE5WRElNTXMuICBUaGF0IG9jY3Vycw0KPiA+IGV2ZW4gdGhvdWdoIGdy
dWIgcHJpbnRzIHRoaXMgbWVzc2FnZSBzdWdnZXN0aW5nIGV2ZXJ5dGhpbmcgaXMgc2FmZToNCj4g
Pg0KPiA+ICAgICBVbmtub3duIG1lbW9yeSB0eXBlIDE0LCBjb25zaWRlcmluZyByZXNlcnZlZA0K
PiA+DQo+ID4NCj4gPg0KPiA+IEluIGJyb2tlbiB2ZXJzaW9ucyBvZiBncnViLCB0aGUgY29kZSBw
YXJzaW5nIHRoZSBVRUZJIG1lbW9yeSBtYXANCj4gPiBoYXMgYSAiZGVmYXVsdCIgY2FzZSB0aGF0
IGZhbGxzIHRocm91Z2ggdG8gdGhlDQo+ID4NCj4gPiBHUlVCX0VGSV9CT09UX1NFUlZJQ0VTX0RB
VEEgY2FzZSwgd2hpY2ggbWFya3MgdGhlIG1lbW9yeSByYW5nZQ0KPiA+IGFzIEdSVUJfTUVNT1JZ
X0FWQUlMQUJMRSBhbmQgZW5kcyB1cCBpbiBlODIwIGFzIHJlZ3VsYXIgbWVtb3J5Lg0KPiANCj4g
Q291bGQgeW91IHRlc3QgaWYgYXR0YWNoZWQgcGF0Y2ggd29ya3MgZm9yIHlvdSAoY29tcGlsZSB0
ZXN0ZWQpPw0KDQpUaGFua3MuDQoNCkkgdGhpbmsgSSBmaW5hbGx5IGdvdCB0aGF0IHRvIGNvbXBp
bGUgd2l0aA0KICAgIGNvbmZpZ3VyZSAtLXdpdGgtcGxhdGZvcm09ZWZpDQogICAgbWFrZQ0KDQpi
dXQgaGF2ZSBubyBjbHVlIGhvdyB0byBpbnN0YWxsIGl0IGFuZCB0cnkgaXQgb3V0LiAgSSdtIHVz
aW5nIGENCmZlZG9yYTIyIHN5c3RlbSwgd2hpY2ggaGFzIGl0cyBvd24gL3NiaW4vZ3J1YjItaW5z
dGFsbC4gIEkgDQpkb24ndCB1bmRlcnN0YW5kIGhvdyB0aGF0IGRpZmZlcnMgZnJvbSB0aGUgZ3J1
Yi1pbnN0YWxsIGluIHRoZQ0KYnVpbGQgZGlyZWN0b3J5IG9yIGhvdyB0byBnZXQgZWl0aGVyIG9m
IHRoZW0gdG8gd29yay4NCg0KQW55d2F5LCB3ZSBzaG91bGQgY3JlYXRlIGFub3RoZXIgcGF0Y2gg
dGhhdCBkb2VzOg0KKiAjZGVmaW5lIEdSVUJfRUZJX1BFUlNJU1RFTlRfTUVNT1JZIDE0CXBlciBV
RUZJIDIuNQ0KKiAjZGVmaW5lIEdSVUJfRTgyMF9QRVJTSVNURU5UX01FTU9SWSA3CXBlciBBQ1BJ
IDYuMA0KKiBhZGQgYSBHUlVCX01FTU9SWV9QTUVNIGVudW0NCiogbWFwIEdSVUJfRUZJX1BFUlNJ
U1RFTlRfTUVNT1JZIC0+IEdSVU1fUE1FTU9SWV9NRU0gDQogIC0+IEdSVUJfRTgyMF9QRVJTSVNU
RU5UX01FTU9SWSBwZXIgQUNQSSA2LjANCg0KdG8gZXhwbGljaXRseSBoYW5kbGUgdGhlIG5ldyB0
eXBlcyAoaW4gYWRkaXRpb24gdG8gaGFuZGxpbmcNCnVua25vd24gdmFsdWVzIGNvcnJlY3RseSku
DQoNCg0KLS0tDQpSb2JlcnQgRWxsaW90dCwgSFBFIFBlcnNpc3RlbnQgTWVtb3J5DQoNCg==

