Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oq5lS-0004iy-7z
	for mharc-grub-devel@gnu.org; Mon, 30 Aug 2010 10:55:14 -0400
Received: from [140.186.70.92] (port=43189 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oq5lK-0004dM-9F
	for grub-devel@gnu.org; Mon, 30 Aug 2010 10:55:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1Oq5lH-00049Q-GQ
	for grub-devel@gnu.org; Mon, 30 Aug 2010 10:55:05 -0400
Received: from master.dr.deshaw.com ([149.77.227.1]:34592)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1Oq5lH-00048P-Dd
	for grub-devel@gnu.org; Mon, 30 Aug 2010 10:55:03 -0400
Received: from winmail.deshaw.com ([149.77.228.32])
	by master.dr.deshaw.com (8.13.8+Sun/8.13.7/2.0.kim.desco.357) with
	ESMTP id o7UEt0TR025836
	for <grub-devel@gnu.org>; Mon, 30 Aug 2010 10:55:01 -0400 (EDT)
Received: from NYCMBX3.winmail.deshaw.com ([149.77.72.43]) by
	maildrcas1.winmail.deshaw.com ([149.77.228.32]) with mapi;
	Mon, 30 Aug 2010 10:55:00 -0400
From: "Turner, Ian" <Ian.Turner@deshaw.com>
To: "'The development of GNU GRUB'" <grub-devel@gnu.org>
Date: Mon, 30 Aug 2010 10:52:44 -0400
Thread-Topic: Bug report: PXE blocksize
Thread-Index: ActH1zjP2D4Zq9p+QTCHmkHcNWakkAAe1Q5g
Message-ID: <D1A3B6E525F5F943AB9D12DED819DD5F013EAFC8@NYCMBX3.winmail.deshaw.com>
References: <D1A3B6E525F5F943AB9D12DED819DD5F013EAFBF@NYCMBX3.winmail.deshaw.com>
	<4C7AF5EA.5020305@gmail.com>
In-Reply-To: <4C7AF5EA.5020305@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: en-US
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: RE: Bug report: PXE blocksize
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
X-List-Received-Date: Mon, 30 Aug 2010 14:55:11 -0000

PiBJIGRvbid0IHNlZSB3aGVyZSB5b3UgbWVhbi4gVGhlIG9ubHkgcmVmZXJlbmNlIHRvIHB4ZV9i
bGtzaXplIEkgc2VlIGluDQo+IHB4ZWZzX3JlYWQgaXMgZm9sbG93aW5nOg0KPiAgICAgICBvLnBh
Y2tldF9zaXplID0gZ3J1Yl9weGVfYmxrc2l6ZTsNCj4gICAgICAgZ3J1Yl9weGVfY2FsbCAoR1JV
Ql9QWEVOVl9URlRQX09QRU4sICZvKTsNCj4gV2hpY2ggaXMgY2FsbGVkIG9ubHkgd2hlbiByZW9w
ZW5pbmcgZmlsZS4gQ291bGQgeW91IHJldHJ5IHB1bGxpbmc/IE5vdw0KPiBuZXdyZWxvYyBpcyBt
ZXJnZWQgaW50byBtYWlubGluZSBzbyB5b3UgY2FuIGp1c3QgcHVsbCBtYWlubGluZS4NCg0KWW91
J3JlIHJpZ2h0LiBUaGUgcHJvYmxlbSBpcyBtb3JlIGNvbXBsZXggdGhhdCBJIHRob3VnaHQgb3Jp
Z2luYWxseS4gSSB0aGluayBpdCdzIHNvbWV0aGluZyBtb3JlIGxpa2UgdGhpczoNCg0KMS4gU3Rh
cnQgbG9hZGluZyBhIGZpbGUgJ2dydWIuY2ZnJyB3aXRoIGJsa3NpemU9NTEyDQoyLiBGaWxlIGNv
bnRhaW5zIGEgZGlyZWN0aXZlIHRvIGNoYW5nZSBibG9ja3NpemUgdG8gc29tZXRoaW5nIGVsc2Ug
KGUuZy4sIDEwMjQpLiBUaGlzIHVwZGF0ZXMgZ3J1Yl9weGVfYmxrc2l6ZSBidXQgZG9lc24ndCBj
aGFuZ2UgdGhlIHBhcmFtZXRlcnMgb2YgdGhlIGdydWIuY2ZnIHNlc3Npb24uDQozLiBGaWxlIGFs
c28gY29udGFpbnMgYSBkaXJlY3RpdmUgdGhhdCBjYXVzZXMgZ3J1YiB0byBsb2FkIHNvbWUgb3Ro
ZXIgZmlsZSAoc2F5LCBhbiBpbnNtb2Qgb3Igc291cmNlIGNvbW1hbmQpLiBUaGlzIGNhdXNlcyBw
eGUuYyB0byBjbG9zZSBncnViLmNmZyBmb3Igbm93LCBidXQgdGhlIGdydWJfcHhlX2RhdGEgb2Jq
ZWN0IHN0aWNrcyBhcm91bmQuDQo0LiBVcG9uIHJlc3VtaW5nIHJlYWQgb2YgZ3J1Yi5jZmcsIHB4
ZSBvcGVucyB3aXRoIHRoZSBuZXcgYmxvY2tzaXplIGJ1dCByZWFkcyB3aXRoIHRoZSBvbGQgb25l
Lg0KDQpJIHN0aWxsIHRoaW5rIHRoZSBzb2x1dGlvbiBpcyB3aGF0IEkgcHJvcG9zZWQgb3JpZ2lu
YWxseSAocGF0Y2ggZm9sbG93cyksIHdoaWNoIG1haW50YWlucyB0aGUgc2FtZSBQWEUgYmxvY2tz
aXplIGZvciBhIGdpdmVuIGZpbGUgdW50aWwgaXQgaXMgZmluYWxseSBjbG9zZWQgYnkgdGhlIHJl
cXVlc3Rvciwgbm8gbWF0dGVyIGhvdyBtYW55IHRpbWVzIFBYRSBpdHNlbGYgbmVlZHMgdG8gb3Bl
bi9jbG9zZSB0aGUgVEZUUCBzZXNzaW9uLg0KDQotLS0gcHhlLWJyb2tlbi5jICAgICAgICAyMDEw
LTA4LTMwIDEwOjUyOjAzLjcxNzU4MDIxMyAtMDQwMA0KKysrIHB4ZS1maXhlZC5jIDIwMTAtMDgt
MzAgMTA6NTI6NDkuMzcwOTU3MDYwIC0wNDAwDQpAQCAtMjgxLDcgKzI4MSw3IEBADQogICAgICAg
by5nYXRld2F5X2lwID0gZGlza19kYXRhLT5nYXRld2F5X2lwOw0KICAgICAgIGdydWJfc3RyY3B5
ICgoY2hhciAqKSZvLmZpbGVuYW1lWzBdLCBkYXRhLT5maWxlbmFtZSk7DQogICAgICAgby50ZnRw
X3BvcnQgPSBncnViX2NwdV90b19iZTE2IChHUlVCX1BYRV9URlRQX1BPUlQpOw0KLSAgICAgIG8u
cGFja2V0X3NpemUgPSBncnViX3B4ZV9ibGtzaXplOw0KKyAgICAgIG8ucGFja2V0X3NpemUgPSBk
YXRhLT5ibG9ja19zaXplOw0KICAgICAgIGdydWJfcHhlX2NhbGwgKEdSVUJfUFhFTlZfVEZUUF9P
UEVOLCAmbyk7DQogICAgICAgaWYgKG8uc3RhdHVzKQ0KICAgICAgICB7DQoNCkNoZWVycywNCg0K
LS1JYW4NCg0K

