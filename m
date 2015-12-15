Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a8sz1-0008St-0r
	for mharc-grub-devel@gnu.org; Tue, 15 Dec 2015 12:01:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56134)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a8syw-0008LJ-1c
	for grub-devel@gnu.org; Tue, 15 Dec 2015 12:01:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a8syr-0007xq-Tl
	for grub-devel@gnu.org; Tue, 15 Dec 2015 12:01:45 -0500
Received: from g9t5009.houston.hp.com ([15.240.92.67]:55328)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a8syr-0007x5-OR
	for grub-devel@gnu.org; Tue, 15 Dec 2015 12:01:41 -0500
Received: from G4W9119.americas.hpqcorp.net (g4w9119.houston.hp.com
	[16.210.20.214])
	(using TLSv1.2 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by g9t5009.houston.hp.com (Postfix) with ESMTPS id 8F08058
	for <grub-devel@gnu.org>; Tue, 15 Dec 2015 17:01:34 +0000 (UTC)
Received: from G4W9119.americas.hpqcorp.net (2002:10d3:115b::10d3:115b) by
	G4W9119.americas.hpqcorp.net (2002:10d3:115b::10d3:115b) with Microsoft
	SMTP Server (TLS) id 15.0.1076.9; Tue, 15 Dec 2015 17:00:52 +0000
Received: from G4W6300.americas.hpqcorp.net (16.210.26.225) by
	G4W9119.americas.hpqcorp.net (16.210.20.214) with Microsoft SMTP Server
	(TLS)
	id 15.0.1076.9 via Frontend Transport; Tue, 15 Dec 2015 17:00:52 +0000
Received: from G4W3202.americas.hpqcorp.net ([169.254.2.121]) by
	G4W6300.americas.hpqcorp.net ([16.210.26.225]) with mapi id
	14.03.0169.001; Tue, 15 Dec 2015 17:00:52 +0000
From: "Elliott, Robert (Persistent Memory)" <elliott@hpe.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: [PATCH v2] Translate UEFI persistent memory type
Thread-Topic: [PATCH v2] Translate UEFI persistent memory type
Thread-Index: AdE2B7K5hmZroSMOTUe1EnoYDed87ABBWmcAABJrIEA=
Date: Tue, 15 Dec 2015 17:00:51 +0000
Message-ID: <94D0CD8314A33A4D9D801C0FE68B40295BE9EF5D@G4W3202.americas.hpqcorp.net>
References: <94D0CD8314A33A4D9D801C0FE68B40295BE957F8@G4W3202.americas.hpqcorp.net>
	<566FC602.6040906@gmail.com>
In-Reply-To: <566FC602.6040906@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [16.210.48.36]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 15.240.92.67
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
X-List-Received-Date: Tue, 15 Dec 2015 17:01:50 -0000

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBncnViLWRldmVsLWJvdW5jZXMr
ZWxsaW90dD1ocC5jb21AZ251Lm9yZyBbbWFpbHRvOmdydWItZGV2ZWwtDQo+IGJvdW5jZXMrZWxs
aW90dD1ocC5jb21AZ251Lm9yZ10gT24gQmVoYWxmIE9mIEFuZHJlaSBCb3J6ZW5rb3YNCj4gU2Vu
dDogVHVlc2RheSwgRGVjZW1iZXIgMTUsIDIwMTUgMTo0OSBBTQ0KPiBUbzogVGhlIGRldmVsb3Bt
ZW50IG9mIEdOVSBHUlVCIDxncnViLWRldmVsQGdudS5vcmc+DQo+IFN1YmplY3Q6IFJlOiBbUEFU
Q0ggdjJdIFRyYW5zbGF0ZSBVRUZJIHBlcnNpc3RlbnQgbWVtb3J5IHR5cGUNCj4gDQo+IDE0LjEy
LjIwMTUgMDM6NDEsIEVsbGlvdHQsIFJvYmVydCAoUGVyc2lzdGVudCBNZW1vcnkpINC/0LjRiNC1
0YI6DQo+ID4gUGVyIHRoZSB0aHJlYWQ6DQo+ID4gCWdydWIgY2F1c2luZyBOVkRJTU1zIHRvIGJl
IHRyZWF0ZWQgYXMgbm9ybWFsIG1lbW9yeQ0KPiA+DQo+ID4NCj4gPiBSb2JlcnQgRWxsaW90dCAo
Myk6DQo+ID4gICBUcmFuc2xhdGUgVUVGSSBwZXJzaXN0ZW50IG1lbW9yeSB0eXBlDQouLi4NCj4g
DQo+IENvbW1pdHRlZCwgdGhhbmtzIQ0KPiANCj4gQWxzbyBzZWxlY3RlZCBORVdTIHVwZGF0ZXM7
IEkgb21pdHRlZCBidWcgZml4ZXMsIHRoZXkgYXJlIG5vdCBub3JtYWxseQ0KPiBsaXN0ZWQgdGhl
cmUuIFBsZWFzZSByZXZpZXcgaWYgeW91IHRoaW5rIHNvbWV0aGluZyBpcyBzdGlsbCBtaXNzaW5n
Lg0KPiANCj4gVGhpcyBpcyBzdGlsbCBob3BlZCB0byBiZSBpbiAyLjAyIDopDQoNCkEgMi4wMyB0
YWcgd2lsbCBjbGVhcmx5IGluZGljYXRlIHRoYXQgYWxsIHRoZSANCmNoYW5nZXMvZml4ZXMgc2lu
Y2UgRGVjZW1iZXIgMjAxMyBhcmUgaW5jb3Jwb3JhdGVkLg0KDQpUaGlzIHdpbGwgbGV0IHVzIHNh
eToNCiogMi4wMyBpcyBOVkRJTU0gc2FmZQ0KKiAyLjAwIHRvIDIuMDIgYXJlIG5vdCBOVkRJTU0g
c2FmZQ0KDQpEaXN0cm9zIHVzaW5nIDIuMDJ+YmV0YTIgcGx1cyB0aGVpciBvd24gcGF0Y2hlcw0K
ZG9uJ3QgYWx3YXlzIGluY2x1ZGUgYmV0YTIgaW4gdGhlaXIgdmVyc2lvbiBudW1iZXJzLA0Kc28g
aXQnZCBiZSBsZXNzIGNvbmZ1c2luZyBpZiB3ZSBtb3ZlIG9uIGZyb20gIjIuMDIiLg0KDQotLS0N
ClJvYmVydCBFbGxpb3R0LCBIUEUgUGVyc2lzdGVudCBNZW1vcnkNCg0K

