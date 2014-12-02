Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XvgrE-0008Hy-4Y
	for mharc-grub-devel@gnu.org; Tue, 02 Dec 2014 01:22:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37988)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Parmeshwr_Prasad@dell.com>) id 1Xvgr7-0008HH-GO
	for grub-devel@gnu.org; Tue, 02 Dec 2014 01:22:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Parmeshwr_Prasad@dell.com>) id 1Xvgr2-0003ki-Vq
	for grub-devel@gnu.org; Tue, 02 Dec 2014 01:22:37 -0500
Received: from ausxipps310.us.dell.com ([143.166.148.211]:51372)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Parmeshwr_Prasad@dell.com>) id 1Xvgr2-0003j3-Hj
	for grub-devel@gnu.org; Tue, 02 Dec 2014 01:22:32 -0500
DomainKey-Signature: s=smtpout; d=dell.com; c=nofws; q=dns;
	h=X-LoopCount0:X-IronPort-AV:From:To:Date:Subject:
	Thread-Topic:Thread-Index:Message-ID:References:
	In-Reply-To:Accept-Language:Content-Language:
	X-MS-Has-Attach:acceptlanguage:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Return-Path;
	b=bYfv9OZvMvmTFDvmCw80wnQHPsJtoUo+lvU7NlPalQugQmCQPsLC1ag4
	yU6pIxqZM+r1VlbV+TGih9a0lETFkK8kpas9kRH8R6jjweH2mnFhyr5B3
	5AoVWGTjExvBJaJByVz8UXDtxoxASAgKnyzwStl2X6EiQlew2FpTSx2gu
	I=;
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
	d=dell.com; i=@dell.com; q=dns/txt; s=smtpout;
	t=1417501352; x=1449037352;
	h=from:to:date:subject:message-id:references:in-reply-to:
	content-transfer-encoding:mime-version;
	bh=pHk9i+OlBUzSya+p+8RawhDapX22qSbXvVPanCf8Cdk=;
	b=vPux9tiAuUtqkPrtPT+PUThitbz+8wrymkgllxeCcTGvYTRyzSswi6GB
	5vg52MhX9OezjfQqsqF546rpzGMGHTv76E4MkbLnL0g0TsJ8d5PzzncfJ
	OorFZpsovu5/3GkvSM895XyiPbSJPB2wPMx3E2uyWksg8sk4ee1vhIKM9 M=;
X-LoopCount0: from 10.170.28.41
X-IronPort-AV: E=Sophos;i="5.07,498,1413262800"; d="scan'208";a="110727388"
From: <Parmeshwr_Prasad@Dell.com>
To: <grub-devel@gnu.org>, <arvidjaar@gmail.com>, <daniele@brugnara.me>
Date: Tue, 2 Dec 2014 11:52:09 +0530
Subject: RE: Remotely choose a menu entry
Thread-Topic: Remotely choose a menu entry
Thread-Index: AdANvJvHg73mmpIzQHGi6+dp/NdCRQAO4QXQ
Message-ID: <EAEC0BCD44614F499E7CCE37C3B71F113793ECFECA@BLRX7MCDC202.AMER.DELL.COM>
References: <CAODAU+pn9LOJV=j+QmgqzytZY8wmWxRQwJ_y1ToV_3bQnSO5iA@mail.gmail.com>
	<20141129190329.64cdf9c5@opensuse.site>
	<CAODAU+rqCyskunMaO7isRZxpa4iw0PTspvLULvz=1PrHswyCtA@mail.gmail.com>
	<547CF631.9000902@gmail.com>
In-Reply-To: <547CF631.9000902@gmail.com>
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
X-Received-From: 143.166.148.211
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
X-List-Received-Date: Tue, 02 Dec 2014 06:22:42 -0000

SGkgRGFuaWVsZSwNCg0KSSB3aWxsIGJlIGludGVyZXN0ZWQgdG8gZGV2ZWxvcCB0aGlzIGZlYXR1
cmUuIFBsZWFzZSBsZXQgbWUga25vdyBpZiBJIGNhbiBjb250cmlidXRlIGludG8gdGhpcy4NCg0K
LVBhcm1lc2h3cg0KDQotLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KRnJvbTogZ3J1Yi1kZXZl
bC1ib3VuY2VzK3Bhcm1lc2h3cl9wcmFzYWQ9ZGVsbC5jb21AZ251Lm9yZyBbbWFpbHRvOmdydWIt
ZGV2ZWwtYm91bmNlcytwYXJtZXNod3JfcHJhc2FkPWRlbGwuY29tQGdudS5vcmddIE9uIEJlaGFs
ZiBPZiBWbGFkaW1pciAnZi1jb2Rlci9waGNvZGVyJyBTZXJiaW5lbmtvDQpTZW50OiBUdWVzZGF5
LCBEZWNlbWJlciAwMiwgMjAxNCA0OjQ0IEFNDQpUbzogVGhlIGRldmVsb3BtZW50IG9mIEdOVSBH
UlVCOyBBbmRyZWkgQm9yemVua292OyBCcnVnbmFyYSBEYW5pZWxlDQpTdWJqZWN0OiBSZTogUmVt
b3RlbHkgY2hvb3NlIGEgbWVudSBlbnRyeQ0KDQpPbiAyOS4xMS4yMDE0IDE3OjE2LCBCcnVnbmFy
YSBEYW5pZWxlIHdyb3RlOg0KPiBJIGFtIHRoaW5raW5nIGFib3V0IGEgc2VjcmV0IGtleSBrbm93
biBmcm9tIGJvdGggc2VuZGVyIGFuZCByZWNlaXZlciANCj4gYW5kIGVuY29kZS9kZWNvZGUgdGhl
IHBhY2tldCB1c2luZyB0aGlzLCBhIHN0cm9uZyBhbGdvcml0aG0sIG9mIGNvdXJzZS4NCj4gDQpD
cnlwdG8gZG9lc24ndCB3b3JrIHRoaXMgd2F5LiBCeSB1c2luZyB3ZWFrIGFsZ29yaXRobSB5b3Vy
IHNlY3VyaXR5IGlzIGJyb2tlbiBidXQgaWYgeW91cmUgb25seSBkaWZmZXJlbmNlIGZyb20gd2Vh
ayBzeXN0ZW0gaXMgYSBzdHJvbmcgYWxnb3JpdGhtLCB5b3VyIHNlY3VyaXR5IGlzIHByb2JhYmx5
IHN0aWxsIG5pbC4NCmRlY3J5cHRpb24gZG9lc24ndCBndWFyYW50ZWUgaW50ZWdyaXR5LiBGb3Ig
aW50ZWdyaXR5IGNoZWNrIHlvdSBuZWVkIE1BQ3Mgb3Igc2lnbmF0dXJlcy4gQnV0IGV2ZW4gdGhp
cyB3b24ndCBoZWxwIHlvdSBmb3IgeW91ciBjYXNlLiBUaGluayBvZiBzb21lb25lIHNhdmluZyB0
cmFmZmljIGZvciB0aGUgY2hvaWNlIG9mIGVudHJ5IFggYW5kIHRoZW4gc2ltcGx5IHJlcGxheWlu
ZyBpdC4gSXQgd2lsbCBiZSB2YWxpZCBmb3IgZW50cnkgWC4NCj4gSWwgZ2lvcm5vIFNhYiAyOSBO
b3YgMjAxNCAxNzowMyBBbmRyZWkgQm9yemVua292IDxhcnZpZGphYXJAZ21haWwuY29tIA0KPiA8
bWFpbHRvOmFydmlkamFhckBnbWFpbC5jb20+PiBoYSBzY3JpdHRvOg0KPiANCj4gICAgINCSIFNh
dCwgMjkgTm92IDIwMTQgMDE6MTA6MjggKzAwMDANCj4gICAgIEJydWduYXJhIERhbmllbGUgPGRh
bmllbGVAYnJ1Z25hcmEubWUgPG1haWx0bzpkYW5pZWxlQGJydWduYXJhLm1lPj4NCj4gICAgINC/
0LjRiNC10YI6DQo+IA0KPiAgICAgPiBIaSBhbGwuDQo+ICAgICA+DQo+ICAgICA+IEknbSB0aGlu
a2luZyBhYm91dCBhIHN5c3RlbSB0aGF0IGJvb3RzIHdpdGggYSB3b2wgcGFja2V0LiBXaG8NCj4g
ICAgIHNlbmRzIHRoaXMNCj4gICAgID4gcGFja2V0IGluIDk5JSBvZiBjYXNlcywgaXMgZmFyIGF3
YXkgZnJvbSB0aGF0IGNvbXB1dGVyIGFuZCBpdCBjb3VsZCBiZQ0KPiAgICAgPiB1c2VmdWwgdG8g
Ym9vdCBpbnRvIGEgZGlmZmVyZW50IHN5c3RlbSBpbnN0ZWFkIG9mIHRoZSBkZWZhdWx0IG9uZS4N
Cj4gICAgIChwbGVhc2UNCj4gICAgID4ga2VlcCBpbiBtaW5kIHRoYXQgY2hhbmdpbmcgdGhlIGRl
ZmF1bHQgb3B0aW9uIGluIGdydWIgaXMgbm90IGENCj4gICAgIG9wdGlvbiBmb3INCj4gICAgID4g
dGhpcyBzcGVjaWZpYyB1c2UgY2FzZSkNCj4gICAgID4NCj4gICAgID4gSWYgYSB3b2wgY2FuIGJl
IGRlbGl2ZXJlZCBzdWNjZXNzZnVsbHksIGFuIFVEUCBwYWNrZXQgY29udGFpbmluZw0KPiAgICAg
c2ltcGxlDQo+ICAgICA+IGRhdGFzIHNob3VsZCBiZSBlbm91Z2ggdG8gYWNoaWV2ZSB0aGlzLg0K
PiAgICAgPg0KPiAgICAgPiBTb21ldGhpbmcgbGlrZSB0aGlzOg0KPiAgICAgPg0KPiAgICAgPiAt
IE1BQzogdGhlIGRlc3RpbmF0aW9uIGRldmljZSBtYWMgYWRkcmVzcw0KPiAgICAgPiAtIGNob2lj
ZTogYSBudW1iZXIgKGNhbiBiZSBlbXB0eSkNCj4gICAgID4gLSBjb21tYW5kTGluZTogYSBmdWxs
IGNvbW1hbmRsaW5lIChhIGNob2ljZSBvciB0aGlzLi4pDQo+ICAgICA+IC0gbW9yZT8gSSBkb24n
dCBrbm93IGZvciBub3cuLg0KPiAgICAgPg0KPiAgICAgPiBUaGlzIG9wdGlvbiBzaG91bGQgYmUg
ZW5hYmxlZCBpbiB0aGUgZ3J1Yi5jb25mIGJ5IHRoZSB1c2VyLg0KPiAgICAgPg0KPiAgICAgPiBX
aGF0IGRvIHlvdSB0aGluayBhYm91dD8gQ291bGQgdGhpcyBiZSB1c2VmdWw/IEFtIEkgbWlzc2lu
Zw0KPiAgICAgc29tZXRoaW5nLCBsaWtlDQo+ICAgICA+IGEgdG9vbCB0aGF0IGRvZXMgdGhpcyBh
dXRvbWFnaWNhbGx5Pw0KPiAgICAgPg0KPiANCj4gICAgIFllcywgaXQgY291bGQgcHJvYmFibHkg
YmUgaW1wbGVtZW50ZWQgYXMgYSBjb21tYW5kIHRoYXQgbG9vcHMgbGlzdGVuaW5nDQo+ICAgICBm
b3IgbWFnaWMgcGFja2V0IGFuZCB0aGVuIHNldHMgZGVmYXVsdCBtZW51IG9wdGlvbi4gT2YgY291
cnNlLCB5b3UNCj4gICAgIHdvdWxkIG5lZWQgdG8gY29uc2lkZXIgc2VjdXJpdHkgYXNwZWN0cyAo
d2hvIGlzIGFsbG93ZWQgdG8gc2VuZA0KPiAgICAgcGFja2V0LCBob3cgaXQgaXMgYXV0aGVudGlj
YXRlZCBldGMpLg0KPiANCj4gICAgID4gSSd2ZSByZWFkIGFib3V0IGFuIGV0aC10by1zZXJpYWwg
YnV0IGl0J3Mgbm90IHdoYXQgSSB3YW50Lg0KPiAgICAgPiBQWEUgb3IgYm9vdHAgaXMgbm90IGFu
IG9wdGlvbiBoZXJlLiBJIGRvbid0IHdhbnQgdG8gbWFuYWdlIGFub3RoZXINCj4gICAgID4gc2Vy
dmVyLi4uDQo+ICAgICA+DQo+ICAgICA+IFRoYW5rcyBmb3IgeW91ciB0aW1lLg0KPiAgICAgPg0K
PiAgICAgPiBEYW5pZWxlLg0KPiANCj4gDQo+IA0KPiBfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXw0KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdA0KPiBHcnVi
LWRldmVsQGdudS5vcmcNCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbA0KPiANCg0KDQo=

