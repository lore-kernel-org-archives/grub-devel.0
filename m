Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a2Y30-0003GQ-CQ
	for mharc-grub-devel@gnu.org; Sat, 28 Nov 2015 00:27:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33938)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a2Y2v-0003Dx-4G
	for grub-devel@gnu.org; Sat, 28 Nov 2015 00:27:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a2Y2p-00020w-UR
	for grub-devel@gnu.org; Sat, 28 Nov 2015 00:27:40 -0500
Received: from g9t5008.houston.hp.com ([15.240.92.66]:55350)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a2Y2p-00020r-PX
	for grub-devel@gnu.org; Sat, 28 Nov 2015 00:27:35 -0500
Received: from G4W6310.americas.hpqcorp.net (g4w6310.houston.hp.com
	[16.210.26.217]) (using TLSv1 with cipher AES128-SHA (128/128 bits))
	(No client certificate requested)
	by g9t5008.houston.hp.com (Postfix) with ESMTPS id C90E253;
	Sat, 28 Nov 2015 05:27:34 +0000 (UTC)
Received: from G9W3616.americas.hpqcorp.net (16.216.186.51) by
	G4W6310.americas.hpqcorp.net (16.210.26.217) with Microsoft SMTP Server
	(TLS) id 14.3.169.1; Sat, 28 Nov 2015 05:25:55 +0000
Received: from G9W0745.americas.hpqcorp.net ([169.254.3.144]) by
	G9W3616.americas.hpqcorp.net ([16.216.186.51]) with mapi id
	14.03.0169.001; Sat, 28 Nov 2015 05:25:55 +0000
From: "Elliott, Robert (Persistent Memory)" <elliott@hpe.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, "vkuznets@redhat.com"
	<vkuznets@redhat.com>, "decui@microsoft.com" <decui@microsoft.com>,
	"pjones@redhat.com" <pjones@redhat.com>, "lersek@redhat.com"
	<lersek@redhat.com>
Subject: RE: [PATCH] calibrate_tsc(): use the Stall() EFI boot service on
	GRUB_MACHINE_EFI
Thread-Topic: [PATCH] calibrate_tsc(): use the Stall() EFI boot service on
	GRUB_MACHINE_EFI
Thread-Index: AQHQCXzZ1c4Tf+HpokaJnzihMTn49Z6yZriAgADAZ7A=
Date: Sat, 28 Nov 2015 05:25:55 +0000
Message-ID: <94D0CD8314A33A4D9D801C0FE68B40295BE58140@G9W0745.americas.hpqcorp.net>
References: <1416992361-4167-1-git-send-email-lersek@redhat.com>
	<56589925.20207@gmail.com>
In-Reply-To: <56589925.20207@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [16.216.65.182]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 15.240.92.66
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
X-List-Received-Date: Sat, 28 Nov 2015 05:27:43 -0000

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogZ3J1Yi1kZXZlbC1ib3Vu
Y2VzK2VsbGlvdHQ9aHAuY29tQGdudS5vcmcgW21haWx0bzpncnViLWRldmVsLQ0KPiBib3VuY2Vz
K2VsbGlvdHQ9aHAuY29tQGdudS5vcmddIE9uIEJlaGFsZiBPZiBBbmRyZWkgQm9yemVua292DQo+
IFNlbnQ6IEZyaWRheSwgTm92ZW1iZXIgMjcsIDIwMTUgMTE6NTYgQU0NCj4gVG86IFRoZSBkZXZl
bG9wbWVudCBvZiBHTlUgR1JVQiA8Z3J1Yi1kZXZlbEBnbnUub3JnPjsNCj4gdmt1em5ldHNAcmVk
aGF0LmNvbTsgZGVjdWlAbWljcm9zb2Z0LmNvbTsgcGpvbmVzQHJlZGhhdC5jb207DQo+IGxlcnNl
a0ByZWRoYXQuY29tDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0hdIGNhbGlicmF0ZV90c2MoKTogdXNl
IHRoZSBTdGFsbCgpIEVGSSBib290DQo+IHNlcnZpY2Ugb24gR1JVQl9NQUNISU5FX0VGSQ0KPiAN
Cj4gMjYuMTEuMjAxNCAxMTo1OSwgTGFzemxvIEVyc2VrINC/0LjRiNC10YI6DQo+ID4gSHlwZXJW
IEdlbjIgdmlydHVhbCBtYWNoaW5lcyBoYXZlIG5vIFBJVDsgZ3Vlc3QgY29kZSBzaG91bGQgcmVs
eSBvbg0KPiBVRUZJDQo+ID4gc2VydmljZXMgaW5zdGVhZC4NCj4gPg0KPiANCj4gDQo+IENvdWxk
IHlvdSByZXRlc3Qgd2l0aCBjdXJyZW50IG1hc3Rlcj8gSXQgbm93IHN1cHBvcnRzIG11bHRpcGxl
DQo+IG1ldGhvZHMNCj4gdG8gY2FsaWJyYXRlIFRTQyBhbmQgc2hvdWxkIGF2b2lkIFBJVCBvbiBV
RUZJIHN5c3RlbXMuDQo+IA0KDQpQYXRjaCBkNDNhNWVlIHJlc3VsdHMgaW4gbWFrZSBmYWlsaW5n
Og0KDQptYWtlWzNdOiAqKiogTm8gcnVsZSB0byBtYWtlIHRhcmdldCAnY29tbWFuZHMvZWZpL2Fj
cGkuYycsIG5lZWRlZCBieSAnY29tbWFuZHMvZWZpL2FjcGlfbW9kdWxlLWFjcGkubycuICBTdG9w
Lg0KDQoNCi0tLQ0KUm9iZXJ0IEVsbGlvdHQsIEhQRSBQZXJzaXN0ZW50IE1lbW9yeQ0KDQoNCg==

