Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DVPMI-0000kv-SX
	for mharc-grub-devel@gnu.org; Tue, 10 May 2005 03:40:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DVPM2-0000h6-6g
	for grub-devel@gnu.org; Tue, 10 May 2005 03:40:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DVPLx-0000dB-D0
	for grub-devel@gnu.org; Tue, 10 May 2005 03:40:29 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DVPLx-0000cq-8F
	for grub-devel@gnu.org; Tue, 10 May 2005 03:40:29 -0400
Received: from [211.150.96.25] (helo=smtp.263.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DVPPc-0007oL-Dx
	for grub-devel@gnu.org; Tue, 10 May 2005 03:44:19 -0400
Received: from coly-win (mta5 [127.0.0.1]) by smtp.263.net (Postfix) with ESMTP
	id 2963E2FF81; Tue, 10 May 2005 15:37:42 +0800 (CST)
	(envelope-from colyli@263.net)
Received: from coly-win (unknown [218.247.242.98])
	by antispam-4 (Coremail:263(050316)) with SMTP id maC8AcJkgEIuEfJi.3
	for <alfred.hitch@gmail.com>; Tue, 10 May 2005 15:37:44 +0800 (CST)
X-TEBIE-Originating-IP: [218.247.242.98]
Date: Tue, 10 May 2005 15:37:34 +0800
From: "coly li" <colyli@263.net>
To: "alfred hitch" <alfred.hitch@gmail.com>
X-mailer: Foxmail 5.0 [cn]
Mime-Version: 1.0
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: base64
Message-Id: <20050510073742.2963E2FF81@smtp.263.net>
Cc: grub-devel <grub-devel@gnu.org>
Subject: Re: Fwd: memory probing
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 10 May 2005 07:40:40 -0000

YWxmcmVkIGhpdGNoOg0KDQpJdCdzIG5vdCBzbyBlYXN5IHRvIGdldCB0aGUgcHJvcGVyIGFuc3dl
ci4gaXQgZGVwZW5kcyBvbiB5b3VyIGhhcmR3YXJlLiBmb3IgSSdtIG5vdCBmYW1pbGlhciB3aXRo
IGVtYmVkZGVkIGVudmlvcm5tbmV0LCBJIGNhbiBvbmx5IGdpdmUgeW91IHNvbWUgaWRlYSBmb3Ig
eDg2IHBsYXRmb3JtLg0KDQp5b3Ugc2hvdWxkIGtub3cgeW91ciBtZW1vcnkgYWRkcmVzcyBzcGFj
ZSBsYXlvdXRzLiB3aGljaCByYW5nZSBpcyBmb3Igb3RoZXIgcGVyaXBoZXJhbCwgd2hpY2ggcmFu
Z2UgaXMgZm9yIHJlYWwgbWVtb3J5LiBkaWZmZXJlbnQgcmFuZ2UgdXNlIGRpZmZlcmVuY2UgZGV0
ZWN0aW5nIHNjaGVtZS4gZm9yIHRoZSByYW5nZSBvZiByZWFsIG1lbW9yeSwgdGhlIHNpbXBsZXN0
IG1ldGhvZCBpcyAid3JpdGUgYW5kIHZlcmlmeSIuDQoNCmJ1dCwgZm9yIEknbSBub3QgYSBlbWJl
ZGRlZCBwcm9ncmFtbWVyLCBJIGNhbid0IGdpdmUgeW91IG1vcmUgaW5mb3JtYXRpb24gZm9yIG5v
bi14ODYuIEZZSS4NCgkJCQkgDQqhoaGhoaGhoaGhoaGhoaGhY29seSBsaQ0KoaGhoaGhoaGhoaGh
oaGhoWNvbHlsaUAyNjMubmV0DQqhoaGhoaGhoaGhoaGhoaGhoaGhoTIwMDUtMDUtMTANCg0KDQo9
PT09PT09IDIwMDUtMDUtMTAgMTQ6MzY6NTEgb3JpZ2luYWwgbWVzc2FnZXOjuj09PT09PT0NCg0K
Pi0tLS0tLS0tLS0gRm9yd2FyZGVkIG1lc3NhZ2UgLS0tLS0tLS0tLQ0KPkZyb206IGFsZnJlZCBo
aXRjaCA8YWxmcmVkLmhpdGNoQGdtYWlsLmNvbT4NCj5EYXRlOiBNYXkgMTAsIDIwMDUgMjoxMyBB
TQ0KPlN1YmplY3Q6IFJlOiBtZW1vcnkgcHJvYmluZw0KPlRvOiBUaGUgZGV2ZWxvcG1lbnQgb2Yg
R1JVQiAyIDxncnViLWRldmVsQGdudS5vcmc+DQo+DQo+DQo+SGksDQo+DQo+dGhhbmtzIGZvciB5
b3VyIHJlc3BvbnNlLA0KPmFjdHVhbGx5IHdoYXQgSSBhbSBsb29raW5nIGZvciBpcyB0aGF0IGRv
ZXMgZ3J1YiBhbmQgYWxsIHVzZSBiaW9zDQo+Y2FsbHMgdG8gZmluZCBvdXQgdGhlIG1lbW9yeSBz
aXplID8NCj5vbiBteSBzeXN0ZW0gdGhlcmUgaXMgbm8gYmlvcywgaXhkcDQyNSBiYXNlZCBwbGF0
dGZvcm0sDQo+dGhlbiBjYW4gSSBzb21laG93IHByb2JlIGFtb3VudCBvZiBtZW1vcnkgYW5kIG5v
dCB1c2UgYSAjZGVmaW5lJ2VkIG9uZSA/DQo+DQo+Q2hlZXJzLA0KPkFsZnJlZA0KPg0KPk9uIDUv
MTAvMDUsIGNvbHkgbGkgPGNvbHlsaUAyNjMubmV0PiB3cm90ZToNCj4+IGFsZnJlZCBoaXRjaDoN
Cj4+DQo+PiBoaSEgSSBndWVzcyB3aGF0IHlvdSB3YW50IHRvIGtub3cgbW9yZSBpcyB0aGUgaW5p
dGlhbGl6YXRpb24gZm9yIGxpbnV4IGtlcm5lbC4NCj4+IEkga25vdyBhIGd1eSB3aG8gd2lydGVz
IGEgcGVyZmVjdCB0ZXh0IG5hbWVkICJpMzg2IGxpbnV4IGJvb3QgaG93dG8iLCB5b3UgY2FuIGZp
bmQgb3V0IHRoaXMgdGV4dCBvbiB3d3cudGxkcC5vcmcuDQo+PiBhbHNvLCBJIHN1Z2VzdCB5b3Ug
cmVhZCB0aGUgbGludXggYm9vdCBwcm90b2NvbCwgeW91IGNhbiBmaW5kIHRoaXMgdGV4dCBpbiBs
aW51eCBrZW5yZWwgc291cmNlIGNvZGUuIG1heWJlIHRoZSBuYW1lIGlzIGJvb3QudHh0Lg0KPj4N
Cj4+IGdvb2QgbHVjazstKQ0KPj4NCj4+IGNvbHkgbGkNCj4+IGNvbHlsaUAyNjMubmV0DQo+PiAy
MDA1LTA1LTEwDQo+Pg0KPj4gPT09PT09PSAyMDA1LTA1LTEwIDEyOjA4OjU0IG9yaWdpbmFsIG1l
c3NhZ2Vzo7o9PT09PT09DQo+Pg0KPj4gPkhpIEFsbCwNCj4+ID4NCj4+ID5JIGFtIHRyeWluZyB0
byB1bmRlcnN0YW5kIHdvcmtpbmcgb2YgYm9vdGxvYWRlcnMgYW5kIGhhdmUgYSBxdWVzdGlvbg0K
Pj4gPih3aGljaCBtaWdodCBiZSB2ZXJ5IGVsZW1lbnRhcnkgcGVyaGFwcykuDQo+PiA+DQo+PiA+
SSB3YW50ZWQgdG8gdW5kZXJzdGFuZCBob3cgZG9lcyBib290bG9hZGVycyBwcm9iZSBtZW1vcnkg
aW5zdGFsbGVkIG9uDQo+PiA+c3lzdGVtIGFuZCB0aHVzIHBhc3MgdGhlIGNvcnJlY3QgbWVtIG9w
dGlvbiBhY3Jvc3MgdG8gbGludXgga2VybmVsDQo+PiA+c2F5Lg0KPj4gPg0KPj4gPkNhbiBzb21l
b25lIHBsZWFzZSBleHBsYWluIGlmIHRoaXMgaXMgZGVwZW5kYW50IG9uIGJpb3MgbmVjZXNzYXJp
bGx5LA0KPj4gPmFzIEkgYW0gbG9va2luZyBmb3IgZG9pbmcgc29tZXRoaW5nIHNpbWlsYXIgb24g
aXhkcDQyNSBwbGF0dGZvcm0uDQo+PiA+DQo+PiA+Q2FuIHUgcGxlYXNlIHBvaW50IG1lIHRvIHNv
bWUgcmVsYXZhbnQgZG9jIC8gY29kZSAuLg0KPj4gPg0KPj4gPkNoZWVycywNCj4+ID5BbGZyZWQN
Cj4+ID4NCj4+ID4NCj4+ID5fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXw0KPj4gPkdydWItZGV2ZWwgbWFpbGluZyBsaXN0DQo+PiA+R3J1Yi1kZXZlbEBnbnUu
b3JnDQo+PiA+aHR0cDovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
DQo+Pg0KPj4gPSA9ID0gPSA9ID0gPSA9ID0gPSA9ID0gPSA9ID0gPSA9ID0gPSA9DQo+Pg0KPj4N
Cj4+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fDQo+PiBH
cnViLWRldmVsIG1haWxpbmcgbGlzdA0KPj4gR3J1Yi1kZXZlbEBnbnUub3JnDQo+PiBodHRwOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwNCj4+DQo+Pg0KPj4NCj4N
Cj4NCg0KPSA9ID0gPSA9ID0gPSA9ID0gPSA9ID0gPSA9ID0gPSA9ID0gPSA9DQoJDQo=




