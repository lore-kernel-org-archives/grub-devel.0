Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 09642C83F1A
	for <grub-devel@archiver.kernel.org>; Thu, 24 Jul 2025 09:34:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uesL3-0006Ef-VK; Thu, 24 Jul 2025 05:34:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1uesL1-0006Al-3Q
 for grub-devel@gnu.org; Thu, 24 Jul 2025 05:34:07 -0400
Received: from ns010.servermx.com ([51.195.116.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1uesKy-0004Bp-GV
 for grub-devel@gnu.org; Thu, 24 Jul 2025 05:34:06 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=iqUN22wXYnpAIvz0XieJXkADNiCGxD7Fc0of0dy/BY4=; b=mkP2VRJnh3i92YRXZVakfzuFpJ
 zAMxGEnS2Lm+clkiGChhWgZLrY0m4Aah2w19Le6z3e8tbPVCIONUhUM6gtVsyYB5Ap6eQl/DMibha
 68eLDk6sDcnD19e8eybuXRt8NV7PH+hTQmjOgXz/RbdTXAXccXtpxNG8sdfMITX/khZ4=;
Received: by exim4;
	Thu, 24 Jul 2025 11:34:00 +0200
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=iqUN22wXYnpAIvz0XieJXkADNiCGxD7Fc0of0dy/BY4=; b=mkP2VRJnh3i92YRXZVakfzuFpJ
 zAMxGEnS2Lm+clkiGChhWgZLrY0m4Aah2w19Le6z3e8tbPVCIONUhUM6gtVsyYB5Ap6eQl/DMibha
 68eLDk6sDcnD19e8eybuXRt8NV7PH+hTQmjOgXz/RbdTXAXccXtpxNG8sdfMITX/khZ4=;
Received: by exim4;
	Thu, 24 Jul 2025 11:33:54 +0200
From: km@mkukri.xyz
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH] conf: Add util/import_gcrypt_inth.sed to EXTRA_DISTS
Date: Thu, 24 Jul 2025 10:33:44 +0100
Message-Id: <20250724093344.708659-1-km@mkukri.xyz>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Feedback-ID: outgoingmessage:mkukri.xyz:ns12.servermx.com:servermx.com
Received-SPF: pass client-ip=51.195.116.226; envelope-from=km@mkukri.xyz;
 helo=ns010.servermx.com
X-Spam_score_int: 6
X-Spam_score: 0.6
X-Spam_bar: /
X-Spam_report: (0.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 FROM_SUSPICIOUS_NTLD=0.5, FROM_SUSPICIOUS_NTLD_FP=1.999,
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

RnJvbTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgoKVGhpcyBuZXcgZmls
ZSB3YXMgbm90IGFkZGVkIHRvIHRoZSBkaXN0cmlidXRpb24gdGFyYmFsbCBkdXJpbmcgdGhlIGxh
c3QKbGliZ2NyeXB0IGltcG9ydC4KCkZpeGVzOiAwNzM5ZDI0Y2QxNjQgKGxpYmdjcnlwdDogQWRq
dXN0IGltcG9ydCBzY3JpcHQsIGRlZmluaXRpb25zIGFuZCBBUEkgdXNlcnMgZm9yIGxpYmdjcnlw
dCAxLjExKQoKU2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwu
Y29tPgotLS0KIGNvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdCB8IDEgKwogMSBmaWxlIGNoYW5nZWQs
IDEgaW5zZXJ0aW9uKCspCgpkaWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IGIv
Y29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CmluZGV4IGY0ZTNjNWZiYS4uM2VkYmIxODcyIDEwMDY0
NAotLS0gYS9jb25mL01ha2VmaWxlLmV4dHJhLWRpc3QKKysrIGIvY29uZi9NYWtlZmlsZS5leHRy
YS1kaXN0CkBAIC01MSw2ICs1MSw3IEBAIEVYVFJBX0RJU1QgKz0gQlVHUwogRVhUUkFfRElTVCAr
PSB1dGlsL2kzODYvZWZpL2dydWItZHVtcGRldnRyZWUKIEVYVFJBX0RJU1QgKz0gdXRpbC9zcGtt
b2RlbS1yZWN2LmMKIEVYVFJBX0RJU1QgKz0gdXRpbC9pbXBvcnRfZ2NyeXB0aC5zZWQKK0VYVFJB
X0RJU1QgKz0gdXRpbC9pbXBvcnRfZ2NyeXB0X2ludGguc2VkCiBFWFRSQV9ESVNUICs9IHV0aWwv
YmluMmguYwogRVhUUkFfRElTVCArPSB1dGlsL2dydWItZ2VuLWFzY2lpaC5jCiBFWFRSQV9ESVNU
ICs9IHV0aWwvZ3J1Yi1nZW4td2lkdGhzcGVjLmMKLS0gCjIuMzkuNQoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
