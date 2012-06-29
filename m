Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ski7r-0001oO-MO
	for mharc-grub-devel@gnu.org; Fri, 29 Jun 2012 16:49:11 -0400
Received: from eggs.gnu.org ([208.118.235.92]:43160)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stuart_Hayes@Dell.com>) id 1Ski7p-0001nX-70
	for grub-devel@gnu.org; Fri, 29 Jun 2012 16:49:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Stuart_Hayes@Dell.com>) id 1Ski7n-0007qk-Bw
	for grub-devel@gnu.org; Fri, 29 Jun 2012 16:49:08 -0400
Received: from ausxipps301.us.dell.com ([143.166.148.223]:31377)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stuart_Hayes@Dell.com>)
	id 1Ski7n-0007qJ-6b; Fri, 29 Jun 2012 16:49:07 -0400
X-Loopcount0: from 10.170.28.41
From: <Stuart_Hayes@Dell.com>
To: <grub-devel@gnu.org>
Date: Fri, 29 Jun 2012 15:49:01 -0500
Subject: RE: [bug #36532] boot in EFI mode (x86_64) fails on some systems
Thread-Topic: [bug #36532] boot in EFI mode (x86_64) fails on some systems
Thread-Index: Ac1Upn8Dr/cunmb6Rz6nVsWYFZTrKwAABifwADOwT1AAMF4BQA==
Message-ID: <959D45574D89AF41A9DADF6F446A2E9A2AEC0F46AF@AUSX7MCPS310.AMER.DELL.COM>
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
X-List-Received-Date: Fri, 29 Jun 2012 20:49:10 -0000

PiA+ID4gPiBWbGFkaW1pciwNCj4gPiA+ID4NCj4gPiA+ID4gVGhlIDIuMDByYzEgdmVyc2lvbiBv
ZiBncnViMiBzdGlsbCBkb2Vzbid0IGZpeCB0aGUgZWZpIG1lbW9yeSBtYXANCj4gPiA+IGJ1ZmZl
ciBzaXplIEkndmUgYmVlbiB3b3JraW5nIG9uICh0aG91Z2ggSSBjYW4gc2VlIHlvdSBhcmUgbm93
DQo+ID4gPiBhbGxvY2F0aW5nIHRoZSBlZmkgbWVtb3J5IG1hcCBidWZmZXIgdmVyeSBzaG9ydGx5
IGJlZm9yZSB5b3UgYXJlDQo+ID4gPiBjYWxsaW5nIGdydWJfZWZpX2ZpbmlzaF9ib290X3NlcnZp
Y2VzKCkpLg0KPiA+ID4gPg0KPiA+ID4gPiBJbmNyZWFzaW5nIHRoZSBtbWFwX3NpemUgaW4gZmlu
ZF9lZmlfbW1hcF9zaXplKCktLWFzIGluIHRoZSBwYXRjaA0KPiA+ID4gaW1tZWRpYXRlbHkgYWJv
dmUgdGhpcyB0ZXh0LS1kb2VzIGZpeCB0aGUgcHJvYmxlbS4gIEV2ZW4gYWRkaW5nICgyDQo+IDw8
DQo+ID4gPiAxMikgKGluc3RlYWQgb2YgKDEgPDwgMTIpKSB0byB0aGUgbW1hcF9zaXplIHdpbGwg
d29yayBvbiB0aGUgc3lzdGVtDQo+ID4gSSdtDQo+ID4gPiB0ZXN0aW5nIHdpdGguDQo+ID4gPiA+
DQo+ID4gPg0KPiA+ID4gSSd2ZSBjaGFuZ2VkIGl0IHRvIDMuIFRoYW5rcy4gSXQncyBhbm5veWlu
ZyB0aGF0IGV2ZW4gc3VjaCBzaW1wbGUNCj4gPiA+IG9wZXJhdGlvbnMgYXMgd2UgaGF2ZSBiZXR3
ZWVuIGZpbmRfZWZpX21tYXAgYW5kIGZpbmlzaCBkcmFzdGljYWxseQ0KPiA+ID4gaW5jcmVhc2Ug
bWVtb3J5IG1hcCBzaXplLg0KPiA+ID4NCj4gPiA+IC0tDQo+ID4gPiBSZWdhcmRzDQo+ID4gPiBW
bGFkaW1pciAnz4YtY29kZXIvcGhjb2RlcicgU2VyYmluZW5rbw0KPiA+DQo+ID4gVGhhbmtzISAg
SSBjb21wbGV0ZWx5IGFncmVlIHRoYXQgaXQgaXMgYW5ub3lpbmcuDQo+ID4NCj4gDQo+IEZZSSwg
d2hpbGUgZ3J1Yi0yLjAwIHdvcmtzIG9uIG15IHN5c3RlbSBub3csIHNvbWVvbmUgZWxzZSBoZXJl
IGF0IERlbGwNCj4gaGFzIHRlc3RlZCBpdCBhbmQgZm91bmQgdGhhdCBpdCBzdGlsbCBkb2Vzbid0
IHdvcmsuICAoSSB2ZXJpZmllZCB0aGF0DQo+IHRoZXkgd2VyZSBpbmRlZWQgdXNpbmcgdmVyc2lv
biAyLjAwLCBhbmQgc2F3IHRoZSBlcnJvciBteXNlbGYpLg0KPiANCj4gSSBoYXZlIG5vIGlkZWEg
aG93IG9yIHdoeSB0aGUgbWVtb3J5IG1hcCBzaXplIGlzIGdyb3dpbmcgdGhhdCBtdWNoLiAgQXMN
Cj4gSSBnZXQgdGltZSwgSSdsbCB0cnkgdG8gZmlndXJlIHRoYXQgb3V0Li4uDQoNCkZZSSBhZ2Fp
bjoNCg0KSSd2ZSBmb3VuZCB0aGUgcHJvYmxlbS4gIFRoZSBtZW1vcnkgbWFwIGlzIG5vdCBncm93
aW5nIHdpbGRseS4uLiBpdCBpcyBtb3JlIG9mIGEgZmlybXdhcmUgInF1aXJrLiIgIFRoZSBmaXJt
d2FyZSBpcyB0aGlua2luZyBpdCBuZWVkcyBhIGxhcmdlciBidWZmZXIgdGhhbiBpdCBhY3R1YWxs
eSBuZWVkcy4gIFNvIGNhbGxzIHRvIEdldE1lbW9yeU1hcCB3aXRoIGEgYnVmZmVyIHRoYXQgaXMg
c21hbGxlciB0aGFuIChzYXkpIDUyMzY4IGJ5dGVzIHdpbGwgcmV0dXJuIEVGSV9CVUZGRVJfVE9P
X1NNQUxMIGFuZCBzYXkgdGhhdCB0aGUgYnVmZmVyIG5lZWRzIHRvIGJlIDUyMzY4IGJ5dGVzLCBi
dXQgdGhlbiB3aGVuIHlvdSBjYWxsIGl0IHdpdGggYSBidWZmZXIgdGhhdCdzIDUyMzY4IGJ5dGVz
LCBpdCB3aWxsIHB1dCB0aGUgbWVtb3J5IG1hcCBpbnRvIHRoZSBidWZmZXIgYW5kIHRlbGwgeW91
IHRoYXQgdGhlIG1lbW9yeSBtYXAgaXMgaW4gZmFjdCBvbmx5IChzYXkpIDI0NTc2IGJ5dGVzLg0K
DQpVbmZvcnR1bmF0ZWx5LCByaWdodCBub3csIGZpbmRfZWZpX21tYXBfc2l6ZSgpIHdpbGwgdGhl
biByZXR1cm4gMjQ1NzYgYnl0ZXMgKHBsdXMgMyBwYWdlcywgYWxpZ25lZCB0byBhIHBhZ2Ugc2l6
ZSksIHdoaWNoIGlzbid0IGVub3VnaCwgYnV0IG5vdCBiZWNhdXNlIHRoZSBtZW1vcnkgbWFwIHNp
emUgaXMgZ3Jvd2luZy4uLg0KDQpJJ2xsIHNlbmQgaW4gYSBwYXRjaCBmb3IgZ3J1YiB0aGF0IHdp
bGwgbWFrZSBpdCBpbW11bmUgdG8gdGhpcyBxdWlyay4uLiBpdCBzaG91bGQgYmUgcHJldHR5IGxv
dyByaXNrIChJJ20gdGhpbmtpbmcgbW9kaWZ5IGZpbmRfZWZpX21tYXBfc2l6ZSgpIHRvIHVzZSB0
aGUgdmFsdWUgb2YgbW1hcF9zaXplIHRoYXQgd2FzIHBhc3NlZCB0byBncnViX2VmaV9nZXRfbWVt
b3J5X21hcCgpLCByYXRoZXIgdGhhbiB0aGUgdmFsdWUgb2YgbW1hcF9zaXplIHRoYXQgd2FzIHJl
dHVybmVkIGZyb20gdGhhdCBmdW5jdGlvbi4pICBXaXRoIHRoYXQsIEkgZG9uJ3QgYmVsaWV2ZSBp
dCB3b3VsZCBldmVuIG5lZWQgdG8gYWRkIDMgcGFnZXMgdG8gdGhlIG1lbW9yeSBtYXAgc2l6ZSAo
SSB3YXRjaGVkIHRoZSBtZW1vcnkgbWFwIHNpemUsIGFuZCBpdCBpcyBub3QgZ3Jvd2luZyBzaWdu
aWZpY2FudGx5KS4NCg0KU3R1YXJ0DQo=

