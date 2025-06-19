Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 36BD6C7115B
	for <grub-devel@archiver.kernel.org>; Thu, 19 Jun 2025 12:58:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uSEpL-0006Bc-1V; Thu, 19 Jun 2025 08:57:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1uSAjO-00016G-6J
 for grub-devel@gnu.org; Thu, 19 Jun 2025 04:34:46 -0400
Received: from ns010.servermx.com ([51.195.116.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1uSAjM-0008Vb-Mk
 for grub-devel@gnu.org; Thu, 19 Jun 2025 04:34:45 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
 Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
 List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=M58edVrQRbS/5BNiq9PmvAA+nbmH55CKBqew3SsWiLo=; b=gM90z0dcVk73bnIsLGZvc/hymU
 umfK1hZteo1d+5asQ+CWTjAK436Wej1yJKrWosm+oFS9BL8QOnYnLtJagyPMAyCafgY6F2+ZK9nsM
 OG3HNXN90s1HNeya2/vrwfRw1JmmIYmd6+dEp+I5pUD12zbE18b7ToKVk48D/9Jh1qIk=;
Received: by exim4;
	Thu, 19 Jun 2025 10:34:43 +0200
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
 Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
 List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=M58edVrQRbS/5BNiq9PmvAA+nbmH55CKBqew3SsWiLo=; b=gM90z0dcVk73bnIsLGZvc/hymU
 umfK1hZteo1d+5asQ+CWTjAK436Wej1yJKrWosm+oFS9BL8QOnYnLtJagyPMAyCafgY6F2+ZK9nsM
 OG3HNXN90s1HNeya2/vrwfRw1JmmIYmd6+dEp+I5pUD12zbE18b7ToKVk48D/9Jh1qIk=;
Received: by exim4;
	Thu, 19 Jun 2025 10:34:39 +0200
From: km@mkukri.xyz
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v4 5/5] loader/efi/linux: Use shim loader image handle where
 available
Date: Thu, 19 Jun 2025 09:34:03 +0100
Message-Id: <20250619083403.457284-5-km@mkukri.xyz>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250619083403.457284-1-km@mkukri.xyz>
References: <20250619083403.457284-1-km@mkukri.xyz>
MIME-Version: 1.0
Feedback-ID: outgoingmessage:mkukri.xyz:ns12.servermx.com:servermx.com
Received-SPF: pass client-ip=51.195.116.226; envelope-from=km@mkukri.xyz;
 helo=ns010.servermx.com
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FROM_SUSPICIOUS_NTLD=0.498,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 19 Jun 2025 08:57:07 -0400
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
ZS5rdWtyaUBjYW5vbmljYWwuY29tPgotLS0KIGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMg
fCAxNCArKysrKysrKystLS0tLQogMSBmaWxlIGNoYW5nZWQsIDkgaW5zZXJ0aW9ucygrKSwgNSBk
ZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIGIv
Z3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYwppbmRleCA5Y2Q4NGFiMTIuLjE4MjlkNTY4OSAx
MDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYworKysgYi9ncnViLWNvcmUv
bG9hZGVyL2VmaS9saW51eC5jCkBAIC0yMDYsMTEgKzIwNiwxNSBAQCBncnViX2FyY2hfZWZpX2xp
bnV4X2Jvb3RfaW1hZ2UgKGdydWJfYWRkcl90IGFkZHIsIGdydWJfc2l6ZV90IHNpemUsIGNoYXIg
KmFyZ3MpCiAgIG1lbXBhdGhbMV0uaGVhZGVyLnN1YnR5cGUgPSBHUlVCX0VGSV9FTkRfRU5USVJF
X0RFVklDRV9QQVRIX1NVQlRZUEU7CiAgIG1lbXBhdGhbMV0uaGVhZGVyLmxlbmd0aCA9IHNpemVv
ZiAoZ3J1Yl9lZmlfZGV2aWNlX3BhdGhfdCk7CiAKLSAgc3RhdHVzID0gZ3J1Yl9lZmlfbG9hZF9p
bWFnZSAoMCwgZ3J1Yl9lZmlfaW1hZ2VfaGFuZGxlLAotCQkJCShncnViX2VmaV9kZXZpY2VfcGF0
aF90ICopbWVtcGF0aCwKLQkJCQkodm9pZCAqKWFkZHIsIHNpemUsICZpbWFnZV9oYW5kbGUpOwot
ICBpZiAoc3RhdHVzICE9IEdSVUJfRUZJX1NVQ0NFU1MpCi0gICAgcmV0dXJuIGdydWJfZXJyb3Ig
KEdSVUJfRVJSX0JBRF9PUywgImNhbm5vdCBsb2FkIGltYWdlIik7CisgIGltYWdlX2hhbmRsZSA9
IGdydWJfZWZpX2dldF9sYXN0X3ZlcmlmaWVkX2ltYWdlX2hhbmRsZSAoKTsKKyAgaWYgKGltYWdl
X2hhbmRsZSA9PSBOVUxMKQorICAgIHsKKyAgICAgIHN0YXR1cyA9IGdydWJfZWZpX2xvYWRfaW1h
Z2UgKDAsIGdydWJfZWZpX2ltYWdlX2hhbmRsZSwKKwkJCQkgICAgKGdydWJfZWZpX2RldmljZV9w
YXRoX3QgKiltZW1wYXRoLAorCQkJCSAgICAodm9pZCAqKWFkZHIsIHNpemUsICZpbWFnZV9oYW5k
bGUpOworICAgICAgaWYgKHN0YXR1cyAhPSBHUlVCX0VGSV9TVUNDRVNTKQorCXJldHVybiBncnVi
X2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJjYW5ub3QgbG9hZCBpbWFnZSIpOworICAgIH0KIAog
ICBncnViX2RwcmludGYgKCJsaW51eCIsICJsaW51eCBjb21tYW5kIGxpbmU6ICclcydcbiIsIGFy
Z3MpOwogCi0tIAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
