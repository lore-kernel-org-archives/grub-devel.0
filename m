Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XvPCa-0003q2-Rd
	for mharc-grub-devel@gnu.org; Mon, 01 Dec 2014 06:31:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38362)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Parmeshwr_Prasad@dell.com>) id 1XvPCV-0003pG-6K
	for grub-devel@gnu.org; Mon, 01 Dec 2014 06:31:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Parmeshwr_Prasad@dell.com>) id 1XvPCQ-0003VR-OD
	for grub-devel@gnu.org; Mon, 01 Dec 2014 06:31:31 -0500
Received: from ausxipps301.us.dell.com ([143.166.148.223]:44257)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Parmeshwr_Prasad@dell.com>) id 1XvPCQ-0003Uy-EZ
	for grub-devel@gnu.org; Mon, 01 Dec 2014 06:31:26 -0500
DomainKey-Signature: s=smtpout; d=dell.com; c=nofws; q=dns;
	h=X-LoopCount0:X-IronPort-AV:From:To:CC:Date:Subject:
	Thread-Topic:Thread-Index:Message-ID:References:
	In-Reply-To:Accept-Language:Content-Language:
	X-MS-Has-Attach:X-MS-TNEF-Correlator:acceptlanguage:
	Content-Type:Content-Transfer-Encoding:MIME-Version:
	Return-Path;
	b=X3dttQw4h1A9saDuAL1xIq5+eMmDlj+em80Na+17y7kv6oy9tjF80oTy
	5ckLAaAuqdOFO/cHrIlNBj7uPw6dGsT3s3ExMAv0DUD65BxAFsE5PoFN1
	Rm0W1gRgc37ZVQS4KRRiiOh+mG9dXYkZ2wz7k8YdEOHpkucoFnzDQitoM
	0=;
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
	d=dell.com; i=@dell.com; q=dns/txt; s=smtpout;
	t=1417433486; x=1448969486;
	h=from:to:cc:date:subject:message-id:references:
	in-reply-to:content-transfer-encoding:mime-version;
	bh=pSBqB/g18+cqfRhuoJZj7qGdfmWe/W4HhWFLzVsZ2Mc=;
	b=CZt1ge+oAg8beLdi3tOGc1ssIkYKlnywesye3wIXrMECr0Tur4MDjJrQ
	1UhUK1Pl7DCVmLkzAVo0kfCsT2JBBGkP7xnHktDasSDW7waXNNMtxLzft
	vn/pPJ2x1Vk24QkX2EVOVjVAJbijTKMFXQGwXLCOT/Tng+hKgIf1FJKrJ g=;
X-LoopCount0: from 10.170.28.39
X-IronPort-AV: E=Sophos;i="5.07,493,1413262800"; d="scan'208";a="594536117"
From: <Parmeshwr_Prasad@Dell.com>
To: <arvidjaar@gmail.com>
Date: Mon, 1 Dec 2014 17:00:55 +0530
Subject: RE: Remotely choose a menu entry
Thread-Topic: Remotely choose a menu entry
Thread-Index: AdANWhqSW/Yq8sM+SWS02S8FIch/3gAABwvQ
Message-ID: <EAEC0BCD44614F499E7CCE37C3B71F113793ECFD22@BLRX7MCDC202.AMER.DELL.COM>
References: <CAODAU+pn9LOJV=j+QmgqzytZY8wmWxRQwJ_y1ToV_3bQnSO5iA@mail.gmail.com>
	<20141129190329.64cdf9c5@opensuse.site>
	<CAODAU+rqCyskunMaO7isRZxpa4iw0PTspvLULvz=1PrHswyCtA@mail.gmail.com>
	<EAEC0BCD44614F499E7CCE37C3B71F113793ECFC8F@BLRX7MCDC202.AMER.DELL.COM>
	<CAA91j0Wpi5-1J8oE5u1q0kgfeP2=aOW4-iYcmYZZ_H8PuZqHcQ@mail.gmail.com>
	<EAEC0BCD44614F499E7CCE37C3B71F113793ECFCF6@BLRX7MCDC202.AMER.DELL.COM>
	<CAA91j0UnC9Z9YROiuEsWVK9i5HjUwWyvH0tuvWA+vtcq+i4LBQ@mail.gmail.com>
In-Reply-To: <CAA91j0UnC9Z9YROiuEsWVK9i5HjUwWyvH0tuvWA+vtcq+i4LBQ@mail.gmail.com>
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
X-List-Received-Date: Mon, 01 Dec 2014 11:31:35 -0000

SXQgaXMgbXVsdGljYXN0IGJ1dCBiZXN0IHBlcnNvbiB3aWxsIGJlIERhbmllbGUgOikNCg0KDQot
LS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KRnJvbTogQW5kcmVpIEJvcnplbmtvdiBbbWFpbHRv
OmFydmlkamFhckBnbWFpbC5jb21dIA0KU2VudDogTW9uZGF5LCBEZWNlbWJlciAwMSwgMjAxNCA0
OjU5IFBNDQpUbzogUHJhc2FkLCBQYXJtZXNod3INCkNjOiBUaGUgZGV2ZWxvcG1lbnQgb2YgR05V
IEdSVUINClN1YmplY3Q6IFJlOiBSZW1vdGVseSBjaG9vc2UgYSBtZW51IGVudHJ5DQoNCk9uIE1v
biwgRGVjIDEsIDIwMTQgYXQgMTo0MyBQTSwgIDxQYXJtZXNod3JfUHJhc2FkQGRlbGwuY29tPiB3
cm90ZToNCj4NCj4gSWYgeW91IHdhbnRlZCBzeXN0ZW0gdG8gYm9vdCB3aXRoIHdvbCBwYWNrYWdl
IHRoZW4gaXQgc2hvdWxkIGdldCBrZXJuZWwgYW5kIGluaXRyZCBmcm9tIHNvbWV3aGVyZS4NCj4g
V2hhdCBpcyB5b3VyIGZpbmFsIGdvYWw/IEhvdyB5b3Ugd2lsbCBnZXQgYWxsIHJlcXVpcmVkIGJp
bmFyaWVzID8NCj4NCg0KQXJlIHlvdSBhc2tpbmcgbWU/IEknbSBub3QgYSB0b3BpYyBzdGFydGVy
Lg0KDQo+IFJlZ2FyZHMNCj4gUGFybWVzaHdyDQo+DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0t
LS0tDQo+IEZyb206IEFuZHJlaSBCb3J6ZW5rb3YgW21haWx0bzphcnZpZGphYXJAZ21haWwuY29t
XQ0KPiBTZW50OiBNb25kYXksIERlY2VtYmVyIDAxLCAyMDE0IDQ6MDggUE0NCj4gVG86IFByYXNh
ZCwgUGFybWVzaHdyDQo+IENjOiBUaGUgZGV2ZWxvcG1lbnQgb2YgR05VIEdSVUINCj4gU3ViamVj
dDogUmU6IFJlbW90ZWx5IGNob29zZSBhIG1lbnUgZW50cnkNCj4NCj4gT24gTW9uLCBEZWMgMSwg
MjAxNCBhdCAxMToxOSBBTSwgIDxQYXJtZXNod3JfUHJhc2FkQGRlbGwuY29tPiB3cm90ZToNCj4+
IElzIHlvdXIgaWRlYSBpcyB0byBzZW5kIGtlcm5lbCtncnViK2luaXRyYW1mcyB0aHJvdWdoIG1h
Z2ljIHBhY2tldCA/DQo+DQo+IE5vLg0KPg0KPj4NCj4+IGlmIHllcyB0aGVuIGxvdCBvZiB3b2wg
ZGVzaWduIHNob3VsZCBjaGFuZ2UgZmlyc3QuDQo+Pg0KPj4NCj4+DQo+PiBSZWdhcmRzDQo+Pg0K
Pj4gUGFybWVzaHdyDQo+Pg0KPj4NCj4+DQo+PiBGcm9tOiBncnViLWRldmVsLWJvdW5jZXMrcGFy
bWVzaHdyX3ByYXNhZD1kZWxsLmNvbUBnbnUub3JnDQo+PiBbbWFpbHRvOmdydWItZGV2ZWwtYm91
bmNlcytwYXJtZXNod3JfcHJhc2FkPWRlbGwuY29tQGdudS5vcmddIE9uIA0KPj4gQmVoYWxmIE9m
IEJydWduYXJhIERhbmllbGUNCj4+IFNlbnQ6IFNhdHVyZGF5LCBOb3ZlbWJlciAyOSwgMjAxNCA5
OjQ3IFBNDQo+PiBUbzogQW5kcmVpIEJvcnplbmtvdjsgQnJ1Z25hcmEgRGFuaWVsZQ0KPj4gQ2M6
IGdydWItZGV2ZWxAZ251Lm9yZw0KPj4gU3ViamVjdDogUmU6IFJlbW90ZWx5IGNob29zZSBhIG1l
bnUgZW50cnkNCj4+DQo+Pg0KPj4NCj4+IEkgYW0gdGhpbmtpbmcgYWJvdXQgYSBzZWNyZXQga2V5
IGtub3duIGZyb20gYm90aCBzZW5kZXIgYW5kIHJlY2VpdmVyIA0KPj4gYW5kIGVuY29kZS9kZWNv
ZGUgdGhlIHBhY2tldCB1c2luZyB0aGlzLCBhIHN0cm9uZyBhbGdvcml0aG0sIG9mIGNvdXJzZS4N
Cj4+DQo+PiBJbCBnaW9ybm8gU2FiIDI5IE5vdiAyMDE0IDE3OjAzIEFuZHJlaSBCb3J6ZW5rb3Yg
DQo+PiA8YXJ2aWRqYWFyQGdtYWlsLmNvbT4gaGENCj4+IHNjcml0dG86DQo+Pg0KPj4g0JIgU2F0
LCAyOSBOb3YgMjAxNCAwMToxMDoyOCArMDAwMA0KPj4gQnJ1Z25hcmEgRGFuaWVsZSA8ZGFuaWVs
ZUBicnVnbmFyYS5tZT4g0L/QuNGI0LXRgjoNCj4+DQo+Pj4gSGkgYWxsLg0KPj4+DQo+Pj4gSSdt
IHRoaW5raW5nIGFib3V0IGEgc3lzdGVtIHRoYXQgYm9vdHMgd2l0aCBhIHdvbCBwYWNrZXQuIFdo
byBzZW5kcyANCj4+PiB0aGlzIHBhY2tldCBpbiA5OSUgb2YgY2FzZXMsIGlzIGZhciBhd2F5IGZy
b20gdGhhdCBjb21wdXRlciBhbmQgaXQgDQo+Pj4gY291bGQgYmUgdXNlZnVsIHRvIGJvb3QgaW50
byBhIGRpZmZlcmVudCBzeXN0ZW0gaW5zdGVhZCBvZiB0aGUgDQo+Pj4gZGVmYXVsdCBvbmUuIChw
bGVhc2Uga2VlcCBpbiBtaW5kIHRoYXQgY2hhbmdpbmcgdGhlIGRlZmF1bHQgb3B0aW9uIA0KPj4+
IGluIGdydWIgaXMgbm90IGEgb3B0aW9uIGZvciB0aGlzIHNwZWNpZmljIHVzZSBjYXNlKQ0KPj4+
DQo+Pj4gSWYgYSB3b2wgY2FuIGJlIGRlbGl2ZXJlZCBzdWNjZXNzZnVsbHksIGFuIFVEUCBwYWNr
ZXQgY29udGFpbmluZyANCj4+PiBzaW1wbGUgZGF0YXMgc2hvdWxkIGJlIGVub3VnaCB0byBhY2hp
ZXZlIHRoaXMuDQo+Pj4NCj4+PiBTb21ldGhpbmcgbGlrZSB0aGlzOg0KPj4+DQo+Pj4gLSBNQUM6
IHRoZSBkZXN0aW5hdGlvbiBkZXZpY2UgbWFjIGFkZHJlc3MNCj4+PiAtIGNob2ljZTogYSBudW1i
ZXIgKGNhbiBiZSBlbXB0eSkNCj4+PiAtIGNvbW1hbmRMaW5lOiBhIGZ1bGwgY29tbWFuZGxpbmUg
KGEgY2hvaWNlIG9yIHRoaXMuLikNCj4+PiAtIG1vcmU/IEkgZG9uJ3Qga25vdyBmb3Igbm93Li4N
Cj4+Pg0KPj4+IFRoaXMgb3B0aW9uIHNob3VsZCBiZSBlbmFibGVkIGluIHRoZSBncnViLmNvbmYg
YnkgdGhlIHVzZXIuDQo+Pj4NCj4+PiBXaGF0IGRvIHlvdSB0aGluayBhYm91dD8gQ291bGQgdGhp
cyBiZSB1c2VmdWw/IEFtIEkgbWlzc2luZyANCj4+PiBzb21ldGhpbmcsIGxpa2UgYSB0b29sIHRo
YXQgZG9lcyB0aGlzIGF1dG9tYWdpY2FsbHk/DQo+Pj4NCj4+DQo+PiBZZXMsIGl0IGNvdWxkIHBy
b2JhYmx5IGJlIGltcGxlbWVudGVkIGFzIGEgY29tbWFuZCB0aGF0IGxvb3BzIA0KPj4gbGlzdGVu
aW5nIGZvciBtYWdpYyBwYWNrZXQgYW5kIHRoZW4gc2V0cyBkZWZhdWx0IG1lbnUgb3B0aW9uLiBP
ZiANCj4+IGNvdXJzZSwgeW91IHdvdWxkIG5lZWQgdG8gY29uc2lkZXIgc2VjdXJpdHkgYXNwZWN0
cyAod2hvIGlzIGFsbG93ZWQgDQo+PiB0byBzZW5kIHBhY2tldCwgaG93IGl0IGlzIGF1dGhlbnRp
Y2F0ZWQgZXRjKS4NCj4+DQo+Pj4gSSd2ZSByZWFkIGFib3V0IGFuIGV0aC10by1zZXJpYWwgYnV0
IGl0J3Mgbm90IHdoYXQgSSB3YW50Lg0KPj4+IFBYRSBvciBib290cCBpcyBub3QgYW4gb3B0aW9u
IGhlcmUuIEkgZG9uJ3Qgd2FudCB0byBtYW5hZ2UgYW5vdGhlciANCj4+PiBzZXJ2ZXIuLi4NCj4+
Pg0KPj4+IFRoYW5rcyBmb3IgeW91ciB0aW1lLg0KPj4+DQo+Pj4gRGFuaWVsZS4NCg==

