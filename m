Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gRPYY-0005OQ-LU
	for mharc-grub-devel@gnu.org; Mon, 26 Nov 2018 17:40:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37916)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lukas.auer@aisec.fraunhofer.de>) id 1gRPYQ-0005Lc-Dn
	for grub-devel@gnu.org; Mon, 26 Nov 2018 17:40:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lukas.auer@aisec.fraunhofer.de>) id 1gRPXz-00057J-5V
	for grub-devel@gnu.org; Mon, 26 Nov 2018 17:40:12 -0500
Received: from mail-edges23.fraunhofer.de ([153.97.7.23]:65208)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lukas.auer@aisec.fraunhofer.de>)
	id 1gRPXy-00056p-Ol
	for grub-devel@gnu.org; Mon, 26 Nov 2018 17:40:07 -0500
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: =?us-ascii?q?A2EcAAAO4PJb/xmnZsBiGQEBAQEBAQEBA?=
	=?us-ascii?q?QEBAQcBAQEBAQGBVAEBAQEBAQsBggNmcBInCoNuiHeLHYINeoJIlAiBZg0fD4F?=
	=?us-ascii?q?JgnUCF4NXIjcGDQEDAQECAQECAgJpHAyCak1rAQEBAQEBIwINZAEFIwQNRRACA?=
	=?us-ascii?q?QgSBgICJgICAjAVAg4CBAENBQmDGYIBp018M4ocgQuKeoFYPoEQAYJdNYMQgTN?=
	=?us-ascii?q?Sgm2CNSICiQqBfpQhRgMEAgKBD5AWGIlYhyWPf4gXgVwjgVVxgzsJgh4XiF6FP?=
	=?us-ascii?q?j8BATGNPYEfAQE?=
X-IPAS-Result: =?us-ascii?q?A2EcAAAO4PJb/xmnZsBiGQEBAQEBAQEBAQEBAQcBAQEBAQG?=
	=?us-ascii?q?BVAEBAQEBAQsBggNmcBInCoNuiHeLHYINeoJIlAiBZg0fD4FJgnUCF4NXIjcGD?=
	=?us-ascii?q?QEDAQECAQECAgJpHAyCak1rAQEBAQEBIwINZAEFIwQNRRACAQgSBgICJgICAjA?=
	=?us-ascii?q?VAg4CBAENBQmDGYIBp018M4ocgQuKeoFYPoEQAYJdNYMQgTNSgm2CNSICiQqBf?=
	=?us-ascii?q?pQhRgMEAgKBD5AWGIlYhyWPf4gXgVwjgVVxgzsJgh4XiF6FPj8BATGNPYEfAQE?=
X-IronPort-AV: E=Sophos;i="5.56,253,1539640800"; 
   d="scan'208";a="7918559"
Received: from mail-mtadd25.fraunhofer.de ([192.102.167.25])
	by mail-edgeS23.fraunhofer.de with ESMTP/TLS/DHE-RSA-AES256-GCM-SHA384;
	26 Nov 2018 23:40:01 +0100
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: =?us-ascii?q?A0AdAAAq4PJb/xBhWMBiGgEBAQEBAgEBA?=
	=?us-ascii?q?QEHAgEBAQGBVAIBAQEBCwGCaU8hEicKg26Id40qeoJIlAiBZg0fgViCdQIXg3g?=
	=?us-ascii?q?3Bg0BAwEBAgEBAm0cDIU9AQUjBA1FEAIBCBIGAgImAgICMBUCDgIEAQ0FCYMZg?=
	=?us-ascii?q?gGnTXwzih2BC4xSPoEQAYJdNYMQgTNSgm2CNSICiQqBfpQhRgMEAgKBD5AWGIl?=
	=?us-ascii?q?YhyWPf4gXgVwigVVxgzsJgh4XiF6FPj8BAjCNPYEfAQE?=
X-IronPort-AV: E=Sophos;i="5.56,253,1539640800"; d="scan'208";a="23880427"
Received: from fgdemucivp01ltm.xch.fraunhofer.de (HELO
	FGDEMUCIMP11EXC.ads.fraunhofer.de) ([192.88.97.16])
	by mail-mtaDD25.fraunhofer.de with ESMTP/TLS/AES256-SHA;
	26 Nov 2018 23:39:57 +0100
Received: from FGDEMUCIMP01EXC.ads.fraunhofer.de ([10.80.232.40]) by
	FGDEMUCIMP11EXC.ads.fraunhofer.de ([10.80.232.42]) with mapi id
	14.03.0415.000; Mon, 26 Nov 2018 23:41:24 +0100
From: "Auer, Lukas" <lukas.auer@aisec.fraunhofer.de>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>, "agraf@suse.de" <agraf@suse.de>
CC: "pjones@redhat.com" <pjones@redhat.com>, "paul.walmsley@sifive.com"
	<paul.walmsley@sifive.com>, "Alistair.Francis@wdc.com"
	<Alistair.Francis@wdc.com>, "bmeng.cn@gmail.com" <bmeng.cn@gmail.com>, 
	"greentime@andestech.com" <greentime@andestech.com>, "schwab@suse.de"
	<schwab@suse.de>, "mchang@suse.com" <mchang@suse.com>,
	"leif.lindholm@linaro.org" <leif.lindholm@linaro.org>,
	"david.abdurachmanov@gmail.com" <david.abdurachmanov@gmail.com>,
	"atish.patra@wdc.com" <atish.patra@wdc.com>, "rickchen36@gmail.com"
	<rickchen36@gmail.com>
Subject: Re: [PATCH v3 08/10] RISC-V: Add auxiliary files
Thread-Topic: [PATCH v3 08/10] RISC-V: Add auxiliary files
Thread-Index: AQHUfD9clFpejRDK1UKjYnRutXKkSKVUhsGAgAyVqgCAAYw3gA==
Date: Mon, 26 Nov 2018 22:39:54 +0000
Message-ID: <5ecea547c4ac62827a753b0f28d87b85d9345fd7.camel@aisec.fraunhofer.de>
References: <20181114172739.51640-1-agraf@suse.de>
	<20181114172739.51640-9-agraf@suse.de>
	<77525b96ca47831ed944837a65a8e68cdac6b6b0.camel@aisec.fraunhofer.de>
	<b69683ff-926f-50c4-997d-98c75c905d1c@suse.de>
In-Reply-To: <b69683ff-926f-50c4-997d-98c75c905d1c@suse.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.80.233.50]
x-tm-as-product-ver: SMEX-11.0.0.4179-8.200.1013-24248.002
x-tm-as-result: No--18.786700-8.000000-31
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
Content-Type: text/plain; charset="utf-8"
Content-ID: <04A49EBE8460D24B9C6C7BDE0E97F75A@xch.fraunhofer.de>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 153.97.7.23
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 26 Nov 2018 22:40:41 -0000

T24gTW9uLCAyMDE4LTExLTI2IGF0IDAwOjAxICswMTAwLCBBbGV4YW5kZXIgR3JhZiB3cm90ZToN
Cj4gDQo+IE9uIDE3LjExLjE4IDIzOjUxLCBBdWVyLCBMdWthcyB3cm90ZToNCj4gPiBPbiBXZWQs
IDIwMTgtMTEtMTQgYXQgMTg6MjcgKzAxMDAsIEFsZXhhbmRlciBHcmFmIHdyb3RlOg0KPiA+ID4g
VG8gc3VwcG9ydCBhIG5ldyBhcmNoaXRlY3R1cmUgd2UgbmVlZCB0byBwcm92aWRlIGEgZmV3IGhl
bHBlcg0KPiA+ID4gZnVuY3Rpb25zDQo+ID4gPiBmb3IgbWVtb3J5LCBjYWNoZSwgdGltZXIsIGV0
YyBzdXBwb3J0Lg0KPiA+ID4gDQo+ID4gPiBUaGlzIHBhdGNoIGFkZHMgdGhlIHJlbWFpbmRlcnMg
b2YgdGhvc2UuIFNvbWUgYml0cyBhcmUgc3RpbGwNCj4gPiA+IGRpc2FibGVkLA0KPiA+ID4gYXMg
SSBjb3VsZG4ndCBndWFyYW50ZWUgdGhhdCB3ZSdyZSBhbHdheXMgcnVubmluZyBvbiBtb2RlbHMg
LyBpbg0KPiA+ID4gbW9kZXMNCj4gPiA+IHdoZXJlIHRoZSByZXNwZWN0aXZlIGhhcmR3YXJlIGlz
IGF2YWlsYWJsZS4NCj4gPiA+IA0KPiA+ID4gU2lnbmVkLW9mZi1ieTogQWxleGFuZGVyIEdyYWYg
PGFncmFmQHN1c2UuZGU+DQo+ID4gPiANCj4gPiA+IC0tLQ0KPiA+ID4gDQo+ID4gPiB2MiAtPiB2
MzoNCj4gPiA+IA0KPiA+ID4gICAtIEZpeCByaXNjdjMyIHRhcmdldA0KPiA+ID4gLS0tDQo+ID4g
PiAgZ3J1Yi1jb3JlL2tlcm4vcmlzY3YvY2FjaGUuYyAgICAgICB8IDY0DQo+ID4gPiArKysrKysr
KysrKysrKysrKysrKysrKysrKysrKw0KPiA+ID4gIGdydWItY29yZS9rZXJuL3Jpc2N2L2NhY2hl
X2ZsdXNoLlMgfCA0MCArKysrKysrKysrKysrKysrKysrDQo+ID4gPiAgZ3J1Yi1jb3JlL2tlcm4v
cmlzY3YvZWZpL2luaXQuYyAgICB8IDgyDQo+ID4gPiArKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKw0KPiA+ID4gIGluY2x1ZGUvZ3J1Yi9yaXNjdjMyL2VmaS9tZW1vcnkuaCAg
fCAgNiArKysNCj4gPiA+ICBpbmNsdWRlL2dydWIvcmlzY3YzMi90aW1lLmggICAgICAgIHwgMjgg
KysrKysrKysrKysrKw0KPiA+ID4gIGluY2x1ZGUvZ3J1Yi9yaXNjdjMyL3R5cGVzLmggICAgICAg
fCAzNCArKysrKysrKysrKysrKysrDQo+ID4gPiAgaW5jbHVkZS9ncnViL3Jpc2N2NjQvZWZpL21l
bW9yeS5oICB8ICA2ICsrKw0KPiA+ID4gIGluY2x1ZGUvZ3J1Yi9yaXNjdjY0L3RpbWUuaCAgICAg
ICAgfCAyOCArKysrKysrKysrKysrDQo+ID4gPiAgaW5jbHVkZS9ncnViL3Jpc2N2NjQvdHlwZXMu
aCAgICAgICB8IDM0ICsrKysrKysrKysrKysrKysNCj4gPiA+ICA5IGZpbGVzIGNoYW5nZWQsIDMy
MiBpbnNlcnRpb25zKCspDQo+ID4gPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9rZXJu
L3Jpc2N2L2NhY2hlLmMNCj4gPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2tlcm4v
cmlzY3YvY2FjaGVfZmx1c2guUw0KPiA+ID4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUv
a2Vybi9yaXNjdi9lZmkvaW5pdC5jDQo+ID4gPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUv
Z3J1Yi9yaXNjdjMyL2VmaS9tZW1vcnkuaA0KPiA+ID4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNs
dWRlL2dydWIvcmlzY3YzMi90aW1lLmgNCj4gPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVk
ZS9ncnViL3Jpc2N2MzIvdHlwZXMuaA0KPiA+ID4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNsdWRl
L2dydWIvcmlzY3Y2NC9lZmkvbWVtb3J5LmgNCj4gPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQgaW5j
bHVkZS9ncnViL3Jpc2N2NjQvdGltZS5oDQo+ID4gPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1
ZGUvZ3J1Yi9yaXNjdjY0L3R5cGVzLmgNCj4gPiA+IA0KPiA+ID4gZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9rZXJuL3Jpc2N2L2NhY2hlLmMgYi9ncnViLQ0KPiA+ID4gY29yZS9rZXJuL3Jpc2N2L2Nh
Y2hlLmMNCj4gPiA+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0DQo+ID4gPiBpbmRleCAwMDAwMDAwMDAu
LjE1ZGJlNjkyNw0KPiA+ID4gLS0tIC9kZXYvbnVsbA0KPiA+ID4gKysrIGIvZ3J1Yi1jb3JlL2tl
cm4vcmlzY3YvY2FjaGUuYw0KPiA+ID4gQEAgLTAsMCArMSw2NCBAQA0KPiA+ID4gKy8qDQo+ID4g
PiArICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXINCj4gPiA+ICsgKiAgQ29w
eXJpZ2h0IChDKSAyMDEzICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4NCj4gPiA+ICsg
Kg0KPiA+ID4gKyAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRl
IGl0IGFuZC9vciBtb2RpZnkNCj4gPiA+ICsgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBH
TlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcw0KPiA+ID4gcHVibGlzaGVkIGJ5DQo+ID4gPiAr
ICogIHRoZSBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIGVpdGhlciB2ZXJzaW9uIDMgb2YgdGhl
DQo+ID4gPiBMaWNlbnNlLA0KPiA+ID4gb3INCj4gPiA+ICsgKiAgKGF0IHlvdXIgb3B0aW9uKSBh
bnkgbGF0ZXIgdmVyc2lvbi4NCj4gPiA+ICsgKg0KPiA+ID4gKyAqICBHUlVCIGlzIGRpc3RyaWJ1
dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsDQo+ID4gPiArICogIGJ1dCBX
SVRIT1VUIEFOWSBXQVJSQU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVkIHdhcnJhbnR5DQo+
ID4gPiBvZg0KPiA+ID4gKyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJU
SUNVTEFSIFBVUlBPU0UuICBTZWUNCj4gPiA+IHRoZQ0KPiA+ID4gKyAqICBHTlUgR2VuZXJhbCBQ
dWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLg0KPiA+ID4gKyAqDQo+ID4gPiArICogIFlv
dSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYw0K
PiA+ID4gTGljZW5zZQ0KPiA+ID4gKyAqICBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3QsIHNlZSA8
aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4NCj4gPiA+IC4NCj4gPiA+ICsgKi8NCj4gPiA+
ICsNCj4gPiA+ICsjaW5jbHVkZSA8Z3J1Yi9jYWNoZS5oPg0KPiA+ID4gKyNpbmNsdWRlIDxncnVi
L21pc2MuaD4NCj4gPiA+ICsNCj4gPiA+ICtzdGF0aWMgZ3J1Yl9pbnQ2NF90IGRsaW5lc3o7DQo+
ID4gPiArc3RhdGljIGdydWJfaW50NjRfdCBpbGluZXN6Ow0KPiA+ID4gKw0KPiA+ID4gKy8qIFBy
b3RvdHlwZXMgZm9yIGFzbSBmdW5jdGlvbnMuICovDQo+ID4gPiArdm9pZCBncnViX2FyY2hfY2xl
YW5fZGNhY2hlX3JhbmdlIChncnViX2FkZHJfdCBiZWcsIGdydWJfYWRkcl90DQo+ID4gPiBlbmQs
DQo+ID4gPiArCQkJCSAgIGdydWJfc2l6ZV90IGxpbmVfc2l6ZSk7DQo+ID4gPiArdm9pZCBncnVi
X2FyY2hfaW52YWxpZGF0ZV9pY2FjaGVfcmFuZ2UgKGdydWJfYWRkcl90IGJlZywNCj4gPiA+IGdy
dWJfYWRkcl90DQo+ID4gPiBlbmQsDQo+ID4gPiArCQkJCQlncnViX3NpemVfdCBsaW5lX3NpemUp
Ow0KPiA+ID4gKw0KPiA+ID4gK3N0YXRpYyB2b2lkDQo+ID4gPiArcHJvYmVfY2FjaGVzICh2b2lk
KQ0KPiA+ID4gK3sNCj4gPiA+ICsgIC8qIFRPRE8gKi8NCj4gPiA+ICsgIGRsaW5lc3ogPSAzMjsN
Cj4gPiA+ICsgIGlsaW5lc3ogPSAzMjsNCj4gPiA+ICt9DQo+ID4gPiArDQo+ID4gPiArdm9pZA0K
PiA+ID4gK2dydWJfYXJjaF9zeW5jX2NhY2hlcyAodm9pZCAqYWRkcmVzcywgZ3J1Yl9zaXplX3Qg
bGVuKQ0KPiA+ID4gK3sNCj4gPiA+ICsgIGdydWJfc2l6ZV90IHN0YXJ0LCBlbmQsIG1heF9hbGln
bjsNCj4gPiA+ICsNCj4gPiA+ICsgIGlmIChkbGluZXN6ID09IDApDQo+ID4gPiArICAgIHByb2Jl
X2NhY2hlcygpOw0KPiA+ID4gKyAgaWYgKGRsaW5lc3ogPT0gMCkNCj4gPiA+ICsgICAgZ3J1Yl9m
YXRhbCAoIlVua25vd24gY2FjaGUgbGluZSBzaXplISIpOw0KPiA+ID4gKw0KPiA+ID4gKyAgbWF4
X2FsaWduID0gZGxpbmVzeiA+IGlsaW5lc3ogPyBkbGluZXN6IDogaWxpbmVzejsNCj4gPiA+ICsN
Cj4gPiA+ICsgIHN0YXJ0ID0gQUxJR05fRE9XTiAoKGdydWJfc2l6ZV90KSBhZGRyZXNzLCBtYXhf
YWxpZ24pOw0KPiA+ID4gKyAgZW5kID0gQUxJR05fVVAgKChncnViX3NpemVfdCkgYWRkcmVzcyAr
IGxlbiwgbWF4X2FsaWduKTsNCj4gPiA+ICsNCj4gPiA+ICsgIGdydWJfYXJjaF9jbGVhbl9kY2Fj
aGVfcmFuZ2UgKHN0YXJ0LCBlbmQsIGRsaW5lc3opOw0KPiA+ID4gKyAgZ3J1Yl9hcmNoX2ludmFs
aWRhdGVfaWNhY2hlX3JhbmdlIChzdGFydCwgZW5kLCBpbGluZXN6KTsNCj4gPiA+ICt9DQo+ID4g
PiArDQo+ID4gPiArdm9pZA0KPiA+ID4gK2dydWJfYXJjaF9zeW5jX2RtYV9jYWNoZXMgKHZvbGF0
aWxlIHZvaWQgKmFkZHJlc3MsIGdydWJfc2l6ZV90DQo+ID4gPiBsZW4pDQo+ID4gPiArew0KPiA+
ID4gKyAgLyogRE1BIGluY29oZXJlbnQgZGV2aWNlcyBub3Qgc3VwcG9ydGVkIHlldCAqLw0KPiA+
ID4gKyAgaWYgKGFkZHJlc3MgfHwgbGVuIHx8IDEpDQo+ID4gPiArICAgIHJldHVybjsNCj4gPiA+
ICt9DQo+ID4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vcmlzY3YvY2FjaGVfZmx1c2gu
UyBiL2dydWItDQo+ID4gPiBjb3JlL2tlcm4vcmlzY3YvY2FjaGVfZmx1c2guUw0KPiA+ID4gbmV3
IGZpbGUgbW9kZSAxMDA2NDQNCj4gPiA+IGluZGV4IDAwMDAwMDAwMC4uMDMzYThhYWMzDQo+ID4g
PiAtLS0gL2Rldi9udWxsDQo+ID4gPiArKysgYi9ncnViLWNvcmUva2Vybi9yaXNjdi9jYWNoZV9m
bHVzaC5TDQo+ID4gPiBAQCAtMCwwICsxLDQwIEBADQo+ID4gPiArLyoNCj4gPiA+ICsgKiAgR1JV
QiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcg0KPiA+ID4gKyAqICBDb3B5cmlnaHQgKEMp
IDIwMTMgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLg0KPiA+ID4gKyAqDQo+ID4gPiAr
ICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29y
IG1vZGlmeQ0KPiA+ID4gKyAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFs
IFB1YmxpYyBMaWNlbnNlIGFzDQo+ID4gPiBwdWJsaXNoZWQgYnkNCj4gPiA+ICsgKiAgdGhlIEZy
ZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUNCj4gPiA+IExp
Y2Vuc2UsDQo+ID4gPiBvcg0KPiA+ID4gKyAqICAoYXQgeW91ciBvcHRpb24pIGFueSBsYXRlciB2
ZXJzaW9uLg0KPiA+ID4gKyAqDQo+ID4gPiArICogIEdSVUIgaXMgZGlzdHJpYnV0ZWQgaW4gdGhl
IGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwNCj4gPiA+ICsgKiAgYnV0IFdJVEhPVVQgQU5Z
IFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFudHkNCj4gPiA+IG9mDQo+
ID4gPiArICogIE1FUkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVS
UE9TRS4gIFNlZQ0KPiA+ID4gdGhlDQo+ID4gPiArICogIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNl
bnNlIGZvciBtb3JlIGRldGFpbHMuDQo+ID4gPiArICoNCj4gPiA+ICsgKiAgWW91IHNob3VsZCBo
YXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljDQo+ID4gPiBMaWNl
bnNlDQo+ID4gPiArICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3
LmdudS5vcmcvbGljZW5zZXMvPg0KPiA+ID4gLg0KPiA+ID4gKyAqLw0KPiA+ID4gKw0KPiA+ID4g
KyNpbmNsdWRlIDxncnViL3N5bWJvbC5oPg0KPiA+ID4gKw0KPiA+ID4gKwkuZmlsZQkiY2FjaGVf
Zmx1c2guUyINCj4gPiA+ICsJLnRleHQNCj4gPiA+ICsNCj4gPiA+ICsvKg0KPiA+ID4gKyAqIFNp
bXBsZSBjYWNoZSBtYWludGVuYW5jZSBmdW5jdGlvbnMNCj4gPiA+ICsgKi8NCj4gPiA+ICsNCj4g
PiA+ICsvLyBhMCAtICpiZWcgKGluY2x1c2l2ZSkNCj4gPiA+ICsvLyBhMSAtICplbmQgKGV4Y2x1
c2l2ZSkNCj4gPiA+ICsvLyBhMiAtIGxpbmUgc2l6ZQ0KPiA+ID4gK0ZVTkNUSU9OKGdydWJfYXJj
aF9jbGVhbl9kY2FjaGVfcmFuZ2UpDQo+ID4gPiArCS8vIFRPRE8NCj4gPiA+ICsJcmV0DQo+ID4g
PiArDQo+ID4gPiArLy8gYTAgLSAqYmVnIChpbmNsdXNpdmUpDQo+ID4gPiArLy8gYTEgLSAqZW5k
IChleGNsdXNpdmUpDQo+ID4gPiArLy8gYTIgLSBsaW5lIHNpemUNCj4gPiA+ICtGVU5DVElPTihn
cnViX2FyY2hfaW52YWxpZGF0ZV9pY2FjaGVfcmFuZ2UpDQo+ID4gPiArCS8vIFRPRE8NCj4gPiA+
ICsJcmV0DQo+ID4gDQo+ID4gWW91IGNhbiB1c2UgZmVuY2UuaSBoZXJlIHRvIHN5bmNocm9uaXpl
IHdyaXRlcyB0byBpbnN0cnVjdGlvbg0KPiA+IG1lbW9yeQ0KPiA+IHdpdGggaW5zdHJ1Y3Rpb24g
ZmV0Y2hlcy4gRXNzZW50aWFsbHkgYSBpbnN0cnVjdGlvbiBjYWNoZSBmbHVzaCwNCj4gPiBidXQN
Cj4gPiBkaWZmZXJlbnQgcHJvY2Vzc29ycyBtYXkgY2hvb3NlIGRpZmZlcmVudCBpbXBsZW1lbnRh
dGlvbnMgZm9yIGl0Lg0KPiANCj4gSSBzdXBwb3NlIHRoYXQgb25lIGlzIGltcGxlbWVudGVkIGJ5
IGV2ZXJ5IHJlYXNvbmFibGUgY29yZT8gSSdsbCBhZGQNCj4gaXQNCj4gdGhlbiA6KS4NCj4gDQo+
IA0KPiBUaGFua3MhDQo+IA0KPiBBbGV4DQoNClllcyBkZWZpbml0ZWx5LCB0aGUgUklTQy1WIExp
bnV4IGtlcm5lbCB3b3VsZCBub3Qgd29yayB3aXRob3V0IGl0Lg0KDQpMdWthcw0K

