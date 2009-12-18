Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NLhde-0001OQ-7V
	for mharc-grub-devel@gnu.org; Fri, 18 Dec 2009 13:33:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NLhdc-0001MS-EV
	for grub-devel@gnu.org; Fri, 18 Dec 2009 13:33:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NLhda-0001Jd-EE
	for grub-devel@gnu.org; Fri, 18 Dec 2009 13:33:15 -0500
Received: from [199.232.76.173] (port=57418 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NLhda-0001JK-6V
	for grub-devel@gnu.org; Fri, 18 Dec 2009 13:33:14 -0500
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:40718 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1NLhdZ-0008GN-OV
	for grub-devel@gnu.org; Fri, 18 Dec 2009 13:33:13 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 88D1E24C140;
	Fri, 18 Dec 2009 10:33:13 -0800 (PST)
Date: Fri, 18 Dec 2009 10:33:13 -0800 (PST)
Message-Id: <20091218.103313.189691866.davem@davemloft.net>
To: phcoder@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <4B2BAB09.1070208@gmail.com>
References: <4B2BAB09.1070208@gmail.com>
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
X-List-Received-Date: Fri, 18 Dec 2009 18:33:16 -0000

RnJvbTogVmxhZGltaXIgJ/YtY29kZXIvcGhjb2RlcicgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFp
bC5jb20+DQpEYXRlOiBGcmksIDE4IERlYyAyMDA5IDE3OjE3OjEzICswMTAwDQoNCj4gSGVsbG8s
IGFsbC4gQWNjb3JkaW5nIHRvIERhdmlkIE1pbGxlciBzcGFyYydzIG9wZW5ib290IGRvZXNuJ3Qg
c3VwcG9ydA0KPiBvcGVuaW5nIHNhbWUgZGlzayB0d2ljZS4gU28gSSBpbXBsZW1lbnRlZCBoYW5k
bGUgcmV1c2FnZSBsb2dpYy4gVGVzdGVkDQo+IG9uIGltYWMgZzMNCg0KQXQgYSBtaW5pbXVtIHlv
dSBoYXZlIHRvIHNlZWsgdG8gdGhlIGJlZ2lubmluZyBvZiB0aGUgZGV2aWNlDQphcyB0aGF0IGlz
IG9uZSBvZiB0aGUgbWFueSBzaWRlIGVmZmVjdHMgb2Ygb3Blbm5pbmcgdGhlDQpkZXZpY2UuDQoN
CkkgcmVhbGx5IGRvbid0IHRoaW5rIHRoaXMgaXMgYSBnb29kIGlkZWEsIHJlYWxseS4NCg0KV2Ug
c291bGQganVzdCBlbmZvcmNlIHRoZSByZXN0cmljdGlvbiwgYW5kIHB1dCBhIGRlYnVnZ2luZw0K
Y2hlY2sgdGhlcmUgdG8gbWFrZSBzdXJlIHRoZSBpbnZhcmlhbnQgaXMgbmV2ZXIgdmlvbGF0ZWQu
DQo=


