Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAPu6-0005lW-Om
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 10:51:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAPu4-0005jU-RA
	for grub-devel@gnu.org; Sat, 30 May 2009 10:51:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAPu0-0005f2-7V
	for grub-devel@gnu.org; Sat, 30 May 2009 10:51:20 -0400
Received: from [199.232.76.173] (port=38869 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAPu0-0005eq-0l
	for grub-devel@gnu.org; Sat, 30 May 2009 10:51:16 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:53059)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAPtz-0007zy-JU
	for grub-devel@gnu.org; Sat, 30 May 2009 10:51:15 -0400
Received: by bwz5 with SMTP id 5so7307618bwz.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 07:51:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=2KY5pR4torqukybSkh8RNCKB1ZfYgURAwyOy+TAV/Sc=;
	b=g7rUraJK5bQtydZ7yo/tHtYSCNjTxIRfIQ9EntMnEmOONTz9iand9eHjAlOFIrbOsM
	CKm02sey94Vm69gH22UHYpkMEsNhO+YDTwx0Ccvsolm8zP+cr1l97qFqHaleN4Kj7FT4
	2lGjGy4o8MK5HuCco9Giw/xkCVejbAcWB6R3E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=pVBt9oDbHktYzD6lt8IbfXtHBVeLAdry2uVT2E06t37dQ8gJQuTbOAFDRlEbhgDkZm
	YcznFQTTZiufrNj9mVUhiG2rp+3nYLLaiGvZb/dt209jRbM3ZGAhJRBHHdHO/Ys6x5Zb
	v7CJzlKeWtSQnKI0xU1zMAUUHx5M6UNofR0IM=
MIME-Version: 1.0
Received: by 10.204.54.65 with SMTP id p1mr3512692bkg.195.1243695074465; Sat, 
	30 May 2009 07:51:14 -0700 (PDT)
Date: Sat, 30 May 2009 16:51:14 +0200
Message-ID: <d7ead6de0905300751y73476911h75daf1aed93ed6ad@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5b9e81f57a7046b2253f4
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 8/18] Eliminate nested function in efiemu core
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
X-List-Received-Date: Sat, 30 May 2009 14:51:21 -0000

--001636c5b9e81f57a7046b2253f4
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Instead of adding -fnested-functions to efiemu core compilation I
simply  removed the only nested functions it had (made it static)

-- 
Regards
Vladimir 'phcoder' Serbinenko

--001636c5b9e81f57a7046b2253f4
Content-Type: text/x-patch; charset=US-ASCII; name="08_emunonest.diff"
Content-Disposition: attachment; filename="08_emunonest.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvcfxmei0

ZGlmZiAtLWdpdCBhL2VmaWVtdS9ydW50aW1lL2VmaWVtdS5jIGIvZWZpZW11L3J1bnRpbWUvZWZp
ZW11LmMKaW5kZXggZjczZjg0My4uNzExODgxMyAxMDA2NDQKLS0tIGEvZWZpZW11L3J1bnRpbWUv
ZWZpZW11LmMKKysrIGIvZWZpZW11L3J1bnRpbWUvZWZpZW11LmMKQEAgLTI3MSwyNSArMjcxLDI1
IEBAIEVGSV9GVU5DIChlZmllbXVfc2V0X3dha2V1cF90aW1lKSAoZ3J1Yl9lZmlfYm9vbGVhbl90
IGVuYWJsZWQsCiAKIHN0YXRpYyBncnViX3VpbnQzMl90IGNyYzMyX3RhYmxlIFsyNTZdOwogCi1z
dGF0aWMgdm9pZAotaW5pdF9jcmMzMl90YWJsZSAodm9pZCkKK3N0YXRpYyBncnViX3VpbnQzMl90
IAorcmVmbGVjdCAoZ3J1Yl91aW50MzJfdCByZWYsIGludCBsZW4pCiB7Ci0gIGF1dG8gZ3J1Yl91
aW50MzJfdCByZWZsZWN0IChncnViX3VpbnQzMl90IHJlZiwgaW50IGxlbik7Ci0gIGdydWJfdWlu
dDMyX3QgcmVmbGVjdCAoZ3J1Yl91aW50MzJfdCByZWYsIGludCBsZW4pCisgIGdydWJfdWludDMy
X3QgcmVzdWx0ID0gMDsKKyAgaW50IGk7CisgIAorICBmb3IgKGkgPSAxOyBpIDw9IGxlbjsgaSsr
KQogICAgIHsKLSAgICAgIGdydWJfdWludDMyX3QgcmVzdWx0ID0gMDsKLSAgICAgIGludCBpOwot
Ci0gICAgICBmb3IgKGkgPSAxOyBpIDw9IGxlbjsgaSsrKQotICAgICAgICB7Ci0gICAgICAgICAg
aWYgKHJlZiAmIDEpCi0gICAgICAgICAgICByZXN1bHQgfD0gMSA8PCAobGVuIC0gaSk7Ci0gICAg
ICAgICAgcmVmID4+PSAxOwotICAgICAgICB9Ci0KLSAgICAgIHJldHVybiByZXN1bHQ7CisgICAg
ICBpZiAocmVmICYgMSkKKwlyZXN1bHQgfD0gMSA8PCAobGVuIC0gaSk7CisgICAgICByZWYgPj49
IDE7CiAgICAgfQorICAKKyAgcmV0dXJuIHJlc3VsdDsKK30KIAorc3RhdGljIHZvaWQKK2luaXRf
Y3JjMzJfdGFibGUgKHZvaWQpCit7CiAgIGdydWJfdWludDMyX3QgcG9seW5vbWlhbCA9IDB4MDRj
MTFkYjc7CiAgIGludCBpLCBqOwogCg==
--001636c5b9e81f57a7046b2253f4--


