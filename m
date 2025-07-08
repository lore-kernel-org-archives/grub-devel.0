Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 20C97C83F09
	for <grub-devel@archiver.kernel.org>; Tue,  8 Jul 2025 21:43:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZG4e-0000OJ-PS; Tue, 08 Jul 2025 17:42:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1uZEpA-0002PJ-LP
 for grub-devel@gnu.org; Tue, 08 Jul 2025 16:22:04 -0400
Received: from ns010.servermx.com ([51.195.116.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1uZEp8-0007B8-Rm
 for grub-devel@gnu.org; Tue, 08 Jul 2025 16:21:56 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
 Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
 List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ybwdYQuL20eKRIx/DZuy/Ka7BnusXesEzX97PbUffm8=; b=ncInuD22jWovok//hPw/LqOQ5H
 SVfApnrQgOXMQeVT9mcHESywVaQxYEAHYwklw7K5fSk8lUMPsLyTVfWQQO1XFsCTCrbSWuwW+C1oA
 w3l1OhPZgGkgjlsnfGR+W2f8eAauRnV9uP9tn2kRdmJYWllhVZsoEOeZ7iy1zLP82eAA=;
Received: by exim4;
	Tue, 08 Jul 2025 22:21:52 +0200
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
 Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
 List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ybwdYQuL20eKRIx/DZuy/Ka7BnusXesEzX97PbUffm8=; b=ncInuD22jWovok//hPw/LqOQ5H
 SVfApnrQgOXMQeVT9mcHESywVaQxYEAHYwklw7K5fSk8lUMPsLyTVfWQQO1XFsCTCrbSWuwW+C1oA
 w3l1OhPZgGkgjlsnfGR+W2f8eAauRnV9uP9tn2kRdmJYWllhVZsoEOeZ7iy1zLP82eAA=;
Received: by exim4;
	Tue, 08 Jul 2025 22:21:47 +0200
From: km@mkukri.xyz
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v5 3/5] efi/sb: Add API for retrieving shim loader image
 handles
Date: Tue,  8 Jul 2025 21:21:15 +0100
Message-Id: <20250708202117.348044-3-km@mkukri.xyz>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250708202117.348044-1-km@mkukri.xyz>
References: <20250708202117.348044-1-km@mkukri.xyz>
MIME-Version: 1.0
Feedback-ID: outgoingmessage:mkukri.xyz:ns12.servermx.com:servermx.com
Received-SPF: pass client-ip=51.195.116.226; envelope-from=km@mkukri.xyz;
 helo=ns010.servermx.com
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FROM_SUSPICIOUS_NTLD=0.499,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgoKTm90IHJldXNpbmcg
dGhlc2UgaGFuZGxlcyB3aWxsIHJlc3VsdCBpbiBpbWFnZSBtZWFzdXJlbWVudHMgc2hvd2luZyB1
cAp0d2ljZSBpbiB0aGUgZXZlbnQgbG9nLgoKU2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0
ZS5rdWtyaUBjYW5vbmljYWwuY29tPgotLS0KIGdydWItY29yZS9rZXJuL2VmaS9zYi5jIHwgMjUg
KysrKysrKysrKysrKysrKysrKysrKysrLQogaW5jbHVkZS9ncnViL2VmaS9zYi5oICAgfCAgNCAr
KysrCiAyIGZpbGVzIGNoYW5nZWQsIDI4IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRp
ZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9lZmkvc2IuYyBiL2dydWItY29yZS9rZXJuL2VmaS9z
Yi5jCmluZGV4IDY5YTc1MzU2Yy4uMDRlYmYwMmE5IDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vy
bi9lZmkvc2IuYworKysgYi9ncnViLWNvcmUva2Vybi9lZmkvc2IuYwpAQCAtMzYsNiArMzYsOCBA
QCBzdGF0aWMgZ3J1Yl9ndWlkX3Qgc2hpbV9sb2FkZXJfZ3VpZCA9IEdSVUJfRUZJX1NISU1fSU1B
R0VfTE9BREVSX0dVSUQ7CiBzdGF0aWMgZ3J1Yl9lZmlfbG9hZGVyX3QgKnNoaW1fbG9hZGVyID0g
TlVMTDsKIHN0YXRpYyBncnViX2VmaV9zaGltX2xvY2tfcHJvdG9jb2xfdCAqc2hpbV9sb2NrID0g
TlVMTDsKIAorc3RhdGljIGdydWJfZWZpX2hhbmRsZV90IGxhc3RfdmVyaWZpZWRfaW1hZ2VfaGFu
ZGxlID0gTlVMTDsKKwogLyoKICAqIERldGVybWluZSB3aGV0aGVyIHdlJ3JlIGluIHNlY3VyZSBi
b290IG1vZGUuCiAgKgpAQCAtMTgxLDExICsxODMsMjEgQEAgc2hpbV9sb2NrX3ZlcmlmaWVyX3dy
aXRlICh2b2lkICpjb250ZXh0IF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwgdm9pZCAqYnVmLCBn
cnUKIAogICBpZiAoc2hpbV9sb2FkZXIgIT0gTlVMTCkKICAgICB7CisgICAgICBpZiAobGFzdF92
ZXJpZmllZF9pbWFnZV9oYW5kbGUgIT0gTlVMTCkKKyAgICAgICAgeworICAgICAgICAgIC8qIFVu
bG9hZCB0aGUgcHJldmlvdXMgaW1hZ2UgYmVjYXVzZSBvd25lcnNoaXAgb2YgdGhlIGhhbmRsZSB3
YXMKKwkgICAqIG5vdCB0cmFuc2ZlcmVkIHRvIGEgbG9hZGVyLCBhbmQgYSBuZXcgaW1hZ2UgaXMg
YmVpbmcgbG9hZGVkLiAqLworICAgICAgICAgIHNoaW1fbG9hZGVyLT51bmxvYWRfaW1hZ2UgKGxh
c3RfdmVyaWZpZWRfaW1hZ2VfaGFuZGxlKTsKKyAgICAgICAgICBsYXN0X3ZlcmlmaWVkX2ltYWdl
X2hhbmRsZSA9IE5VTEw7CisgICAgICAgIH0KKwogICAgICAgaWYgKHNoaW1fbG9hZGVyLT5sb2Fk
X2ltYWdlIChmYWxzZSwgZ3J1Yl9lZmlfaW1hZ2VfaGFuZGxlLCBOVUxMLCBidWYsIHNpemUsICZp
bWFnZV9oYW5kbGUpICE9IEdSVUJfRUZJX1NVQ0NFU1MpCiAJLyogSWYgdmVyaWZpY2F0aW9uIGZh
aWxzIG5vIGhhbmRsZSBpcyBwcm9kdWNlZCAqLwogICAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAo
R1JVQl9FUlJfQkFEX1NJR05BVFVSRSwgTl8oImJhZCBzaGltIGxvYWRlciBzaWduYXR1cmUiKSk7
CiAKLSAgICAgIHNoaW1fbG9hZGVyLT51bmxvYWRfaW1hZ2UgKGltYWdlX2hhbmRsZSk7CisgICAg
ICAvKiBOb3QgdW5sb2FkaW5nIHRoZSBpbWFnZSBoZXJlIGJlY2F1c2UgY2hhaW5sb2FkZXIgYW5k
IGxpbnV4CisgICAgICAgKiBtaWdodCB1c2UgdGhpcyBoYW5kbGUgdG8gYXZvaWQgZG91YmxlIFRQ
TSBtZWFzdXJlbWVudHMuICovCisgICAgICBsYXN0X3ZlcmlmaWVkX2ltYWdlX2hhbmRsZSA9IGlt
YWdlX2hhbmRsZTsKICAgICAgIHJldHVybiBHUlVCX0VSUl9OT05FOwogICAgIH0KICAgaWYgKHNo
aW1fbG9jayAhPSBOVUxMKQpAQCAtMjQzLDMgKzI1NSwxNCBAQCBncnViX2lzX3VzaW5nX2xlZ2Fj
eV9zaGltX2xvY2tfcHJvdG9jb2wgKHZvaWQpCiB7CiAgIHJldHVybiAoc2hpbV9sb2FkZXIgPT0g
TlVMTCAmJiBzaGltX2xvY2sgIT0gTlVMTCkgPyB0cnVlIDogZmFsc2U7CiB9CisKK2dydWJfZWZp
X2hhbmRsZV90CitncnViX2VmaV9nZXRfbGFzdF92ZXJpZmllZF9pbWFnZV9oYW5kbGUgKHZvaWQp
Cit7CisgIGdydWJfZWZpX2hhbmRsZV90IHRtcCA9IGxhc3RfdmVyaWZpZWRfaW1hZ2VfaGFuZGxl
OworICAvKiBUaGlzIGZ1bmN0aW9uIGlzIGludGVuZGVkIHRvIGFjdCBhcyBhICJ0cmFuc2ZlciBv
ZiBvd25lcnNoaXAiCisgICAqIG9mIHRoZSBoYW5kbGUuIFdlIHNldCBpdCB0byBOVUxMIHNvIHRo
YXQgaXQgY2Fubm90IGJlIGJ1Z2dpbHkKKyAgICogcmV0cmlldmVkIG1vcmUgdGhhbiBvbmNlIGFu
ZCByZXVzZWQgZm9yIHRoZSB3cm9uZyBpbWFnZS4gKi8KKyAgbGFzdF92ZXJpZmllZF9pbWFnZV9o
YW5kbGUgPSBOVUxMOworICByZXR1cm4gdG1wOworfQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnVi
L2VmaS9zYi5oIGIvaW5jbHVkZS9ncnViL2VmaS9zYi5oCmluZGV4IDRjYWU4ODM3Ni4uMTQ5MDA1
Y2VkIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZWZpL3NiLmgKKysrIGIvaW5jbHVkZS9ncnVi
L2VmaS9zYi5oCkBAIC0yMSw2ICsyMSw3IEBACiAKICNpbmNsdWRlIDxncnViL3R5cGVzLmg+CiAj
aW5jbHVkZSA8Z3J1Yi9kbC5oPgorI2luY2x1ZGUgPGdydWIvZWZpL2FwaS5oPgogCiAjZGVmaW5l
IEdSVUJfRUZJX1NFQ1VSRUJPT1RfTU9ERV9VTlNFVAkJMAogI2RlZmluZSBHUlVCX0VGSV9TRUNV
UkVCT09UX01PREVfVU5LTk9XTgkxCkBAIC0zNCw2ICszNSw5IEBAIEVYUE9SVF9GVU5DIChncnVi
X2VmaV9nZXRfc2VjdXJlYm9vdCkgKHZvaWQpOwogZXh0ZXJuIGJvb2wKIEVYUE9SVF9GVU5DIChn
cnViX2lzX3VzaW5nX2xlZ2FjeV9zaGltX2xvY2tfcHJvdG9jb2wpICh2b2lkKTsKIAorZXh0ZXJu
IGdydWJfZWZpX2hhbmRsZV90CitFWFBPUlRfRlVOQyAoZ3J1Yl9lZmlfZ2V0X2xhc3RfdmVyaWZp
ZWRfaW1hZ2VfaGFuZGxlKSAodm9pZCk7CisKIGV4dGVybiB2b2lkCiBncnViX3NoaW1fbG9ja192
ZXJpZmllcl9zZXR1cCAodm9pZCk7CiAjZWxzZQotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
