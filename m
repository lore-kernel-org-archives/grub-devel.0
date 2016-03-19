Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ah5IS-0004II-3Q
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2016 21:03:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39594)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthew.t.rivard@intel.com>) id 1ah5IP-0004I4-Br
	for grub-devel@gnu.org; Fri, 18 Mar 2016 21:03:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthew.t.rivard@intel.com>) id 1ah5IM-0001Y5-64
	for grub-devel@gnu.org; Fri, 18 Mar 2016 21:03:13 -0400
Received: from mga02.intel.com ([134.134.136.20]:15576)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthew.t.rivard@intel.com>) id 1ah5IL-0001XR-Sh
	for grub-devel@gnu.org; Fri, 18 Mar 2016 21:03:10 -0400
Received: from orsmga001.jf.intel.com ([10.7.209.18])
	by orsmga101.jf.intel.com with ESMTP; 18 Mar 2016 18:03:04 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.24,357,1455004800"; d="scan'208";a="914350465"
Received: from orsmsx105.amr.corp.intel.com ([10.22.225.132])
	by orsmga001.jf.intel.com with ESMTP; 18 Mar 2016 18:03:04 -0700
Received: from orsmsx151.amr.corp.intel.com (10.22.226.38) by
	ORSMSX105.amr.corp.intel.com (10.22.225.132) with Microsoft SMTP Server
	(TLS) id 14.3.248.2; Fri, 18 Mar 2016 18:03:03 -0700
Received: from orsmsx102.amr.corp.intel.com ([169.254.3.42]) by
	ORSMSX151.amr.corp.intel.com ([169.254.7.222]) with mapi id
	14.03.0248.002; Fri, 18 Mar 2016 18:03:03 -0700
From: "Rivard, Matthew T" <matthew.t.rivard@intel.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>, The development of GNU GRUB
	<grub-devel@gnu.org>
Subject: RE: [PATCH][WiP] native DHCPv4 support in net_bootp
Thread-Topic: [PATCH][WiP] native DHCPv4 support in net_bootp
Thread-Index: AQHRUT2a4mhbBciTHE6lW5iCJcrYkp9gU13A
Date: Sat, 19 Mar 2016 01:03:03 +0000
Message-ID: <EEEB59C9688B214382E250B0063276B97FF181@ORSMSX102.amr.corp.intel.com>
References: <EEEB59C9688B214382E250B0063276B96CEE43@ORSMSX102.amr.corp.intel.com>
	<55FB8A5F.6040404@gmail.com>
	<EEEB59C9688B214382E250B0063276B96CF050@ORSMSX102.amr.corp.intel.com>
	<561DF29D.70702@gmail.com>
	<EEEB59C9688B214382E250B0063276B96EEFB8@ORSMSX102.amr.corp.intel.com>
	<561E990D.90205@gmail.com>
	<EEEB59C9688B214382E250B0063276B96EF03B@ORSMSX102.amr.corp.intel.com>
	<561EB696.5070909@gmail.com> <569BB641.4040609@gmail.com>
In-Reply-To: <569BB641.4040609@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-titus-metadata-40: eyJDYXRlZ29yeUxhYmVscyI6IiIsIk1ldGFkYXRhIjp7Im5zIjoiaHR0cDpcL1wvd3d3LnRpdHVzLmNvbVwvbnNcL0ludGVsMyIsImlkIjoiM2FmMjE5NzgtMjhhMi00NDM4LTgyZDEtMDI2NjcyYTQzYzFlIiwicHJvcHMiOlt7Im4iOiJDVFBDbGFzc2lmaWNhdGlvbiIsInZhbHMiOlt7InZhbHVlIjoiQ1RQX0lDIn1dfV19LCJTdWJqZWN0TGFiZWxzIjpbXSwiVE1DVmVyc2lvbiI6IjE1LjkuNi42IiwiVHJ1c3RlZExhYmVsSGFzaCI6IlVmbnJEaVZralkyaDZuQlhVamJYN0hIcmdtaHZSOVdzcDExY004WDllYmc9In0=
x-ctpclassification: CTP_IC
x-originating-ip: [10.22.254.140]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 134.134.136.20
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
X-List-Received-Date: Sat, 19 Mar 2016 01:03:14 -0000

VGhhbmtzIGZvciB0aGUgcGF0Y2gsIGZpbmFsbHkgaGFkIGFuIG9wcG9ydHVuaXR5IHRvIGFwcGx5
IGl0IGFuZCB0ZXN0IGl0LiAgIEl0IGRpZCByZXF1aXJlIGRpc2FibGluZyAtV2Vycm9yIGluIG9y
ZGVyIGZvciB0aGUgZGlmZiB0aGF0IHdhcyBvcmlnaW5hbGx5IHN1cHBsaWVkIHRvIGNvbXBpbGUs
IGFzIHRoZXJlJ3MgYSBjb3VwbGUgb2YgdmFyaWFibGVzIHRoYXQgd2VyZSB0aHJvd2luZyB1bmlu
aXRpYWxpemVkIHdhcm5pbmdzLiAgDQoNCg0KLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCkZy
b206IEFuZHJlaSBCb3J6ZW5rb3YgW21haWx0bzphcnZpZGphYXJAZ21haWwuY29tXSANClNlbnQ6
IFN1bmRheSwgSmFudWFyeSAxNywgMjAxNiA3OjQyIEFNDQpUbzogUml2YXJkLCBNYXR0aGV3IFQg
PG1hdHRoZXcudC5yaXZhcmRAaW50ZWwuY29tPjsgVGhlIGRldmVsb3BtZW50IG9mIEdOVSBHUlVC
IDxncnViLWRldmVsQGdudS5vcmc+DQpTdWJqZWN0OiBbUEFUQ0hdW1dpUF0gbmF0aXZlIERIQ1B2
NCBzdXBwb3J0IGluIG5ldF9ib290cA0KDQoxNC4xMC4yMDE1IDIzOjA5LCBBbmRyZWkgQm9yemVu
a292INC/0LjRiNC10YI6DQo+IDE0LjEwLjIwMTUgMjE6MDksIFJpdmFyZCwgTWF0dGhldyBUINC/
0LjRiNC10YI6DQo+PiBKdXN0IGdvaW5nIGJ5IHRoZXNlIGRlZmluaXRpb25zIG9mIGJvb3RwIGFu
ZCBkaGNwIGhlcmU6DQo+PiBodHRwczovL3RlY2huZXQubWljcm9zb2Z0LmNvbS9lbi11cy9saWJy
YXJ5L2NjNzgxMjQzJTI4dj13cy4xMCUyOS5hc3ANCj4+IHgNCj4+DQo+PiBUaGUgbmV0X2Jvb3Rw
IG9ubHkgd29ya3Mgd2l0aCBhIGJvb3RwIGVuYWJsZWQgc2NvcGUgb24gdGhlIGRoY3Agc2VydmVy
DQo+PiBhZnRlciBjaGFpbmluZyBmcm9tIGlQWEUgdG8gZ3J1YjIuICAgV2l0aG91dCBhICJib290
cCIgc2NvcGUgc2V0dXAgb24NCj4+IHRoZSBkaGNwLCBjYWxsaW5nIG5ldF9ib290cCBvbiB0aGUg
YWRhcHRlciBmYWlscyB0byBnZXQgYW4gSVAgYWRkcmVzcy4NCj4+DQo+PiBTbywgSSBndWVzcyBJ
IGNvdWxkIG1vcmUgY2xlYXJseSB3b3JkIHRoYXQgdGhlIGJvb3RwIHByb3RvY29sIHdvcmtzIA0K
Pj4gd2hlbiBjYWxsaW5nIG5ldF9ib290cCwgYnV0IHN0YW5kYXJkIGRoY3AgaXNuJ3QuDQo+Pg0K
PiANCj4gSG1tIC4uLiB5b3UgYXJlIHJpZ2h0OyB3ZSBhcmUgYWN0dWFsbHkgZG9pbmcgQk9PVFAg
aGVyZSwgbm90IERIQ1AuDQo+IA0KDQpUaGlzIHBhdGNoIGFkZHMgc3VwcG9ydCBmb3IgbmF0aXZl
IERIQ1B2NCBhbmQgcmVtb3ZlcyByZXF1aXJlbWVudCBmb3IgQk9PVFAgY29tcGF0aWJpbGl0eSBz
dXBwb3J0IGluIERIQ1Agc2VydmVyLg0KDQpUaGlzIGlzIHdvcmsgaW4gcHJvZ3Jlc3MsIGJ1dCB0
aGlzIHdvcmtzIGZvciBtZSBpbiB0ZXN0IGVudmlyb25tZW50Lg0KDQpQYXRjaCBjaGFuZ2VzIG5l
dF9ib290cCB0byBpbXBsZW1lbnQgZnVsbCBESENQIHRyYW5zYWN0aW9uLiBpdCBzdGlsbCAvc2hv
dWxkLyB3b3JrIHdpdGggQk9PVFAgcHVyZSBzZXJ2ZXIgKHVudGVzdGVkLCBJIGRvIG5vdCBoYXZl
IG9uZSkuIEl0IGFsc28gcmUtaW1wbGVtZW50cyBvcHRpb24gcHJvY2Vzc2luZyB0byBzdXBwb3J0
IG92ZXJsb2FkZWQgZmllbGRzIGFuZCBjb25zb2xpZGF0ZXMgaXQgaW4gb25lIHBsYWNlLg0KDQpX
aGF0IGlzIGN1cnJlbnRseSBub3QgaW1wbGVtZW50ZWQNCg0KLSBwZXIgaW50ZXJmYWNlLCBwZXIg
dHJhbnNhY3Rpb24gc3RhZ2UgcmV0cmFuc21pdCB0aW1lci4gV2lsbCBiZSBkb25lLg0KDQotIERI
Q1Agc2VydmVyIHNlbGVjdGlvbi4gV2UgdGFrZSBmaXJzdCBESENQT0ZGRVIgb3IgQk9PVFBSRVBM
WS4gTm8gcGxhbnMgdG8gaW1wbGVtZW50Lg0KDQotIERIQ1Agb3B0aW9uIGNvbmNhdGVuYXRpb24g
KFJGQzMzOTYpLiBJIGRvIG5vdCBleHBlY3QgdG8gaGl0IGl0IGluIHJlYWwgbGlmZTsgY291bGQg
YmUgaW1wbGVtZW50ZWQgcmVsYXRpdmVseSBlYXN5IGlmIG5lZWRlZC4NCg0KLSBjbGllbnQgaWRl
bnRpZmllciAoUkZDNjg0MikuIEkgZG8gbm90IGV4cGVjdCB0byBoaXQgaXQgaW4gcmVhbCBsaWZl
OyBjb3VsZCBiZSBhZGRlZCBlYXNpbHkgaWYgbmVlZGVkLg0K

