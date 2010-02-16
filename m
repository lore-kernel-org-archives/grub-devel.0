Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NhNSQ-0004w5-6q
	for mharc-grub-devel@gnu.org; Tue, 16 Feb 2010 08:27:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NhNSO-0004vu-Tk
	for grub-devel@gnu.org; Tue, 16 Feb 2010 08:27:16 -0500
Received: from [140.186.70.92] (port=51906 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NhNSN-0004ve-O5
	for grub-devel@gnu.org; Tue, 16 Feb 2010 08:27:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <szymon@janc.net.pl>) id 1NhNSG-00020L-7S
	for grub-devel@gnu.org; Tue, 16 Feb 2010 08:27:14 -0500
Received: from stallman.rootnode.net ([89.248.165.10]:41396)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <szymon@janc.net.pl>) id 1NhNSG-0001zn-2M
	for grub-devel@gnu.org; Tue, 16 Feb 2010 08:27:08 -0500
Received: from webmail.rootnode.net (venema.rootnode.net [89.248.166.199])
	by stallman.rootnode.net (Exchange) with ESMTP id D502C2A7EB
	for <grub-devel@gnu.org>; Tue, 16 Feb 2010 14:27:05 +0100 (CET)
To: <grub-devel@gnu.org>
In-Reply-To: <4B7A99A4.6090806@gmail.com>
References: <201002042201.17127.szymon@janc.net.pl> ,
	<4B7A99A4.6090806@gmail.com>
From: "Szymon Janc" <szymon@janc.net.pl>
Date: Tue, 16 Feb 2010 14:27:05 +0100
Content-Type: text/plain; charset=UTF-8; format=fixed
MIME-Version: 1.0
Message-id: <835ef9791a743a0bc02df541c23d7ae6@webmail.rootnode.net>
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH][UPDATED] support for xz compression format
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 16 Feb 2010 13:27:17 -0000

T24gVHVlLCAxNiBGZWIgMjAxMCAxNDoxMjowNCArMDEwMCAgVmxhZGltaXIgJ8+GLWNvZGVyL3Bo
Y29kZXInIFNlcmJpbmVua28gDQo8cGhjb2RlckBnbWFpbC5jb20+IHdyb3RlDQoNCj4gRmlyc3Qg
b2YgYWxsOiBjb3VsZCB5b3UgdXNlIHVuaWZpZWQgZGlmZj8gKC11IG9wdGlvbikNCg0KU3VyZSwg
d2lsbCB1c2UgdGhhdCBpbiBmdXR1cmUuDQoNCj4gZ3J1YjItMS45OH5leHBlcmltZW50YWwuMjAx
MDAxMjAvY29uZi94emVtYmVkLnJtaw0KPiBJIGRvbid0IHNlZSBhIG5lZWQgZm9yIGVpdGhlciBz
ZXBhcmF0ZSAucm1rIG9yIHNlcGFyYXRlIG1vZHVsZQ0KPiANCj4gKyBzdGF0aWMgZ3J1Yl91aW50
OF90IGluYnVmW1haQlVGU0laXTsNCj4gKyBzdGF0aWMgZ3J1Yl91aW50OF90IG91dGJ1ZltYWkJV
RlNJWl07DQo+IEF2b2lkIHN0YXRpYyB2YXJpYWJsZXMuIEl0IHdpbGwgZmFpbCBpZiB1c2VyIGUu
Zy4gbW91bnRzIHh6IGZpbGUgYXMgYQ0KPiBsb29wYmFjayB0aGVuIG9wZW5zIHh6J2VkIGZpbGUg
b24gdGhpcyBsb29wYmFjay4gSnVzdCBwdXQgYnVmZmVycyBpbg0KPiBncnViX3h6aW8NCj4gKyAg
IGlmICghIGZpbGUpDQo+ICsgICB7DQo+ICsgICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VU
X09GX01FTU9SWSwgIm91dCBvZiBtZW1vcnkiKTsNCj4gKyAgICAgcmV0dXJuIDA7DQo+IGdydWJf
ZXJyb3IgaXMgYWxyZWFkeSBpc3N1ZWQgYnkgZ3J1Yl9tYWxsb2MsIG5vIG5lZWQgdG8gcHV0IHRo
ZSBzYW1lDQo+IGNvZGUgaGVyZS4NCg0KSSB0aGluayBZb3UgaGF2ZSByZXZpZXdlZCBvbGQgcGF0
Y2gsIG5vdCB0aGUgdXBkYXRlZCBvbmUgOi0pDQoNCi0tIA0KU3p5bW9uIEphbmMNCg==




