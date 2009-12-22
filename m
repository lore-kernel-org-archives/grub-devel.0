Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NN7IV-0004qE-K3
	for mharc-grub-devel@gnu.org; Tue, 22 Dec 2009 11:09:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NN7IT-0004pn-Nj
	for grub-devel@gnu.org; Tue, 22 Dec 2009 11:09:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NN7IP-0004oK-GB
	for grub-devel@gnu.org; Tue, 22 Dec 2009 11:09:17 -0500
Received: from [199.232.76.173] (port=48494 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NN7IP-0004oH-Ak
	for grub-devel@gnu.org; Tue, 22 Dec 2009 11:09:13 -0500
Received: from mail-vw0-f176.google.com ([209.85.212.176]:45164)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1NN7IN-0000Sp-2g
	for grub-devel@gnu.org; Tue, 22 Dec 2009 11:09:13 -0500
Received: by vws6 with SMTP id 6so2085092vws.14
	for <grub-devel@gnu.org>; Tue, 22 Dec 2009 08:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:cc:content-type;
	bh=pJkr9vO0QGxmo6RbJilJOmA3qSHTh25PTrgKmiBW1KQ=;
	b=FWMC/OLRVXky+uqRFKC2aQ2uJJJZ5eKXzINV5eQKHInfUAPgkalKYz2MoLzPElE2ss
	TDWTcK2Zd0lcBgATI7qcMKEbc8u5GD9wqP69pn/xTVUtoeZHy5dIcm7pN/D/SHZ9/Gu9
	raqMW9sNuE6n73+rIKt1k3pgQULWlPYLnJZeY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:cc:content-type;
	b=ntB3gzD+jv9LYIkOJdSUeud65KeWhxqVlsiK3d3idbnuVhi7B3ztJuwW06AnW0Cyyc
	8YZG4nLKZ26E6PpMqHfFmuo8cW02vOSPk8DtZesI9Nlq//FhVd1wfAjEBbyeF0RK86wc
	ziZZLTsJ8rJv4yoTWJ8dAHoWd/12tS4QLpBtE=
MIME-Version: 1.0
Received: by 10.220.122.212 with SMTP id m20mr9091042vcr.92.1261498147489; 
	Tue, 22 Dec 2009 08:09:07 -0800 (PST)
Date: Tue, 22 Dec 2009 21:39:07 +0530
Message-ID: <d019d53c0912220809o18495db4paef3c035f334503f@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016e68f9c21f748da047b536c27
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: gregoire.sutre@labri.fr
Subject: Fix for grub_assert_fail undefined on NetBSD and other platforms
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
X-List-Received-Date: Tue, 22 Dec 2009 16:09:18 -0000

--0016e68f9c21f748da047b536c27
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi


Attached is the patch, which removes use of undefined grub_assert_fail
function for catching bad-type-cast errors, with a better version
__attribute__((error("msg"))) gcc extension.  With this extension, gcc
can give the exact location of the bad type cast at compile time.

Unfortunately, I couldn't test this on NetBSD, where old technique was
reported failing as GCC optimizations didn't happen.  Can Gr=E9goire
Sutr or anybody else try this out on NetBSD and confirm?


thanks,
--=20
bvk.chaitanya

--0016e68f9c21f748da047b536c27
Content-Type: text/plain; charset=US-ASCII; name="grub-assert-fail.patch.txt"
Content-Disposition: attachment; filename="grub-assert-fail.patch.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g3ivchn50

PT09IG1vZGlmaWVkIGZpbGUgJ2luY2x1ZGUvZ3J1Yi9oYW5kbGVyLmgnCi0tLSBpbmNsdWRlL2dy
dWIvaGFuZGxlci5oCTIwMDktMDMtMDEgMTc6NTE6NDQgKzAwMDAKKysrIGluY2x1ZGUvZ3J1Yi9o
YW5kbGVyLmgJMjAwOS0xMi0yMiAxMzozNDozOCArMDAwMApAQCAtNTUsNiArNTUsNiBAQAogICAg
IEdSVUJfRklFTERfTUFUQ0ggKHB0ciwgZ3J1Yl9oYW5kbGVyX3QsIG5hbWUpICYmIFwKICAgICBH
UlVCX0ZJRUxEX01BVENIIChwdHIsIGdydWJfaGFuZGxlcl90LCBpbml0KSAmJiBcCiAgICAgR1JV
Ql9GSUVMRF9NQVRDSCAocHRyLCBncnViX2hhbmRsZXJfdCwgZmluaSkpID8gXAotICAgKGdydWJf
aGFuZGxlcl90KSBwdHIgOiBncnViX2Fzc2VydF9mYWlsICgpKQorICAgKGdydWJfaGFuZGxlcl90
KSBwdHIgOiBncnViX2JhZF90eXBlX2Nhc3QgKCkpCiAKICNlbmRpZiAvKiAhIEdSVUJfSEFORExF
Ul9IRUFERVIgKi8KCj09PSBtb2RpZmllZCBmaWxlICdpbmNsdWRlL2dydWIvbGlzdC5oJwotLS0g
aW5jbHVkZS9ncnViL2xpc3QuaAkyMDA5LTExLTA5IDE0OjI1OjAzICswMDAwCisrKyBpbmNsdWRl
L2dydWIvbGlzdC5oCTIwMDktMTItMjIgMTM6MzM6MDggKzAwMDAKQEAgLTIyLDYgKzIyLDcgQEAK
IAogI2luY2x1ZGUgPGdydWIvc3ltYm9sLmg+CiAjaW5jbHVkZSA8Z3J1Yi90eXBlcy5oPgorI2lu
Y2x1ZGUgPGdydWIvbWlzYy5oPgogCiBzdHJ1Y3QgZ3J1Yl9saXN0CiB7CkBAIC0zOSwzMSArNDAs
MjcgQEAKIHZvaWQgRVhQT1JUX0ZVTkMoZ3J1Yl9saXN0X2luc2VydCkgKGdydWJfbGlzdF90ICpo
ZWFkLCBncnViX2xpc3RfdCBpdGVtLAogCQkJCSAgICBncnViX2xpc3RfdGVzdF90IHRlc3QpOwog
Ci0vKiBUaGlzIGZ1bmN0aW9uIGRvZXNuJ3QgZXhpc3QsIHNvIGlmIGFzc2VydGlvbiBpcyBmYWxz
ZSBmb3Igc29tZSByZWFzb24sIHRoZQotICAgbGlua2VyIHdvdWxkIGZhaWwuICAqLwotI2lmZGVm
IEFQUExFX0NDCi0vKiBUaGlzIGFwcHJvYWNoIGZhaWxzIHdpdGggQXBwbGUncyBnY2MuIFVzZSBn
cnViX2Fib3J0LiAgKi8KLSNpbmNsdWRlIDxncnViL21pc2MuaD4KLXN0YXRpYyBpbmxpbmUgdm9p
ZCAqCi1ncnViX2Fzc2VydF9mYWlsICh2b2lkKQorc3RhdGljIGlubGluZSB2b2lkICoKK2dydWJf
YmFkX3R5cGVfY2FzdCAodm9pZCkgX19hdHRyaWJ1dGVfXyAoKGVycm9yKCJiYWQgdHlwZSBjYXN0
IGJldHdlZW4gaW5jb21wYXRpYmxlIGdydWIgdHlwZXMiKSkpOworCitzdGF0aWMgaW5saW5lIHZv
aWQgKgorZ3J1Yl9iYWRfdHlwZV9jYXN0ICh2b2lkKQogewotCWdydWJfYWJvcnQgKCk7Ci0JcmV0
dXJuIDA7CisgIGdydWJfZmF0YWwgKCJiYWQgdHlwZSBjYXNlIGJldHdlZW4gaW5jb21wYXRpYmxl
IGdydWIgdHlwZXMgZGV0ZWN0ZWQiKTsKKyAgZ3J1Yl9hYm9ydCAoKTsKKyAgcmV0dXJuIDA7CiB9
Ci0jZWxzZQotZXh0ZXJuIHZvaWQqIGdydWJfYXNzZXJ0X2ZhaWwgKHZvaWQpOwotI2VuZGlmCiAK
ICNkZWZpbmUgR1JVQl9GSUVMRF9NQVRDSChwdHIsIHR5cGUsIGZpZWxkKSBcCiAgICgoY2hhciAq
KSAmKHB0ciktPmZpZWxkID09IChjaGFyICopICYoKHR5cGUpIChwdHIpKS0+ZmllbGQpCiAKICNk
ZWZpbmUgR1JVQl9BU19MSVNUKHB0cikgXAogICAoR1JVQl9GSUVMRF9NQVRDSCAocHRyLCBncnVi
X2xpc3RfdCwgbmV4dCkgPyBcCi0gICAoZ3J1Yl9saXN0X3QpIHB0ciA6IGdydWJfYXNzZXJ0X2Zh
aWwgKCkpCisgICAoZ3J1Yl9saXN0X3QpIHB0ciA6IGdydWJfYmFkX3R5cGVfY2FzdCAoKSkKIAog
I2RlZmluZSBHUlVCX0FTX0xJU1RfUChwcHRyKSBcCiAgIChHUlVCX0ZJRUxEX01BVENIICgqcHB0
ciwgZ3J1Yl9saXN0X3QsIG5leHQpID8gXAotICAgKGdydWJfbGlzdF90ICopICh2b2lkICopIHBw
dHIgOiBncnViX2Fzc2VydF9mYWlsICgpKQorICAgKGdydWJfbGlzdF90ICopICh2b2lkICopIHBw
dHIgOiBncnViX2JhZF90eXBlX2Nhc3QgKCkpCiAKIHN0cnVjdCBncnViX25hbWVkX2xpc3QKIHsK
QEAgLTc4LDEyICs3NSwxMiBAQAogI2RlZmluZSBHUlVCX0FTX05BTUVEX0xJU1QocHRyKSBcCiAg
ICgoR1JVQl9GSUVMRF9NQVRDSCAocHRyLCBncnViX25hbWVkX2xpc3RfdCwgbmV4dCkgJiYgXAog
ICAgIEdSVUJfRklFTERfTUFUQ0ggKHB0ciwgZ3J1Yl9uYW1lZF9saXN0X3QsIG5hbWUpKT8gXAot
ICAgKGdydWJfbmFtZWRfbGlzdF90KSBwdHIgOiBncnViX2Fzc2VydF9mYWlsICgpKQorICAgKGdy
dWJfbmFtZWRfbGlzdF90KSBwdHIgOiBncnViX2JhZF90eXBlX2Nhc3QgKCkpCiAKICNkZWZpbmUg
R1JVQl9BU19OQU1FRF9MSVNUX1AocHB0cikgXAogICAoKEdSVUJfRklFTERfTUFUQ0ggKCpwcHRy
LCBncnViX25hbWVkX2xpc3RfdCwgbmV4dCkgJiYgXAogICAgIEdSVUJfRklFTERfTUFUQ0ggKCpw
cHRyLCBncnViX25hbWVkX2xpc3RfdCwgbmFtZSkpPyBcCi0gICAoZ3J1Yl9uYW1lZF9saXN0X3Qg
KikgKHZvaWQgKikgcHB0ciA6IGdydWJfYXNzZXJ0X2ZhaWwgKCkpCisgICAoZ3J1Yl9uYW1lZF9s
aXN0X3QgKikgKHZvaWQgKikgcHB0ciA6IGdydWJfYmFkX3R5cGVfY2FzdCAoKSkKIAogI2RlZmlu
ZSBHUlVCX1BSSU9fTElTVF9QUklPX01BU0sJMHhmZgogI2RlZmluZSBHUlVCX1BSSU9fTElTVF9G
TEFHX0FDVElWRQkweDEwMApAQCAtMTExLDEyICsxMDgsMTIgQEAKICAgKChHUlVCX0ZJRUxEX01B
VENIIChwdHIsIGdydWJfcHJpb19saXN0X3QsIG5leHQpICYmIFwKICAgICBHUlVCX0ZJRUxEX01B
VENIIChwdHIsIGdydWJfcHJpb19saXN0X3QsIG5hbWUpICYmIFwKICAgICBHUlVCX0ZJRUxEX01B
VENIIChwdHIsIGdydWJfcHJpb19saXN0X3QsIHByaW8pKT8gXAotICAgKGdydWJfcHJpb19saXN0
X3QpIHB0ciA6IGdydWJfYXNzZXJ0X2ZhaWwgKCkpCisgICAoZ3J1Yl9wcmlvX2xpc3RfdCkgcHRy
IDogZ3J1Yl9iYWRfdHlwZV9jYXN0ICgpKQogCiAjZGVmaW5lIEdSVUJfQVNfUFJJT19MSVNUX1Ao
cHB0cikgXAogICAoKEdSVUJfRklFTERfTUFUQ0ggKCpwcHRyLCBncnViX3ByaW9fbGlzdF90LCBu
ZXh0KSAmJiBcCiAgICAgR1JVQl9GSUVMRF9NQVRDSCAoKnBwdHIsIGdydWJfcHJpb19saXN0X3Qs
IG5hbWUpICYmIFwKICAgICBHUlVCX0ZJRUxEX01BVENIICgqcHB0ciwgZ3J1Yl9wcmlvX2xpc3Rf
dCwgcHJpbykpPyBcCi0gICAoZ3J1Yl9wcmlvX2xpc3RfdCAqKSAodm9pZCAqKSBwcHRyIDogZ3J1
Yl9hc3NlcnRfZmFpbCAoKSkKKyAgIChncnViX3ByaW9fbGlzdF90ICopICh2b2lkICopIHBwdHIg
OiBncnViX2JhZF90eXBlX2Nhc3QgKCkpCiAKICNlbmRpZiAvKiAhIEdSVUJfTElTVF9IRUFERVIg
Ki8KCg==
--0016e68f9c21f748da047b536c27--


