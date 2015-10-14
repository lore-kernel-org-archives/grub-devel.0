Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZmH0S-00034X-0o
	for mharc-grub-devel@gnu.org; Wed, 14 Oct 2015 04:01:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54141)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ting.ye@intel.com>) id 1ZmGzQ-0002fE-IL
	for grub-devel@gnu.org; Wed, 14 Oct 2015 04:00:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ting.ye@intel.com>) id 1ZmGzL-0001Rv-ER
	for grub-devel@gnu.org; Wed, 14 Oct 2015 04:00:48 -0400
Received: from mga01.intel.com ([192.55.52.88]:48742)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ting.ye@intel.com>) id 1ZmGzL-0001Rn-0r
	for grub-devel@gnu.org; Wed, 14 Oct 2015 04:00:43 -0400
Received: from fmsmga003.fm.intel.com ([10.253.24.29])
	by fmsmga101.fm.intel.com with ESMTP; 14 Oct 2015 01:00:42 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.17,681,1437462000"; d="scan'208";a="580414375"
Received: from fmsmsx103.amr.corp.intel.com ([10.18.124.201])
	by FMSMGA003.fm.intel.com with ESMTP; 14 Oct 2015 01:00:42 -0700
Received: from fmsmsx115.amr.corp.intel.com (10.18.116.19) by
	FMSMSX103.amr.corp.intel.com (10.18.124.201) with Microsoft SMTP Server
	(TLS) id 14.3.248.2; Wed, 14 Oct 2015 01:00:41 -0700
Received: from shsmsx101.ccr.corp.intel.com (10.239.4.153) by
	fmsmsx115.amr.corp.intel.com (10.18.116.19) with Microsoft SMTP Server
	(TLS) id 14.3.248.2; Wed, 14 Oct 2015 01:00:41 -0700
Received: from shsmsx104.ccr.corp.intel.com ([169.254.5.194]) by
	SHSMSX101.ccr.corp.intel.com ([169.254.1.96]) with mapi id
	14.03.0248.002; Wed, 14 Oct 2015 16:00:39 +0800
From: "Ye, Ting" <ting.ye@intel.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>, Laszlo Ersek <lersek@redhat.com>, 
	"daniel.kiper@oracle.com" <daniel.kiper@oracle.com>, "grub-devel@gnu.org"
	<grub-devel@gnu.org>
Subject: RE: [edk2] [grub PATCH] efinet: disable MNP background polling
Thread-Topic: [edk2] [grub PATCH] efinet: disable MNP background polling
Thread-Index: AQHQ/D9pgKrqD+2amEej31vtjlTQ7Z5qEpjXgABXpdD//6GiAIAAiF/g//+IgQCAAJHeMA==
Date: Wed, 14 Oct 2015 08:00:39 +0000
Message-ID: <BC0C045B0E2A584CA4575E779FA2C12A0A9588A4@SHSMSX104.ccr.corp.intel.com>
References: <20151001.182655.371384337.d.hatayama@jp.fujitsu.com>
	<560D1E07.3090902@redhat.com>
	<20151013214919.GA6140@router-fw-old.local.net-space.pl>
	<561D83E9.6050703@redhat.com>
	<BC0C045B0E2A584CA4575E779FA2C12A0A958734@SHSMSX104.ccr.corp.intel.com>
	<561DEED6.7050601@gmail.com>
	<BC0C045B0E2A584CA4575E779FA2C12A0A9587DC@SHSMSX104.ccr.corp.intel.com>
	<561DFCFE.9080408@gmail.com>
In-Reply-To: <561DFCFE.9080408@gmail.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.239.127.40]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 192.55.52.88
Cc: edk2-devel-01 <edk2-devel@ml01.01.org>, "glin@suse.com" <glin@suse.com>,
	"seth.goldberg@oracle.com" <seth.goldberg@oracle.com>,
	Mark Salter <msalter@redhat.com>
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
X-List-Received-Date: Wed, 14 Oct 2015 08:00:50 -0000

Q291bGQgeW91IHBsZWFzZSBkZXNjcmliZSB0aGUgZGV0YWlscyBob3cgZG9lcyBHUlVCIHVzZSBV
RUZJIG5ldHdvcmsgcHJvdG9jb2xzPw0KDQpJIHNlZSB0aGUgdGhyZWFkIHNheXMgdGhhdCBFWENM
VVNJVkUgb3BlbiBTTlAgY2F1c2VzIFBYRSBib290IGZhaWwuIA0KDQpJZiB5b3UgcmVhZCBiZWxv
dyBkZXNjcmlwdGlvbiBhYm91dCAnRVhDTFVTSVZFJyBpbiBVRUZJIHNwZWNpZmljYXRpb24sIHlv
dSB3aWxsIGZpbmQgd2hlbiBHUlVCIGV4Y2x1c2l2ZSBvcGVucyBTTlAgcHJvdG9jb2wsIHRoZSBV
RUZJIHdpbGwgcmVtb3ZlIGFueSBkcml2ZXJzIHRoYXQgb3BlbmVkIFNOUCB3aXRoIEJZX0RSSVZF
UiBieSBjYWxsaW5nIHRoZSBkcml2ZXIncyBTdG9wKCkgZnVuY3Rpb24uIEluIFVFRkkgbmV0d29y
ayBzdGFjaywgTU5QIGRyaXZlciB3aWxsIG9wZW4gU05QICdCWV9EUklWRVInLiBTbyBpZiBHUlVC
L2lQWEUgZXhjbHVzaXZlIG9wZW5zIFNOUCwgTU5QIHdpbGwgdW5pbnN0YWxsIGl0c2VsZiBhbmQg
dGhlIHdob2xlIFVFRkkgbmV0d29yayBzdGFjayBpcyBkaXNjb25uZWN0ZWQgZXhjZXB0IFNOUCBh
bmQgVU5ESS4gSGVuY2UsIHRoZSBVRUZJIFBYRSBubyBsb25nZXIgd29yay4NCg0KDQo+PiBFWENM
VVNJVkUJCVVzZWQgYnkgYXBwbGljYXRpb25zIHRvIGdhaW4gZXhjbHVzaXZlIGFjY2VzcyB0byBh
IHByb3RvY29sIGludGVyZmFjZS4NCj4+IAkJCUlmIGFueSBkcml2ZXJzIGhhdmUgdGhlIHByb3Rv
Y29sIGludGVyZmFjZSBvcGVuZWQgd2l0aCBhbiBhdHRyaWJ1dGUgb2YgQllfRFJJVkVSLA0KPj4g
CQkJdGhlbiBhbiBhdHRlbXB0IHdpbGwgYmUgbWFkZSB0byByZW1vdmUgdGhlbSBieSBjYWxsaW5n
IHRoZSBkcml2ZXIncyBTdG9wKCkgZnVuY3Rpb24uDQoNCg0KSWYgR1JVQiB3b3VsZCBsaWtlIHRv
IGNhbGwgU05QIHByb3RvY29sIG9ubHksIGl0IHNob3VsZCB1c2UgRVhDTFVTSVZFIG9wZW4gdG8g
Z2FpbiB0aGUgZXhjbHVzaXZlIGFjY2VzcyBhbmQgZGlzY29ubmVjdCBVRUZJIG5ldHdvcmsgc3Rh
Y2sgc2luY2UgTU5QLiBUaGVuIHRoZSBNTlAgYmFja2dyb3VuZCBwb2xsaW5nIGlzIGFsc28gZGlz
YWJsZWQuDQpJZiBHUlVCIHN0aWxsIG5lZWRzIFVFRkkgUFhFIGNhcGFiaWxpdHksIGl0IHNob3Vs
ZCB1dGlsaXplIFBYRSBiYXNlIGNvZGUgcHJvdG9jb2wgdG8gY29udGludWUgdGhlIHByb2Nlc3Ms
IHJhdGhlciB0aGFuIGNhbGxpbmcgU05QLCBhcyBTTlAgaXMgYWxyZWFkeSBjb25zdW1lZCBieSBV
RUZJIG5ldHdvcmsgc3RhY2suDQoNClRoYW5rcywNClllIFRpbmcNCg0KDQotLS0tLU9yaWdpbmFs
IE1lc3NhZ2UtLS0tLQ0KRnJvbTogZWRrMi1kZXZlbCBbbWFpbHRvOmVkazItZGV2ZWwtYm91bmNl
c0BsaXN0cy4wMS5vcmddIE9uIEJlaGFsZiBPZiBBbmRyZWkgQm9yemVua292DQpTZW50OiBXZWRu
ZXNkYXksIE9jdG9iZXIgMTQsIDIwMTUgMjo1OCBQTQ0KVG86IFllLCBUaW5nOyBMYXN6bG8gRXJz
ZWs7IGRhbmllbC5raXBlckBvcmFjbGUuY29tOyBncnViLWRldmVsQGdudS5vcmcNCkNjOiBlZGsy
LWRldmVsLTAxOyBNYXJrIFNhbHRlcjsgZ2xpbkBzdXNlLmNvbTsgc2V0aC5nb2xkYmVyZ0BvcmFj
bGUuY29tOyBrb25yYWQud2lsa0BvcmFjbGUuY29tDQpTdWJqZWN0OiBSZTogW2VkazJdIFtncnVi
IFBBVENIXSBlZmluZXQ6IGRpc2FibGUgTU5QIGJhY2tncm91bmQgcG9sbGluZw0KDQoxNC4xMC4y
MDE1IDA5OjE1LCBZZSwgVGluZyDQv9C40YjQtdGCOg0KPiBNYXkgSSBrbm93IHRoZSBkZXRhaWxz
IHdoYXQgcHJvYmxlbXMgaXQgY2F1c2VzIGluIHNvbWUgY2FzZXM/DQo+DQoNCk9uZSBpcyBiZWlu
ZyBkaXNjdXNzZWQgaW4gdGhpcyB0aHJlYWQ6DQoNCmh0dHA6Ly9saXN0cy5nbnUub3JnL2FyY2hp
dmUvaHRtbC9ncnViLWRldmVsLzIwMTUtMTAvbXNnMDAwMTMuaHRtbA0KaHR0cDovL2xpc3RzLmdu
dS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAxNS0xMC9tc2cwMDA2OC5odG1sDQoNCkFu
b3RoZXIgd2FzIHJlcG9ydGVkIHJlY2VudGx5Og0KDQpodHRwOi8vbGlzdHMuZ251Lm9yZy9hcmNo
aXZlL2h0bWwvaGVscC1ncnViLzIwMTUtMDkvbXNnMDAwMzMuaHRtbA0KaHR0cDovL2xpc3RzLmdu
dS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAxNS0xMC9tc2cwMDA3MS5odG1sDQoNCg0K
PiBUaGFua3MsDQo+IFllIFRpbmcNCj4NCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4g
RnJvbTogQW5kcmVpIEJvcnplbmtvdiBbbWFpbHRvOmFydmlkamFhckBnbWFpbC5jb21dDQo+IFNl
bnQ6IFdlZG5lc2RheSwgT2N0b2JlciAxNCwgMjAxNSAxOjU4IFBNDQo+IFRvOiBZZSwgVGluZzsg
TGFzemxvIEVyc2VrOyBkYW5pZWwua2lwZXJAb3JhY2xlLmNvbTsgZ3J1Yi1kZXZlbEBnbnUub3Jn
DQo+IENjOiBrb25yYWQud2lsa0BvcmFjbGUuY29tOyBlZGsyLWRldmVsLTAxOyBnbGluQHN1c2Uu
Y29tOyBzZXRoLmdvbGRiZXJnQG9yYWNsZS5jb207IE1hcmsgU2FsdGVyDQo+IFN1YmplY3Q6IFJl
OiBbZWRrMl0gW2dydWIgUEFUQ0hdIGVmaW5ldDogZGlzYWJsZSBNTlAgYmFja2dyb3VuZCBwb2xs
aW5nDQo+DQo+IDE0LjEwLjIwMTUgMDg6MTksIFllLCBUaW5nINC/0LjRiNC10YI6DQo+PiBIaSBh
bGwsDQo+Pg0KPj4gSWYgSSB1bmRlcnN0YW5kIHRoZSBpc3N1ZSBjb3JyZWN0bHksIEkgZG9uJ3Qg
cXVpdGUgYWdyZWUgdGhhdCBVRUZJIHNwZWMgaXMgaW1wcmVjaXNlIGFib3V0IFNOUCBjb25zdHJh
aW50cyBkZXNjcmliZWQgYXMgZm9sbG93aW5nLg0KPj4gVGhlICJjb25zdHJhaW50IiBkZXNjcmli
ZWQgaGVyZSBpcyB0aGF0IHRoZSBncnViIHNob3VsZCB1c2UgYXR0cmlidXRlICJFWENMVVNJVkUi
IHRvIG9wZW4gU05QIHByb3RvY29sIHRvIGdhaW4gZXhjbHVzaXZlIGFjY2Vzcy4gVGhpcyB1c2Fn
ZSBpcyBjbGVhcmx5IGRlc2NyaWJlZCBpbiBwYWdlIDE4NCwgY2hhcHRlciA2LjMgRUZJX0JPT1Rf
U0VSVklDRVMuT3BlblByb3RvY29sKCkuDQo+Pg0KPj4gRVhDTFVTSVZFCQlVc2VkIGJ5IGFwcGxp
Y2F0aW9ucyB0byBnYWluIGV4Y2x1c2l2ZSBhY2Nlc3MgdG8gYSBwcm90b2NvbCBpbnRlcmZhY2Uu
DQo+PiAJCQlJZiBhbnkgZHJpdmVycyBoYXZlIHRoZSBwcm90b2NvbCBpbnRlcmZhY2Ugb3BlbmVk
IHdpdGggYW4gYXR0cmlidXRlIG9mIEJZX0RSSVZFUiwNCj4+IAkJCXRoZW4gYW4gYXR0ZW1wdCB3
aWxsIGJlIG1hZGUgdG8gcmVtb3ZlIHRoZW0gYnkgY2FsbGluZyB0aGUgZHJpdmVyJ3MgU3RvcCgp
IGZ1bmN0aW9uLg0KPj4NCj4+IFRoZSBncnViIGNvZGUgc2hvdWxkIG5vdCBhc3N1bWUgdGhhdCB0
aGUgU05QIGlzIG5vdCBvY2N1cGllZCBieSBvdGhlciBkcml2ZXJzLCBpbnN0ZWFkLCBpdCBzaG91
bGQgdXNlIEVYQ0xVU0lWRSB0byBvcGVuIFNOUCBwcm90b2NvbCwgb3IgdG8gYmUgbW9yZSBwcmVj
aXNlLCB1c2UgT3BlblByb3RvY29sSW5mb3JtYXRpb24oKSB0byBjaGVjayB3aGV0aGVyIFNOUCBp
cyBhbHJlYWR5IG9wZW5lZCBieSBvdGhlciBkcml2ZXIsIHRoZW4gZGVjaWRlIHdoZXRoZXIgbmVl
ZCB0byB1c2UgRVhDTFVTSVZFIHRvIGRpc2Nvbm5lY3QgdGhlIG90aGVyIGRyaXZlcnMuIFRoaXMg
aXMgdGhlIHR5cGljYWwgdXNhZ2UgZm9yIGFsbCBVRUZJIHByb3RvY29sLCBub3QgcGFydGljdWxh
ciBjb25zdHJhaW50cyB0byBTTlAgcHJvdG9jb2wuDQo+Pg0KPg0KPiBUaGF0IGlzIGV4YWN0bHkg
d2hhdCBncnViIGN1cnJlbnRseSBkb2VzIC0gaXQgb3BlbnMgU05QIGV4Y2x1c2l2ZWx5Lg0KPiBB
cHBhcmVudGx5IGl0IGlzIGNhdXNpbmcgcHJvYmxlbXMgaW4gc29tZSBjYXNlcy4NCj4NCg0KX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18NCmVkazItZGV2ZWwg
bWFpbGluZyBsaXN0DQplZGsyLWRldmVsQGxpc3RzLjAxLm9yZw0KaHR0cHM6Ly9saXN0cy4wMS5v
cmcvbWFpbG1hbi9saXN0aW5mby9lZGsyLWRldmVsDQo=

