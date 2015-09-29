Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zk4Hn-0004ER-H8
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2015 02:02:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37645)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ning.sun@intel.com>) id 1ZgyVi-0001Sv-0W
	for grub-devel@gnu.org; Tue, 29 Sep 2015 13:16:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ning.sun@intel.com>) id 1ZgyVe-00080N-Lw
	for grub-devel@gnu.org; Tue, 29 Sep 2015 13:16:13 -0400
Received: from mga01.intel.com ([192.55.52.88]:38671)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ning.sun@intel.com>) id 1ZgyVe-0007yg-Bs
	for grub-devel@gnu.org; Tue, 29 Sep 2015 13:16:10 -0400
Received: from fmsmga002.fm.intel.com ([10.253.24.26])
	by fmsmga101.fm.intel.com with ESMTP; 29 Sep 2015 10:16:07 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.17,609,1437462000"; d="scan'208";a="815469444"
Received: from orsmsx104.amr.corp.intel.com ([10.22.225.131])
	by fmsmga002.fm.intel.com with ESMTP; 29 Sep 2015 10:16:07 -0700
Received: from orsmsx115.amr.corp.intel.com (10.22.240.11) by
	ORSMSX104.amr.corp.intel.com (10.22.225.131) with Microsoft SMTP Server
	(TLS) id 14.3.248.2; Tue, 29 Sep 2015 10:16:07 -0700
Received: from orsmsx107.amr.corp.intel.com ([169.254.1.121]) by
	ORSMSX115.amr.corp.intel.com ([169.254.10.164]) with mapi id
	14.03.0248.002; Tue, 29 Sep 2015 10:16:06 -0700
From: "Sun, Ning" <ning.sun@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, Andrei Borzenkov
	<arvidjaar@gmail.com>
Subject: RE: Development practices?
Thread-Topic: Development practices?
Thread-Index: AQHQ9v8hRNDZerGVOkSGl9PTlFrVr55Txq2A
Date: Tue, 29 Sep 2015 17:16:06 +0000
Message-ID: <83BE7A8C0111FD48951B68B36BEFDFD40B703517@ORSMSX107.amr.corp.intel.com>
References: <20150903193429.GA19514@l.oracle.com>
	<20150908175702.GA20019@l.oracle.com>	<1441820865.2932.12.camel@z-51.de>
	<55F2E685.3070900@gmail.com>	<20150911144833.GA16333@l.oracle.com>
	<55F2F05E.90503@gmail.com>	<20150911153453.GB21981@l.oracle.com>
	<20150922182800.GA14331@l.oracle.com>
	<575CD287-60FD-416B-814F-69886E19E091@gmail.com>
	<3068A4C9-826F-41B5-B0A6-1341375726DD@oracle.com>
In-Reply-To: <3068A4C9-826F-41B5-B0A6-1341375726DD@oracle.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.22.254.139]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 192.55.52.88
Cc: Leif Lindholm <leif.lindholm@linaro.org>,
	Vladimir Serbinenko <phcoder@gmail.com>, Felix Zielcke <fzielcke@z-51.de>,
	Paulo Flabiano Smorigo <pfsmorigo@linux.vnet.ibm.com>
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
X-List-Received-Date: Tue, 29 Sep 2015 17:16:19 -0000

V2UgbmVlZCBiZXR0ZXIgZG9jdW1lbnRhdGlvbiBzbyBhcyB0byBsZXQgbW9yZSBlbmdpbmVlcnMg
dW5kZXJzdGFuZCB0aGUgc3RhdHVzIHF1byBxdWlja2x5IGJlZm9yZSB0aGV5IGNhbiBqdW1wIGlu
dG8gYXMgcmV2aWV3ZXIuDQoNCi0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQpGcm9tOiBncnVi
LWRldmVsLWJvdW5jZXMrbmluZy5zdW49aW50ZWwuY29tQGdudS5vcmcgW21haWx0bzpncnViLWRl
dmVsLWJvdW5jZXMrbmluZy5zdW49aW50ZWwuY29tQGdudS5vcmddIE9uIEJlaGFsZiBPZiBLb25y
YWQgUnplc3p1dGVrIFdpbGsNClNlbnQ6IFRodXJzZGF5LCBTZXB0ZW1iZXIgMjQsIDIwMTUgMTI6
MjggUE0NClRvOiBBbmRyZWkgQm9yemVua292DQpDYzogVmxhZGltaXIgU2VyYmluZW5rbzsgUGF1
bG8gRmxhYmlhbm8gU21vcmlnbzsgRmVsaXggWmllbGNrZTsgTGVpZiBMaW5kaG9sbTsgVGhlIGRl
dmVsb3BtZW50IG9mIEdOVSBHUlVCDQpTdWJqZWN0OiBSZTogRGV2ZWxvcG1lbnQgcHJhY3RpY2Vz
Pw0KDQpPbiBTZXB0ZW1iZXIgMjQsIDIwMTUgMzowOToyMCBQTSBFRFQsIEFuZHJlaSBCb3J6ZW5r
b3YgPGFydmlkamFhckBnbWFpbC5jb20+IHdyb3RlOg0KPg0KPg0KPtCe0YLQv9GA0LDQstC70LXQ
vdC+INGBIGlQaG9uZQ0KPg0KPj4gMjIg0YHQtdC90YIuIDIwMTUg0LMuLCDQsiAyMDoyOCwgS29u
cmFkIFJ6ZXN6dXRlayBXaWxrDQo+PGtvbnJhZC53aWxrQG9yYWNsZS5jb20+INC90LDQv9C40YHQ
sNC7KNCwKToNCj4+IA0KPj4+IE9uIEZyaSwgU2VwIDExLCAyMDE1IGF0IDExOjM0OjUzQU0gLTA0
MDAsIEtvbnJhZCBSemVzenV0ZWsgV2lsaw0KPndyb3RlOg0KPj4+IC4uIHNuaXAuLg0KPj4+Pj4+
Pj4+IEZyb20gd2hhdCBJIGhhdmUgZ2F0aGVyZWQgc28gZmFyIHRoZSBub3QgZW5vdWdoIHJldmll
d2VycyBpcyANCj4+Pj4+Pj4+PiB0aWVkIGluIGZvbGtzIGJlaW5nIG92ZXJ3b3JrZWQgLSBzbyB0
aGVyZSBzaW1wbHkgd2FzIG5vIHBvaW50IA0KPj4+Pj4+Pj4+IG9mIHBvc3Rpbmcgb24gdGhlIG1h
aWxpbmcgbGlzdCBhcyBub2JvZHkgaGFkIHRoZSB0aW1lIHRvIA0KPj4+Pj4+Pj4+IHJldmlldyBp
dCBvciB0ZXN0IGl0IHByb3Blcmx5Pw0KPj4+Pj4+PiANCj4+Pj4+Pj4gSGkgS29ucmFkLA0KPj4+
Pj4+PiANCj4+Pj4+Pj4gYmFjayBpbiAyMDA4LzIwMDkgKHdoZW4gTWFyY28gR2VyYXJkcyBnYXZl
IG92ZXIgTWFpbnRhaW5hbmNlIHRvDQo+Um9iZXJ0DQo+Pj4+Pj4+IE1pbGxhbikgdGhlcmUgd2Vy
ZSBpbmRlZWQgbm90IG11Y2ggcGVvcGxlIGFjdGl2ZWx5IHJldmlld2luZw0KPmNvZGUuDQo+Pj4+
Pj4+IA0KPj4+Pj4+PiBBY3RpdmUgcGVvcGxlIG9uIHRoZSBtYWlsaW5nIGxpc3Qgd2FzIGp1c3Qg
Z2l2ZW4gY29tbWl0IGFjY2Vzcy4NCj5JdCB3YXMNCj4+Pj4+Pj4gZXhwZWN0ZWQgdGhhdCB0aGV5
IG9ubHkgY29tbWl0IHN0dWZmIHdpdGhvdXQgcG9zdGluZyB3aGljaA0KPmRvZXNuJ3QgbmVlZA0K
Pj4+Pj4+PiBhIHJldmlldyBhbmQgY29tcGxpZXMgd2l0aCB0aGUgcnVsZXMgYmFjayBhdCB0aGF0
IHRpbWUuDQo+Pj4+Pj4+IA0KPj4+Pj4+PiBEdWUgdG8gbWUgbWlzc2luZyBhIGZldyB5ZWFycyBv
biB0aGUgbWFpbGluZyBsaXN0LCBJIGNhbid0IHRlbGwNCj55b3UNCj4+Pj4+Pj4gdW5mb3J0dW5h
dGVseSBob3cgaXQgY29tcGFyZXMgdG8gdG9kYXkuDQo+Pj4+Pj4gDQo+Pj4+Pj4gTm90IG11Y2gg
Y2hhbmdlcyBhcyBmYXIgYXMgSSBjYW4gdGVsbC4NCj4+Pj4+IA0KPj4+Pj4gT0suDQo+Pj4+PiAN
Cj4+Pj4+IFdoYXQgcXVhbGlmaWVzIGFzIG5lZWRpbmcgYW4gcmV2aWV3PyBQZXJzb25hbCBwcmVm
ZXJlbmNlIGJ5IHRoZSANCj4+Pj4+IHBhdGNoIGF1dGhvcj8NCj4+Pj4gDQo+Pj4+IEkgc3VwcG9z
ZSwgY29tbW9uIHNlbnNlLiBXaGVuIEkgd2FzIGdpdmVuIGNvbW1pdCBhY2Nlc3MsIGl0IHdhcyBm
b3IgDQo+Pj4+ICJjb21taXR0aW5nIGFmdGVyIHJldmlldyIgc28gSSBzdGlsbCBzZW50IGFsbCBw
YXRjaGVzIHRvIHRoZSBsaXN0Lg0KPlRoZW4gaXQNCj4+Pj4gaGFwcGVuZWQgdGhhdCBWbGFkaW1p
ciBkcm9wcGVkIG9mZiBsaXN0IGZvciBhIGxvbmcgdGltZSBhbmQgSSB0cmllZA0KPnRvIHBpY2sN
Cj4+Pj4gdXAgb2J2aW91cyBidWcgZml4ZXMgZnJvbSBsaXN0IG9yIGJ1ZyB0cmFja2VyIHRvIGtl
ZXAgdGhpbmdzIGdvaW5nLg0KPj4+PiANCj4+Pj4gSSB3b3VsZCBzYXksIGFueSBub24tdHJpdmlh
bCBidWcgZml4IG9yIGZlYXR1cmUgY2hhbmdlIG5lZWRzIHRvIGJlDQo+cG9zdGVkDQo+Pj4+IGZp
cnN0Lg0KPj4+PiANCj4+Pj4gSSB3b3VsZCBsb3ZlIHRvIGhhdmUgZXZlcnkgcGF0Y2ggcG9zdGVk
IGFuZCByZXZpZXdlZCBidWcgZ2l2ZW4NCj5jdXJyZW50IGxldmVsDQo+Pj4+IG9mIGFjdGl2aXR5
IGl0IGlzIHNpbXBseSB1bnJlYWxpc3RpYy4NCj4+PiANCj4+PiBJIHNlZS4gRnJvbSBteSBwZXJz
cGVjdGl2ZSB3ZSBhcmUgcGFpZCB0byB3b3JrIG9uIHRoZSBob2JiaWVzIChYZW4sDQo+TGludXgs
IGV0YykNCj4+PiBzbyB0aGUgYWN0aXZpdHkgbGV2ZWwgaXMgaGlnaCBzaW5jZSB3ZSBoYXZlIDgg
aG91cnMgYSBkYXkgdG8gZm9jdXMNCj5vbiBpdA0KPj4+IChtaW51cyBidWcgYWN0aXZpdGllcywg
bHVuY2gsIGV0YykuDQo+Pj4gDQo+Pj4gV2hpbGUgR1JVQjIgaXMgYWxsIHZvbHVudGVlciB3aXRo
IHdoYXRldmVyIHRpbWUgY2FuIGJlIHNwYXJlZD8NCj4+PiANCj4+PiBXaGF0IGlmIHRoZSBjb21w
YW5pZXMgdGhhdCBlbXBsb3kgdGhlIGNvbW1pdHRlcnMgYWxsb3dlZCBvbmUgZGF5IGENCj53ZWVr
DQo+Pj4gdG8gZm9jdXMgb24gR1JVQjIgcmV2aWV3L21haW50YWluY2UvZXRjPyBXb3VsZCB0aGF0
IGhlbHA/DQo+Pj4gDQo+Pj4gT3IgaXMgaXQgdW5yZWFsaXN0aWMgdG8gZXhwZWN0IHRoYXQgZnJv
bSBjb21taXR0ZXJzIGVtcGxveWVyJ3M/DQo+PiANCj4+IHBpbmc/DQo+DQo+WW91IHJlYWxpemUg
dGhhdCBjb21taXRlcnMnIGVtcGxveWVycyBtb3N0IGxpa2VseSBkbyBubyByZWFkIHRoaXMgbGlz
dCwgDQo+cmlnaHQ/DQo+DQoNCg0KVHJ1ZSwgYnV0IEkgaG9wZWQgdGhhdCB0aGUgY29tbWl0ZXJz
J3Mgd291bGQgZm9yd2FyZCB0aGlzIHRvIHRoZWlyIG1hbmFnZXJzLg0KDQpNYXkgSSBhc3N1bWUg
ZnJvbSB5b3VyIGVtYWlsIHRoYXQgaWYgeW91IGhhZCBvbmUgZGF5IGEgd2VlayBpdCB3b3VsZCBh
bGxvdyB5b3UgdG8gbWFrZSBtdWNoIG1vcmUgcHJvZ3Jlc3Mgb24gcmV2aWV3cywgY29tbWl0cyBh
bmQgYSByZWxlYXNlPw0KDQo+DQo+Pj4+IA0KPj4+Pj4gVGhhbmsgeW91IGZvciBhbnN3ZXJpbmcg
bXkgcXVlc3Rpb25zIQ0KPj4+PiANCg0KDQoNCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fDQpHcnViLWRldmVsIG1haWxpbmcgbGlzdA0KR3J1Yi1kZXZlbEBn
bnUub3JnDQpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
DQo=

