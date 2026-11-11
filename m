Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA61606A31C
	for <grub-devel@archiver.kernel.org>; Wed, 11 Nov 2026 17:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=zary.sk header.i=@zary.sk header.a=rsa-sha256 header.s=key1 header.b=VnyJD/rk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xRCCN-0006GO-Dz; Wed, 11 Nov 2026 12:33:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <linux@zary.sk>) id 1xRA8C-0004A4-3k
 for grub-devel@gnu.org; Wed, 11 Nov 2026 10:21:00 -0500
Received: from mail.zary.sk ([2001:15e8:110:7d01::d1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <linux@zary.sk>) id 1xRA89-0000d6-FS
 for grub-devel@gnu.org; Wed, 11 Nov 2026 10:20:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zary.sk; s=key1;
 t=1794410451; bh=SvN+gmKbMdPYQWwsiDq3yrWj16XeXDuUEFEAnFgkPns=;
 h=From:To:Cc:Subject:Date:From;
 b=VnyJD/rkQXmtU4XYMKROdr95be2krx90Nj0kbUVdhZTXFuPlxqy69iNQAWWu9653a
 WBp4LihadOj6v2wJ/ETMyL6e2PVXdU4oWZM4BEa9BdMD9+wBJRz15RuskulCbcstgS
 US1Ri20mqy+A2oXVg0emwBpGUIuKLLMRomYSouv8/Honk51LtN2Uy91NE1KDAclaPg
 oEeOCJYpV2jHJXq0HdlKsf1pOJlmswQQ8nK1A5s71MxYnFodF7f4lnKDN1/Vni5vtA
 ToZcaYf9kNghid1bGhODyAWaeb8JTgDncAPoHychJ4t5O9hHpKEnuaE+7NAvTfA8jh
 n5rRISEFgIJ/A==
Received: from test.gsystem.sk (mail.gsystem.sk [37.58.14.130])
 by mail.zary.sk (Postfix) with ESMTPSA id C0F1BBEDBC;
 Wed, 11 Nov 2026 16:20:51 +0100 (CET)
To: grub-devel@gnu.org
Subject: [PATCH] disk/i386/pc/biosdisk: Avoid repeated
 get_diskinfo_int13_extensions calls
Date: Wed, 11 Nov 2026 16:20:45 +0100
Message-ID: <20261111152046.13568-1-linux@zary.sk>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2001:15e8:110:7d01::d1;
 envelope-from=linux@zary.sk; helo=mail.zary.sk
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 11 Nov 2026 12:33:25 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
From: Ondrej Zary via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ondrej Zary <linux@zary.sk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U3lub2xvZ3kgRFM0MTErSUkgQklPUyBicmVha3Mgd2hlbiBnZXRfZGlza2luZm9faW50MTNfZXh0
ZW5zaW9ucyBpcyBjYWxsZWQKMTYgdGltZXMuIEFsbCBzdWJzZXF1ZW50IGludDEzIGRpc2sgYWNj
ZXNzZXMgd2lsbCBmYWlsLgoKQXMgR1JVQiBvcGVucyBhbmQgY2xvc2VzIGRpc2tzIG11bHRpcGxl
IHRpbWVzLCBiaW9zZGlzayBjYWxscyB0aGF0IGZ1bmN0aW9uCnJlcGVhdGVkbHksIHJlc3VsdGlu
ZyBpbiBmYWlsdXJlIGJlZm9yZSBsb2FkaW5nIG5vcm1hbC5tb2QuCgpDYWxsIHRoZSBmdW5jdGlv
biBvbmx5IG9uY2UgZm9yIGVhY2ggaGFyZCBkcml2ZSBhbmQgY2FjaGUgdGhlIG91dHB1dC4KClNp
Z25lZC1vZmYtYnk6IE9uZHJlaiBaYXJ5IDxsaW51eEB6YXJ5LnNrPgotLS0KIGdydWItY29yZS9k
aXNrL2kzODYvcGMvYmlvc2Rpc2suYyB8IDI5ICsrKysrKysrKysrKysrKysrKysrKysrKysrKyst
CiAxIGZpbGUgY2hhbmdlZCwgMjggaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAt
LWdpdCBhL2dydWItY29yZS9kaXNrL2kzODYvcGMvYmlvc2Rpc2suYyBiL2dydWItY29yZS9kaXNr
L2kzODYvcGMvYmlvc2Rpc2suYwppbmRleCA0YjliYWUwZDEuLmE4ZDFjZThjNSAxMDA2NDQKLS0t
IGEvZ3J1Yi1jb3JlL2Rpc2svaTM4Ni9wYy9iaW9zZGlzay5jCisrKyBiL2dydWItY29yZS9kaXNr
L2kzODYvcGMvYmlvc2Rpc2suYwpAQCAtMzQsNiArMzQsMTYgQEAgR1JVQl9NT0RfTElDRU5TRSAo
IkdQTHYzKyIpOwogc3RhdGljIGludCBjZF9kcml2ZSA9IDA7CiBzdGF0aWMgaW50IGdydWJfYmlv
c2Rpc2tfcndfaW50MTNfZXh0ZW5zaW9ucyAoaW50IGFoLCBpbnQgZHJpdmUsIHZvaWQgKmRhcCk7
CiAKKy8qIFN5bm9sb2d5IERTNDExK0lJIEJJT1MgYnJlYWtzIHdoZW4gZ2V0X2Rpc2tpbmZvX2lu
dDEzX2V4dGVuc2lvbnMgaXMgY2FsbGVkCisgICAxNiB0aW1lcy4gQ2FsbCBpdCBvbmx5IG9uY2Ug
Zm9yIGVhY2ggaGFyZCBkcml2ZSBhbmQgY2FjaGUgdGhlIG91dHB1dCBoZXJlLiAqLworc3RydWN0
IGhkZF9wYXJhbXNfY2FjaGVfZW50cnkKK3sKKyAgZ3J1Yl91aW50NjRfdCB0b3RhbF9zZWN0b3Jz
OworICBncnViX3VpbnQxNl90IGJ5dGVzX3Blcl9zZWN0b3I7Cit9OworLyogZm9yIGRyaXZlcyAw
eDgwLi4weDhmICovCitzdGF0aWMgc3RydWN0IGhkZF9wYXJhbXNfY2FjaGVfZW50cnkgaGRkX3Bh
cmFtc19jYWNoZVsxNl07CisKIHN0YXRpYyBpbnQgZ3J1Yl9iaW9zZGlza19nZXRfbnVtX2Zsb3Bw
aWVzICh2b2lkKQogewogICBzdHJ1Y3QgZ3J1Yl9iaW9zX2ludF9yZWdpc3RlcnMgcmVnczsKQEAg
LTM2NiwxMyArMzc2LDIxIEBAIGdydWJfYmlvc2Rpc2tfb3BlbiAoY29uc3QgY2hhciAqbmFtZSwg
Z3J1Yl9kaXNrX3QgZGlzaykKICAgICAgIHZlcnNpb24gPSBncnViX2Jpb3NkaXNrX2NoZWNrX2lu
dDEzX2V4dGVuc2lvbnMgKGRyaXZlKTsKICAgICAgIGlmICh2ZXJzaW9uKQogCXsKKwkgIHN0cnVj
dCBoZGRfcGFyYW1zX2NhY2hlX2VudHJ5ICpjYWNoZWQgPSBOVUxMOwogCSAgc3RydWN0IGdydWJf
Ymlvc2Rpc2tfZHJwICpkcnAKIAkgICAgPSAoc3RydWN0IGdydWJfYmlvc2Rpc2tfZHJwICopIGdy
dWJfYWJzb2x1dGVfcG9pbnRlciAoR1JVQl9NRU1PUllfTUFDSElORV9TQ1JBVENIX0FERFIpOwog
CiAJICAvKiBDbGVhciBvdXQgdGhlIERSUC4gICovCiAJICBncnViX21lbXNldCAoZHJwLCAwLCBz
aXplb2YgKCpkcnApKTsKIAkgIGRycC0+c2l6ZSA9IHNpemVvZiAoKmRycCk7Ci0JICBpZiAoISBn
cnViX2Jpb3NkaXNrX2dldF9kaXNraW5mb19pbnQxM19leHRlbnNpb25zIChkcml2ZSwgZHJwKSkK
KwkgIC8qIFVzZSBjYWNoZWQgZGF0YSBpZiBjYWNoZSBlbnRyeSBpcyB2YWxpZCAqLworCSAgaWYg
KGRyaXZlID49IDB4ODAgJiYgZHJpdmUgPCAweDkwICYmIGhkZF9wYXJhbXNfY2FjaGVbZHJpdmUg
LSAweDgwXS50b3RhbF9zZWN0b3JzKQorCSAgICB7CisJICAgICAgY2FjaGVkID0gJmhkZF9wYXJh
bXNfY2FjaGVbZHJpdmUgLSAweDgwXTsKKwkgICAgICBkcnAtPnRvdGFsX3NlY3RvcnMgPSBjYWNo
ZWQtPnRvdGFsX3NlY3RvcnM7CisJICAgICAgZHJwLT5ieXRlc19wZXJfc2VjdG9yID0gY2FjaGVk
LT5ieXRlc19wZXJfc2VjdG9yOworCSAgICB9CisJICBpZiAoY2FjaGVkIHx8ICEgZ3J1Yl9iaW9z
ZGlza19nZXRfZGlza2luZm9faW50MTNfZXh0ZW5zaW9ucyAoZHJpdmUsIGRycCkpCiAJICAgIHsK
IAkgICAgICBkYXRhLT5mbGFncyA9IEdSVUJfQklPU0RJU0tfRkxBR19MQkE7CiAKQEAgLTM4OSw2
ICs0MDcsMTMgQEAgZ3J1Yl9iaW9zZGlza19vcGVuIChjb25zdCBjaGFyICpuYW1lLCBncnViX2Rp
c2tfdCBkaXNrKQogCQkgICYmIGRycC0+Ynl0ZXNfcGVyX3NlY3RvciA+PSA1MTIKIAkJICAmJiBk
cnAtPmJ5dGVzX3Blcl9zZWN0b3IgPD0gMTYzODQpCiAJCWRpc2stPmxvZ19zZWN0b3Jfc2l6ZSA9
IGdydWJfbG9nMnVsbCAoZHJwLT5ieXRlc19wZXJfc2VjdG9yKTsKKwkgICAgICAvKiBDYWNoZSB0
aGUgZGF0YSAqLworCSAgICAgIGlmIChkcml2ZSA+PSAweDgwICYmIGRyaXZlIDwgMHg5MCkKKwkJ
eworCQkgIGNhY2hlZCA9ICZoZGRfcGFyYW1zX2NhY2hlW2RyaXZlIC0gMHg4MF07CisJCSAgY2Fj
aGVkLT50b3RhbF9zZWN0b3JzID0gdG90YWxfc2VjdG9yczsKKwkJICBjYWNoZWQtPmJ5dGVzX3Bl
cl9zZWN0b3IgPSAxIDw8IGRpc2stPmxvZ19zZWN0b3Jfc2l6ZTsKKwkJfQogCSAgICB9CiAJfQog
ICAgIH0KQEAgLTY4Niw2ICs3MTEsOCBAQCBHUlVCX01PRF9JTklUKGJpb3NkaXNrKQogICBpZiAo
Ym9vdF9kcml2ZSA+PSAweDkwKQogICAgIGNkX2RyaXZlID0gYm9vdF9kcml2ZTsKIAorICBncnVi
X21lbXNldCAoaGRkX3BhcmFtc19jYWNoZSwgMCwgc2l6ZW9mIChoZGRfcGFyYW1zX2NhY2hlKSk7
CisKICAgZ3J1Yl9kaXNrX2Rldl9yZWdpc3RlciAoJmdydWJfYmlvc2Rpc2tfZGV2KTsKIH0KIAot
LSAKMi40Ny4zCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
