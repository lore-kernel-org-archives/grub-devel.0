Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jPBue-0001hb-Rq
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 17:19:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38224)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zide.chen@intel.com>) id 1jPBuY-0001f6-R4
 for grub-devel@gnu.org; Thu, 16 Apr 2020 17:19:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <zide.chen@intel.com>) id 1jPBuX-0004Iy-0H
 for grub-devel@gnu.org; Thu, 16 Apr 2020 17:19:02 -0400
Received: from mga06.intel.com ([134.134.136.31]:29976)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <zide.chen@intel.com>) id 1jPBuW-0004Gf-P9
 for grub-devel@gnu.org; Thu, 16 Apr 2020 17:19:00 -0400
IronPort-SDR: UY+ILztHG8g9vUoYr7ZC1GzKeRHZN/Mcnes5b9Y8Cy2Ov2rU9+FIX3mx6d6PliaSu9RQQv33WM
 AsS23A8wb6mA==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from fmsmga008.fm.intel.com ([10.253.24.58])
 by orsmga104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Apr 2020 14:18:57 -0700
IronPort-SDR: gvhbfu9b5L4wJwZEp3MNHBVG4XgZuXpTL2FLwsymTe5ApLHe+c+kOHVfLbDfVG4fiLIQ/8gNTm
 GWkRvPQGLO4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.72,392,1580803200"; d="scan'208";a="246108273"
Received: from orsmsx108.amr.corp.intel.com ([10.22.240.6])
 by fmsmga008.fm.intel.com with ESMTP; 16 Apr 2020 14:18:56 -0700
Received: from orsmsx161.amr.corp.intel.com (10.22.240.84) by
 ORSMSX108.amr.corp.intel.com (10.22.240.6) with Microsoft SMTP Server (TLS)
 id 14.3.439.0; Thu, 16 Apr 2020 14:18:56 -0700
Received: from orsmsx102.amr.corp.intel.com ([169.254.3.107]) by
 ORSMSX161.amr.corp.intel.com ([169.254.4.226]) with mapi id 14.03.0439.000;
 Thu, 16 Apr 2020 14:18:56 -0700
From: "Chen, Zide" <zide.chen@intel.com>
To: Lukasz Hawrylko <lukasz.hawrylko@linux.intel.com>, "The development of
 GNU GRUB" <grub-devel@gnu.org>
Subject: RE: [PATCH V3] multiboot2: Implement quirk-modules-after-kernel
Thread-Topic: [PATCH V3] multiboot2: Implement quirk-modules-after-kernel
Thread-Index: AQHWDKYqhriMtGntrk+qWsJDR8kb/6ht144AgA5GHFA=
Date: Thu, 16 Apr 2020 21:18:55 +0000
Message-ID: <636297D5EBADD745BF4BDD83AA58243931FE1FE6@ORSMSX102.amr.corp.intel.com>
References: <20200407063051.149-1-zide.chen@intel.com>
 <439f213dde627977b351422c5afd4a4f4fd0f8a4.camel@linux.intel.com>
In-Reply-To: <439f213dde627977b351422c5afd4a4f4fd0f8a4.camel@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
dlp-product: dlpe-windows
dlp-version: 11.2.0.6
dlp-reaction: no-action
x-originating-ip: [10.22.254.138]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: FreeBSD 9.x [fuzzy]
X-Received-From: 134.134.136.31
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
X-List-Received-Date: Thu, 16 Apr 2020 21:19:03 -0000

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IEx1a2FzeiBIYXdyeWxrbyA8
bHVrYXN6Lmhhd3J5bGtvQGxpbnV4LmludGVsLmNvbT4NCj4gU2VudDogVHVlc2RheSwgQXByaWwg
NywgMjAyMCAyOjIwIEFNDQo+IFRvOiBUaGUgZGV2ZWxvcG1lbnQgb2YgR05VIEdSVUIgPGdydWIt
ZGV2ZWxAZ251Lm9yZz4NCj4gQ2M6IENoZW4sIFppZGUgPHppZGUuY2hlbkBpbnRlbC5jb20+DQo+
IFN1YmplY3Q6IFJlOiBbUEFUQ0ggVjNdIG11bHRpYm9vdDI6IEltcGxlbWVudCBxdWlyay1tb2R1
bGVzLWFmdGVyLWtlcm5lbA0KPiANCj4gT24gTW9uLCAyMDIwLTA0LTA2IGF0IDIzOjMwIC0wNzAw
LCBaaWRlIENoZW4gd3JvdGU6DQo+ID4gQEAgLTM5MiwxMSArMzk1LDkgQEAgZ3J1Yl9jbWRfbW9k
dWxlIChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLA0KPiA+ICAg
IGlmICghIGZpbGUpDQo+ID4gICAgICByZXR1cm4gZ3J1Yl9lcnJubzsNCj4gPg0KPiA+IC0jaWZu
ZGVmIEdSVUJfVVNFX01VTFRJQk9PVDINCj4gPiAgICBsb3dlc3RfYWRkciA9IDB4MTAwMDAwOw0K
PiA+IC0gIGlmIChncnViX211bHRpYm9vdF9xdWlya3MgJiBHUlVCX01VTFRJQk9PVF9RVUlSS19N
T0RVTEVTX0FGVEVSX0tFUk5FTCkNCj4gPiAtICAgIGxvd2VzdF9hZGRyID0gQUxJR05fVVAgKGhp
Z2hlc3RfbG9hZCArIDEwNDg1NzYsIDQwOTYpOw0KPiA+IC0jZW5kaWYNCj4gPiArICBpZiAoR1JV
Ql9NVUxUSUJPT1QgKHF1aXJrcykgJiBHUlVCX01VTFRJQk9PVF9RVUlSS19NT0RVTEVTX0FGVEVS
X0tFUk5FTCkNCj4gPiArICAgIGxvd2VzdF9hZGRyID0gQUxJR05fVVAgKEdSVUJfTVVMVElCT09U
IChoaWdoZXN0X2xvYWQpICsgMTA0ODU3NiwgNDA5Nik7DQo+ID4NCj4gPiAgICBzaXplID0gZ3J1
Yl9maWxlX3NpemUgKGZpbGUpOw0KPiA+ICAgIGlmIChzaXplKQ0KPiA+DQo+IA0KPiBIaSBaaWRl
DQo+IA0KPiBBYm92ZSBtb2RpZmljYXRpb24gY2hhbmdlcyBhbm90aGVyIGJlaGF2aW9yLiBCZWZv
cmUgeW91ciBwYXRjaCwgbG93ZXN0DQo+IGFkZHJlc3MgZm9yIG11bHRpYm9vdDIgbW9kdWxlcyBh
bGxvY2F0aW9uIHdhcyAweDAsIG5vdywgd2hlbiB5b3UgcmVtb3ZlZA0KPiAjaWZuZGVmLCBpdCBp
cyBzZXQgdG8gMU1CIGV2ZW4gaWYgcXVpcmsgaXMgbm90IGVuYWJsZWQuIEkgdGhpbmsgdGhhdCBp
dA0KPiBpcyB3b3J0aCB0byBtZW50aW9uIHRoYW4gaW4gY29tbWl0IG1lc3NhZ2UuDQo+IA0KPiBU
byBiZSBob25lc3QsIEkgd2FzIGdvaW5nIHRvIHN1Ym1pdCBwYXRjaCB0aGF0IHNldHMgbG93ZXN0
X2FkZHIgdG8NCj4gMHgxMDAwIGJ5IGRlZmF1bHQsIHNvIGZyb20gbXkgcGVyc3BlY3RpdmUgeW91
ciAndW5kb2N1bWVudGVkJyBjaGFuZ2UgaXMNCj4gZ29vZCwgMU1CIHdvcmtzIGZvciBteSBwcm9q
ZWN0IHRvby4NCj4gDQo+IFRoYW5rcywNCj4gTHVrYXN6DQoNCkhpIEx1a2FzeiwNCg0KSSB3aWxs
IGFiYW5kb24gdGhpcyBwYXRjaCBmb3Igbm93IGFuZCBnbyB0byB0aGUgcGF0aCB0byBhZGQgYSBu
ZXcgbW9kdWxlIHJlbG9jYXRhYmxlIHRhZy4NCklmIHlvdSB3YW50IHlvdSBjYW4gZ28gYWhlYWQg
dG8gc3VibWl0IHlvdXIgcGF0Y2ggdG8gc2V0IGxvd2VzdF9hZGRyLCB3aGljaCBpcw0KaW5kZXBl
bmRlbnQgdG8gbXkgbmV3IGFwcHJvYWNoLiANCg0KLVppZGUNCg==

