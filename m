Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XvOS2-0004cF-Lc
	for mharc-grub-devel@gnu.org; Mon, 01 Dec 2014 05:43:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59516)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Parmeshwr_Prasad@dell.com>) id 1XvORw-0004bI-EC
	for grub-devel@gnu.org; Mon, 01 Dec 2014 05:43:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Parmeshwr_Prasad@dell.com>) id 1XvORr-0003Mj-GT
	for grub-devel@gnu.org; Mon, 01 Dec 2014 05:43:24 -0500
Received: from ausc60pc101.us.dell.com ([143.166.85.206]:20895)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Parmeshwr_Prasad@dell.com>) id 1XvORr-0003MQ-6e
	for grub-devel@gnu.org; Mon, 01 Dec 2014 05:43:19 -0500
DomainKey-Signature: s=smtpout; d=dell.com; c=nofws; q=dns;
	h=X-LoopCount0:X-IronPort-AV:From:To:CC:Date:Subject:
	Thread-Topic:Thread-Index:Message-ID:References:
	In-Reply-To:Accept-Language:Content-Language:
	X-MS-Has-Attach:X-MS-TNEF-Correlator:acceptlanguage:
	Content-Type:Content-Transfer-Encoding:MIME-Version:
	Return-Path;
	b=rnO8azUUMNKA9wIrGpjONbIRVtb18uBjm8qxSTefpZFPe3py3XcXbvVr
	2BaaUXUqPYMlSbDfoK2fVolZq4nSrj/HzB3YREYMhFn4AaTj8xULPtEEA
	1Qm/I4oYQo4QLmaPrzN5n4jDvA5cY0/xhq+XTWJiyMigUTxkf3QIz+/Vt
	U=;
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
	d=dell.com; i=@dell.com; q=dns/txt; s=smtpout;
	t=1417430599; x=1448966599;
	h=from:to:cc:date:subject:message-id:references:
	in-reply-to:content-transfer-encoding:mime-version;
	bh=3NrXlfPyrIR7wifHCVOkeWSrUFLlk9oddkUq9x4MYFo=;
	b=FEi5xDQHEeWnA/Q8WM4OINqcxlvxgSXB6YwTisG21qWSxXmST401pWg6
	0eMZ0vuvMyGfnBeNvofy/xedMjnZbzjT9RgyfI4npyJTambE2CCnM4pvU
	1SgJZBh8v8kYC0WTQ6gEOMmtJzZlwv299bCmKUFyQCOGbNwI3H18+PxVH E=;
X-LoopCount0: from 10.170.28.41
X-IronPort-AV: E=Sophos;i="5.07,493,1413262800"; d="scan'208";a="727226666"
From: <Parmeshwr_Prasad@Dell.com>
To: <arvidjaar@gmail.com>
Date: Mon, 1 Dec 2014 16:13:09 +0530
Subject: RE: Remotely choose a menu entry
Thread-Topic: Remotely choose a menu entry
Thread-Index: AdANUt3RtAFdJvgVQHSDhUZXmI89jwAAF5Zg
Message-ID: <EAEC0BCD44614F499E7CCE37C3B71F113793ECFCF6@BLRX7MCDC202.AMER.DELL.COM>
References: <CAODAU+pn9LOJV=j+QmgqzytZY8wmWxRQwJ_y1ToV_3bQnSO5iA@mail.gmail.com>
	<20141129190329.64cdf9c5@opensuse.site>
	<CAODAU+rqCyskunMaO7isRZxpa4iw0PTspvLULvz=1PrHswyCtA@mail.gmail.com>
	<EAEC0BCD44614F499E7CCE37C3B71F113793ECFC8F@BLRX7MCDC202.AMER.DELL.COM>
	<CAA91j0Wpi5-1J8oE5u1q0kgfeP2=aOW4-iYcmYZZ_H8PuZqHcQ@mail.gmail.com>
In-Reply-To: <CAA91j0Wpi5-1J8oE5u1q0kgfeP2=aOW4-iYcmYZZ_H8PuZqHcQ@mail.gmail.com>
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
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Mon, 01 Dec 2014 10:43:29 -0000

DQpJZiB5b3Ugd2FudGVkIHN5c3RlbSB0byBib290IHdpdGggd29sIHBhY2thZ2UgdGhlbiBpdCBz
aG91bGQgZ2V0IGtlcm5lbCBhbmQgaW5pdHJkIGZyb20gc29tZXdoZXJlLg0KV2hhdCBpcyB5b3Vy
IGZpbmFsIGdvYWw/IEhvdyB5b3Ugd2lsbCBnZXQgYWxsIHJlcXVpcmVkIGJpbmFyaWVzID8NCg0K
UmVnYXJkcw0KUGFybWVzaHdyDQoNCi0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQpGcm9tOiBB
bmRyZWkgQm9yemVua292IFttYWlsdG86YXJ2aWRqYWFyQGdtYWlsLmNvbV0gDQpTZW50OiBNb25k
YXksIERlY2VtYmVyIDAxLCAyMDE0IDQ6MDggUE0NClRvOiBQcmFzYWQsIFBhcm1lc2h3cg0KQ2M6
IFRoZSBkZXZlbG9wbWVudCBvZiBHTlUgR1JVQg0KU3ViamVjdDogUmU6IFJlbW90ZWx5IGNob29z
ZSBhIG1lbnUgZW50cnkNCg0KT24gTW9uLCBEZWMgMSwgMjAxNCBhdCAxMToxOSBBTSwgIDxQYXJt
ZXNod3JfUHJhc2FkQGRlbGwuY29tPiB3cm90ZToNCj4gSXMgeW91ciBpZGVhIGlzIHRvIHNlbmQg
a2VybmVsK2dydWIraW5pdHJhbWZzIHRocm91Z2ggbWFnaWMgcGFja2V0ID8NCg0KTm8uDQoNCj4g
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICANCj4gaWYgeWVzIHRo
ZW4gbG90IG9mIHdvbCBkZXNpZ24gc2hvdWxkIGNoYW5nZSBmaXJzdC4NCj4NCj4NCj4NCj4gUmVn
YXJkcw0KPg0KPiBQYXJtZXNod3INCj4NCj4NCj4NCj4gRnJvbTogZ3J1Yi1kZXZlbC1ib3VuY2Vz
K3Bhcm1lc2h3cl9wcmFzYWQ9ZGVsbC5jb21AZ251Lm9yZw0KPiBbbWFpbHRvOmdydWItZGV2ZWwt
Ym91bmNlcytwYXJtZXNod3JfcHJhc2FkPWRlbGwuY29tQGdudS5vcmddIE9uIA0KPiBCZWhhbGYg
T2YgQnJ1Z25hcmEgRGFuaWVsZQ0KPiBTZW50OiBTYXR1cmRheSwgTm92ZW1iZXIgMjksIDIwMTQg
OTo0NyBQTQ0KPiBUbzogQW5kcmVpIEJvcnplbmtvdjsgQnJ1Z25hcmEgRGFuaWVsZQ0KPiBDYzog
Z3J1Yi1kZXZlbEBnbnUub3JnDQo+IFN1YmplY3Q6IFJlOiBSZW1vdGVseSBjaG9vc2UgYSBtZW51
IGVudHJ5DQo+DQo+DQo+DQo+IEkgYW0gdGhpbmtpbmcgYWJvdXQgYSBzZWNyZXQga2V5IGtub3du
IGZyb20gYm90aCBzZW5kZXIgYW5kIHJlY2VpdmVyIA0KPiBhbmQgZW5jb2RlL2RlY29kZSB0aGUg
cGFja2V0IHVzaW5nIHRoaXMsIGEgc3Ryb25nIGFsZ29yaXRobSwgb2YgY291cnNlLg0KPg0KPiBJ
bCBnaW9ybm8gU2FiIDI5IE5vdiAyMDE0IDE3OjAzIEFuZHJlaSBCb3J6ZW5rb3YgPGFydmlkamFh
ckBnbWFpbC5jb20+IA0KPiBoYQ0KPiBzY3JpdHRvOg0KPg0KPiDQkiBTYXQsIDI5IE5vdiAyMDE0
IDAxOjEwOjI4ICswMDAwDQo+IEJydWduYXJhIERhbmllbGUgPGRhbmllbGVAYnJ1Z25hcmEubWU+
INC/0LjRiNC10YI6DQo+DQo+PiBIaSBhbGwuDQo+Pg0KPj4gSSdtIHRoaW5raW5nIGFib3V0IGEg
c3lzdGVtIHRoYXQgYm9vdHMgd2l0aCBhIHdvbCBwYWNrZXQuIFdobyBzZW5kcyANCj4+IHRoaXMg
cGFja2V0IGluIDk5JSBvZiBjYXNlcywgaXMgZmFyIGF3YXkgZnJvbSB0aGF0IGNvbXB1dGVyIGFu
ZCBpdCANCj4+IGNvdWxkIGJlIHVzZWZ1bCB0byBib290IGludG8gYSBkaWZmZXJlbnQgc3lzdGVt
IGluc3RlYWQgb2YgdGhlIA0KPj4gZGVmYXVsdCBvbmUuIChwbGVhc2Uga2VlcCBpbiBtaW5kIHRo
YXQgY2hhbmdpbmcgdGhlIGRlZmF1bHQgb3B0aW9uIGluIA0KPj4gZ3J1YiBpcyBub3QgYSBvcHRp
b24gZm9yIHRoaXMgc3BlY2lmaWMgdXNlIGNhc2UpDQo+Pg0KPj4gSWYgYSB3b2wgY2FuIGJlIGRl
bGl2ZXJlZCBzdWNjZXNzZnVsbHksIGFuIFVEUCBwYWNrZXQgY29udGFpbmluZyANCj4+IHNpbXBs
ZSBkYXRhcyBzaG91bGQgYmUgZW5vdWdoIHRvIGFjaGlldmUgdGhpcy4NCj4+DQo+PiBTb21ldGhp
bmcgbGlrZSB0aGlzOg0KPj4NCj4+IC0gTUFDOiB0aGUgZGVzdGluYXRpb24gZGV2aWNlIG1hYyBh
ZGRyZXNzDQo+PiAtIGNob2ljZTogYSBudW1iZXIgKGNhbiBiZSBlbXB0eSkNCj4+IC0gY29tbWFu
ZExpbmU6IGEgZnVsbCBjb21tYW5kbGluZSAoYSBjaG9pY2Ugb3IgdGhpcy4uKQ0KPj4gLSBtb3Jl
PyBJIGRvbid0IGtub3cgZm9yIG5vdy4uDQo+Pg0KPj4gVGhpcyBvcHRpb24gc2hvdWxkIGJlIGVu
YWJsZWQgaW4gdGhlIGdydWIuY29uZiBieSB0aGUgdXNlci4NCj4+DQo+PiBXaGF0IGRvIHlvdSB0
aGluayBhYm91dD8gQ291bGQgdGhpcyBiZSB1c2VmdWw/IEFtIEkgbWlzc2luZyANCj4+IHNvbWV0
aGluZywgbGlrZSBhIHRvb2wgdGhhdCBkb2VzIHRoaXMgYXV0b21hZ2ljYWxseT8NCj4+DQo+DQo+
IFllcywgaXQgY291bGQgcHJvYmFibHkgYmUgaW1wbGVtZW50ZWQgYXMgYSBjb21tYW5kIHRoYXQg
bG9vcHMgbGlzdGVuaW5nDQo+IGZvciBtYWdpYyBwYWNrZXQgYW5kIHRoZW4gc2V0cyBkZWZhdWx0
IG1lbnUgb3B0aW9uLiBPZiBjb3Vyc2UsIHlvdQ0KPiB3b3VsZCBuZWVkIHRvIGNvbnNpZGVyIHNl
Y3VyaXR5IGFzcGVjdHMgKHdobyBpcyBhbGxvd2VkIHRvIHNlbmQNCj4gcGFja2V0LCBob3cgaXQg
aXMgYXV0aGVudGljYXRlZCBldGMpLg0KPg0KPj4gSSd2ZSByZWFkIGFib3V0IGFuIGV0aC10by1z
ZXJpYWwgYnV0IGl0J3Mgbm90IHdoYXQgSSB3YW50Lg0KPj4gUFhFIG9yIGJvb3RwIGlzIG5vdCBh
biBvcHRpb24gaGVyZS4gSSBkb24ndCB3YW50IHRvIG1hbmFnZSBhbm90aGVyDQo+PiBzZXJ2ZXIu
Li4NCj4+DQo+PiBUaGFua3MgZm9yIHlvdXIgdGltZS4NCj4+DQo+PiBEYW5pZWxlLg0K

