Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NN7bb-00056u-Vg
	for mharc-grub-devel@gnu.org; Tue, 22 Dec 2009 11:29:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NN7ba-00054E-0i
	for grub-devel@gnu.org; Tue, 22 Dec 2009 11:29:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NN7bV-0004zu-0m
	for grub-devel@gnu.org; Tue, 22 Dec 2009 11:29:01 -0500
Received: from [199.232.76.173] (port=55337 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NN7bU-0004ze-Nt
	for grub-devel@gnu.org; Tue, 22 Dec 2009 11:28:56 -0500
Received: from mail-vw0-f176.google.com ([209.85.212.176]:42037)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1NN7bU-0002XP-9Z
	for grub-devel@gnu.org; Tue, 22 Dec 2009 11:28:56 -0500
Received: by vws6 with SMTP id 6so2092015vws.14
	for <grub-devel@gnu.org>; Tue, 22 Dec 2009 08:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type;
	bh=bSNFLCxuWcVk8MwCklLkFOOnTB30P9zKjtoMp3n73yE=;
	b=iBetQGZSbSqUcbLLZUOlrIBB7aesGmzG2euCGjdfP5eSH1im/m8OJFcb2B2sUZtt74
	OYBf35dJRicU4nlR0d40M5rmg1CfVUtFRb8ve9PE8AjDVNhvCUYtSQZ1pdXFZtwiOmF6
	sEN9HZ9sHy8DKc++3ndWB3xiPkguTZZEDi6Ic=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	b=EqqprCg59uLF65WJ6ennRAU6lmuapfVdwPqQ7NtL3SrDJwOipNd4+rHUOvm7HnV8kS
	RaCJoKvn7xgpvHzN+i4xVxMFuJlrgQMm5S+ngvYMqX0gW9b5kX/onAGvn48JniIZlPMD
	/OF9XwZwu3NhdBmnK8/xBsDNUzvRPQzW8zpb0=
MIME-Version: 1.0
Received: by 10.220.89.221 with SMTP id f29mr9109490vcm.61.1261499335266; Tue, 
	22 Dec 2009 08:28:55 -0800 (PST)
In-Reply-To: <d019d53c0912220809o18495db4paef3c035f334503f@mail.gmail.com>
References: <d019d53c0912220809o18495db4paef3c035f334503f@mail.gmail.com>
Date: Tue, 22 Dec 2009 21:58:55 +0530
Message-ID: <d019d53c0912220828o7c61fd1boe67982efb494837c@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016e6471b86c393e8047b53b3f8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: gregoire.sutre@labri.fr
Subject: Re: Fix for grub_assert_fail undefined on NetBSD and other platforms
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
X-List-Received-Date: Tue, 22 Dec 2009 16:29:02 -0000

--0016e6471b86c393e8047b53b3f8
Content-Type: text/plain; charset=ISO-8859-1

grub_fatal already calls grub_abort, so grub_abort line is removed.



-- 
bvk.chaitanya

--0016e6471b86c393e8047b53b3f8
Content-Type: text/plain; charset=US-ASCII; name="grub-assert-fail.patch2.txt"
Content-Disposition: attachment; filename="grub-assert-fail.patch2.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g3iw25z21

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
L2dydWIvbGlzdC5oCTIwMDktMTItMjIgMTY6MjU6MTAgKzAwMDAKQEAgLTIyLDYgKzIyLDcgQEAK
IAogI2luY2x1ZGUgPGdydWIvc3ltYm9sLmg+CiAjaW5jbHVkZSA8Z3J1Yi90eXBlcy5oPgorI2lu
Y2x1ZGUgPGdydWIvbWlzYy5oPgogCiBzdHJ1Y3QgZ3J1Yl9saXN0CiB7CkBAIC0zOSwzMSArNDAs
MjYgQEAKIHZvaWQgRVhQT1JUX0ZVTkMoZ3J1Yl9saXN0X2luc2VydCkgKGdydWJfbGlzdF90ICpo
ZWFkLCBncnViX2xpc3RfdCBpdGVtLAogCQkJCSAgICBncnViX2xpc3RfdGVzdF90IHRlc3QpOwog
Ci0vKiBUaGlzIGZ1bmN0aW9uIGRvZXNuJ3QgZXhpc3QsIHNvIGlmIGFzc2VydGlvbiBpcyBmYWxz
ZSBmb3Igc29tZSByZWFzb24sIHRoZQotICAgbGlua2VyIHdvdWxkIGZhaWwuICAqLwotI2lmZGVm
IEFQUExFX0NDCi0vKiBUaGlzIGFwcHJvYWNoIGZhaWxzIHdpdGggQXBwbGUncyBnY2MuIFVzZSBn
cnViX2Fib3J0LiAgKi8KLSNpbmNsdWRlIDxncnViL21pc2MuaD4KLXN0YXRpYyBpbmxpbmUgdm9p
ZCAqCi1ncnViX2Fzc2VydF9mYWlsICh2b2lkKQorc3RhdGljIGlubGluZSB2b2lkICoKK2dydWJf
YmFkX3R5cGVfY2FzdCAodm9pZCkgX19hdHRyaWJ1dGVfXyAoKGVycm9yKCJiYWQgdHlwZSBjYXN0
IGJldHdlZW4gaW5jb21wYXRpYmxlIGdydWIgdHlwZXMiKSkpOworCitzdGF0aWMgaW5saW5lIHZv
aWQgKgorZ3J1Yl9iYWRfdHlwZV9jYXN0ICh2b2lkKQogewotCWdydWJfYWJvcnQgKCk7Ci0JcmV0
dXJuIDA7CisgIGdydWJfZmF0YWwgKCJiYWQgdHlwZSBjYXN0IGJldHdlZW4gaW5jb21wYXRpYmxl
IGdydWIgdHlwZXMgZGV0ZWN0ZWQiKTsKKyAgcmV0dXJuIDA7CiB9Ci0jZWxzZQotZXh0ZXJuIHZv
aWQqIGdydWJfYXNzZXJ0X2ZhaWwgKHZvaWQpOwotI2VuZGlmCiAKICNkZWZpbmUgR1JVQl9GSUVM
RF9NQVRDSChwdHIsIHR5cGUsIGZpZWxkKSBcCiAgICgoY2hhciAqKSAmKHB0ciktPmZpZWxkID09
IChjaGFyICopICYoKHR5cGUpIChwdHIpKS0+ZmllbGQpCiAKICNkZWZpbmUgR1JVQl9BU19MSVNU
KHB0cikgXAogICAoR1JVQl9GSUVMRF9NQVRDSCAocHRyLCBncnViX2xpc3RfdCwgbmV4dCkgPyBc
Ci0gICAoZ3J1Yl9saXN0X3QpIHB0ciA6IGdydWJfYXNzZXJ0X2ZhaWwgKCkpCisgICAoZ3J1Yl9s
aXN0X3QpIHB0ciA6IGdydWJfYmFkX3R5cGVfY2FzdCAoKSkKIAogI2RlZmluZSBHUlVCX0FTX0xJ
U1RfUChwcHRyKSBcCiAgIChHUlVCX0ZJRUxEX01BVENIICgqcHB0ciwgZ3J1Yl9saXN0X3QsIG5l
eHQpID8gXAotICAgKGdydWJfbGlzdF90ICopICh2b2lkICopIHBwdHIgOiBncnViX2Fzc2VydF9m
YWlsICgpKQorICAgKGdydWJfbGlzdF90ICopICh2b2lkICopIHBwdHIgOiBncnViX2JhZF90eXBl
X2Nhc3QgKCkpCiAKIHN0cnVjdCBncnViX25hbWVkX2xpc3QKIHsKQEAgLTc4LDEyICs3NCwxMiBA
QAogI2RlZmluZSBHUlVCX0FTX05BTUVEX0xJU1QocHRyKSBcCiAgICgoR1JVQl9GSUVMRF9NQVRD
SCAocHRyLCBncnViX25hbWVkX2xpc3RfdCwgbmV4dCkgJiYgXAogICAgIEdSVUJfRklFTERfTUFU
Q0ggKHB0ciwgZ3J1Yl9uYW1lZF9saXN0X3QsIG5hbWUpKT8gXAotICAgKGdydWJfbmFtZWRfbGlz
dF90KSBwdHIgOiBncnViX2Fzc2VydF9mYWlsICgpKQorICAgKGdydWJfbmFtZWRfbGlzdF90KSBw
dHIgOiBncnViX2JhZF90eXBlX2Nhc3QgKCkpCiAKICNkZWZpbmUgR1JVQl9BU19OQU1FRF9MSVNU
X1AocHB0cikgXAogICAoKEdSVUJfRklFTERfTUFUQ0ggKCpwcHRyLCBncnViX25hbWVkX2xpc3Rf
dCwgbmV4dCkgJiYgXAogICAgIEdSVUJfRklFTERfTUFUQ0ggKCpwcHRyLCBncnViX25hbWVkX2xp
c3RfdCwgbmFtZSkpPyBcCi0gICAoZ3J1Yl9uYW1lZF9saXN0X3QgKikgKHZvaWQgKikgcHB0ciA6
IGdydWJfYXNzZXJ0X2ZhaWwgKCkpCisgICAoZ3J1Yl9uYW1lZF9saXN0X3QgKikgKHZvaWQgKikg
cHB0ciA6IGdydWJfYmFkX3R5cGVfY2FzdCAoKSkKIAogI2RlZmluZSBHUlVCX1BSSU9fTElTVF9Q
UklPX01BU0sJMHhmZgogI2RlZmluZSBHUlVCX1BSSU9fTElTVF9GTEFHX0FDVElWRQkweDEwMApA
QCAtMTExLDEyICsxMDcsMTIgQEAKICAgKChHUlVCX0ZJRUxEX01BVENIIChwdHIsIGdydWJfcHJp
b19saXN0X3QsIG5leHQpICYmIFwKICAgICBHUlVCX0ZJRUxEX01BVENIIChwdHIsIGdydWJfcHJp
b19saXN0X3QsIG5hbWUpICYmIFwKICAgICBHUlVCX0ZJRUxEX01BVENIIChwdHIsIGdydWJfcHJp
b19saXN0X3QsIHByaW8pKT8gXAotICAgKGdydWJfcHJpb19saXN0X3QpIHB0ciA6IGdydWJfYXNz
ZXJ0X2ZhaWwgKCkpCisgICAoZ3J1Yl9wcmlvX2xpc3RfdCkgcHRyIDogZ3J1Yl9iYWRfdHlwZV9j
YXN0ICgpKQogCiAjZGVmaW5lIEdSVUJfQVNfUFJJT19MSVNUX1AocHB0cikgXAogICAoKEdSVUJf
RklFTERfTUFUQ0ggKCpwcHRyLCBncnViX3ByaW9fbGlzdF90LCBuZXh0KSAmJiBcCiAgICAgR1JV
Ql9GSUVMRF9NQVRDSCAoKnBwdHIsIGdydWJfcHJpb19saXN0X3QsIG5hbWUpICYmIFwKICAgICBH
UlVCX0ZJRUxEX01BVENIICgqcHB0ciwgZ3J1Yl9wcmlvX2xpc3RfdCwgcHJpbykpPyBcCi0gICAo
Z3J1Yl9wcmlvX2xpc3RfdCAqKSAodm9pZCAqKSBwcHRyIDogZ3J1Yl9hc3NlcnRfZmFpbCAoKSkK
KyAgIChncnViX3ByaW9fbGlzdF90ICopICh2b2lkICopIHBwdHIgOiBncnViX2JhZF90eXBlX2Nh
c3QgKCkpCiAKICNlbmRpZiAvKiAhIEdSVUJfTElTVF9IRUFERVIgKi8KCg==
--0016e6471b86c393e8047b53b3f8--


