Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RNOxg-0006oH-Pk
	for mharc-grub-devel@gnu.org; Mon, 07 Nov 2011 08:10:04 -0500
Received: from eggs.gnu.org ([140.186.70.92]:45657)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <johan.lenthamre@saabgroup.com>) id 1RNOxZ-0006n2-Rd
	for grub-devel@gnu.org; Mon, 07 Nov 2011 08:10:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <johan.lenthamre@saabgroup.com>) id 1RNOxV-0000ax-Q4
	for grub-devel@gnu.org; Mon, 07 Nov 2011 08:09:57 -0500
Received: from weald.air.saab.se ([136.163.212.3]:57981)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <johan.lenthamre@saabgroup.com>) id 1RNOxV-0000aD-H6
	for grub-devel@gnu.org; Mon, 07 Nov 2011 08:09:53 -0500
Received: from mailhub1.air.saab.se ([136.163.213.4])
	by weald.air.saab.se (8.13.6/8.13.6) with ESMTP id pA7D9gDJ017940
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Mon, 7 Nov 2011 14:09:42 +0100
Received: from corpappl741.corp.saab.se ([136.163.101.16])
	by mailhub1.air.saab.se (8.13.8/8.13.8) with ESMTP id pA7D9QBf003323
	for <grub-devel@gnu.org>; Mon, 7 Nov 2011 14:09:26 +0100
Received: from CORPAPPL747.corp.saab.se ([169.254.4.228]) by
	corpappl741.corp.saab.se ([136.163.101.16]) with mapi id 14.01.0289.001;
	Mon, 7 Nov 2011 14:09:26 +0100
From: Lenthamre Johan <johan.lenthamre@saabgroup.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: Stall due to babble when reading card ATR from CCID device
	using UHCI
Thread-Topic: Stall due to babble when reading card ATR from CCID device
	using UHCI
Thread-Index: AQHMmzfLNvWBzAnSSESHFXkb/PiU9ZWhQiLA
Date: Mon, 7 Nov 2011 13:09:25 +0000
Message-ID: <337158B407DC184B80C1AAF740ABE8A701B457@corpappl747.corp.saab.se>
References: <337158B407DC184B80C1AAF740ABE8A701B2BD@corpappl747.corp.saab.se>
	<1320441689.19968.52.camel@pracovna>
In-Reply-To: <1320441689.19968.52.camel@pracovna>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.77.171]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: pA7D9QBf003323
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=0.293, required 5, BAYES_00 -0.50,
	RDNS_NONE 0.79)
X-Saab-MailScanner-From: johan.lenthamre@saabgroup.com
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.0rc2
	(weald.air.saab.se [136.163.212.3]);
	Mon, 07 Nov 2011 14:09:42 +0100 (CET)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 136.163.212.3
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
X-List-Received-Date: Mon, 07 Nov 2011 13:10:03 -0000

SGkgQWxlcywNCg0KSSdtIGZhaXJseSBuZXcgdG8gVVNCIGF0IHRoaXMgbG93ZXIgbGV2ZWwsIGFu
ZCBJIHJlYWxpemVkIHRoYXQgSSB1c2VkIHRoZSB3cm9uZyByZWFkIEFQSSBjYWxsLiBTaW5jZSB0
aGUgQVRSIGlzIG9mIHZhcmlhYmxlIHNpemUgSSBzaG91bGQndmUgdXNlIHRoZSBncnViX3VzYl9i
dWxrX3JlYWRfZXh0ZW5kZWQoKSBjYWxsLiBSZWFkaW5nIGxlc3MgcmVzdWx0ZWQgaW4gYmFiYmxl
IGFuZCByZWFkaW5nIHRvbyBtdWNoIGluIGEgdGltZW91dC4gVXNpbmcgcmVhZF9leHRlbmRlZCgp
IHdvcmtlZCBmaW5lLg0KDQpBbGVzLCBJIGFsc28gZG93bmxvYWRlZCB5b3VyIEVIQ0kgYnJhbmNo
OyBhbnkgaWRlYSB3aGVuL2lmIGl0IHdpbGwgc3VwcG9ydCBjb21wYW5pb24gY29udHJvbGxlcnM/
DQoNCkFueWhvdywgdGhhbmtzIGZvciB5b3VyIGlucHV0IQ0KDQpSZWdhcmRzLA0KDQovSm9oYW4N
Cg0KLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCkZyb206IGdydWItZGV2ZWwtYm91bmNlcytq
b2hhbi5sZW50aGFtcmU9c2FhYmdyb3VwLmNvbUBnbnUub3JnIFttYWlsdG86Z3J1Yi1kZXZlbC1i
b3VuY2VzK2pvaGFuLmxlbnRoYW1yZT1zYWFiZ3JvdXAuY29tQGdudS5vcmddIE9uIEJlaGFsZiBP
ZiBBbGXFoSBOZXNyc3RhDQpTZW50OiBkZW4gNCBub3ZlbWJlciAyMDExIDIyOjIxDQpUbzogVGhl
IGRldmVsb3BtZW50IG9mIEdOVSBHUlVCDQpTdWJqZWN0OiBSZTogU3RhbGwgZHVlIHRvIGJhYmJs
ZSB3aGVuIHJlYWRpbmcgY2FyZCBBVFIgZnJvbSBDQ0lEIGRldmljZSB1c2luZyBVSENJDQoNCkhp
LA0KDQpBRkFJSywgdGhlIGJhYmJsZSBpcyBmYXRhbCBidXMgZXJyb3Igd2hpY2ggc2hvdWxkIG5v
dCBub3JtYWxseSBvY2N1ciwgc28gaWYgWW91IGdldCBpdCByZWd1bGFybHksIHRoZXJlIGlzIHBy
b2JhYmx5IHNvbWV0aGluZyB3cm9uZyBpbiBwcm90b2NvbCBkYXRhIC8gcGFyYW1ldGVycyAvIHJl
cXVlc3Qgc2VudCBpbnRvIGRldmljZS4NCkkgZXhwZWN0IHRoYXQgb25seSByZXNldCBvZiB0aGUg
ZGV2aWNlIG9yIHNvbWUgY2xhc3Mtc3BlY2lmaWMgcmVzZXQgY2FuIGhlbHAgaW4gcmVjb3Zlcnku
IFRyeSBzZWUgaW50byByZWxhdGVkIENDSUQgY2xhc3Mgc3BlY2lmaWNhdGlvbiBvciBVU0INCjEu
MSBzcGVjaWZpY2F0aW9uIGZvciBidWJibGUgcmVjb3ZlcnkuDQpVbmZvcnR1bmF0ZWx5IEkgZG9u
J3Qga25vdyBVU0IgQ0NJRCBjbGFzcyBkZXZpY2UgcHJvdG9jb2wgKGFuZCBJIGhhdmUgbm8gdGlt
ZSB0byBzdHVkeSBpdCB5ZXQuLi4pLCBzbyBJIGNhbm5vdCBoZWxwIFlvdSBtb3JlLg0KDQpCUiwN
CkFsZXMNCg0KTGVudGhhbXJlIEpvaGFuIHDDrcWhZSB2IMSMdCAwMy4gMTEuIDIwMTEgdiAxMDow
NCArMDAwMDoNCj4gSGksDQo+IA0KPiBXaGVuIHJlYWRpbmcgY2FyZCBBVFIgZnJvbSBhIENDSUQg
ZGV2aWNlIChSRFJfdG9fUENfRGF0YUJsb2NrKSwgdGhlIGJ1bGstaW4gZW5kcG9pbnQgaXMgc3Rh
bGxlZCBkdWUgdG8gYmFiYmxlLiBJIHN0aWxsIGdldCB0aGUgY29tcGxldGUgQVRSIHRob3VnaC4g
SSd2ZSBzdWNjZXNzZnVsbHkgaXNzdWVkIG90aGVyIGNvbW1hbmRzLCBzdWNoIGFzIFBDX3RvX1JE
Ul9HZXRTbG90U3RhdHVzIGFuZCByZWFkIGJhY2sgdGhlIHJlc3VsdCBvay4gVGhlIHJlYWRlciBp
cyBhIDIuMCBkZXZpY2UgcGx1Z2dlZCBpbnRvIGEgMS4xIGNvbnRyb2xsZXIgdXNpbmcgR1JVQidz
IFVIQ0kgZHJpdmVyLiBUaGUgVEQgc3RhdHVzIGlzIDB4MTg1MDAwMDk7IHN0YWxsICsgYmFiYmxl
LiBJIGFtIG5vdCByZWFsbHkgc3VyZSB3aGVyZSB0byBnbyBmcm9tIGhlcmUgb3Igd2hlcmUgdG8g
c3RhcnQgbG9va2luZy4gQW55IGhpbnRzIGFyZSBhcHByZWNpYXRlZC4NCj4gDQo+IENsZWFyIGhh
bHQgZG9lc24ndCBzb2x2ZSB0aGUgaXNzdWUuDQo+IA0KPiBCUg0KPiANCj4gL0pvaGFuDQo+IA0K
PiAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0NCj4gSm9oYW4gTGVudGhh
bXJlDQo+IFNvZnR3YXJlIEVuZ2luZWVyDQo+IENvbW1hbmQgYW5kIENvbnRyb2wgU3lzdGVtcyBE
aXZpc2lvbg0KPiBTZWN1cml0eSBhbmQgRGVmZW5jZSBTb2x1dGlvbnMNCj4gVGVsZXBob25lOiAr
NDYgOCA1ODA4IDQ4MTgNCj4gTW9iaWxlOiArNDYgNzMgNDM3IDQ4MTgNCj4gam9oYW4ubGVudGhh
bXJlQHNhYWJncm91cC5jb20NCj4gU2FhYg0KPiBOZXR0b3bDpGdlbiA2DQo+IFNFLTE3NSA4OCBK
w6RyZsOkbGxhDQo+IHd3dy5zYWFiZ3JvdXAuY29tDQo+IC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLQ0KPiBUaGlzIGUtbWFpbCBpcyBwcml2YXRlIGFuZCBjb25maWRlbnRp
YWwgYmV0d2VlbiB0aGUgc2VuZGVyIGFuZCB0aGUgYWRkcmVzc2VlLiBJbiB0aGUgZXZlbnQgb2Yg
bWlzZGlyZWN0aW9uLCB0aGUgcmVjaXBpZW50IGlzIHByb2hpYml0ZWQgZnJvbSB1c2luZywgY29w
eWluZyBvciBkaXNzZW1pbmF0aW5nIGl0IG9yIGFueSBpbmZvcm1hdGlvbiBpbiBpdC4gUGxlYXNl
IG5vdGlmeSB0aGUgYWJvdmUgb2YgYW55IHN1Y2ggbWlzZGlyZWN0aW9uLg0KPiANCj4gDQo+IA0K
PiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXw0KPiBHcnVi
LWRldmVsIG1haWxpbmcgbGlzdA0KPiBHcnViLWRldmVsQGdudS5vcmcNCj4gaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbA0KPiANCg0KDQoNCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fDQpHcnViLWRldmVsIG1haWxp
bmcgbGlzdA0KR3J1Yi1kZXZlbEBnbnUub3JnDQpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsDQo=

