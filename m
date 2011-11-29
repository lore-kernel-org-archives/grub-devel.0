Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RVHoY-0003gy-VS
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2011 02:09:14 -0500
Received: from eggs.gnu.org ([140.186.70.92]:59925)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kent.loving@boeing.com>) id 1RVHoW-0003gi-Hp
	for grub-devel@gnu.org; Tue, 29 Nov 2011 02:09:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kent.loving@boeing.com>) id 1RVHoV-0003Pl-OT
	for grub-devel@gnu.org; Tue, 29 Nov 2011 02:09:12 -0500
Received: from slb-smtpout-01.boeing.com ([130.76.64.48]:53498)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kent.loving@boeing.com>) id 1RVHoV-0003PE-EO
	for grub-devel@gnu.org; Tue, 29 Nov 2011 02:09:11 -0500
Received: from slb-av-01.boeing.com (slb-av-01.boeing.com [129.172.13.4])
	by slb-smtpout-01.ns.cs.boeing.com (8.14.4/8.14.4/8.14.4/SMTPOUT) with
	ESMTP id pAT797g0005763
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Mon, 28 Nov 2011 23:09:08 -0800 (PST)
Received: from slb-av-01.boeing.com (localhost [127.0.0.1])
	by slb-av-01.boeing.com (8.14.4/8.14.4/DOWNSTREAM_RELAY) with ESMTP id
	pAT7976g020729
	for <grub-devel@gnu.org>; Mon, 28 Nov 2011 23:09:07 -0800 (PST)
Received: from XCH-NWHT-09.nw.nos.boeing.com (xch-nwht-09.nw.nos.boeing.com
	[130.247.25.115])
	by slb-av-01.boeing.com (8.14.4/8.14.4/UPSTREAM_RELAY) with ESMTP id
	pAT797S5020718
	(version=TLSv1/SSLv3 cipher=RC4-MD5 bits=128 verify=OK)
	for <grub-devel@gnu.org>; Mon, 28 Nov 2011 23:09:07 -0800 (PST)
Received: from XCH-NW-08V.nw.nos.boeing.com ([130.247.25.89]) by
	XCH-NWHT-09.nw.nos.boeing.com ([130.247.25.115]) with mapi;
	Mon, 28 Nov 2011 23:09:07 -0800
From: "Loving, Kent" <kent.loving@boeing.com>
To: "'grub-devel'" <grub-devel@gnu.org>
Date: Mon, 28 Nov 2011 23:09:06 -0800
Subject: Can GRUB do the equivalent of 'dd'?
Thread-Topic: Can GRUB do the equivalent of 'dd'?
Thread-Index: AcyuZciDbXmntk8eRLq8uNKR43XujQ==
Message-ID: <CDEDD3F85588BD4DA6850F876161950B4C7C42122B@XCH-NW-08V.nw.nos.boeing.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: en-US
x-tm-as-product-ver: SMEX-10.0.0.1412-6.800.1017-18548.005
x-tm-as-result: No--40.298900-0.000000-31
x-tm-as-user-approved-sender: Yes
x-tm-as-user-blocked-sender: No
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Solaris 9.1
X-Received-From: 130.76.64.48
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
X-List-Received-Date: Tue, 29 Nov 2011 07:09:13 -0000

SSB3YXMgd29uZGVyaW5nIGlmIEdSVUIgY2FuIOKAmGluc3RhbGzigJkgYW4gaW1hZ2UgdXNpbmcg
ZGQgYmVmb3JlIGl0IGlzIGJvb3RlZC4NCg0KVGhlIGltYWdlIHdpbGwgYmUgaW4gZmlsZSwgcHJl
dmlvdXNseSBjcmVhdGVkIGJ5IHRoZSBkZCBjb21tYW5kLCBhbmQgc3RvcmVkIGluIGEgcGFydGl0
aW9uIHRoYXQgaXMgbm90IHRoZSBmaXJzdCBwYXJ0aXRpb24uIEdSVUIgd291bGQgaGF2ZSB0byBl
eGVjdXRlIGFuIGVxdWl2YWxlbnQgb2Yg4oCYZGTigJkgdG8gZHVtcCB0aGUgaW1hZ2UgZnJvbSB0
aGUgZmlsZSB0byB0aGUgZmlyc3QgcGFydGl0aW9uIGFuZCB0aGVuIGJvb3QgaXQuIFRvIGtlZXAg
dGhpcyBmcm9tIGJlaW5nIHRvbyBlYXN5LCB0aGUgaW1hZ2UgaXMgd2luZG93cyBYUCwgYW5kIHRo
ZSBpbWFnZSBmaWxlIGlzIG9uIGFuIE5URlMgcGFydGl0aW9uLg0KDQpUaGUgZ29hbCBpcyB0byBh
bGxvdyBhIOKAmHNuYXBzaG904oCZIG9mIGEgd29ya2luZyBPUyB0byBiZSBzYXZlZCBhbmQgdGhl
biBhbGxvdyBhIHJldHVybiB0byB0aGF0IHNuYXBzaG90IGxhdGVyLg0KDQoNCktlbnQgTG92aW5n
DQoNCktlbnQgTG92aW5nLCA0MjUtMzE1LTMwNDMNCg==

