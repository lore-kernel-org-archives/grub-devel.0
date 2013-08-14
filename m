Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V9bqm-0006vj-NC
	for mharc-grub-devel@gnu.org; Wed, 14 Aug 2013 10:15:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58188)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V9bqc-0006jh-Og
	for grub-devel@gnu.org; Wed, 14 Aug 2013 10:14:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V9bqS-0002TW-Fa
	for grub-devel@gnu.org; Wed, 14 Aug 2013 10:14:50 -0400
Received: from mga01.intel.com ([192.55.52.88]:43737)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V9bqS-0002T3-An
	for grub-devel@gnu.org; Wed, 14 Aug 2013 10:14:40 -0400
Received: from fmsmga001.fm.intel.com ([10.253.24.23])
	by fmsmga101.fm.intel.com with ESMTP; 14 Aug 2013 07:14:34 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.89,877,1367996400"; d="scan'208";a="380876638"
Received: from irsmsx102.ger.corp.intel.com ([163.33.3.155])
	by fmsmga001.fm.intel.com with ESMTP; 14 Aug 2013 07:14:33 -0700
Received: from irsmsx104.ger.corp.intel.com ([169.254.5.157]) by
	IRSMSX102.ger.corp.intel.com ([169.254.2.58]) with mapi id
	14.03.0123.003; Wed, 14 Aug 2013 15:14:15 +0100
From: "Stojsavljevic, Zoran" <zoran.stojsavljevic@intel.com>
To: Vladimir 'f-coder/phcoder' Serbinenko <phcoder@gmail.com>
Subject: RE: Some questions about GRUB
Thread-Topic: Some questions about GRUB
Thread-Index: Ac6Y84dJCrmnPE8AQxyTTSU1/Pt7H///91iA///uF7A=
Date: Wed, 14 Aug 2013 14:14:15 +0000
Message-ID: <67BFA875989E5748A862DFF55409F2A21B0D807A@IRSMSX104.ger.corp.intel.com>
References: <67BFA875989E5748A862DFF55409F2A21B0D8030@IRSMSX104.ger.corp.intel.com>
	<520B8F15.4080706@gmail.com>
In-Reply-To: <520B8F15.4080706@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [163.33.239.180]
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 192.55.52.88
Cc: 'The development of GNU GRUB' <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 14 Aug 2013 14:14:58 -0000

SGVsbG8gVmxhZGltaXIsDQoNCkNvdWxkIHlvdSwgcGxlYXNlLCBleHBsYWluIHRvIG1lIGJpdCBt
b3JlIGhvdyBJIGNhbiB0cnkgd2l0aCBxZW11PyBJIGFtIG5vdmljZSB3aXRoIEdSVUIsIGJ1dCBs
b3Qgb2YgZXhwZXJpZW5jZSB3aXRoIE9wZW4gU291cmNlLg0KDQpab3Jhbg0KX19fX19fXw0KTW9z
dCBvZiBUaGUgVGltZSB5b3Ugc2hvdWxkIGJlIOKAnGludGVsIGluc2lkZeKAnSB0byBiZSBjYXBh
YmxlIHRvIHRoaW5rIOKAnG91dCBvZiB0aGUgYm944oCdLg0KDQotLS0tLU9yaWdpbmFsIE1lc3Nh
Z2UtLS0tLQ0KSSBkb24ndCBzZWUgYW55dGhpbmcgd3Jvbmcgd2l0aCB0aGlzLiBIYXZlIHlvdSB0
cmllZGl0IHdpdGggcWVtdT8NCg0KSW50ZWwgR21iSApEb3JuYWNoZXIgU3RyYXNzZSAxCjg1NjIy
IEZlbGRraXJjaGVuL011ZW5jaGVuLCBEZXV0c2NobGFuZApTaXR6IGRlciBHZXNlbGxzY2hhZnQ6
IEZlbGRraXJjaGVuIGJlaSBNdWVuY2hlbgpHZXNjaGFlZnRzZnVlaHJlcjogQ2hyaXN0aWFuIExh
bXByZWNodGVyLCBIYW5uZXMgU2Nod2FkZXJlciwgRG91Z2xhcyBMdXNrClJlZ2lzdGVyZ2VyaWNo
dDogTXVlbmNoZW4gSFJCIDQ3NDU2ClVzdC4tSWROci4vVkFUIFJlZ2lzdHJhdGlvbiBOby46IERF
MTI5Mzg1ODk1CkNpdGliYW5rIEZyYW5rZnVydCBhLk0uIChCTFogNTAyIDEwOSAwMCkgNjAwMTE5
MDUyCg==


