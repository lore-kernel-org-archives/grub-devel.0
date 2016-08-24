Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bciNx-00064J-OV
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2016 20:19:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34068)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bass6@llnl.gov>) id 1bcgs7-0003DN-BV
	for grub-devel@gnu.org; Wed, 24 Aug 2016 18:42:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bass6@llnl.gov>) id 1bcgs1-0007nU-9S
	for grub-devel@gnu.org; Wed, 24 Aug 2016 18:42:10 -0400
Received: from prdiron-2.llnl.gov ([128.15.143.172]:56666)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bass6@llnl.gov>) id 1bcgs0-0007mp-Vs
	for grub-devel@gnu.org; Wed, 24 Aug 2016 18:42:05 -0400
X-Attachments: 
Received: from prdexhub-01-snat.llnl.gov (HELO PRDEXHUB-01.the-lab.llnl.gov)
	([128.15.143.213])
	by prdiron-2.llnl.gov with ESMTP; 24 Aug 2016 15:42:02 -0700
Received: from PRDEXMBX-06.the-lab.llnl.gov ([169.254.6.66]) by
	PRDEXHUB-01.the-lab.llnl.gov ([128.15.143.150]) with mapi id
	14.03.0279.002; Wed, 24 Aug 2016 15:42:02 -0700
From: "Bass, Ned" <bass6@llnl.gov>
To: Toomas Soome <tsoome@me.com>, Andrei Borzenkov <arvidjaar@gmail.com>
CC: "Behlendorf, Brian D." <behlendorf1@llnl.gov>, The development of GNU GRUB
	<grub-devel@gnu.org>
Subject: RE: [bug #48885] zfs_mount fails with `org.zfsonlinux:large_dnode`
	enabled: Unsupported features in pool
Thread-Topic: [bug #48885] zfs_mount fails with `org.zfsonlinux:large_dnode`
	enabled: Unsupported features in pool
Thread-Index: AQHR/jJz7sPMSdPxp0eoUbEFgTAtK6BZAC0AgAAO2QCAAAYugP//kp1Q
Date: Wed, 24 Aug 2016 22:42:01 +0000
Message-ID: <DB841DA35D091B4ABE57FB4F7C97D0125F92D752@PRDEXMBX-06.the-lab.llnl.gov>
References: <20160824-172152.sv105496.85466@savannah.gnu.org>
	<ef1558f8-5ad3-17ea-0669-93d7dd201fdf@gmail.com>
	<E036F096-7C34-41F0-849E-80E792642501@me.com> <57BDFF4C.60806@llnl.gov>
	<14abee20-6157-76ec-d6c7-f2a6da73ab82@gmail.com>
	<C6649701-6AB7-4F24-AB32-831213C42FA6@me.com>
In-Reply-To: <C6649701-6AB7-4F24-AB32-831213C42FA6@me.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.253.134.133]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 128.15.143.172
X-Mailman-Approved-At: Wed, 24 Aug 2016 20:19:06 -0400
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
X-List-Received-Date: Wed, 24 Aug 2016 22:42:12 -0000

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBUb29tYXMgU29vbWUgW21haWx0
bzp0c29vbWVAbWUuY29tXQ0KPiBTZW50OiBXZWRuZXNkYXksIEF1Z3VzdCAyNCwgMjAxNiAyOjI2
IFBNDQo+IFRvOiBBbmRyZWkgQm9yemVua292DQo+IENjOiBCZWhsZW5kb3JmLCBCcmlhbiBELjsg
VGhlIGRldmVsb3BtZW50IG9mIEdOVSBHUlVCOyBCYXNzLCBOZWQNCj4gU3ViamVjdDogUmU6IFti
dWcgIzQ4ODg1XSB6ZnNfbW91bnQgZmFpbHMgd2l0aCBgb3JnLnpmc29ubGludXg6bGFyZ2VfZG5v
ZGVgDQo+IGVuYWJsZWQ6IFVuc3VwcG9ydGVkIGZlYXR1cmVzIGluIHBvb2wNCj4gDQo+IA0KPiA+
IE9uIDI1LiBhdWcgMjAxNiwgYXQgMDowNCwgQW5kcmVpIEJvcnplbmtvdiA8YXJ2aWRqYWFyQGdt
YWlsLmNvbT4gd3JvdGU6DQo+ID4NCj4gPiAyNC4wOC4yMDE2IDIzOjEwLCBCcmlhbiBCZWhsZW5k
b3JmINC/0LjRiNC10YI6DQo+ID4+IFRob21hcywNCj4gPj4NCj4gPj4gWW91IHNob3VsZCBiZSBh
YmxlIHRvIHNpbXBseSBhZGQgJ29yZy56ZnNvbmxpbnV4OmxhcmdlX2Rub2RlJyB0byB0aGUNCj4g
Pj4gbGlzdCBvZiBzdXBwb3J0ZWQgZmVhdHVyZXMuICBBcyBsb25nIGFzIHRoZSBkYXRhc2V0IHBy
b3BlcnR5IGRub2Rlc2l6ZQ0KPiA+PiBpcyBzZXQgdG8gbGVnYWN5IHRoZXJlIHdvbid0IGJlIGFu
eSBvbi1kaXNrIGZvcm1hdCBjaGFuZ2VzLiAgVGhlIGRub2Rlcw0KPiA+PiBvbiBkaXNrIHdpbGwg
c3RpbGwgYmUgNTEyIGJ5dGVzIGluIHNpemUgYW5kIGl0IHdpbGwganVzdCBsZXZlcmFnZSBzb21l
DQo+ID4+IHByZXZpb3VzbHkgdW51c2VkIHBhZCBzcGFjZSBpbiB0aGUgZG5vZGVfcGh5c190Lg0K
PiA+Pg0KPiA+PiBTaW5jZSB3ZSB3ZXJlIGNvbmNlcm5lZCBhYm91dCBncnViIHN1cHBvcnQgdGhl
IHpmcyBjb21tYW5kIG5vdyBwcm9oaWJpdHMNCj4gPj4gdXNlcnMgZnJvbSBzZXR0aW5nIHRoZSBk
bm9kZXNpemUgcHJvcGVydHkgdG8gYSBub24tbGVnYWN5IHZhbHVlIGZvcg0KPiA+PiBkYXRhc2V0
cyB3aXRoIHRoZSBib290ZnMgcHJvcGVydHkgc2V0Lg0KPiA+Pg0KPiA+DQo+ID4gV2UgaGF2ZSBu
byB3YXkgdG8gcmVzdHJpY3Qgd2hpY2ggZmlsZXN5c3RlbXMgdXNlcnMgd2lsbCBhY2Nlc3MgYXQg
Ym9vdA0KPiA+IHRpbWUuIENhbiB3ZSBjaGVjayB2YWx1ZSBvZiB0aGlzIHByb3BlcnR5IGluIGdy
dWI/DQo+IA0KPiB5ZXMsIHRoaXMgaXMgZXhhY3RseSB3aHkgdGhlIGZlYXR1cmVzIGZvciByZWFk
IGxpc3QgZXhpc3QgLSBpZiB0aGUgcG9vbCBpcyBhZGRpbmcgZW50cnkNCj4gdGhlcmUgYW5kIGJv
b3QgbG9hZGVyIGRvZXMgbm90IGhhdmUgbWF0Y2hpbmcgZW50cnkgaW4gaXRzIGltcGxlbWVudGF0
aW9uLCB5b3UNCj4gZGVueSB0aGUgYWNjZXNzIHRvIHBvb2wuIFdoaWNoIGlzIGV4YWN0bHkgd2hh
dCBkaWQgaGFwcGVuIGZvciB0aGlzIHVzZXIuDQoNCkV4YWN0bHksIHRoZSBsYXJnZV9kbm9kZSBm
ZWF0dXJlIGlzIGFjdGl2ZSBvbiB0aGUgcG9vbCBpbiB0aGUgYnVnIHJlcG9ydCwgc28gdGhlIHJl
YWQgYWNjZXNzIHdhcyBjb3JyZWN0bHkgZGVuaWVkLiBVbmZvcnR1bmF0ZWx5IHRoaXMgZG9lc24n
dCBkaXN0aW5ndWlzaCB3aGljaCBkYXRhc2V0cyBhcmUgdXNpbmcgdGhlIGZlYXR1cmUsIHNvIGlm
IGFueSBkYXRhc2V0IGlzIHVzaW5nIHRoZSBmZWF0dXJlIGdydWItcHJvYmUgd2lsbCBmYWlsLiBX
ZSBjb3VsZCBhZGQgc3BlY2lhbCBoYW5kbGluZyB0byBjaGVjayBpZiB0aGUgcGFydGljdWxhciBk
YXRhc2V0IGluIHF1ZXN0aW9uIHVzZXMgdGhlIGZlYXR1cmUsIGJ1dCBJIGFncmVlIGl0IHdvdWxk
IGJlIGJlc3QgdG8gc2ltcGx5IGFkZCBmdWxsIHN1cHBvcnQgZm9yIHRoZSBmZWF0dXJlLiBBdCBt
aW5pbXVtLCB0aGF0IHdvdWxkIGludm9sdmU6DQoNCi0gVXBkYXRlIGFueSBzaXRlcyB0aGF0IHVz
ZSB0aGUgRE5PREVfU0laRSBtYWNybyB0byBkeW5hbWljYWxseSBjb21wdXRlIGEgc2l6ZSBiYXNl
ZCBvbiB0aGUgZG5fZXh0cmFfc2xvdHMgZmllbGQgb2YgdGhlIGRub2RlX3BoeXNfdC4gaS5lLiAo
KGRuLT5kbl9leHRyYV9zbG90cyArIDEpIDw8IEROT0RFX1NISUZUKQ0KLSBVcGRhdGUgYW55IHVz
ZSBvZiBkbi5kbl9zcGlsbCB0byB1c2UgdGhlIG5ldyBETl9TUElMTF9CTEtQVFIoZG5wKSBtYWNy
by4NCi0gU2V2ZXJhbCBzdHJ1Y3RzIGluIGdydWItY29yZS9mcy96ZnMvemZzLmMgaGF2ZSBhbiBl
bWJlZGRlZCBkbm9kZV9waHlzX3QuIFRoZXNlIG1heSBuZWVkIHRvIGJlIHJlZmFjdG9yZWQgdG8g
YWxsb3cgZm9yIHZhcmlhYmxlIHNpemluZy4NCg0KTGlrZSBCcmlhbiwgSSdkIGFsc28gYmUgaGFw
cHkgdG8gY2xhcmlmeSBhbnl0aGluZyBvciByZXZpZXcgYW55IHBhdGNoZXMuDQoNClRoYW5rcywN
Ck5lZA0K

