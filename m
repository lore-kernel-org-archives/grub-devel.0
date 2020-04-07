Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLrB4-0007zb-Uy
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2020 12:34:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52060)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zide.chen@intel.com>) id 1jLrB0-0007sp-I9
 for grub-devel@gnu.org; Tue, 07 Apr 2020 12:34:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <zide.chen@intel.com>) id 1jLrAx-0002c0-6I
 for grub-devel@gnu.org; Tue, 07 Apr 2020 12:34:12 -0400
Received: from mga05.intel.com ([192.55.52.43]:19053)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <zide.chen@intel.com>) id 1jLrAw-0002N4-Tw
 for grub-devel@gnu.org; Tue, 07 Apr 2020 12:34:11 -0400
IronPort-SDR: 9ruiOa0o9w/Bcg/XtHMaDtBqtze/GY+G2QUlMj9UwY8c3Z7S23DUKLvYEXiVumBaQc2rBfVTW0
 oLgRrlqchs8A==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from orsmga002.jf.intel.com ([10.7.209.21])
 by fmsmga105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Apr 2020 09:34:06 -0700
IronPort-SDR: 4pKeKDfpHrgVIG9h82O7np9h0S2MdpZuLNyTFurzHCGKz8Irg8p5uuRGNNw6RT1XrF5hC5pFOG
 NVs3P9Bvqe7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.72,355,1580803200"; d="scan'208";a="269478962"
Received: from orsmsx105.amr.corp.intel.com ([10.22.225.132])
 by orsmga002.jf.intel.com with ESMTP; 07 Apr 2020 09:34:06 -0700
Received: from orsmsx102.amr.corp.intel.com ([169.254.3.165]) by
 ORSMSX105.amr.corp.intel.com ([169.254.2.72]) with mapi id 14.03.0439.000;
 Tue, 7 Apr 2020 09:34:06 -0700
From: "Chen, Zide" <zide.chen@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, Paul Menzel
 <pmenzel@molgen.mpg.de>
Subject: RE: [PATCHv2] multiboot2: enable quirk-modules-after-kernel
Thread-Topic: [PATCHv2] multiboot2: enable quirk-modules-after-kernel
Thread-Index: AQHWDFXnIsUsZEELaEq5/KdMc9RZwahszcrwgABbGFA=
Date: Tue, 7 Apr 2020 16:34:05 +0000
Message-ID: <636297D5EBADD745BF4BDD83AA58243931FCB644@ORSMSX102.amr.corp.intel.com>
References: <20200403073539.110-1-zide.chen@intel.com>
 <30c37fec-cefb-80f7-6177-8fb6d758ea80@molgen.mpg.de>
 <636297D5EBADD745BF4BDD83AA58243931FCAD04@ORSMSX102.amr.corp.intel.com>
In-Reply-To: <636297D5EBADD745BF4BDD83AA58243931FCAD04@ORSMSX102.amr.corp.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
dlp-product: dlpe-windows
dlp-version: 11.2.0.6
dlp-reaction: no-action
x-originating-ip: [10.22.254.140]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: FreeBSD 9.x [fuzzy]
X-Received-From: 192.55.52.43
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
X-List-Received-Date: Tue, 07 Apr 2020 16:34:17 -0000

SGkgUGF1bCwNCg0KSSBpbnN0YWxsZWQgVk1XYXJlIEVTWGksIGJ1dCByZWFsaXplZCB0aGF0IGl0
J3Mgbm90IGJvb3RlZCBieSBHUlVCLg0KDQpJIGhhdmUgdGVzdGVkIG9uIGEgS2FieUxha2UgTlVD
LCB1c2luZyBNdWx0aWJvb3QyIHRvIGxvYWQgQUNSTiBoeXBlcnZpc29yLCBhbmQgY29uZmlybWVk
IHRoYXQgZWl0aGVyIHRoZSBPUyBrZXJuZWwgaXMgYW4gRUxGIG9yIHJhdyBiaW5hcnksIHdpdGgg
dGhpcyBwYXRjaCwgZ3J1Yl9jbWRfbW9kdWxlICgpIGNhbGN1bGF0ZXMgdGhlIGxvd2VzdF9hZGRy
IGNvcnJlY3RseSBhbmQgYWxsb2NhdGVzIGhpZ2hlciBhZGRyZXNzIGZvciBtb2R1bGVzIGFzIGV4
cGVjdGVkOg0KDQogICAgZXJyID0gZ3J1Yl9yZWxvY2F0b3JfYWxsb2NfY2h1bmtfYWxpZ24gKEdS
VUJfTVVMVElCT09UIChyZWxvY2F0b3IpLCAmY2gsDQogICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIGxvd2VzdF9hZGRyLCAoMHhmZmZmZmZmZiAtIHNpemUpICsgMSwN
CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2l6ZSwgTVVMVElC
T09UX01PRF9BTElHTiwNCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgR1JVQl9SRUxPQ0FUT1JfUFJFRkVSRU5DRV9OT05FLCAxKTsNCg0KVGhpcyBwYXRjaCBpcyBz
dXBwb3NlZCB0byBoYXZlIG5vIGltcGFjdCB0byBleGlzdGluZyBNdWx0aWJvb3QsIGFuZCBJIGhh
dmUgcGxheWVkIG9uIE11bHRpYm9vdCBmb3Igc2FuaXR5IHRlc3RzIGFzIHdlbGwuDQoNCkJlc3Qg
UmVnYXJkcywNClppZGUNCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBH
cnViLWRldmVsIDxncnViLWRldmVsLWJvdW5jZXMremlkZS5jaGVuPWludGVsLmNvbUBnbnUub3Jn
PiBPbiBCZWhhbGYgT2YgQ2hlbiwgWmlkZQ0KPiBTZW50OiBNb25kYXksIEFwcmlsIDYsIDIwMjAg
NTo0MSBQTQ0KPiBUbzogUGF1bCBNZW56ZWwgPHBtZW56ZWxAbW9sZ2VuLm1wZy5kZT4NCj4gQ2M6
IFRoZSBkZXZlbG9wbWVudCBvZiBHTlUgR1JVQiA8Z3J1Yi1kZXZlbEBnbnUub3JnPg0KPiBTdWJq
ZWN0OiBSRTogW1BBVENIdjJdIG11bHRpYm9vdDI6IGVuYWJsZSBxdWlyay1tb2R1bGVzLWFmdGVy
LWtlcm5lbA0KPiANCj4gSGkgUGF1bCwNCj4gDQo+IFRoYW5rIHlvdSB2ZXJ5IG11Y2ggZm9yIHlv
dXIgY29tbWVudHMhIFdpbGwgcmV2aXNlIHRoZSBjb21taXQgbWVzc2FnZXMgYmFzZSBvbiB5b3Vy
IGNvbW1lbnRzLg0KPiBJIGhhdmUgdGVzdGVkIG9uIFZpcnR1YWxCb3ggYnV0IHdpbGwgdGVzdCBv
biBWTVdhcmUgYmVmb3JlIHNlbmRpbmcgb3V0IFYzLg0KPiANCj4gQmVzdCBSZWdhcmRzLA0KPiBa
aWRlDQo+IA0KPiA+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+ID4gRnJvbTogUGF1bCBN
ZW56ZWwgPHBtZW56ZWxAbW9sZ2VuLm1wZy5kZT4NCj4gPiBTZW50OiBNb25kYXksIEFwcmlsIDYs
IDIwMjAgMTo1NyBQTQ0KPiA+IFRvOiBDaGVuLCBaaWRlIDx6aWRlLmNoZW5AaW50ZWwuY29tPg0K
PiA+IENjOiBUaGUgZGV2ZWxvcG1lbnQgb2YgR05VIEdSVUIgPGdydWItZGV2ZWxAZ251Lm9yZz4N
Cj4gPiBTdWJqZWN0OiBSZTogW1BBVENIdjJdIG11bHRpYm9vdDI6IGVuYWJsZSBxdWlyay1tb2R1
bGVzLWFmdGVyLWtlcm5lbA0KPiA+DQo+ID4gRGVhciBaaWRlLA0KPiA+DQo+ID4NCj4gPiBUaGFu
ayB5b3UgZm9yIHBvc3RpbmcgdmVyc2lvbiAyIG9mIHlvdXIgcGF0Y2guIChQbGVhc2UgYWRkIHYy
IHRvIHRoZQ0KPiA+IHBhdGNoIHRhZyBuZXh0IHRpbWUuKQ0KPiA+DQo+ID4gTWF5YmUgdXNlIHRo
ZSBjb21taXQgbWVzc2FnZSBzdW1tYXJ5IGJlbG93Lg0KPiA+DQo+ID4gPiBtdWx0aWJvb3QyOiBJ
bXBsZW1lbnQgcXVpcmstbW9kdWxlcy1hZnRlci1rZXJuZWwNCj4gPg0KPiA+IEFtIDAzLjA0LjIw
IHVtIDA5OjM1IHNjaHJpZWIgWmlkZSBDaGVuOg0KPiA+ID4gSW4gbXVsdGlib290MiwgY3VycmVu
dGx5IHRoZXJlIGlzIG5vIHdheSB0byBjb250cm9sIHdoZXJlIHRvIGxvYWQgdGhlDQo+ID4NCj4g
PiBNYXliZSBzdGFydCB3aXRoOiBJbiBjb250cmFzdCB0byBNdWxpdGJvb3QgKHYxKSwgaW4gTXVs
aXRib290IDIsIHRoZXJlDQo+ID4gaXMgY3VycmVudGx5IOKApg0KPiA+DQo+ID4gPiBtb2R1bGVz
LiBJbiBjYXNlIG9mIHVzZXIgd2FudHMgdG8gcmVzZXJ2ZSBsb3cgYWRkcmVzcyBmb3IgcGFydGlj
dWxhcg0KPiA+ID4gdXNhZ2UsIHRoaXMgcXVpcmsgaXMgdXNlZnVsIHRvIGxvYWQgdGhlIG1vZHVs
ZXMgdG8gaGlnaGVyIGFkZHJlc3MuDQo+ID4gPg0KPiA+ID4gVGhpcyBwYXRjaCBtYWtlcyB0aGUg
cXVpcmsgdG8gbXVsdGlib290MiBieToNCj4gPg0KPiA+IFNvLCBpbXBsZW1lbnQgdGhlIHF1aXJr
IHF1aXJrLW1vZHVsZXMtYWZ0ZXIta2VybmVsIHRvIGxvYWQgbW9kdWxlcyBhZnRlcg0KPiA+IHRo
ZSBrZXJuZWwgZm9yIE11bHRpYm9vdCAyIGJ5IHJldXNpbmcgdGhlIGltcGxlbWVudGF0aW9uIGZv
ciBNdWx0aWJvb3QgKHYxKS4NCj4gPg0KPiA+ID4gLSByZW1vdmUgImlmbmRlZiBHUlVCX1VTRV9N
VUxUSUJPT1QyIiB0aGF0IGlzIHJlbGF0ZWQgdG8gdGhpcyBsb2dpYy4NCj4gPiA+IC0gZGVmaW5l
IHNlcGFyYXRlIHZhcmlhYmxlcyBmb3IgYm90aCBtdWx0aWJvb3QgYW5kIG11bHRpYm9vdDIsIGUu
Zy4NCj4gPiA+ICAgIGdydWJfbXVsdGlib290X3F1aXJrcywgaGlnaGVzdF9sb2FkLCBldGMuDQo+
ID4gPiAtIGluIGdydWJfbXVsdGlib290Ml9sb2FkKCk6IGNhbGN1bGF0ZSB0aGUgaGlnaGVzdCBs
b2FkIGFkZHJlc3Mgb2YgcmF3DQo+ID4gPiAgICBpbWFnZSBhbmQgYXNzaWduIGl0IHRvIGdydWJf
bXVsdGlib290Ml9oaWdoZXN0X2xvYWQuDQo+ID4gPiAtIHRoZSBleGlzdGluZyBjb2RlIGluIG11
bHRpYm9vdF9lbGZ4eC5jIGlzIGFibGUgdG8gY2FsY3VsYXRlIHRoZQ0KPiA+ID4gICAgaGlnaGVz
dF9sb2FkIGZvciBtdXRpYm9vdDIgYWxyZWFkeS4NCj4gPiA+DQo+ID4gPiBBdCB0aGUgZW5kLCB0
aGUgYWRqdXN0ZWQgR1JVQl9NVUxUSUJPT1QoaGlnaGVzdF9sb2FkKSBpcyB1c2VkIGFzIHRoZQ0K
PiA+ID4gbG93ZXN0IGFkZHJlc3MgdG8gYWxsb2NhdGUgbWVtb3J5IGZvciBsb2FkaW5nIG1vZHVs
ZXMuDQo+ID4NCj4gPiBUZXN0ZWQgd2l0aCBWTXdhcmUuIDstKQ0KPiANCj4gX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18NCj4gR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QNCj4gR3J1Yi1kZXZlbEBnbnUub3JnDQo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwNCg==

