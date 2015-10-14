Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZmG5C-00010e-OV
	for mharc-grub-devel@gnu.org; Wed, 14 Oct 2015 03:02:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32909)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ting.ye@intel.com>) id 1ZmFLV-0003y3-Il
	for grub-devel@gnu.org; Wed, 14 Oct 2015 02:15:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ting.ye@intel.com>) id 1ZmFLR-0004Rc-ED
	for grub-devel@gnu.org; Wed, 14 Oct 2015 02:15:29 -0400
Received: from mga03.intel.com ([134.134.136.65]:4612)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ting.ye@intel.com>) id 1ZmFLR-0004RT-46
	for grub-devel@gnu.org; Wed, 14 Oct 2015 02:15:25 -0400
Received: from orsmga002.jf.intel.com ([10.7.209.21])
	by orsmga103.jf.intel.com with ESMTP; 13 Oct 2015 23:15:23 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.17,681,1437462000"; d="scan'208";a="826240733"
Received: from fmsmsx106.amr.corp.intel.com ([10.18.124.204])
	by orsmga002.jf.intel.com with ESMTP; 13 Oct 2015 23:15:23 -0700
Received: from fmsmsx114.amr.corp.intel.com (10.18.116.8) by
	FMSMSX106.amr.corp.intel.com (10.18.124.204) with Microsoft SMTP Server
	(TLS) id 14.3.248.2; Tue, 13 Oct 2015 23:15:23 -0700
Received: from shsmsx103.ccr.corp.intel.com (10.239.4.69) by
	FMSMSX114.amr.corp.intel.com (10.18.116.8) with Microsoft SMTP Server
	(TLS) id 14.3.248.2; Tue, 13 Oct 2015 23:15:23 -0700
Received: from shsmsx104.ccr.corp.intel.com ([169.254.5.194]) by
	SHSMSX103.ccr.corp.intel.com ([169.254.4.204]) with mapi id
	14.03.0248.002; Wed, 14 Oct 2015 14:15:07 +0800
From: "Ye, Ting" <ting.ye@intel.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>, Laszlo Ersek <lersek@redhat.com>, 
	"daniel.kiper@oracle.com" <daniel.kiper@oracle.com>, "grub-devel@gnu.org"
	<grub-devel@gnu.org>
Subject: RE: [edk2] [grub PATCH] efinet: disable MNP background polling
Thread-Topic: [edk2] [grub PATCH] efinet: disable MNP background polling
Thread-Index: AQHQ/D9pgKrqD+2amEej31vtjlTQ7Z5qEpjXgABXpdD//6GiAIAAiF/g
Date: Wed, 14 Oct 2015 06:15:06 +0000
Message-ID: <BC0C045B0E2A584CA4575E779FA2C12A0A9587DC@SHSMSX104.ccr.corp.intel.com>
References: <20151001.182655.371384337.d.hatayama@jp.fujitsu.com>
	<560D1E07.3090902@redhat.com>
	<20151013214919.GA6140@router-fw-old.local.net-space.pl>
	<561D83E9.6050703@redhat.com>
	<BC0C045B0E2A584CA4575E779FA2C12A0A958734@SHSMSX104.ccr.corp.intel.com>
	<561DEED6.7050601@gmail.com>
In-Reply-To: <561DEED6.7050601@gmail.com>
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
X-Received-From: 134.134.136.65
X-Mailman-Approved-At: Wed, 14 Oct 2015 03:01:30 -0400
Cc: edk2-devel-01 <edk2-devel@ml01.01.org>, Mark Salter <msalter@redhat.com>,
	"glin@suse.com" <glin@suse.com>,
	"seth.goldberg@oracle.com" <seth.goldberg@oracle.com>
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
X-List-Received-Date: Wed, 14 Oct 2015 06:15:32 -0000

TWF5IEkga25vdyB0aGUgZGV0YWlscyB3aGF0IHByb2JsZW1zIGl0IGNhdXNlcyBpbiBzb21lIGNh
c2VzPyANCg0KVGhhbmtzLA0KWWUgVGluZw0KDQotLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0K
RnJvbTogQW5kcmVpIEJvcnplbmtvdiBbbWFpbHRvOmFydmlkamFhckBnbWFpbC5jb21dIA0KU2Vu
dDogV2VkbmVzZGF5LCBPY3RvYmVyIDE0LCAyMDE1IDE6NTggUE0NClRvOiBZZSwgVGluZzsgTGFz
emxvIEVyc2VrOyBkYW5pZWwua2lwZXJAb3JhY2xlLmNvbTsgZ3J1Yi1kZXZlbEBnbnUub3JnDQpD
Yzoga29ucmFkLndpbGtAb3JhY2xlLmNvbTsgZWRrMi1kZXZlbC0wMTsgZ2xpbkBzdXNlLmNvbTsg
c2V0aC5nb2xkYmVyZ0BvcmFjbGUuY29tOyBNYXJrIFNhbHRlcg0KU3ViamVjdDogUmU6IFtlZGsy
XSBbZ3J1YiBQQVRDSF0gZWZpbmV0OiBkaXNhYmxlIE1OUCBiYWNrZ3JvdW5kIHBvbGxpbmcNCg0K
MTQuMTAuMjAxNSAwODoxOSwgWWUsIFRpbmcg0L/QuNGI0LXRgjoNCj4gSGkgYWxsLA0KPg0KPiBJ
ZiBJIHVuZGVyc3RhbmQgdGhlIGlzc3VlIGNvcnJlY3RseSwgSSBkb24ndCBxdWl0ZSBhZ3JlZSB0
aGF0IFVFRkkgc3BlYyBpcyBpbXByZWNpc2UgYWJvdXQgU05QIGNvbnN0cmFpbnRzIGRlc2NyaWJl
ZCBhcyBmb2xsb3dpbmcuDQo+IFRoZSAiY29uc3RyYWludCIgZGVzY3JpYmVkIGhlcmUgaXMgdGhh
dCB0aGUgZ3J1YiBzaG91bGQgdXNlIGF0dHJpYnV0ZSAiRVhDTFVTSVZFIiB0byBvcGVuIFNOUCBw
cm90b2NvbCB0byBnYWluIGV4Y2x1c2l2ZSBhY2Nlc3MuIFRoaXMgdXNhZ2UgaXMgY2xlYXJseSBk
ZXNjcmliZWQgaW4gcGFnZSAxODQsIGNoYXB0ZXIgNi4zIEVGSV9CT09UX1NFUlZJQ0VTLk9wZW5Q
cm90b2NvbCgpLg0KPg0KPiBFWENMVVNJVkUJCVVzZWQgYnkgYXBwbGljYXRpb25zIHRvIGdhaW4g
ZXhjbHVzaXZlIGFjY2VzcyB0byBhIHByb3RvY29sIGludGVyZmFjZS4NCj4gCQkJSWYgYW55IGRy
aXZlcnMgaGF2ZSB0aGUgcHJvdG9jb2wgaW50ZXJmYWNlIG9wZW5lZCB3aXRoIGFuIGF0dHJpYnV0
ZSBvZiBCWV9EUklWRVIsDQo+IAkJCXRoZW4gYW4gYXR0ZW1wdCB3aWxsIGJlIG1hZGUgdG8gcmVt
b3ZlIHRoZW0gYnkgY2FsbGluZyB0aGUgZHJpdmVyJ3MgU3RvcCgpIGZ1bmN0aW9uLg0KPg0KPiBU
aGUgZ3J1YiBjb2RlIHNob3VsZCBub3QgYXNzdW1lIHRoYXQgdGhlIFNOUCBpcyBub3Qgb2NjdXBp
ZWQgYnkgb3RoZXIgZHJpdmVycywgaW5zdGVhZCwgaXQgc2hvdWxkIHVzZSBFWENMVVNJVkUgdG8g
b3BlbiBTTlAgcHJvdG9jb2wsIG9yIHRvIGJlIG1vcmUgcHJlY2lzZSwgdXNlIE9wZW5Qcm90b2Nv
bEluZm9ybWF0aW9uKCkgdG8gY2hlY2sgd2hldGhlciBTTlAgaXMgYWxyZWFkeSBvcGVuZWQgYnkg
b3RoZXIgZHJpdmVyLCB0aGVuIGRlY2lkZSB3aGV0aGVyIG5lZWQgdG8gdXNlIEVYQ0xVU0lWRSB0
byBkaXNjb25uZWN0IHRoZSBvdGhlciBkcml2ZXJzLiBUaGlzIGlzIHRoZSB0eXBpY2FsIHVzYWdl
IGZvciBhbGwgVUVGSSBwcm90b2NvbCwgbm90IHBhcnRpY3VsYXIgY29uc3RyYWludHMgdG8gU05Q
IHByb3RvY29sLg0KPg0KDQpUaGF0IGlzIGV4YWN0bHkgd2hhdCBncnViIGN1cnJlbnRseSBkb2Vz
IC0gaXQgb3BlbnMgU05QIGV4Y2x1c2l2ZWx5LiANCkFwcGFyZW50bHkgaXQgaXMgY2F1c2luZyBw
cm9ibGVtcyBpbiBzb21lIGNhc2VzLg0KDQo=

