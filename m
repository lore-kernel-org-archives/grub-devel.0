Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SjyOv-0005yi-6O
	for mharc-grub-devel@gnu.org; Wed, 27 Jun 2012 15:59:45 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36777)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stuart_Hayes@Dell.com>) id 1SjyOs-0005ty-E3
	for grub-devel@gnu.org; Wed, 27 Jun 2012 15:59:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Stuart_Hayes@Dell.com>) id 1SjyOq-0000KM-HL
	for grub-devel@gnu.org; Wed, 27 Jun 2012 15:59:41 -0400
Received: from ausxipps301.us.dell.com ([143.166.148.223]:58511)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stuart_Hayes@Dell.com>)
	id 1SjyOm-0000B7-AM; Wed, 27 Jun 2012 15:59:36 -0400
X-Loopcount0: from 10.175.216.249
From: <Stuart_Hayes@Dell.com>
To: <phcoder@gmail.com>
Date: Wed, 27 Jun 2012 14:59:29 -0500
Subject: RE: [bug #36532] boot in EFI mode (x86_64) fails on some systems
Thread-Topic: [bug #36532] boot in EFI mode (x86_64) fails on some systems
Thread-Index: Ac1I1LPkSiv+F6tbSaGsVZT63mDGBwACV+0QAu/Ou0A=
Message-ID: <959D45574D89AF41A9DADF6F446A2E9A2AEC020701@AUSX7MCPS310.AMER.DELL.COM>
References: <20120523-193311.sv88235.49420@savannah.gnu.org>
	<20120531-112908.sv72589.64321@savannah.gnu.org>
	<959D45574D89AF41A9DADF6F446A2E9A2AE507A772@AUSX7MCPS310.AMER.DELL.COM>
	<959D45574D89AF41A9DADF6F446A2E9A2AE55A707B@AUSX7MCPS310.AMER.DELL.COM>
	<4FD1180B.8090709@gmail.com>
	<959D45574D89AF41A9DADF6F446A2E9A2AE5668374@AUSX7MCPS310.AMER.DELL.COM>
	<4FD646FE.4050301@gmail.com>
	<959D45574D89AF41A9DADF6F446A2E9A2AE56AEA8E@AUSX7MCPS310.AMER.DELL.COM>
	<4FD79D9E.6010702@gmail.com> 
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
Cc: bug-grub@gnu.org, grub-devel@gnu.org, Jared_Dominguez@DELL.com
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
X-List-Received-Date: Wed, 27 Jun 2012 19:59:43 -0000

PiANCj4gV2VsbCwgdGhpcyB3b3JrcywgdG9vIChvbiB0b3Agb2YgSEVBRCBmcm9tIDcganVuZSku
DQo+IA0KPiANCj4gLS0tIC4uLy4uL2dydWIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2xpbnV4LmMJ
MjAxMi0wNS0zMQ0KPiAxMjo1OToxOS4wMDAwMDAwMDAgLTA0MDANCj4gKysrIGdydWItY29yZS9s
b2FkZXIvaTM4Ni9saW51eC5jCTIwMTItMDYtMTIgMjA6NDc6NTEuNDU1NzE4MDU1IC0wNDAwDQo+
IEBAIC0xMzksNyArMTM5LDcgQEAgZmluZF9lZmlfbW1hcF9zaXplICh2b2lkKQ0KPiANCj4gICAg
LyogSW5jcmVhc2UgdGhlIHNpemUgYSBiaXQgZm9yIHNhZmV0eSwgYmVjYXVzZSBHUlVCIGFsbG9j
YXRlcyBtb3JlDQo+IG9uDQo+ICAgICAgIGxhdGVyLCBhbmQgRUZJIGl0c2VsZiBtYXkgYWxsb2Nh
dGUgbW9yZS4gICovDQo+IC0gIG1tYXBfc2l6ZSArPSAoMSA8PCAxMik7DQo+ICsgIG1tYXBfc2l6
ZSArPSAoMyA8PCAxMik7DQo+IA0KPiAgICBtbWFwX3NpemUgPSBwYWdlX2FsaWduIChtbWFwX3Np
emUpOw0KPiAgICByZXR1cm4gbW1hcF9zaXplOw0KDQpWbGFkaW1pciwNCg0KVGhlIDIuMDByYzEg
dmVyc2lvbiBvZiBncnViMiBzdGlsbCBkb2Vzbid0IGZpeCB0aGUgZWZpIG1lbW9yeSBtYXAgYnVm
ZmVyIHNpemUgSSd2ZSBiZWVuIHdvcmtpbmcgb24gKHRob3VnaCBJIGNhbiBzZWUgeW91IGFyZSBu
b3cgYWxsb2NhdGluZyB0aGUgZWZpIG1lbW9yeSBtYXAgYnVmZmVyIHZlcnkgc2hvcnRseSBiZWZv
cmUgeW91IGFyZSBjYWxsaW5nIGdydWJfZWZpX2ZpbmlzaF9ib290X3NlcnZpY2VzKCkpLg0KDQpJ
bmNyZWFzaW5nIHRoZSBtbWFwX3NpemUgaW4gZmluZF9lZmlfbW1hcF9zaXplKCktLWFzIGluIHRo
ZSBwYXRjaCBpbW1lZGlhdGVseSBhYm92ZSB0aGlzIHRleHQtLWRvZXMgZml4IHRoZSBwcm9ibGVt
LiAgRXZlbiBhZGRpbmcgKDIgPDwgMTIpIChpbnN0ZWFkIG9mICgxIDw8IDEyKSkgdG8gdGhlIG1t
YXBfc2l6ZSB3aWxsIHdvcmsgb24gdGhlIHN5c3RlbSBJJ20gdGVzdGluZyB3aXRoLg0KDQpBcyBp
cywgdGhvdWdoLCAyLjAwcmMxIGZhaWxzIHRvIGJvb3QsIHdpdGggdGhlIGVycm9yIG1lc3NhZ2Ug
Im1lbW9yeSBtYXAgYnVmZmVyIGlzIHRvbyBzbWFsbCIuDQoNClRoYW5rcywNClN0dWFydA0KDQo=

