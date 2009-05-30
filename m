Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAQ9F-0003Mi-2Y
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 11:07:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAQ9D-0003JX-Lp
	for grub-devel@gnu.org; Sat, 30 May 2009 11:06:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAQ98-0003Cv-Sh
	for grub-devel@gnu.org; Sat, 30 May 2009 11:06:59 -0400
Received: from [199.232.76.173] (port=39193 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAQ98-0003Cn-NQ
	for grub-devel@gnu.org; Sat, 30 May 2009 11:06:54 -0400
Received: from mail-fx0-f169.google.com ([209.85.220.169]:55064)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAQ98-0002UN-9k
	for grub-devel@gnu.org; Sat, 30 May 2009 11:06:54 -0400
Received: by fxm17 with SMTP id 17so7418493fxm.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 08:06:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=jXP02AgLsfLTCiHTdTrwpIpmYgAddXDlAhwz8V/0xa4=;
	b=p40CkPuHiKeJABfSHcL68omvhsNRwt3iuHWsIAjm39aZJnc9QaJVnF/1FBhhvFF6xE
	crPOGNKceZyRg4hOGlQr517TD9T7YO/DKrAZmRtSDbdlbJOblEmHgMhQASURu53WGIgg
	dCcU/uwwu3FUWgycFywEQrnGVLg0VY3hQuKNE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=HbKrAIKHF7LJwoXzqsN5yNLx97wu3iWcgP1fHn1GjAcB/5HI8HgXNdoOVp+8cMy3cr
	Uf/ailn7C23SEUWUswUIUAxdDffat9K0VtXHwv5I8HG1uv6lzs46VeIGVv9yzFHshL/k
	FXmKKnCV6dRrfMEksQiusvrjYGE9Ojqe6ImwI=
MIME-Version: 1.0
Received: by 10.204.60.148 with SMTP id p20mr3574294bkh.165.1243696013186; 
	Sat, 30 May 2009 08:06:53 -0700 (PDT)
Date: Sat, 30 May 2009 17:06:53 +0200
Message-ID: <d7ead6de0905300806s3841a186y86243010bcc79a72@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=00504502e3b4131767046b228be5
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 15/18] Disable lnxboot.img when building with Apple's CC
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
X-List-Received-Date: Sat, 30 May 2009 15:07:00 -0000

--00504502e3b4131767046b228be5
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

-- 
Regards
Vladimir 'phcoder' Serbinenko

--00504502e3b4131767046b228be5
Content-Type: text/x-patch; charset=US-ASCII; name="15_lnxboot.diff"
Content-Disposition: attachment; filename="15_lnxboot.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvcghg9d0

ZGlmZiAtLWdpdCBhL2Jvb3QvaTM4Ni9wYy9sbnhib290LlMgYi9ib290L2kzODYvcGMvbG54Ym9v
dC5TCmluZGV4IDBkYjY4MjYuLmYyNDRmZWMgMTAwNjQ0Ci0tLSBhL2Jvb3QvaTM4Ni9wYy9sbnhi
b290LlMKKysrIGIvYm9vdC9pMzg2L3BjL2xueGJvb3QuUwpAQCAtMjQsOSArMjQsMTUgQEAKICNp
bmNsdWRlIDxtdWx0aWJvb3QuaD4KIAogICAgICAgICAuZmlsZSAgICJsbnhib290LlMiCisJCQor
I2lmZGVmIEFQUExFX0NDCisjZXJyb3IgQnVpbGRpbmcgbG54Ym9vdC5pbWcgd2l0aCBBcHBsZSdz
IGFzIHJlc3VsdHMgaW4gYW4gdW51c2FibGUgaW1hZ2UKKyNlbmRpZgogCiAjZGVmaW5lIENPREVf
QUREUgkweDYwMDAKKyNpZm5kZWYgQVBQTEVfQ0MKICNkZWZpbmUgQ09ERV9MRU5HCShjb2RlX2Vu
ZCAtIHN0YXJ0KQorI2VuZGlmCiAjZGVmaW5lIERBVEFfQUREUgkoKEdSVUJfQk9PVF9NQUNISU5F
X0tFUk5FTF9BRERSKSArIDB4MjAwKQogCiAjZGVmaW5lIEJMQ0tfTEVORwkweDQwMDAKQEAgLTQ0
LDcgKzUwLDEyIEBAIGRhdGFfc3RhcnQ6CiAJLiA9IGRhdGFfc3RhcnQgKyAweDFGMQogCiBzZXR1
cF9zZWN0czoKKy8qIEFwcGxlJ3MgY2MgY2FuJ3QgZmlsbCB0aGlzIHZhbHVlLiAgKi8gCisjaWZk
ZWYgQVBQTEVfQ0MKKwkuYnl0ZQkwCisjZWxzZQogCS5ieXRlCShDT0RFX0xFTkcgPj4gOSkKKyNl
bmRpZgogcm9vdF9mbGFnczoKIAkud29yZAkwCiBzeXNzaXplOgpAQCAtMzUxLDcgKzM2MiwxMCBA
QCBmYWlsOgogZXJyX2ludDE1X21zZzoKIAkuYXNjaWkJIm1vdmUgbWVtb3J5IGZhaWxzXDAiCiAK
KwkvKiBVbnN1cHBvcnRlZCBmZWF0dXJlIGluIEFwcGxlJ3MgY2MuICAqLworI2lmbmRlZiBBUFBM
RV9DQwogCS4gPSAoLiAgJiAofjB4MUZGKSkgKyAweDFGRgorI2VuZGlmCiAKIAkuYnl0ZQkwCiAK
ZGlmZiAtLWdpdCBhL2NvbmYvaTM4Ni1wYy5ybWsgYi9jb25mL2kzODYtcGMucm1rCmluZGV4IGY3
NTExN2IuLmYxZTE4ZmIgMTAwNjQ0Ci0tLSBhL2NvbmYvaTM4Ni1wYy5ybWsKKysrIGIvY29uZi9p
Mzg2LXBjLnJtawpAQCAtMTAsOCArMTAsNyBAQCBDT01NT05fTERGTEFHUyA9IC1tMzIgLW5vc3Rk
bGliCiBzY3JpcHQvc2gvbGV4ZXIuY19ERVBFTkRFTkNJRVMgPSBncnViX3NjcmlwdC50YWIuaAog
CiAjIEltYWdlcy4KLXBrZ2xpYl9JTUFHRVMgPSBib290LmltZyBkaXNrYm9vdC5pbWcga2VybmVs
LmltZyBweGVib290LmltZyBsbnhib290LmltZyBcCi0JCWNkYm9vdC5pbWcKK3BrZ2xpYl9JTUFH
RVMgPSBib290LmltZyBkaXNrYm9vdC5pbWcga2VybmVsLmltZyBweGVib290LmltZyBjZGJvb3Qu
aW1nCiAKICMgRm9yIGJvb3QuaW1nLgogYm9vdF9pbWdfU09VUkNFUyA9IGJvb3QvaTM4Ni9wYy9i
b290LlMKQEAgLTMyLDYgKzMxLDkgQEAgZGlza2Jvb3RfaW1nX0xERkxBR1MgPSAkKENPTU1PTl9M
REZMQUdTKSAkKFRBUkdFVF9JTUdfTERGTEFHUyk4MDAwCiBkaXNrYm9vdF9pbWdfRk9STUFUID0g
YmluYXJ5CiAKICMgRm9yIGxueGJvb3QuaW1nLgoraWZlcSAoJChUQVJHRVRfQVBQTEVfQ0MpLCAw
KQorcGtnbGliX0lNQUdFUyArPSBsbnhib290LmltZworZW5kaWYKIGxueGJvb3RfaW1nX1NPVVJD
RVMgPSBib290L2kzODYvcGMvbG54Ym9vdC5TCiBsbnhib290X2ltZ19BU0ZMQUdTID0gJChDT01N
T05fQVNGTEFHUykKIGxueGJvb3RfaW1nX0xERkxBR1MgPSAkKENPTU1PTl9MREZMQUdTKSAkKFRB
UkdFVF9JTUdfTERGTEFHUyk2MDAwCg==
--00504502e3b4131767046b228be5--


