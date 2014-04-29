Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Wevin-0004AH-Rk
	for mharc-grub-devel@gnu.org; Mon, 28 Apr 2014 20:16:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52407)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1Wevig-0004A7-MN
	for grub-devel@gnu.org; Mon, 28 Apr 2014 20:16:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1Wevia-0007i6-HC
	for grub-devel@gnu.org; Mon, 28 Apr 2014 20:16:22 -0400
Received: from mga11.intel.com ([192.55.52.93]:21535)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1Wevia-0007i0-Br
	for grub-devel@gnu.org; Mon, 28 Apr 2014 20:16:16 -0400
Received: from fmsmga001.fm.intel.com ([10.253.24.23])
	by fmsmga102.fm.intel.com with ESMTP; 28 Apr 2014 17:16:15 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.97,948,1389772800"; d="scan'208";a="522664504"
Received: from orsmsx108.amr.corp.intel.com ([10.22.240.6])
	by fmsmga001.fm.intel.com with ESMTP; 28 Apr 2014 17:16:15 -0700
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.222]) by
	ORSMSX108.amr.corp.intel.com ([169.254.4.68]) with mapi id
	14.03.0123.003; Mon, 28 Apr 2014 17:16:15 -0700
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: RFC Patch [0/2] PXE Add support for proxy DHCP
Thread-Topic: RFC Patch [0/2] PXE Add support for proxy DHCP
Thread-Index: Ac9bZgbK/xJMyQNnTDGT+UDzlA/udgBdkMkAAZit29A=
Date: Tue, 29 Apr 2014 00:16:14 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA532979767C583@ORSMSX109.amr.corp.intel.com>
References: <6D165E863E048E4D86C25F15CEA5329797665DF1@ORSMSX109.amr.corp.intel.com>
	<5353D436.60007@gmail.com>
In-Reply-To: <5353D436.60007@gmail.com>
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
X-Received-From: 192.55.52.93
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
X-List-Received-Date: Tue, 29 Apr 2014 00:16:28 -0000

PiBGcm9tOiBWbGFkaW1pciAnZi1jb2Rlci9waGNvZGVyJyBTZXJiaW5lbmtvDQo+IFNlbnQ6IFN1
bmRheSwgQXByaWwgMjAsIDIwMTQgNzowNiBBTQ0KPiANCj4gT24gMTkuMDQuMjAxNCAwMjoyNiwg
TXJvY3playwgSm9zZXBoIFQgd3JvdGU6DQo+ID4gSGVsbG86DQo+ID4NCj4gPiBDdXJyZW50bHks
IGdydWIgZG9lcyBub3Qgc3VwcG9ydCBnZXR0aW5nIGJvb3Qgc2VydmVyIGluZm9ybWF0aW9uIGZy
b20gYQ0KPiBwcm94eSBESENQIHNlcnZlci4gVGhpcyBwYXRjaCBzZXQgYWRkcyB0aGlzIHN1cHBv
cnQgZm9yIEVGSS4gSWYgdGhlIGFwcHJvYWNoIGlzDQo+IGdvb2QsIEkgd2lsbCBnbyBiYWNrIGFu
ZCBjcmVhdGUgYSBpMzg2LXBjIHBhdGNoIGFzIHdlbGwuDQo+ID4NCj4gPiBJdCB3b3JrcyBieSBj
b21iaW5pbmcgdGhlIGNvbnRlbnRzIGZyb20gdGhlIHR3byBESENQIHBhY2tldHMgaW50byBhDQo+
IHNpbmdsZSBzb3VyY2UuIFRoaXMgc2VlbXMgc2ltcGxlciBhbmQgY2xlYW5lciB0aGFuIHVwZGF0
aW5nIGFsbCB0aGUgREhDUA0KPiBjb2RlIHRvIHdvcmsgd2l0aCBtdWx0aXBsZSBwYWNrZXRzIGFu
ZCBqdWdnbGluZyBwcmVjZWRlbmNlIGFjcm9zcyBhbGwgdGhlDQo+IG9wdGlvbnMuDQo+ID4NCj4g
PiBBbnkgaGVscCBpbiBnZXR0aW5nIHRoaXMgc3VwcG9ydCBpbnRvIGdydWIgd291bGQgYmUgZ3Jl
YXRseSBhcHByZWNpYXRlZC4NCj4gPg0KPiBXZSBoYXZlIHBhdGNoIGZvciBzaW1pbGFyIHByb2Js
ZW0gZm9yIGkzODYtcGMgcG9ydCAoYXR0YWNoZWQpLg0KPiBUaGUgbWFpbiBwcm9ibGVtIHdpdGgg
aXQgaXMgdGhhdCBpdCB3YXNuJ3QgdGVzdGVkLiBJZiB5b3UgY2FuIGNvbmZpcm0gdGhhdCBpdA0K
PiB3b3JrcyBmb3IgRUZJIGFzIHdlbGwgKGFmdGVyIGFkYXB0YXRpb25zIGZyb20geW91ciBwYXRj
aCksIHdlIGNvdWxkIGNvbW1pdA0KPiBweGUyLmRpZmYgYW5kIG5lY2Vzc2FycnkgYWRhcHRhdGlv
bnMgb24gdG9wIG9mIGl0Lg0KDQpTb3JyeSBmb3IgdGhlIGRlbGF5IGluIGdldHRpbmcgYmFjayB0
byB5b3Ugb24gdGhpcy4gSSBnb3QgcHVsbGVkIGludG8gYSBoaWdoIHByaW9yaXR5IGlzc3VlLiBU
aGlzIHBhdGNoIGxvb2tzIG1vcmUgY29tcGxleCBidXQgc2FmZXIgdGhhbiB3aGF0IEkgcHJvcG9z
ZWQuIEkgcGF0Y2hlZCBhZ2FpbnN0IGdydWIyLjAyfmJldGEyLiBIdW5rICMxIGFwcGVhcnMgb2Jz
b2xldGUuIFRoZSByZXN0IGFwcGxpZWQgY2xlYW5seSwgYnV0IHRoZSBuZXR3b3JrIGNhbWUgdXAg
Y29tcGxldGVseSB1bmNvbmZpZ3VyZWQuIChuZXRfZGVmYXVsdF9pcD0obnVsbCkgbmV0X2RlZmF1
bHRfbWFjPShudWxsKSBuZXRfZGVmYXVsdF9zZXJ2ZXI9ICkgSSB3aWxsIHBva2UgYXQgdGhlIGNo
YW5nZXMgYW5kIHNlZSBpZiBJIGNhbiBmaWd1cmUgb3V0IHdoZXJlIGl0IHdlbnQgc2lkZXdheXMu
DQoNCn5qb2UNCg==

