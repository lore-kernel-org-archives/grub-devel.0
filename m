Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLrzm-0003oZ-Ix
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2020 13:26:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59845)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zide.chen@intel.com>) id 1jLrzf-0003n5-T3
 for grub-devel@gnu.org; Tue, 07 Apr 2020 13:26:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <zide.chen@intel.com>) id 1jLrzd-0004Yr-Bn
 for grub-devel@gnu.org; Tue, 07 Apr 2020 13:26:34 -0400
Received: from mga04.intel.com ([192.55.52.120]:30589)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <zide.chen@intel.com>) id 1jLrzb-0004Rx-DT
 for grub-devel@gnu.org; Tue, 07 Apr 2020 13:26:33 -0400
IronPort-SDR: MF+kFsV9XmqKtM2Zx6RnsmKSqRCZ9oN8U9BRQzNQCUn8jGTZKqePPAkjHWUxbnRAXwMMnPECzn
 KdzfVOdU0mwQ==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from orsmga005.jf.intel.com ([10.7.209.41])
 by fmsmga104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Apr 2020 10:26:16 -0700
IronPort-SDR: hAbXRh7Ly1PxPgqp0rbIEJNE0ZN9p8UjU8sS52XmrBtN1UbwEWh7YuKANvWhaTqfG21bfIuheH
 YstNVtsDk88Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.72,356,1580803200"; d="scan'208";a="424825038"
Received: from orsmsx105.amr.corp.intel.com ([10.22.225.132])
 by orsmga005.jf.intel.com with ESMTP; 07 Apr 2020 10:26:16 -0700
Received: from orsmsx116.amr.corp.intel.com (10.22.240.14) by
 ORSMSX105.amr.corp.intel.com (10.22.225.132) with Microsoft SMTP Server (TLS)
 id 14.3.439.0; Tue, 7 Apr 2020 10:26:16 -0700
Received: from orsmsx102.amr.corp.intel.com ([169.254.3.165]) by
 ORSMSX116.amr.corp.intel.com ([169.254.7.196]) with mapi id 14.03.0439.000;
 Tue, 7 Apr 2020 10:26:05 -0700
From: "Chen, Zide" <zide.chen@intel.com>
To: Lukasz Hawrylko <lukasz.hawrylko@linux.intel.com>, "The development of
 GNU GRUB" <grub-devel@gnu.org>
Subject: RE: [PATCH V3] multiboot2: Implement quirk-modules-after-kernel
Thread-Topic: [PATCH V3] multiboot2: Implement quirk-modules-after-kernel
Thread-Index: AQHWDKYqhriMtGntrk+qWsJDR8kb/6ht144AgAAKvOA=
Date: Tue, 7 Apr 2020 17:26:05 +0000
Message-ID: <636297D5EBADD745BF4BDD83AA58243931FCB742@ORSMSX102.amr.corp.intel.com>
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
X-Received-From: 192.55.52.120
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
X-List-Received-Date: Tue, 07 Apr 2020 17:26:39 -0000

SGkgTHVrYXN6LA0KDQo+IEZyb206IEx1a2FzeiBIYXdyeWxrbyA8bHVrYXN6Lmhhd3J5bGtvQGxp
bnV4LmludGVsLmNvbT4NCj4gU2VudDogVHVlc2RheSwgQXByaWwgNywgMjAyMCAyOjIwIEFNDQo+
IFRvOiBUaGUgZGV2ZWxvcG1lbnQgb2YgR05VIEdSVUIgPGdydWItZGV2ZWxAZ251Lm9yZz4NCj4g
Q2M6IENoZW4sIFppZGUgPHppZGUuY2hlbkBpbnRlbC5jb20+DQo+IFN1YmplY3Q6IFJlOiBbUEFU
Q0ggVjNdIG11bHRpYm9vdDI6IEltcGxlbWVudCBxdWlyay1tb2R1bGVzLWFmdGVyLWtlcm5lbA0K
PiANCj4gT24gTW9uLCAyMDIwLTA0LTA2IGF0IDIzOjMwIC0wNzAwLCBaaWRlIENoZW4gd3JvdGU6
DQo+ID4gQEAgLTM5MiwxMSArMzk1LDkgQEAgZ3J1Yl9jbWRfbW9kdWxlIChncnViX2NvbW1hbmRf
dCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLA0KPiA+ICAgIGlmICghIGZpbGUpDQo+ID4g
ICAgICByZXR1cm4gZ3J1Yl9lcnJubzsNCj4gPg0KPiA+IC0jaWZuZGVmIEdSVUJfVVNFX01VTFRJ
Qk9PVDINCj4gPiAgICBsb3dlc3RfYWRkciA9IDB4MTAwMDAwOw0KPiA+IC0gIGlmIChncnViX211
bHRpYm9vdF9xdWlya3MgJiBHUlVCX01VTFRJQk9PVF9RVUlSS19NT0RVTEVTX0FGVEVSX0tFUk5F
TCkNCj4gPiAtICAgIGxvd2VzdF9hZGRyID0gQUxJR05fVVAgKGhpZ2hlc3RfbG9hZCArIDEwNDg1
NzYsIDQwOTYpOw0KPiA+IC0jZW5kaWYNCj4gPiArICBpZiAoR1JVQl9NVUxUSUJPT1QgKHF1aXJr
cykgJiBHUlVCX01VTFRJQk9PVF9RVUlSS19NT0RVTEVTX0FGVEVSX0tFUk5FTCkNCj4gPiArICAg
IGxvd2VzdF9hZGRyID0gQUxJR05fVVAgKEdSVUJfTVVMVElCT09UIChoaWdoZXN0X2xvYWQpICsg
MTA0ODU3NiwgNDA5Nik7DQo+ID4NCj4gPiAgICBzaXplID0gZ3J1Yl9maWxlX3NpemUgKGZpbGUp
Ow0KPiA+ICAgIGlmIChzaXplKQ0KPiA+DQo+IA0KPiBIaSBaaWRlDQo+IA0KPiBBYm92ZSBtb2Rp
ZmljYXRpb24gY2hhbmdlcyBhbm90aGVyIGJlaGF2aW9yLiBCZWZvcmUgeW91ciBwYXRjaCwgbG93
ZXN0DQo+IGFkZHJlc3MgZm9yIG11bHRpYm9vdDIgbW9kdWxlcyBhbGxvY2F0aW9uIHdhcyAweDAs
IG5vdywgd2hlbiB5b3UgcmVtb3ZlZA0KPiAjaWZuZGVmLCBpdCBpcyBzZXQgdG8gMU1CIGV2ZW4g
aWYgcXVpcmsgaXMgbm90IGVuYWJsZWQuIEkgdGhpbmsgdGhhdCBpdA0KPiBpcyB3b3J0aCB0byBt
ZW50aW9uIHRoYW4gaW4gY29tbWl0IG1lc3NhZ2UuDQoNClN1cmUsIHdpbGwgdXBkYXRlIHRoZSBj
b21taXQgbWVzc2FnZS4NCg0KPiBUbyBiZSBob25lc3QsIEkgd2FzIGdvaW5nIHRvIHN1Ym1pdCBw
YXRjaCB0aGF0IHNldHMgbG93ZXN0X2FkZHIgdG8NCj4gMHgxMDAwIGJ5IGRlZmF1bHQsIHNvIGZy
b20gbXkgcGVyc3BlY3RpdmUgeW91ciAndW5kb2N1bWVudGVkJyBjaGFuZ2UgaXMNCj4gZ29vZCwg
MU1CIHdvcmtzIGZvciBteSBwcm9qZWN0IHRvby4NCg0KVGhpcyByZW1pbmRzIG1lIHRoYXQgSSBt
YXkgc2V0IHRoZSBsb3dlc3RfYWRkciBpbiB0aGUgZm9sbG93aW5nIHdheS4gSXQgc2VlbXMgdG8g
bWUgdGhhdCB0aGUgQUxJR05fVVAgdG8gMU1CICsgNEtCDQppcyB1bm5lY2Vzc2FyeSBzaW5jZSBn
cnViX3JlbG9jYXRvcl9hbGxvY19jaHVua19hbGlnbigpIGlzIGNhbGxlZCB3aXRoIFBBR0UgYWxp
Z25tZW50LCBhbmQgdGhlIGFkZGl0aW9uYWwgMU1CIGRpc3RhbmNlDQppcyBub3QgbmVlZGVkLiBC
dXQgSSBrZWVwIHRoZSBNdWx0aWJvb3QgYmVoYXZpb3IgdW5jaGFuZ2VkIGJlY2F1c2UgSSBkb27i
gJl0IGtub3cgdGhlIGJhY2tncm91bmQgb2YgYWRkaW5nIHRoaXMgc3RhdGVtZW50DQppbiB0aGUg
Zmlyc3QgcGxhY2UuDQoNCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL211bHRpYm9vdC5j
IGIvZ3J1Yi1jb3JlL2xvYWRlci9tdWx0aWJvb3QuYw0KaW5kZXggNGE5OGQ3MDgyNTk4Li4yM2Zk
NDYwMDhhY2EgMTAwNjQ0DQotLS0gYS9ncnViLWNvcmUvbG9hZGVyL211bHRpYm9vdC5jDQorKysg
Yi9ncnViLWNvcmUvbG9hZGVyL211bHRpYm9vdC5jDQpAQCAtMzkyLDExICszOTIsMTQgQEAgZ3J1
Yl9jbWRfbW9kdWxlIChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkp
LA0KICAgaWYgKCEgZmlsZSkNCiAgICAgcmV0dXJuIGdydWJfZXJybm87DQoNCi0jaWZuZGVmIEdS
VUJfVVNFX01VTFRJQk9PVDINCiAgIGxvd2VzdF9hZGRyID0gMHgxMDAwMDA7DQotICBpZiAoZ3J1
Yl9tdWx0aWJvb3RfcXVpcmtzICYgR1JVQl9NVUxUSUJPT1RfUVVJUktfTU9EVUxFU19BRlRFUl9L
RVJORUwpDQorICBpZiAoZ3J1Yl9tdWx0aWJvb3RfcXVpcmtzICYgR1JVQl9NVUxUSUJPT1RfUVVJ
UktfTU9EVUxFU19BRlRFUl9LRVJORUwpIHsNCisjaWZkZWYgR1JVQl9VU0VfTVVMVElCT09UMg0K
KyAgICBsb3dlc3RfYWRkciA9IGhpZ2hlc3RfbG9hZDsNCisjZWxzZQ0KICAgICBsb3dlc3RfYWRk
ciA9IEFMSUdOX1VQIChoaWdoZXN0X2xvYWQgKyAxMDQ4NTc2LCA0MDk2KTsNCiAjZW5kaWYNCisg
IH0NCg0KVGhhbmtzLA0KWmlkZQ0KDQo=

