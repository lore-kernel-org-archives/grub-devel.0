Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FPh9b-0002If-KG
	for mharc-grub-devel@gnu.org; Sat, 01 Apr 2006 09:32:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FPh9a-0002HT-FT
	for grub-devel@gnu.org; Sat, 01 Apr 2006 09:32:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FPh9Y-0002G8-Qv
	for grub-devel@gnu.org; Sat, 01 Apr 2006 09:32:38 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FPh9Y-0002G1-NH
	for grub-devel@gnu.org; Sat, 01 Apr 2006 09:32:36 -0500
Received: from [157.24.2.30] (helo=smtp1.cc.lut.fi)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FPhCB-0005L6-K3
	for grub-devel@gnu.org; Sat, 01 Apr 2006 09:35:20 -0500
Received: from localhost (smtp1 [127.0.0.1])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id 9D884700A7
	for <grub-devel@gnu.org>; Sat,  1 Apr 2006 17:32:32 +0300 (EEST)
Received: from smtp1.cc.lut.fi ([127.0.0.1])
	by localhost (smtp1.cc.lut.fi [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 22393-03 for <grub-devel@gnu.org>;
	Sat,  1 Apr 2006 17:32:32 +0300 (EEST)
Received: from [192.168.1.100] (lk4-a-4-1.lnet.lut.fi [157.24.102.107])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id 542DD700A4
	for <grub-devel@gnu.org>; Sat,  1 Apr 2006 17:32:32 +0300 (EEST)
Message-ID: <442E8F0A.30803@nic.fi>
Date: Sat, 01 Apr 2006 17:32:42 +0300
From: =?UTF-8?B?VmVzYSBKw6TDpHNrZWzDpGluZW4=?= <chaac@nic.fi>
User-Agent: Thunderbird 1.5 (Windows/20051201)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.94.0.0
Content-Type: multipart/mixed; boundary="------------040901080009000808050100"
X-Virus-Scanned: by lut.fi
Subject: [patch] fixed menu so you can use it...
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
X-List-Received-Date: Sat, 01 Apr 2006 14:32:38 -0000

This is a multi-part message in MIME format.
--------------040901080009000808050100
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,

I made some fixes to menu. Now you can even select a menu entry :).

There were also some odd code in elsewhere so I fixed some issues
related to those too.

Thanks,
Vesa J=C3=A4=C3=A4skel=C3=A4inen

--------------040901080009000808050100
Content-Type: text/plain;
 name="grub2-menufix.diff"
Content-Transfer-Encoding: base64
Content-Disposition: inline;
 filename="grub2-menufix.diff"

SW5kZXg6IENoYW5nZUxvZwo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09ClJDUyBmaWxlOiAvc291cmNlcy9ncnVi
L2dydWIyL0NoYW5nZUxvZyx2CnJldHJpZXZpbmcgcmV2aXNpb24gMS4yMjgKZGlmZiAtdSAt
cjEuMjI4IENoYW5nZUxvZwotLS0gQ2hhbmdlTG9nCTMxIE1hciAyMDA2IDE0OjI2OjMzIC0w
MDAwCTEuMjI4CisrKyBDaGFuZ2VMb2cJMSBBcHIgMjAwNiAxNDoyODo1OCAtMDAwMApAQCAt
MSwzICsxLDkgQEAKKzIwMDYtMDQtMDEgIFZlc2EgSmFhc2tlbGFpbmVuICA8Y2hhYWNAbmlj
LmZpPgorCisJKiBub3JtYWwvbWFpbi5jIChncnViX25vcm1hbF9tZW51X2FkZGVudHJ5KTog
Rml4ZWQgbWVudSBzaXplCisJY2FsY3VsYXRpb24uCisJKHJlYWRfY29uZmlnX2ZpbGUpOiBN
YWRlIGl0IHRvIGNsb3NlIGZpbGUgYmVmb3JlIHJldHVybmluZy4KKwogMjAwNi0wMy0zMSAg
VmVzYSBKYWFza2VsYWluZW4gIDxjaGFhY0BuaWMuZmk+CiAKIAkqIERJU1RMSVNUOiBBZGRl
ZCBpbmNsdWRlL2dydWIvaTM4Ni9wYy92YmVibGl0LmgsCkluZGV4OiBub3JtYWwvbWFpbi5j
Cj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT0KUkNTIGZpbGU6IC9zb3VyY2VzL2dydWIvZ3J1YjIvbm9ybWFsL21h
aW4uYyx2CnJldHJpZXZpbmcgcmV2aXNpb24gMS4xNApkaWZmIC11IC1yMS4xNCBtYWluLmMK
LS0tIG5vcm1hbC9tYWluLmMJMTcgSmFuIDIwMDYgMDk6NTA6NDcgLTAwMDAJMS4xNAorKysg
bm9ybWFsL21haW4uYwkxIEFwciAyMDA2IDE0OjI4OjU5IC0wMDAwCkBAIC0xNTMsNiArMTUz
LDggQEAKICAgKCpsYXN0KS0+bmV4dCA9IDA7CiAgICgqbGFzdCktPnNvdXJjZWNvZGUgPSBz
b3VyY2Vjb2RlOwogCisgIGN1cnJlbnRfbWVudS0+c2l6ZSsrOworCiAgIHJldHVybiBHUlVC
X0VSUl9OT05FOwogfQogCkBAIC0yMjMsMTAgKzIyNSw4IEBACiAgICAgICBncnViX3Njcmlw
dF9mcmVlIChwYXJzZWRfc2NyaXB0KTsKICAgICB9CiAKLSAgcmV0dXJuIG5ld21lbnU7Ci0K
ICAgZ3J1Yl9maWxlX2Nsb3NlIChmaWxlKTsKLSAgcmV0dXJuIDA7CisgIHJldHVybiBuZXdt
ZW51OwogfQogCiAvKiBUaGlzIHN0YXJ0cyB0aGUgbm9ybWFsIG1vZGUuICAqLwo=
--------------040901080009000808050100--


