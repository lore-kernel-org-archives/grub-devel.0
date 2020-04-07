Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLcIb-0007hv-CO
	for mharc-grub-devel@gnu.org; Mon, 06 Apr 2020 20:41:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59056)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zide.chen@intel.com>) id 1jLcIY-0007fH-V4
 for grub-devel@gnu.org; Mon, 06 Apr 2020 20:41:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <zide.chen@intel.com>) id 1jLcIW-0000KW-Or
 for grub-devel@gnu.org; Mon, 06 Apr 2020 20:41:02 -0400
Received: from mga11.intel.com ([192.55.52.93]:59440)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <zide.chen@intel.com>) id 1jLcIW-0000Hi-Gd
 for grub-devel@gnu.org; Mon, 06 Apr 2020 20:41:00 -0400
IronPort-SDR: rhQWrld/OQcY1RwynLmFtsBnSopE8kl5dvuPbSkf6yswxsAKr5lNQn5muKeLR+GAnV3RAo2Y/+
 iM4UJBpY8FuA==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from orsmga001.jf.intel.com ([10.7.209.18])
 by fmsmga102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Apr 2020 17:40:52 -0700
IronPort-SDR: EotpQwjoJpLobxgbxphqzIIsIC1fcyaW3d/i6BBagC5lwH1BQ2Qnj71zBRElTTDrFYKBjqglD3
 3biHusaLdazA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.72,352,1580803200"; d="scan'208";a="330026407"
Received: from orsmsx103.amr.corp.intel.com ([10.22.225.130])
 by orsmga001.jf.intel.com with ESMTP; 06 Apr 2020 17:40:52 -0700
Received: from orsmsx158.amr.corp.intel.com (10.22.240.20) by
 ORSMSX103.amr.corp.intel.com (10.22.225.130) with Microsoft SMTP Server (TLS)
 id 14.3.439.0; Mon, 6 Apr 2020 17:40:52 -0700
Received: from orsmsx102.amr.corp.intel.com ([169.254.3.165]) by
 ORSMSX158.amr.corp.intel.com ([169.254.10.99]) with mapi id 14.03.0439.000;
 Mon, 6 Apr 2020 17:40:52 -0700
From: "Chen, Zide" <zide.chen@intel.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
CC: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: [PATCHv2] multiboot2: enable quirk-modules-after-kernel
Thread-Topic: [PATCHv2] multiboot2: enable quirk-modules-after-kernel
Thread-Index: AQHWDFXnIsUsZEELaEq5/KdMc9RZwahszcrw
Date: Tue, 7 Apr 2020 00:40:51 +0000
Message-ID: <636297D5EBADD745BF4BDD83AA58243931FCAD04@ORSMSX102.amr.corp.intel.com>
References: <20200403073539.110-1-zide.chen@intel.com>
 <30c37fec-cefb-80f7-6177-8fb6d758ea80@molgen.mpg.de>
In-Reply-To: <30c37fec-cefb-80f7-6177-8fb6d758ea80@molgen.mpg.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
dlp-product: dlpe-windows
dlp-version: 11.2.0.6
dlp-reaction: no-action
x-originating-ip: [10.22.254.139]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: FreeBSD 9.x [fuzzy]
X-Received-From: 192.55.52.93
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
X-List-Received-Date: Tue, 07 Apr 2020 00:41:04 -0000

SGkgUGF1bCwNCg0KVGhhbiBrIHlvdSB2ZXJ5IG11Y2ggZm9yIHlvdXIgY29tbWVudHMhIFdpbGwg
cmV2aXNlIHRoZSBjb21taXQgbWVzc2FnZXMgYmFzZSBvbiB5b3VyIGNvbW1lbnRzLg0KSSBoYXZl
IHRlc3RlZCBvbiBWaXJ0dWFsQm94IGJ1dCB3aWxsIHRlc3Qgb24gVk1XYXJlIGJlZm9yZSBzZW5k
aW5nIG91dCBWMy4NCg0KQmVzdCBSZWdhcmRzLA0KWmlkZQ0KDQo+IC0tLS0tT3JpZ2luYWwgTWVz
c2FnZS0tLS0tDQo+IEZyb206IFBhdWwgTWVuemVsIDxwbWVuemVsQG1vbGdlbi5tcGcuZGU+DQo+
IFNlbnQ6IE1vbmRheSwgQXByaWwgNiwgMjAyMCAxOjU3IFBNDQo+IFRvOiBDaGVuLCBaaWRlIDx6
aWRlLmNoZW5AaW50ZWwuY29tPg0KPiBDYzogVGhlIGRldmVsb3BtZW50IG9mIEdOVSBHUlVCIDxn
cnViLWRldmVsQGdudS5vcmc+DQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0h2Ml0gbXVsdGlib290Mjog
ZW5hYmxlIHF1aXJrLW1vZHVsZXMtYWZ0ZXIta2VybmVsDQo+IA0KPiBEZWFyIFppZGUsDQo+IA0K
PiANCj4gVGhhbmsgeW91IGZvciBwb3N0aW5nIHZlcnNpb24gMiBvZiB5b3VyIHBhdGNoLiAoUGxl
YXNlIGFkZCB2MiB0byB0aGUNCj4gcGF0Y2ggdGFnIG5leHQgdGltZS4pDQo+IA0KPiBNYXliZSB1
c2UgdGhlIGNvbW1pdCBtZXNzYWdlIHN1bW1hcnkgYmVsb3cuDQo+IA0KPiA+IG11bHRpYm9vdDI6
IEltcGxlbWVudCBxdWlyay1tb2R1bGVzLWFmdGVyLWtlcm5lbA0KPiANCj4gQW0gMDMuMDQuMjAg
dW0gMDk6MzUgc2NocmllYiBaaWRlIENoZW46DQo+ID4gSW4gbXVsdGlib290MiwgY3VycmVudGx5
IHRoZXJlIGlzIG5vIHdheSB0byBjb250cm9sIHdoZXJlIHRvIGxvYWQgdGhlDQo+IA0KPiBNYXli
ZSBzdGFydCB3aXRoOiBJbiBjb250cmFzdCB0byBNdWxpdGJvb3QgKHYxKSwgaW4gTXVsaXRib290
IDIsIHRoZXJlDQo+IGlzIGN1cnJlbnRseSDigKYNCj4gDQo+ID4gbW9kdWxlcy4gSW4gY2FzZSBv
ZiB1c2VyIHdhbnRzIHRvIHJlc2VydmUgbG93IGFkZHJlc3MgZm9yIHBhcnRpY3VsYXINCj4gPiB1
c2FnZSwgdGhpcyBxdWlyayBpcyB1c2VmdWwgdG8gbG9hZCB0aGUgbW9kdWxlcyB0byBoaWdoZXIg
YWRkcmVzcy4NCj4gPg0KPiA+IFRoaXMgcGF0Y2ggbWFrZXMgdGhlIHF1aXJrIHRvIG11bHRpYm9v
dDIgYnk6DQo+IA0KPiBTbywgaW1wbGVtZW50IHRoZSBxdWlyayBxdWlyay1tb2R1bGVzLWFmdGVy
LWtlcm5lbCB0byBsb2FkIG1vZHVsZXMgYWZ0ZXINCj4gdGhlIGtlcm5lbCBmb3IgTXVsdGlib290
IDIgYnkgcmV1c2luZyB0aGUgaW1wbGVtZW50YXRpb24gZm9yIE11bHRpYm9vdCAodjEpLg0KPiAN
Cj4gPiAtIHJlbW92ZSAiaWZuZGVmIEdSVUJfVVNFX01VTFRJQk9PVDIiIHRoYXQgaXMgcmVsYXRl
ZCB0byB0aGlzIGxvZ2ljLg0KPiA+IC0gZGVmaW5lIHNlcGFyYXRlIHZhcmlhYmxlcyBmb3IgYm90
aCBtdWx0aWJvb3QgYW5kIG11bHRpYm9vdDIsIGUuZy4NCj4gPiAgICBncnViX211bHRpYm9vdF9x
dWlya3MsIGhpZ2hlc3RfbG9hZCwgZXRjLg0KPiA+IC0gaW4gZ3J1Yl9tdWx0aWJvb3QyX2xvYWQo
KTogY2FsY3VsYXRlIHRoZSBoaWdoZXN0IGxvYWQgYWRkcmVzcyBvZiByYXcNCj4gPiAgICBpbWFn
ZSBhbmQgYXNzaWduIGl0IHRvIGdydWJfbXVsdGlib290Ml9oaWdoZXN0X2xvYWQuDQo+ID4gLSB0
aGUgZXhpc3RpbmcgY29kZSBpbiBtdWx0aWJvb3RfZWxmeHguYyBpcyBhYmxlIHRvIGNhbGN1bGF0
ZSB0aGUNCj4gPiAgICBoaWdoZXN0X2xvYWQgZm9yIG11dGlib290MiBhbHJlYWR5Lg0KPiA+DQo+
ID4gQXQgdGhlIGVuZCwgdGhlIGFkanVzdGVkIEdSVUJfTVVMVElCT09UKGhpZ2hlc3RfbG9hZCkg
aXMgdXNlZCBhcyB0aGUNCj4gPiBsb3dlc3QgYWRkcmVzcyB0byBhbGxvY2F0ZSBtZW1vcnkgZm9y
IGxvYWRpbmcgbW9kdWxlcy4NCj4gDQo+IFRlc3RlZCB3aXRoIFZNd2FyZS4gOy0pDQoNCg==

