Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Op3fb-0008US-Nx
	for mharc-grub-devel@gnu.org; Fri, 27 Aug 2010 14:28:55 -0400
Received: from [140.186.70.92] (port=42515 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Op3fY-0008U8-OO
	for grub-devel@gnu.org; Fri, 27 Aug 2010 14:28:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1Op3fX-0000L3-Fg
	for grub-devel@gnu.org; Fri, 27 Aug 2010 14:28:52 -0400
Received: from master.dr.deshaw.com ([149.77.227.1]:37418)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1Op3fX-0000Kx-CN
	for grub-devel@gnu.org; Fri, 27 Aug 2010 14:28:51 -0400
Received: from winmail.deshaw.com ([149.77.72.51])
	by master.dr.deshaw.com (8.13.8+Sun/8.13.7/2.0.kim.desco.357) with
	ESMTP id o7RISosH008093
	for <grub-devel@gnu.org>; Fri, 27 Aug 2010 14:28:50 -0400 (EDT)
Received: from NYCMBX3.winmail.deshaw.com ([149.77.72.43]) by
	mailnychts1.winmail.deshaw.com ([149.77.72.51]) with mapi;
	Fri, 27 Aug 2010 14:28:50 -0400
From: "Turner, Ian" <Ian.Turner@deshaw.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Date: Fri, 27 Aug 2010 14:28:49 -0400
Thread-Topic: Chain-booting PXE bootloaders
Thread-Index: ActFfVn/ARFt/3nEStWMomwkraIbYAAmAcxw
Message-ID: <D1A3B6E525F5F943AB9D12DED819DD5F013EAFC0@NYCMBX3.winmail.deshaw.com>
References: <D1A3B6E525F5F943AB9D12DED819DD5F013EAFB5@NYCMBX3.winmail.deshaw.com>
	<4C76F714.902@gmail.com>
	<D1A3B6E525F5F943AB9D12DED819DD5F013EAFB9@NYCMBX3.winmail.deshaw.com>
	<4C7701E3.6030107@gmail.com>
In-Reply-To: <4C7701E3.6030107@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: en-US
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: RE: Chain-booting PXE bootloaders
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 27 Aug 2010 18:28:54 -0000

PiBTb2xhcmlzIGlzIGxvYWRlZCB3aXRoIG11bHRpYm9vdA0KPiA+IE90aGVyIHJhbmRvbSBwcm9w
cmlldGFyeSBzb2Z0d2FyZToNCj4gPiBodHRwOi8vc3lzbGludXguenl0b3IuY29tL2FyY2hpdmVz
LzIwMDYtQXByaWwvMDA2ODExLmh0bWwNCg0KU29sYXJpcyBjYW5ub3QgYmUgUFhFIGxvYWRlZCB3
aXRoIHN0YW5kYXJkIG11bHRpYm9vdCwgYmVjYXVzZSB0aGV5IGhhdmUgYSBwcm9wcmlldGFyeSB3
YXkgdG8gcGFzcyBESENQIGluZm9ybWF0aW9uIGludG8gdGhlIG9wZXJhdGluZyBzeXN0ZW0uIFdp
dGhvdXQgdGhhdCBpdCB3b24ndCBjb25maWd1cmUgdGhlIG5ldHdvcmsgdG8gZmluaXNoIHRoZSBi
b290IHByb2Nlc3MuIFRoZSByZWxldmFudCBzbmlwcGV0IGZyb20gdGhlIHBhdGNoZWQgU29sYXJp
cyBHUlVCIGlzIGhlcmU6DQoNCiAgICAzMjIgICBjYXNlIEtFUk5FTF9UWVBFX01VTFRJQk9PVDoN
CiAgICAzMjMgICAgICAgLyogTXVsdGlib290ICovDQogICAgMzI0ICNpZmRlZiBTVVBQT1JUX05F
VEJPT1QNCiAgICAzMjUgI2lmZGVmIFNPTEFSSVNfTkVUQk9PVA0KICAgIDMyNiAgICAgICBpZiAo
Y3VycmVudF9kcml2ZSA9PSBORVRXT1JLX0RSSVZFKSB7DQogICAgMzI3ICAgICAJLyoNCiAgICAz
MjggCSAqICBYWFggU29sYXJpcyBoYWNrOiB1c2UgZHJpdmVfaW5mbyB0byBwYXNzIG5ldHdvcmsg
aW5mb3JtYXRpb24NCiAgICAzMjkgCSAqICBUdXJuIG9mZiB0aGUgZmxhZyBiaXQgdG8gdGhlIGxv
YWRlciBpcyB0ZWNobmljYWxseQ0KICAgIDMzMCAJICogIG11bHRpYm9vdCBjb21wbGlhbnQuDQog
ICAgMzMxIAkgKi8NCiAgICAzMzIgICAgIAltYmkuZmxhZ3MgJj0gfk1CX0lORk9fRFJJVkVfSU5G
TzsNCiAgICAzMzMgICAJbWJpLmRyaXZlc19sZW5ndGggPSBkaGNwYWNrX2xlbmd0aDsNCiAgICAz
MzQgICAJbWJpLmRyaXZlc19hZGRyID0gZGhjcGFja19idWY7DQogICAgMzM1ICAgICAgIH0NCiAg
ICAzMzYgI2VuZGlmIC8qIFNPTEFSSVNfTkVUQk9PVCAqLw0KICAgIDMzNyAjZW5kaWYNCiAgICAz
MzggICAgICAgbXVsdGlfYm9vdCAoKGludCkgZW50cnlfYWRkciwgKGludCkgJm1iaSk7DQogICAg
MzM5ICAgICAgIGJyZWFrOw0KDQpJbiBvcmRlciB0byBQWEUgYm9vdCBTb2xhcmlzIDEwIHVzaW5n
IGdydWIyLCBpdCBlaXRoZXIgbmVlZHMgdGhlIGFib3ZlIGhhY2sgb3IgaXQgbmVlZHMgUFhFIGNo
YWlubG9hZGluZy4NCg0KQ2hlZXJzLA0KDQotLUlhbg0K

