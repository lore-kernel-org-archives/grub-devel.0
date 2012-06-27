Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SjzKR-0005fD-7J
	for mharc-grub-devel@gnu.org; Wed, 27 Jun 2012 16:59:11 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36200)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stuart_Hayes@Dell.com>) id 1SjzKO-0005da-9f
	for grub-devel@gnu.org; Wed, 27 Jun 2012 16:59:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Stuart_Hayes@Dell.com>) id 1SjzKM-0004w4-IT
	for grub-devel@gnu.org; Wed, 27 Jun 2012 16:59:07 -0400
Received: from ausc60pc101.us.dell.com ([143.166.85.206]:4637)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stuart_Hayes@Dell.com>)
	id 1SjzKM-0004v8-DN; Wed, 27 Jun 2012 16:59:06 -0400
X-Loopcount0: from 10.175.216.250
From: <Stuart_Hayes@Dell.com>
To: <grub-devel@gnu.org>
Date: Wed, 27 Jun 2012 15:58:51 -0500
Subject: RE: [bug #36532] boot in EFI mode (x86_64) fails on some systems
Thread-Topic: [bug #36532] boot in EFI mode (x86_64) fails on some systems
Thread-Index: Ac1Upn8Dr/cunmb6Rz6nVsWYFZTrKwAABifw
Message-ID: <959D45574D89AF41A9DADF6F446A2E9A2AEC02084A@AUSX7MCPS310.AMER.DELL.COM>
References: <20120523-193311.sv88235.49420@savannah.gnu.org>
	<20120531-112908.sv72589.64321@savannah.gnu.org>
	<959D45574D89AF41A9DADF6F446A2E9A2AE507A772@AUSX7MCPS310.AMER.DELL.COM>
	<959D45574D89AF41A9DADF6F446A2E9A2AE55A707B@AUSX7MCPS310.AMER.DELL.COM>
	<4FD1180B.8090709@gmail.com>
	<959D45574D89AF41A9DADF6F446A2E9A2AE5668374@AUSX7MCPS310.AMER.DELL.COM>
	<4FD646FE.4050301@gmail.com>
	<959D45574D89AF41A9DADF6F446A2E9A2AE56AEA8E@AUSX7MCPS310.AMER.DELL.COM>
	<4FD79D9E.6010702@gmail.com>
	<959D45574D89AF41A9DADF6F446A2E9A2AEC020701@AUSX7MCPS310.AMER.DELL.COM>
	<4FEB721E.3080908@gmail.com>
In-Reply-To: <4FEB721E.3080908@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: en-US
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 143.166.85.206
Cc: bug-grub@gnu.org, Jared_Dominguez@DELL.com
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
X-List-Received-Date: Wed, 27 Jun 2012 20:59:09 -0000

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogZ3J1Yi1kZXZlbC1ib3Vu
Y2VzK3N0dWFydF9oYXllcz1kZWxsLmNvbUBnbnUub3JnIFttYWlsdG86Z3J1Yi0NCj4gZGV2ZWwt
Ym91bmNlcytzdHVhcnRfaGF5ZXM9ZGVsbC5jb21AZ251Lm9yZ10gT24gQmVoYWxmIE9mIFZsYWRp
bWlyICdmLQ0KPiBjb2Rlci9waGNvZGVyJyBTZXJiaW5lbmtvDQo+IFNlbnQ6IFdlZG5lc2RheSwg
SnVuZSAyNywgMjAxMiAzOjUxIFBNDQo+IFRvOiBIYXllcywgU3R1YXJ0DQo+IENjOiBidWctZ3J1
YkBnbnUub3JnOyBncnViLWRldmVsQGdudS5vcmc7IERvbWluZ3VleiwgSmFyZWQNCj4gU3ViamVj
dDogUmU6IFtidWcgIzM2NTMyXSBib290IGluIEVGSSBtb2RlICh4ODZfNjQpIGZhaWxzIG9uIHNv
bWUNCj4gc3lzdGVtcw0KPiANCj4gT24gMjcuMDYuMjAxMiAyMTo1OSwgU3R1YXJ0X0hheWVzQERl
bGwuY29tIHdyb3RlOg0KPiANCj4gPj4NCj4gPj4gV2VsbCwgdGhpcyB3b3JrcywgdG9vIChvbiB0
b3Agb2YgSEVBRCBmcm9tIDcganVuZSkuDQo+ID4+DQo+ID4+DQo+ID4+IC0tLSAuLi8uLi9ncnVi
L2dydWItY29yZS9sb2FkZXIvaTM4Ni9saW51eC5jCTIwMTItMDUtMzENCj4gPj4gMTI6NTk6MTku
MDAwMDAwMDAwIC0wNDAwDQo+ID4+ICsrKyBncnViLWNvcmUvbG9hZGVyL2kzODYvbGludXguYwky
MDEyLTA2LTEyIDIwOjQ3OjUxLjQ1NTcxODA1NQ0KPiAtMDQwMA0KPiA+PiBAQCAtMTM5LDcgKzEz
OSw3IEBAIGZpbmRfZWZpX21tYXBfc2l6ZSAodm9pZCkNCj4gPj4NCj4gPj4gICAgLyogSW5jcmVh
c2UgdGhlIHNpemUgYSBiaXQgZm9yIHNhZmV0eSwgYmVjYXVzZSBHUlVCIGFsbG9jYXRlcw0KPiBt
b3JlDQo+ID4+IG9uDQo+ID4+ICAgICAgIGxhdGVyLCBhbmQgRUZJIGl0c2VsZiBtYXkgYWxsb2Nh
dGUgbW9yZS4gICovDQo+ID4+IC0gIG1tYXBfc2l6ZSArPSAoMSA8PCAxMik7DQo+ID4+ICsgIG1t
YXBfc2l6ZSArPSAoMyA8PCAxMik7DQo+ID4+DQo+ID4+ICAgIG1tYXBfc2l6ZSA9IHBhZ2VfYWxp
Z24gKG1tYXBfc2l6ZSk7DQo+ID4+ICAgIHJldHVybiBtbWFwX3NpemU7DQo+ID4NCj4gPiBWbGFk
aW1pciwNCj4gPg0KPiA+IFRoZSAyLjAwcmMxIHZlcnNpb24gb2YgZ3J1YjIgc3RpbGwgZG9lc24n
dCBmaXggdGhlIGVmaSBtZW1vcnkgbWFwDQo+IGJ1ZmZlciBzaXplIEkndmUgYmVlbiB3b3JraW5n
IG9uICh0aG91Z2ggSSBjYW4gc2VlIHlvdSBhcmUgbm93DQo+IGFsbG9jYXRpbmcgdGhlIGVmaSBt
ZW1vcnkgbWFwIGJ1ZmZlciB2ZXJ5IHNob3J0bHkgYmVmb3JlIHlvdSBhcmUNCj4gY2FsbGluZyBn
cnViX2VmaV9maW5pc2hfYm9vdF9zZXJ2aWNlcygpKS4NCj4gPg0KPiA+IEluY3JlYXNpbmcgdGhl
IG1tYXBfc2l6ZSBpbiBmaW5kX2VmaV9tbWFwX3NpemUoKS0tYXMgaW4gdGhlIHBhdGNoDQo+IGlt
bWVkaWF0ZWx5IGFib3ZlIHRoaXMgdGV4dC0tZG9lcyBmaXggdGhlIHByb2JsZW0uICBFdmVuIGFk
ZGluZyAoMiA8PA0KPiAxMikgKGluc3RlYWQgb2YgKDEgPDwgMTIpKSB0byB0aGUgbW1hcF9zaXpl
IHdpbGwgd29yayBvbiB0aGUgc3lzdGVtIEknbQ0KPiB0ZXN0aW5nIHdpdGguDQo+ID4NCj4gDQo+
IEkndmUgY2hhbmdlZCBpdCB0byAzLiBUaGFua3MuIEl0J3MgYW5ub3lpbmcgdGhhdCBldmVuIHN1
Y2ggc2ltcGxlDQo+IG9wZXJhdGlvbnMgYXMgd2UgaGF2ZSBiZXR3ZWVuIGZpbmRfZWZpX21tYXAg
YW5kIGZpbmlzaCBkcmFzdGljYWxseQ0KPiBpbmNyZWFzZSBtZW1vcnkgbWFwIHNpemUuDQo+IA0K
PiAtLQ0KPiBSZWdhcmRzDQo+IFZsYWRpbWlyICfPhi1jb2Rlci9waGNvZGVyJyBTZXJiaW5lbmtv
DQoNClRoYW5rcyEgIEkgY29tcGxldGVseSBhZ3JlZSB0aGF0IGl0IGlzIGFubm95aW5nLg0KDQoN
Cg==

