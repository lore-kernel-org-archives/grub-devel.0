Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NLhfM-0003Pi-NO
	for mharc-grub-devel@gnu.org; Fri, 18 Dec 2009 13:35:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NLhfK-0003O0-Vy
	for grub-devel@gnu.org; Fri, 18 Dec 2009 13:35:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NLhfJ-0003Mp-Ry
	for grub-devel@gnu.org; Fri, 18 Dec 2009 13:35:02 -0500
Received: from [199.232.76.173] (port=57436 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NLhfJ-0003Mf-KE
	for grub-devel@gnu.org; Fri, 18 Dec 2009 13:35:01 -0500
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:40722 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1NLhfJ-0008M9-5R
	for grub-devel@gnu.org; Fri, 18 Dec 2009 13:35:01 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 7A57A24C140;
	Fri, 18 Dec 2009 10:35:02 -0800 (PST)
Date: Fri, 18 Dec 2009 10:35:02 -0800 (PST)
Message-Id: <20091218.103502.112588727.davem@davemloft.net>
To: phcoder@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <20091218.103313.189691866.davem@davemloft.net>
References: <4B2BAB09.1070208@gmail.com>
	<20091218.103313.189691866.davem@davemloft.net>
X-Mailer: Mew version 6.3 on Emacs 23.1 / Mule 6.0 (HANACHIRUSATO)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=iso-8859-7
Content-Transfer-Encoding: base64
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Don't open same disk twice on OpenFirmware.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 18 Dec 2009 18:35:03 -0000

RnJvbTogRGF2aWQgTWlsbGVyIDxkYXZlbUBkYXZlbWxvZnQubmV0Pg0KRGF0ZTogRnJpLCAxOCBE
ZWMgMjAwOSAxMDozMzoxMyAtMDgwMCAoUFNUKQ0KDQo+IEZyb206IFZsYWRpbWlyICf2LWNvZGVy
L3BoY29kZXInIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPg0KPiBEYXRlOiBGcmksIDE4
IERlYyAyMDA5IDE3OjE3OjEzICswMTAwDQo+IA0KPj4gSGVsbG8sIGFsbC4gQWNjb3JkaW5nIHRv
IERhdmlkIE1pbGxlciBzcGFyYydzIG9wZW5ib290IGRvZXNuJ3Qgc3VwcG9ydA0KPj4gb3Blbmlu
ZyBzYW1lIGRpc2sgdHdpY2UuIFNvIEkgaW1wbGVtZW50ZWQgaGFuZGxlIHJldXNhZ2UgbG9naWMu
IFRlc3RlZA0KPj4gb24gaW1hYyBnMw0KPiANCj4gQXQgYSBtaW5pbXVtIHlvdSBoYXZlIHRvIHNl
ZWsgdG8gdGhlIGJlZ2lubmluZyBvZiB0aGUgZGV2aWNlDQo+IGFzIHRoYXQgaXMgb25lIG9mIHRo
ZSBtYW55IHNpZGUgZWZmZWN0cyBvZiBvcGVubmluZyB0aGUNCj4gZGV2aWNlLg0KDQpJbiBmYWN0
IHRoaXMgcHJvdmVzIHRoYXQgeW91ciBpZGVhIGNhbid0IGV2ZXIgd29yay4NCkVhY2ggb3Blbm5l
ZCBpbnN0YW5jZSB3aWxsIGV4cGVjdCB0aGUgZmlsZSBvZmZzZXQNCnBvaW50ZXIgdG8gYmUgYXQg
ZGlmZmVyZW50IGxvY2F0aW9ucy4NCg0KWW91IGNhbid0IHNoYXJlIG9wZW4gaW5zdGFuY2VzLCB0
aGVyZWZvcmUuDQoNCldlIHJlYWxseSBqdXN0IGhhdmUgdG8gbWFrZSBzdXJlIEdSVUIgbmV2ZXIg
dmlvbGF0ZXMNCnRoaXMgcmVzdHJpY3Rpb24uDQo=


