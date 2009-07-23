Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTulD-0006Ri-IV
	for mharc-grub-devel@gnu.org; Thu, 23 Jul 2009 05:38:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTulA-0006Qy-Gt
	for grub-devel@gnu.org; Thu, 23 Jul 2009 05:38:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTul5-0006P7-Kq
	for grub-devel@gnu.org; Thu, 23 Jul 2009 05:38:44 -0400
Received: from [199.232.76.173] (port=36084 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTul5-0006Oy-De
	for grub-devel@gnu.org; Thu, 23 Jul 2009 05:38:39 -0400
Received: from mail-bw0-f209.google.com ([209.85.218.209]:53519)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MTul4-0000Yt-Ui
	for grub-devel@gnu.org; Thu, 23 Jul 2009 05:38:39 -0400
Received: by bwz5 with SMTP id 5so314300bwz.42
	for <grub-devel@gnu.org>; Thu, 23 Jul 2009 02:38:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=/L5paUMDM4Ts4SDoAVY/krL6Im0l+E+lORtKXUZ8kek=;
	b=Xwtk0xx9VRZHwRSJ5v9ATlYVNQxRskp0SgOJdxPrenTvQS9a+SejFOpEaptIyALbx9
	biz7ck7cW78girqoBHJAXu7zn8CZiuKeMLeAgz824/lkSKoLEeiphdX/HD3ZFLS3e4MZ
	iCxDaiZMZFwBTSD0Eb+vYWTdEPhasiqVL3OcE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=mVCzsySxv6xx5GrfmNhW6iW7+AY1CYMEa6AH5pWFQr134vH/S76LArhHl6MFMlBsCO
	up5K7fJP5gENJXFbt73n9pEPsrKVZV+HfcmTdRIm4d0ILukDjKyWkqYQ7ysw8GFj4tUT
	i+p01vJu2SArD3Losz4tpZQXQkdBJg+1EZFmU=
MIME-Version: 1.0
Received: by 10.204.57.73 with SMTP id b9mr1860077bkh.45.1248341917706; Thu, 
	23 Jul 2009 02:38:37 -0700 (PDT)
Date: Thu, 23 Jul 2009 11:38:37 +0200
Message-ID: <d7ead6de0907230238n7b1d3515t6dd2b692e802f96e@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5b419902a0f046f5c40aa
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] zero-fill entry before asking BIOS for memory map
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
X-List-Received-Date: Thu, 23 Jul 2009 09:38:45 -0000

--001636c5b419902a0f046f5c40aa
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello. According to xen some BIOSes update only lower 32-bit in mmap
entries. To workaround this and not get high values in memory map
zero-fill before calling BIOS

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--001636c5b419902a0f046f5c40aa
Content-Type: text/plain; charset=US-ASCII; name="zerofill.diff"
Content-Disposition: attachment; filename="zerofill.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxhajiil0

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCBhMDc4MGFiLi40YjFlNDEw
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsOCBAQAor
MjAwOS0wNy0yMyAgVmxhZGltaXIgU2VyYmluZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgorCisJ
KiBrZXJuL2kzODYvcGMvbW1hcC5jIChncnViX21hY2hpbmVfbW1hcF9pdGVyYXRlKTogWmVyby1m
aWxsIGVudHJ5CisJYmVmb3JlIGNhbGxpbmcgQklPUworCiAyMDA5LTA3LTIxICBWbGFkaW1pciBT
ZXJiaW5lbmtvICA8cGhjb2RlckBnbWFpbC5jb20+CiAKIAlVVUlEIHN1cHBvcnQgZm9yIFVGUwpk
aWZmIC0tZ2l0IGEva2Vybi9pMzg2L3BjL21tYXAuYyBiL2tlcm4vaTM4Ni9wYy9tbWFwLmMKaW5k
ZXggNTJkOGZkNS4uNzJhNmIzNSAxMDA2NDQKLS0tIGEva2Vybi9pMzg2L3BjL21tYXAuYworKysg
Yi9rZXJuL2kzODYvcGMvbW1hcC5jCkBAIC0yMCw2ICsyMCw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9t
YWNoaW5lL21lbW9yeS5oPgogI2luY2x1ZGUgPGdydWIvZXJyLmg+CiAjaW5jbHVkZSA8Z3J1Yi90
eXBlcy5oPgorI2luY2x1ZGUgPGdydWIvbWlzYy5oPgogCiBncnViX2Vycl90CiBncnViX21hY2hp
bmVfbW1hcF9pdGVyYXRlIChpbnQgTkVTVEVEX0ZVTkNfQVRUUiAoKmhvb2spIChncnViX3VpbnQ2
NF90LCBncnViX3VpbnQ2NF90LCBncnViX3VpbnQzMl90KSkKQEAgLTI4LDYgKzI5LDggQEAgZ3J1
Yl9tYWNoaW5lX21tYXBfaXRlcmF0ZSAoaW50IE5FU1RFRF9GVU5DX0FUVFIgKCpob29rKSAoZ3J1
Yl91aW50NjRfdCwgZ3J1Yl91aW4KICAgc3RydWN0IGdydWJfbWFjaGluZV9tbWFwX2VudHJ5ICpl
bnRyeQogICAgID0gKHN0cnVjdCBncnViX21hY2hpbmVfbW1hcF9lbnRyeSAqKSBHUlVCX01FTU9S
WV9NQUNISU5FX1NDUkFUQ0hfQUREUjsKIAorICBncnViX21lbXNldCAoZW50cnksIDAsIHNpemVv
ZiAoZW50cnkpKTsKKwogICAvKiBDaGVjayBpZiBncnViX2dldF9tbWFwX2VudHJ5IHdvcmtzLiAg
Ki8KICAgY29udCA9IGdydWJfZ2V0X21tYXBfZW50cnkgKGVudHJ5LCAwKTsKIApAQCAtNDMsNiAr
NDYsOCBAQCBncnViX21hY2hpbmVfbW1hcF9pdGVyYXRlIChpbnQgTkVTVEVEX0ZVTkNfQVRUUiAo
Kmhvb2spIChncnViX3VpbnQ2NF90LCBncnViX3VpbgogCWlmICghIGNvbnQpCiAJICBicmVhazsK
IAorCWdydWJfbWVtc2V0IChlbnRyeSwgMCwgc2l6ZW9mIChlbnRyeSkpOworCiAJY29udCA9IGdy
dWJfZ2V0X21tYXBfZW50cnkgKGVudHJ5LCBjb250KTsKICAgICAgIH0KICAgICB3aGlsZSAoZW50
cnktPnNpemUpOwo=
--001636c5b419902a0f046f5c40aa--


