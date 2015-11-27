Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a2CS6-0003vg-Sy
	for mharc-grub-devel@gnu.org; Fri, 27 Nov 2015 01:24:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43393)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a2CS3-0003u9-OC
	for grub-devel@gnu.org; Fri, 27 Nov 2015 01:24:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a2CS0-0007KI-JU
	for grub-devel@gnu.org; Fri, 27 Nov 2015 01:24:11 -0500
Received: from g4t3426.houston.hp.com ([15.201.208.54]:38004)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a2CS0-00079q-FR
	for grub-devel@gnu.org; Fri, 27 Nov 2015 01:24:08 -0500
Received: from G4W6310.americas.hpqcorp.net (g4w6310.houston.hp.com
	[16.210.26.217]) (using TLSv1 with cipher AES128-SHA (128/128 bits))
	(No client certificate requested)
	by g4t3426.houston.hp.com (Postfix) with ESMTPS id 7E30F5C;
	Fri, 27 Nov 2015 06:24:01 +0000 (UTC)
Received: from G9W3614.americas.hpqcorp.net (16.216.186.49) by
	G4W6310.americas.hpqcorp.net (16.210.26.217) with Microsoft SMTP Server
	(TLS) id 14.3.169.1; Fri, 27 Nov 2015 06:22:44 +0000
Received: from G9W0745.americas.hpqcorp.net ([169.254.3.144]) by
	G9W3614.americas.hpqcorp.net ([16.216.186.49]) with mapi id
	14.03.0169.001; Fri, 27 Nov 2015 06:22:44 +0000
From: "Elliott, Robert (Persistent Memory)" <elliott@hpe.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>, The development of GNU GRUB
	<grub-devel@gnu.org>,
	"dan.j.williams@intel.com" <dan.j.williams@intel.com>, 
	"linux-nvdimm@lists.01.org" <linux-nvdimm@lists.01.org>
Subject: RE: grub causing NVDIMMs to be treated as normal memory
Thread-Topic: grub causing NVDIMMs to be treated as normal memory
Thread-Index: AdEnEv4ZO4jvy+DnQlWufTVf1E4tUgAnUHKAAAnkrsAACLuxgAADia6AABiULYAADHEZMAAKtRmAAASarWA=
Date: Fri, 27 Nov 2015 06:22:43 +0000
Message-ID: <94D0CD8314A33A4D9D801C0FE68B40295BE575A4@G9W0745.americas.hpqcorp.net>
References: <94D0CD8314A33A4D9D801C0FE68B40295BE539AF@G9W0745.americas.hpqcorp.net>
	<5655FFC3.9030603@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE5549A@G9W0745.americas.hpqcorp.net>
	<56567CC3.3040405@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE55713@G9W0745.americas.hpqcorp.net>
	<56573973.9060806@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE56257@G9W0745.americas.hpqcorp.net>
	<5657D4CD.7060205@gmail.com>
In-Reply-To: <5657D4CD.7060205@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [16.216.65.178]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 15.201.208.54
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
X-List-Received-Date: Fri, 27 Nov 2015 06:24:12 -0000

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogQW5kcmVpIEJvcnplbmtv
diBbbWFpbHRvOmFydmlkamFhckBnbWFpbC5jb21dDQo+IFNlbnQ6IFRodXJzZGF5LCBOb3ZlbWJl
ciAyNiwgMjAxNSA5OjU4IFBNDQo+IFRvOiBFbGxpb3R0LCBSb2JlcnQgKFBlcnNpc3RlbnQgTWVt
b3J5KSA8ZWxsaW90dEBocGUuY29tPjsgVGhlDQo+IGRldmVsb3BtZW50IG9mIEdOVSBHUlVCIDxn
cnViLWRldmVsQGdudS5vcmc+Ow0KPiBkYW4uai53aWxsaWFtc0BpbnRlbC5jb207IGxpbnV4LW52
ZGltbUBsaXN0cy4wMS5vcmcNCj4gU3ViamVjdDogUmU6IGdydWIgY2F1c2luZyBOVkRJTU1zIHRv
IGJlIHRyZWF0ZWQgYXMgbm9ybWFsIG1lbW9yeQ0KPiANCj4gMjcuMTEuMjAxNSAwMjoyNCwgRWxs
aW90dCwgUm9iZXJ0IChQZXJzaXN0ZW50IE1lbW9yeSkg0L/QuNGI0LXRgjoNCj4gPg0KLi4uDQo+
ID4gTm90ZSAoYSk6IFRoZSAwODggYW5kIDE0OCByYW5nZXMgd2VyZSBtZXJnZWQgaW50byB0aGUN
Cj4gPiAwMTAgYW5kIDBjOCB1c2FibGUgcmFuZ2VzLCBhcyBleHBlY3RlZCBmb3IgdGhpcyBleHBl
cmltZW50Lg0KPiA+DQo+ID4gVGhlIE5WRElNTSBkcml2ZXJzIGluIHRoZSBrZXJuZWwgZG9uJ3Qg
bG9hZCAobm1lbSBkZXZpY2VzIGxvYWQsDQo+ID4gYnV0IG5hbWVzcGFjZXMgZmFpbCBhbmQgbm8g
cG1lbSBkZXZpY2VzIHNob3cgdXApOg0KLi4uDQo+ID4gVGhhdCBzaG93cyB1cCBhcyBub3JtYWwg
bWVtb3J5IGluIC9wcm9jL2lvbWVtIGFuZCBlbHNld2hlcmU6DQo+ID4gMTAwMDAwMDAwLTFhN2Zm
ZmZmZmYgOiBTeXN0ZW0gUkFNDQo+ID4NCj4gDQo+IE1heSBiZSBpdCBpcyB0b28gZWFybHkgaW4g
dGhlIG1vcm5pbmcsIGJ1dCBjb3VsZCB5b3UgZXhwbGFpbiB3aGV0aGVyDQo+IHRoZSB0ZXN0IG91
dGNvbWUgY29uZmlybXMgdGhlIHBhdGNoIHdvcmtlZCBvciBub3Q/IDopDQoNClllcywgdGhhdCBh
bGwgd29ya2VkIGFzIGV4cGVjdGVkLiAgVGhpcyBkZXNjcmlwdGlvbiB3YXMgbW9yZQ0KZm9yIHRo
ZSBsaW51eC1udmRpbW0gZm9sa3MgKHRyeWluZyB0byB1bmRlcnN0YW5kIHRoZSBpbXBhY3Qgb2YN
CnRoZSBpc3N1ZSkuDQoNCj4gPiBOb3RlIChiKTogVGhlIGludGVybmFsIEdSVUJfTUVNT1JZX0NP
REUgKDIwKSB2YWx1ZSBpcw0KPiA+IGxlYWtpbmcgdGhyb3VnaCB0byB0aGUgRTgyMCB0YWJsZS4N
Cj4gPg0KPiA+IFRoYXQgYXBwZWFycyB0byBiZSBmcm9tIHRoaXMgcGF0Y2ggb24gMjAxMy0xMC0x
NDoNCj4gPiAJNmRlOWVlODYgUGFzcy10aHJvdWdoIHVua25vd24gRTgyMCB0eXBlcw0KPiANCj4g
SWYgd2UgYXJlIGRpc2N1c3NpbmcgQUNQSSA2LjAgc3lzdGVtcyBoZXJlLCBpdCBleHBsaWNpdGx5
IHNheXMgdGhhdA0KPiB2YWx1ZXMgYWJvdmUgMTIgc2hvdWxkIGJlIHRyZWF0ZWQgYXMgcmVzZXJ2
ZWQuIERvZXMgaXQgY2F1c2UNCj4gcHJvYmxlbXM/DQoNCkFsbCB1bmRlZmluZWQgdmFsdWVzIGFy
ZSByZXNlcnZlZCBmb3IgZnV0dXJlIHN0YW5kYXJkaXphdGlvbjsNCnRoZSBtZWFuaW5nIHRoZXkg
bWlnaHQgaGF2ZSBpbiB0aGUgZnV0dXJlIGlzIHVucHJlZGljdGFibGUuDQoNClNvZnR3YXJlIGNv
bXBhdGlibGUgd2l0aCBBQ1BJIDYuMCBpcyBzdXBwb3NlZCB0byB0cmVhdCB0aGVtIGFzDQpyZXNl
cnZlZCwgYnV0IHNvZnR3YXJlIGNvbXBhdGlibGUgd2l0aCBhIGZ1dHVyZSB2ZXJzaW9uIG9mIEFD
UEkNCm1pZ2h0IGludGVycHJldCB0aGVtIGFzIGhhdmluZyBzb21lIGRpZmZlcmVudCBtZWFuaW5n
IHRoYXQgaXNuJ3QNCmNvbXBhdGlibGUgd2l0aCBHUlVCX01FTU9SWV9DT0RFLg0KDQpTb21lIGNv
bXBhbmllcyB1c2VkIGU4MjAgdHlwZSAxMiB0byBtZWFuIHBlcnNpc3RlbnQgbWVtb3J5IHdpdGhv
dXQNCmdldHRpbmcgdGhhdCBhc3NpZ25lZCBieSB0aGUgQUNQSSBXRywgc28gdGhhdCB2YWx1ZSB3
YXMNCmNvbnRhbWluYXRlZC4gIFdlIHNob3VsZCBwcm9iYWJseSBtYXJrIDIwIGFzIGNvbnRhbWlu
YXRlZCB0b28sIA0KZ2l2ZW4gdGhpcyBpc3N1ZS4NCg0KDQo=

