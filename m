Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GSuNC-0000HR-No
	for mharc-grub-devel@gnu.org; Thu, 28 Sep 2006 07:48:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GSuNB-0000Dz-7d
	for grub-devel@gnu.org; Thu, 28 Sep 2006 07:48:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GSuN9-0000Bl-QN
	for grub-devel@gnu.org; Thu, 28 Sep 2006 07:48:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GSuN9-0000BT-IK
	for grub-devel@gnu.org; Thu, 28 Sep 2006 07:48:11 -0400
Received: from [212.27.42.35] (helo=smtp5-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GSuSD-00034I-O4
	for grub-devel@gnu.org; Thu, 28 Sep 2006 07:53:26 -0400
Received: from imp6-g19.free.fr (imp6-g19.free.fr [212.27.42.6])
	by smtp5-g19.free.fr (Postfix) with ESMTP id 5F0202774A
	for <grub-devel@gnu.org>; Thu, 28 Sep 2006 13:48:10 +0200 (CEST)
Received: by imp6-g19.free.fr (Postfix, from userid 33)
	id 515A9838E; Thu, 28 Sep 2006 13:48:10 +0200 (CEST)
Received: from 129.184.84.11 ([129.184.84.11]) 
	by imp6-g19.free.fr (IMP) with HTTP 
	for <tgingold@127.0.0.1>; Thu, 28 Sep 2006 13:48:10 +0200
Message-ID: <1159444090.451bb67a38fba@imp6-g19.free.fr>
Date: Thu, 28 Sep 2006 13:48:10 +0200
From: tgingold@free.fr
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="-MOQ11594440900195d63a65a7c6358eabcd843a8fb89c"
User-Agent: Internet Messaging Program (IMP) 3.2.5
X-Originating-IP: 129.184.84.11
Subject: patch for kern/efi/mm.c (big memmap)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 28 Sep 2006 11:48:13 -0000

This message is in MIME format.

---MOQ11594440900195d63a65a7c6358eabcd843a8fb89c
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable



Hi,

some systems have a really big memmap.
This patch remove the memmap size limit.

Tristan.

---MOQ11594440900195d63a65a7c6358eabcd843a8fb89c
Content-Type: application/octet-stream; name="mm.diffs"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="mm.diffs"

MzMsMzZkMzIKPCAvKiBUaGUgc2l6ZSBvZiBhIG1lbW9yeSBtYXAgb2J0YWluZWQgZnJvbSB0aGUg
ZmlybXdhcmUuIFRoaXMgbXVzdCBiZQo8ICAgIGEgbXVsdGlwbGllciBvZiA0S0IuICAqLwo8ICNk
ZWZpbmUgTUVNT1JZX01BUF9TSVpFCTB4MTAwMAo8IAozNDhhMzQ1LDM0Ngo+ICAgZ3J1Yl9lZmlf
dWludG5fdCBtZW1vcnlfbWFwX3NpemU7Cj4gICBpbnQgcmVzOwozNTksMzYwYzM1NywzNjMKPCAg
IG1lbW9yeV9tYXAgPSBncnViX2VmaV9hbGxvY2F0ZV9wYWdlcyAoMCwKPCAJCQkJCTIgKiBCWVRF
U19UT19QQUdFUyAoTUVNT1JZX01BUF9TSVpFKSk7Ci0tLQo+ICAgbWVtb3J5X21hcF9zaXplID0g
MDsKPiAgIHJlcyA9IGdydWJfZWZpX2dldF9tZW1vcnlfbWFwICgmbWVtb3J5X21hcF9zaXplLCBO
VUxMLCAwLCAmZGVzY19zaXplLCAwKTsKPiAgIGlmIChyZXMgIT0gMCkKPiAgICAgZ3J1Yl9mYXRh
bCAoImNhbm5vdCBnZXQgbWVtb3J5IG1hcCBzaXplIik7Cj4gCj4gICBtZW1vcnlfbWFwID0gZ3J1
Yl9lZmlfYWxsb2NhdGVfcGFnZXMKPiAgICAgKDAsIDIgKiBCWVRFU19UT19QQUdFUyAobWVtb3J5
X21hcF9zaXplICsgMHgxMDAwKSk7CjM2NGMzNjcKPCAgIGZpbHRlcmVkX21lbW9yeV9tYXAgPSBO
RVhUX01FTU9SWV9ERVNDUklQVE9SIChtZW1vcnlfbWFwLCBNRU1PUllfTUFQX1NJWkUpOwotLS0K
PiAgIGZpbHRlcmVkX21lbW9yeV9tYXAgPSBORVhUX01FTU9SWV9ERVNDUklQVE9SIChtZW1vcnlf
bWFwLCBtZW1vcnlfbWFwX3NpemUpOwozNjdjMzcwCjwgICBtYXBfc2l6ZSA9IE1FTU9SWV9NQVBf
U0laRTsKLS0tCj4gICBtYXBfc2l6ZSA9IG1lbW9yeV9tYXBfc2l6ZTsKMzc2YzM3OQo8ICAgCi0t
LQo+IAozOTZjMzk5CjwgICBtYXBfc2l6ZSA9IE1FTU9SWV9NQVBfU0laRTsKLS0tCj4gICBtYXBf
c2l6ZSA9IG1lbW9yeV9tYXBfc2l6ZTsKNDA5YzQxMgo8IAkJICAgICAgIDIgKiBCWVRFU19UT19Q
QUdFUyAoTUVNT1JZX01BUF9TSVpFKSk7Ci0tLQo+IAkJICAgICAgIDIgKiBCWVRFU19UT19QQUdF
UyAobWVtb3J5X21hcF9zaXplICsgMHgxMDAwKSk7Cg==

---MOQ11594440900195d63a65a7c6358eabcd843a8fb89c--


