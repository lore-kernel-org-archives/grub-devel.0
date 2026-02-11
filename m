Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DAADDEA3F27
	for <grub-devel@archiver.kernel.org>; Wed, 11 Feb 2026 10:21:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vq7LT-0000Bv-HB; Wed, 11 Feb 2026 05:21:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1vq7LP-0000AY-5N
 for grub-devel@gnu.org; Wed, 11 Feb 2026 05:21:15 -0500
Received: from ns13.servermx.com ([135.125.234.2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1vq7LN-0006O4-1l
 for grub-devel@gnu.org; Wed, 11 Feb 2026 05:21:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8v4C1PluDqJFXByvmCS/UX/+CWG9Rr+96ukk5SRCz14=; b=fQD9nC5THMfAosmfGVZ6Y8khlq
 a5QEX/b/AvfO1A7A/8i6xomSqvERjFpJ38u46GTayVGrpDIiVB6NnaRGJ6YM43xxrda0Chupz+5sw
 6v8K2DJoTSEy1G1n2DYYuTXxKD9YpcMhZBUmgLxrzrjz6KMBbb4BEhMJMDdReyXDVj+s=;
Received: by exim4;
	Wed, 11 Feb 2026 11:21:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8v4C1PluDqJFXByvmCS/UX/+CWG9Rr+96ukk5SRCz14=; b=fQD9nC5THMfAosmfGVZ6Y8khlq
 a5QEX/b/AvfO1A7A/8i6xomSqvERjFpJ38u46GTayVGrpDIiVB6NnaRGJ6YM43xxrda0Chupz+5sw
 6v8K2DJoTSEy1G1n2DYYuTXxKD9YpcMhZBUmgLxrzrjz6KMBbb4BEhMJMDdReyXDVj+s=;
Received: by exim4;
	Wed, 11 Feb 2026 11:21:05 +0100
From: km@mkukri.xyz
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH 1/2] normal/cmdline: Add support for jump/delete word shortcuts
Date: Wed, 11 Feb 2026 10:21:00 +0000
Message-Id: <20260211102101.2903575-1-km@mkukri.xyz>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Feedback-ID: outgoingmessage:mkukri.xyz:ns11.servermx.com:servermx.com
Received-SPF: pass client-ip=135.125.234.2; envelope-from=km@mkukri.xyz;
 helo=ns13.servermx.com
X-Spam_score_int: 6
X-Spam_score: 0.6
X-Spam_bar: /
X-Spam_report: (0.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 FROM_SUSPICIOUS_NTLD=0.499, FROM_SUSPICIOUS_NTLD_FP=1.989,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

RnJvbTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgoKVGhlc2Ugd29yayBz
aW1pbGFybHkgdG8gYmFzaC9yZWFkbGluZS4gV29yZCBoZXJlIG1lYW5zIGEgcG9zc2libGUgcnVu
IG9mCndoaXRlc3BhY2UgcGx1cyBhIHJ1biBvZiBhbHBoYW51bWVyaWMgY2hhcmFjdGVycyAodmll
d2VkIGZyb20gdGhlIGFwcHJvYWNoCmRpcmVjdGlvbiByZWxhdGl2ZSB0byB0aGUgY3Vyc29yKS4K
CkN0cmwrbGVmdC9yaWdodDoganVtcCB3b3JkIGxlZnQgb3IgcmlnaHQKQ3RybCtkZWxldGU6IGRl
bGV0ZSB3b3JkIHJpZ2h0IG9mIHRoZSBjdXJzb3IKQ3RybCt3LCBBbHQrYmFja3NwYWNlOiBkZWxl
dGUgd29yZCBsZWZ0IG9mIHRoZSBjdXJzb3IKClNpZ25lZC1vZmYtYnk6IE1hdGUgS3VrcmkgPG1h
dGUua3VrcmlAY2Fub25pY2FsLmNvbT4KLS0tCiBncnViLWNvcmUvbm9ybWFsL2NtZGxpbmUuYyB8
IDYwICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdl
ZCwgNjAgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9ub3JtYWwvY21kbGlu
ZS5jIGIvZ3J1Yi1jb3JlL25vcm1hbC9jbWRsaW5lLmMKaW5kZXggMDg3NTI1MGJlLi4zOWVlNmVh
MTYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9ub3JtYWwvY21kbGluZS5jCisrKyBiL2dydWItY29y
ZS9ub3JtYWwvY21kbGluZS5jCkBAIC0zNTUsNiArMzU1LDQ5IEBAIGNsX2luc2VydCAoc3RydWN0
IGNtZGxpbmVfdGVybSAqY2xfdGVybXMsIHVuc2lnbmVkIG50ZXJtcywKICAgICB9CiB9CiAKK3N0
YXRpYyB2b2lkCitza2lwX3dvcmRfcmV2IChzdHJ1Y3QgY21kbGluZV90ZXJtICpjbF90ZXJtcywg
dW5zaWduZWQgbnRlcm1zLAorCSAgICAgICBncnViX3VpbnQzMl90ICpidWYsIGdydWJfc2l6ZV90
ICpscG9zLAorCSAgICAgICBncnViX3NpemVfdCAqbGxlbiwgaW50IGRlbGV0ZSkKK3sKKyAgZ3J1
Yl9zaXplX3QgZW5kcG9zID0gKmxwb3M7CisgIC8qIHRyYWlsaW5nIHdoaXRlc3BhY2Ugc2VxdWVu
Y2UgKi8KKyAgd2hpbGUgKCpscG9zID4gMCAmJiBncnViX2lzc3BhY2UoYnVmWypscG9zIC0gMV0p
KQorICAgIC0tKmxwb3M7CisgIC8qIGFscGhhbnVtZXJpYyBzZXF1ZW5jZSAqLworICB3aGlsZSAo
Kmxwb3MgPiAwICYmIGdydWJfaXNhbG51bShidWZbKmxwb3MgLSAxXSkpCisgICAgLS0qbHBvczsK
KyAgLyogc2tpcCBvbmUgY2hhciBpZiB0aGUgYWJvdmUgbG9naWMgeWllbGRlZCBub3RoaW5nIGFu
ZCB3ZSBjYW4gKi8KKyAgaWYgKCpscG9zID4gMCAmJiBlbmRwb3MgLSAqbHBvcyA9PSAwKQorICAg
IC0tKmxwb3M7CisgIGNsX3NldF9wb3NfYWxsIChjbF90ZXJtcywgbnRlcm1zLCAqbHBvcyk7Cisg
IGlmIChkZWxldGUpCisgICAgY2xfZGVsZXRlIChjbF90ZXJtcywgbnRlcm1zLCBidWYsICpscG9z
LCBsbGVuLCBlbmRwb3MgLSAqbHBvcyk7Cit9CisKK3N0YXRpYyB2b2lkCitza2lwX3dvcmRfZndk
IChzdHJ1Y3QgY21kbGluZV90ZXJtICpjbF90ZXJtcywgdW5zaWduZWQgbnRlcm1zLAorCSAgICAg
ICBncnViX3VpbnQzMl90ICpidWYsIGdydWJfc2l6ZV90ICpscG9zLAorCSAgICAgICBncnViX3Np
emVfdCAqbGxlbiwgaW50IGRlbGV0ZSkKK3sKKyAgZ3J1Yl9zaXplX3QgZW5kcG9zID0gKmxwb3M7
CisgIC8qIGxlYWRpbmcgd2hpdGVzcGFjZSBzZXF1ZW5jZSAqLworICB3aGlsZSAoZW5kcG9zIDwg
KmxsZW4gJiYgZ3J1Yl9pc3NwYWNlKGJ1ZltlbmRwb3NdKSkKKyAgICArK2VuZHBvczsKKyAgLyog
YWxwaGFudW1lcmljIHNlcXVlbmNlICovCisgIHdoaWxlIChlbmRwb3MgPCAqbGxlbiAmJiBncnVi
X2lzYWxudW0oYnVmW2VuZHBvc10pKQorICAgICsrZW5kcG9zOworICAvKiBza2lwIG9uZSBjaGFy
IGlmIHRoZSBhYm92ZSBsb2dpYyB5aWVsZGVkIG5vdGhpbmcgYW5kIHdlIGNhbiAqLworICBpZiAo
ZW5kcG9zIDwgKmxsZW4gJiYgZW5kcG9zIC0gKmxwb3MgPT0gMCkKKyAgICArK2VuZHBvczsKKyAg
aWYgKGRlbGV0ZSkKKyAgICBjbF9kZWxldGUgKGNsX3Rlcm1zLCBudGVybXMsIGJ1ZiwgKmxwb3Ms
IGxsZW4sIGVuZHBvcyAtICpscG9zKTsKKyAgZWxzZQorICAgIHsKKyAgICAgICpscG9zID0gZW5k
cG9zOworICAgICAgY2xfc2V0X3Bvc19hbGwgKGNsX3Rlcm1zLCBudGVybXMsICpscG9zKTsKKyAg
ICB9Cit9CiAKIC8qIEdldCBhIGNvbW1hbmQtbGluZS4gSWYgRVNDIGlzIHB1c2hlZCwgcmV0dXJu
IHplcm8sCiAgICBvdGhlcndpc2UgcmV0dXJuIGNvbW1hbmQgbGluZS4gICovCkBAIC02NDgsNiAr
NjkxLDIzIEBAIGdydWJfY21kbGluZV9nZXQgKGNvbnN0IGNoYXIgKnByb21wdF90cmFuc2xhdGVk
KQogCSAgICBjbF9pbnNlcnQgKGNsX3Rlcm1zLCBudGVybXMsICZscG9zLCAmbGxlbiwgJm1heF9s
ZW4sICZidWYsIGtpbGxfYnVmKTsKIAkgIGJyZWFrOwogCisJY2FzZSBHUlVCX1RFUk1fQ1RSTCB8
IEdSVUJfVEVSTV9LRVlfTEVGVDoKKwkgIHNraXBfd29yZF9yZXYgKGNsX3Rlcm1zLCBudGVybXMs
IGJ1ZiwgJmxwb3MsICZsbGVuLCAwKTsKKwkgIGJyZWFrOworCisJY2FzZSBHUlVCX1RFUk1fQ1RS
TCB8IEdSVUJfVEVSTV9LRVlfUklHSFQ6CisJICBza2lwX3dvcmRfZndkIChjbF90ZXJtcywgbnRl
cm1zLCBidWYsICZscG9zLCAmbGxlbiwgMCk7CisJICBicmVhazsKKworCWNhc2UgR1JVQl9URVJN
X0NUUkwgfCAndyc6CisJY2FzZSBHUlVCX1RFUk1fQUxUIHwgR1JVQl9URVJNX0JBQ0tTUEFDRToK
KwkgIHNraXBfd29yZF9yZXYgKGNsX3Rlcm1zLCBudGVybXMsIGJ1ZiwgJmxwb3MsICZsbGVuLCAx
KTsKKwkgIGJyZWFrOworCisJY2FzZSBHUlVCX1RFUk1fQ1RSTCB8IEdSVUJfVEVSTV9LRVlfREM6
CisJICBza2lwX3dvcmRfZndkIChjbF90ZXJtcywgbnRlcm1zLCBidWYsICZscG9zLCAmbGxlbiwg
MSk7CisJICBicmVhazsKKwogCWNhc2UgR1JVQl9URVJNX0VTQzoKIAkgIGdydWJfZnJlZSAoY2xf
dGVybXMpOwogCSAgZ3J1Yl9mcmVlIChidWYpOwotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
