Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SkMRG-0004Yu-Vk
	for mharc-grub-devel@gnu.org; Thu, 28 Jun 2012 17:39:46 -0400
Received: from eggs.gnu.org ([208.118.235.92]:47603)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stuart_Hayes@Dell.com>) id 1SkMRD-0004XQ-V8
	for grub-devel@gnu.org; Thu, 28 Jun 2012 17:39:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Stuart_Hayes@Dell.com>) id 1SkMRC-0005bl-8U
	for grub-devel@gnu.org; Thu, 28 Jun 2012 17:39:43 -0400
Received: from ausxipps301.us.dell.com ([143.166.148.223]:19321)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stuart_Hayes@Dell.com>)
	id 1SkMRC-0005ak-2y; Thu, 28 Jun 2012 17:39:42 -0400
X-Loopcount0: from 10.175.216.250
From: <Stuart_Hayes@Dell.com>
To: <grub-devel@gnu.org>
Date: Thu, 28 Jun 2012 16:39:35 -0500
Subject: RE: [bug #36532] boot in EFI mode (x86_64) fails on some systems
Thread-Topic: [bug #36532] boot in EFI mode (x86_64) fails on some systems
Thread-Index: Ac1Upn8Dr/cunmb6Rz6nVsWYFZTrKwAABifwADOwT1A=
Message-ID: <959D45574D89AF41A9DADF6F446A2E9A2AEC085488@AUSX7MCPS310.AMER.DELL.COM>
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
X-Received-From: 143.166.148.223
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
X-List-Received-Date: Thu, 28 Jun 2012 21:39:45 -0000

PiA+ID4NCj4gPiA+IFZsYWRpbWlyLA0KPiA+ID4NCj4gPiA+IFRoZSAyLjAwcmMxIHZlcnNpb24g
b2YgZ3J1YjIgc3RpbGwgZG9lc24ndCBmaXggdGhlIGVmaSBtZW1vcnkgbWFwDQo+ID4gYnVmZmVy
IHNpemUgSSd2ZSBiZWVuIHdvcmtpbmcgb24gKHRob3VnaCBJIGNhbiBzZWUgeW91IGFyZSBub3cN
Cj4gPiBhbGxvY2F0aW5nIHRoZSBlZmkgbWVtb3J5IG1hcCBidWZmZXIgdmVyeSBzaG9ydGx5IGJl
Zm9yZSB5b3UgYXJlDQo+ID4gY2FsbGluZyBncnViX2VmaV9maW5pc2hfYm9vdF9zZXJ2aWNlcygp
KS4NCj4gPiA+DQo+ID4gPiBJbmNyZWFzaW5nIHRoZSBtbWFwX3NpemUgaW4gZmluZF9lZmlfbW1h
cF9zaXplKCktLWFzIGluIHRoZSBwYXRjaA0KPiA+IGltbWVkaWF0ZWx5IGFib3ZlIHRoaXMgdGV4
dC0tZG9lcyBmaXggdGhlIHByb2JsZW0uICBFdmVuIGFkZGluZyAoMiA8PA0KPiA+IDEyKSAoaW5z
dGVhZCBvZiAoMSA8PCAxMikpIHRvIHRoZSBtbWFwX3NpemUgd2lsbCB3b3JrIG9uIHRoZSBzeXN0
ZW0NCj4gSSdtDQo+ID4gdGVzdGluZyB3aXRoLg0KPiA+ID4NCj4gPg0KPiA+IEkndmUgY2hhbmdl
ZCBpdCB0byAzLiBUaGFua3MuIEl0J3MgYW5ub3lpbmcgdGhhdCBldmVuIHN1Y2ggc2ltcGxlDQo+
ID4gb3BlcmF0aW9ucyBhcyB3ZSBoYXZlIGJldHdlZW4gZmluZF9lZmlfbW1hcCBhbmQgZmluaXNo
IGRyYXN0aWNhbGx5DQo+ID4gaW5jcmVhc2UgbWVtb3J5IG1hcCBzaXplLg0KPiA+DQo+ID4gLS0N
Cj4gPiBSZWdhcmRzDQo+ID4gVmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28N
Cj4gDQo+IFRoYW5rcyEgIEkgY29tcGxldGVseSBhZ3JlZSB0aGF0IGl0IGlzIGFubm95aW5nLg0K
PiANCg0KRllJLCB3aGlsZSBncnViLTIuMDAgd29ya3Mgb24gbXkgc3lzdGVtIG5vdywgc29tZW9u
ZSBlbHNlIGhlcmUgYXQgRGVsbCBoYXMgdGVzdGVkIGl0IGFuZCBmb3VuZCB0aGF0IGl0IHN0aWxs
IGRvZXNuJ3Qgd29yay4gIChJIHZlcmlmaWVkIHRoYXQgdGhleSB3ZXJlIGluZGVlZCB1c2luZyB2
ZXJzaW9uIDIuMDAsIGFuZCBzYXcgdGhlIGVycm9yIG15c2VsZikuDQoNCkkgaGF2ZSBubyBpZGVh
IGhvdyBvciB3aHkgdGhlIG1lbW9yeSBtYXAgc2l6ZSBpcyBncm93aW5nIHRoYXQgbXVjaC4gIEFz
IEkgZ2V0IHRpbWUsIEknbGwgdHJ5IHRvIGZpZ3VyZSB0aGF0IG91dC4uLg0KDQo=

