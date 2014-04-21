Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WcGZz-0003Tp-HL
	for mharc-grub-devel@gnu.org; Mon, 21 Apr 2014 11:56:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46586)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WcGZt-0003Sc-Ai
	for grub-devel@gnu.org; Mon, 21 Apr 2014 11:56:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WcGZo-00004r-ET
	for grub-devel@gnu.org; Mon, 21 Apr 2014 11:56:17 -0400
Received: from mga03.intel.com ([143.182.124.21]:58111)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WcGZo-0008WA-7r
	for grub-devel@gnu.org; Mon, 21 Apr 2014 11:56:12 -0400
Received: from azsmga001.ch.intel.com ([10.2.17.19])
	by azsmga101.ch.intel.com with ESMTP; 21 Apr 2014 08:56:09 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.97,896,1389772800"; d="scan'208";a="421585238"
Received: from orsmsx106.amr.corp.intel.com ([10.22.225.133])
	by azsmga001.ch.intel.com with ESMTP; 21 Apr 2014 08:56:09 -0700
Received: from orsmsx114.amr.corp.intel.com (10.22.240.10) by
	ORSMSX106.amr.corp.intel.com (10.22.225.133) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Mon, 21 Apr 2014 08:56:08 -0700
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.222]) by
	ORSMSX114.amr.corp.intel.com ([169.254.8.17]) with mapi id
	14.03.0123.003; Mon, 21 Apr 2014 08:56:09 -0700
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: RFC Remove classful causing incorrect routing behavior
Thread-Topic: RFC Remove classful causing incorrect routing behavior
Thread-Index: AQHPXXo1NUJ2SFxX90u4lPeTkO+vbQ==
Date: Mon, 21 Apr 2014 15:56:07 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA532979766FD0E@ORSMSX109.amr.corp.intel.com>
References: <6D165E863E048E4D86C25F15CEA5329797665E90@ORSMSX109.amr.corp.intel.com>
	<5353D667.5040600@gmail.com>
In-Reply-To: <5353D667.5040600@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.22.254.138]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 143.182.124.21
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
X-List-Received-Date: Mon, 21 Apr 2014 15:56:22 -0000

DQoNCj4gRnJvbTogQmVoYWxmIE9mIFZsYWRpbWlyICdmLWNvZGVyL3BoY29kZXInIFNlcmJpbmVu
a28NCj4gT24gMTkuMDQuMjAxNCAwMjo0OCwgTXJvY3playwgSm9zZXBoIFQgd3JvdGU6DQo+ID4g
SGVsbG86DQo+ID4NCj4gPiBDdXJyZW50bHksIHRoZSBESENQIGxvZ2ljIGFzc3VtZXMgdGhhdCBp
ZiBhIGdhdGV3YXkgaXMgcmVjZWl2ZWQgaW4gdGhlIERIQ1ANCj4gcGFja2V0IHRoZSBib290IHNl
cnZlciBpcyBvbiBhIHJlbW90ZSBuZXR3b3JrLiBHaXZlbiB0aGF0IENJRFIgaXMgbm93IG92ZXIN
Cj4gMjAgeWVhcnMgb2xkLCBJIHRoaW5rIGl0IGlzIGEgc2FmZSBhc3N1bXB0aW9uIHRoYXQgYSBu
ZXRtYXNrIHdpbGwgYmUgb2ZmZXJlZCBpbg0KPiBESENQIG9wdGlvbnMuDQo+ID4NCj4gPiBDYW4g
dGhpcyBiZSByZW1vdmVkPyBPciBpcyB0aGVyZSBzdGlsbCBhIG5lZWQgdG8gY292ZXIgdGhlIGNs
YXNzZnVsIGNhc2U/DQo+ID4NCj4gUGxlYXNlIGRldGFpbCB0aGUgZmFpbHVyZSBzY2VuYXJpby4N
Cj4gQ3VycmVudCBjb2RlIGZvbGxvd3Mgc3RhbmRhcmQgYmVoYXZpb3VyIGZvciBQWEUgY2xpZW50
cyBhbmQgY2hhbmdpbmcgaXQNCj4gd291bGQgYnJlYWsgYW55IGluc3RhbGxhdGlvbiB3aGljaCBy
ZWxpZXMgb24gaXQuDQoNClRoZSBmYWlsdXJlIHdpbGwgb2NjdXIgaW4gbW9zdCBpZiBub3QgYWxs
IGNhc2VzIHdoZXJlIHRoZSBESENQIHNlbmRzIGEgZ2F0ZXdheSB3aGVuIHRoZSBib290IHNlcnZl
ciBpcyBvbiB0aGUgc2FtZSBzdWJuZXQgYXMgdGhlIGNsaWVudCwgd2l0aCB0aGUgYWRkaXRpb25h
bCBjb25kaXRpb24gdGhhdCB0aGUgZ2F0ZXdheSBhbmQgYm9vdCBzZXJ2ZXIgYXJlIG9uIGRpZmZl
cmVudCBob3N0cy4gVGhlcmUgbWF5IGJlIHNvbWUgcm91dGVycyB0aGF0IHdpbGwgZm9yd2FyZCB0
aGUgdHJhZmZpYyBiYWNrIG9uIHRoZSBsb2NhbCBzdWJuZXQsIGJ1dCBtb3N0IHJvdXRlcnMgZG8g
bm90IGRvIHRoaXMuIFRoZSBuZXQgcmVzdWx0IGlzIGdydWIgZmFpbHMgdG8gY29udGFjdCB0aGUg
Ym9vdCBzZXJ2ZXIuIEkgYW0gbm90IHN1cmUgd2hhdCB5b3UgbWVhbiBieSBzdGFuZGFyZCBiZWhh
dmlvci4gTXVsaXRwbGUgSW50ZWwgb3B0aW9uIFJPTXMgKGkzODYgJiBFRkkpLCBicm9hZGNvbSBv
cHRpb24gUk9NcywgZ1BYRSwgTWljcm9zb2Z0IFdEUywgYW5kIHN5c2xpbnV4L3B4ZWxpbnV4IGFs
bCByb3V0ZSBwcm9wZXJseSBmb3IgbG9jYWwgYm9vdCBzZXJ2ZXJzIHdoZW4gYm90aCBuZXRtYXNr
IGFuZCBnYXRld2F5IGFyZSBzZXQuIA0KDQpUaGUgb25seSB1c2UgY2FzZXMgSSBjb3VsZCBzZWUg
YnJlYWtpbmcgd2l0aCB0aGlzIGNoYW5nZSByZXF1aXJlIHR3byBjb25kaXRpb25zLCBvbmUgb2Yg
d2hpY2ggSSB3b3VsZCBiZSB2ZXJ5IHN1cnByaXNlZCB0byBzZWUuIFRoZSB0d28gY29uZGl0aW9u
cyBhcmUgdGhhdCB0aGUgYm9vdCBzZXJ2ZXIgaXMgb24gYSByZW1vdGUgbmV0d29yayAobm90LWNv
bW1vbiBidXQgZG9lcyBoYXBwZW4pLCBhbmQgdGhlIERIQ1Agc2VydmVyIGRvZXMgbm90IHNlbmQg
YSBzdWJuZXQgbWFzayBpbiBvcHRpb25zIChyYXJlIHRvIG5vbi1leGlzdGVudC4pIE5vdCBzZW5k
aW5nIGEgc3VibmV0IG1hc2sgaW4gdGhpcyBkYXkgYW5kIGFnZSBpcyBhcmd1YWJseSBicm9rZW4g
YmVoYXZpb3IuIA0KDQp+am9lDQoNCg0KPiA+IFRoYW5rIHlvdSBmb3IgYW55IGF0dGVudGlvbiB5
b3UgY2FuIHBheSB0aGlzIG1hdHRlci4NCj4gPg0KPiA+IH5qb2UNCj4gPg0KPiA+DQo+ID4gZGlm
ZiAtTmF1ciBncnViLTIuMDJ+YmV0YTIvZ3J1Yi1jb3JlL25ldC9ib290cC5jIGdydWItMi4wMn5i
ZXRhMi1qdG0tDQo+IGNsZWFuL2dydWItY29yZS9uZXQvYm9vdHAuYw0KPiA+IC0tLSBncnViLTIu
MDJ+YmV0YTIvZ3J1Yi1jb3JlL25ldC9ib290cC5jCTIwMTMtMTItMjQNCj4gMTE6NDA6MzEuMDAw
MDAwMDAwIC0wNTAwDQo+ID4gKysrIGdydWItMi4wMn5iZXRhMi1qdG0tY2xlYW4vZ3J1Yi1jb3Jl
L25ldC9ib290cC5jCTIwMTQtMDQtMTgNCj4gMjA6Mzg6MDUuODU4MjA4NjAwIC0wNDAwDQo+ID4g
QEAgLTE5MSwxOCArMjI3LDYgQEANCj4gPiAgICBpZiAoYnAtPmdhdGV3YXlfaXApDQo+ID4gICAg
ICB7DQo+ID4gICAgICAgIGdydWJfbmV0X25ldHdvcmtfbGV2ZWxfbmV0YWRkcmVzc190IHRhcmdl
dDsNCj4gPiAtICAgICAgZ3J1Yl9uZXRfbmV0d29ya19sZXZlbF9hZGRyZXNzX3QgZ3c7DQo+ID4g
LSAgICAgIGNoYXIgKnJuYW1lOw0KPiA+IC0NCj4gPiAtICAgICAgdGFyZ2V0LnR5cGUgPSBHUlVC
X05FVF9ORVRXT1JLX0xFVkVMX1BST1RPQ09MX0lQVjQ7DQo+ID4gLSAgICAgIHRhcmdldC5pcHY0
LmJhc2UgPSBicC0+c2VydmVyX2lwOw0KPiA+IC0gICAgICB0YXJnZXQuaXB2NC5tYXNrc2l6ZSA9
IDMyOw0KPiA+IC0gICAgICBndy50eXBlID0gR1JVQl9ORVRfTkVUV09SS19MRVZFTF9QUk9UT0NP
TF9JUFY0Ow0KPiA+IC0gICAgICBndy5pcHY0ID0gYnAtPmdhdGV3YXlfaXA7DQo+ID4gLSAgICAg
IHJuYW1lID0gZ3J1Yl94YXNwcmludGYgKCIlczpndyIsIG5hbWUpOw0KPiA+IC0gICAgICBpZiAo
cm5hbWUpDQo+ID4gLQlncnViX25ldF9hZGRfcm91dGVfZ3cgKHJuYW1lLCB0YXJnZXQsIGd3KTsN
Cj4gPiAtICAgICAgZ3J1Yl9mcmVlIChybmFtZSk7DQo+ID4NCj4gPiAgICAgICAgdGFyZ2V0LnR5
cGUgPSBHUlVCX05FVF9ORVRXT1JLX0xFVkVMX1BST1RPQ09MX0lQVjQ7DQo+ID4gICAgICAgIHRh
cmdldC5pcHY0LmJhc2UgPSBicC0+Z2F0ZXdheV9pcDsNCj4gPg0KPiA+IF9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fDQo+ID4gR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QNCj4gPiBHcnViLWRldmVsQGdudS5vcmcNCj4gPiBodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsDQo+ID4NCj4gDQoNCg==

