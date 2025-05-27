Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0A978C54ED1
	for <grub-devel@archiver.kernel.org>; Tue, 27 May 2025 08:30:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJpgQ-0007M9-Aa; Tue, 27 May 2025 04:29:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <egori@altlinux.org>)
 id 1uJpgM-0007Ln-JK
 for grub-devel@gnu.org; Tue, 27 May 2025 04:29:11 -0400
Received: from vmicros1.altlinux.org ([194.107.17.57])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <egori@altlinux.org>) id 1uJpgK-0006pD-0u
 for grub-devel@gnu.org; Tue, 27 May 2025 04:29:09 -0400
Received: from imap.altlinux.org (imap.altlinux.org [194.107.17.38])
 by vmicros1.altlinux.org (Postfix) with ESMTP id 45AD772C8CC;
 Tue, 27 May 2025 11:29:00 +0300 (MSK)
Received: from ews.malta.altlinux.ru (obninsk.basealt.ru [217.15.195.17])
 by imap.altlinux.org (Postfix) with ESMTPSA id 1363636D016E;
 Tue, 27 May 2025 11:29:00 +0300 (MSK)
From: Egor Ignatov <egori@altlinux.org>
To: grub-devel@gnu.org
Subject: [PATCH] luks2: Add attempting to decrypt message to align with luks
 and geli modules
Date: Tue, 27 May 2025 11:28:45 +0300
Message-ID: <20250527082845.23019-1-egori@altlinux.org>
X-Mailer: git-send-email 2.42.4
MIME-Version: 1.0
Received-SPF: pass client-ip=194.107.17.57; envelope-from=egori@altlinux.org;
 helo=vmicros1.altlinux.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

U2lnbmVkLW9mZi1ieTogRWdvciBJZ25hdG92IDxlZ29yaUBhbHRsaW51eC5vcmc+Ci0tLQogZ3J1
Yi1jb3JlL2Rpc2svbHVrczIuYyB8IDIgKysKIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMo
KykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9sdWtzMi5jIGIvZ3J1Yi1jb3JlL2Rpc2sv
bHVrczIuYwppbmRleCA4MDM2ZDc2ZmYuLmIxN2NkMjExNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2Rpc2svbHVrczIuYworKysgYi9ncnViLWNvcmUvZGlzay9sdWtzMi5jCkBAIC01NzksNiArNTc5
LDggQEAgbHVrczJfcmVjb3Zlcl9rZXkgKGdydWJfZGlza190IHNvdXJjZSwKICAgaWYgKHJldCkK
ICAgICByZXR1cm4gcmV0OwogCisgIGdydWJfcHV0c18gKE5fKCJBdHRlbXB0aW5nIHRvIGRlY3J5
cHQgbWFzdGVyIGtleS4uLiIpKTsKKwogICBpZiAoZ3J1Yl9zdWIgKGdydWJfYmVfdG9fY3B1NjQg
KGhlYWRlci5oZHJfc2l6ZSksIHNpemVvZiAoaGVhZGVyKSwgJnN6KSkKICAgICByZXR1cm4gZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCAidW5kZXJmbG93IGRldGVjdGVkIHdoaWxl
IGNhbGN1bGF0aW5nIGpzb24gaGVhZGVyIHNpemUiKTsKIAotLSAKMi40Mi40CgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
