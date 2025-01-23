Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4FB43C02182
	for <grub-devel@archiver.kernel.org>; Thu, 23 Jan 2025 17:45:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tb1Fi-0003CQ-KU; Thu, 23 Jan 2025 12:44:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <egori@altlinux.org>)
 id 1tb1Fg-0003Bf-Uk
 for grub-devel@gnu.org; Thu, 23 Jan 2025 12:44:24 -0500
Received: from vmicros1.altlinux.org ([194.107.17.57])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <egori@altlinux.org>) id 1tb1Fe-00022h-4g
 for grub-devel@gnu.org; Thu, 23 Jan 2025 12:44:24 -0500
Received: from imap.altlinux.org (imap.altlinux.org [194.107.17.38])
 by vmicros1.altlinux.org (Postfix) with ESMTP id BCC7E72C8F5;
 Thu, 23 Jan 2025 20:44:17 +0300 (MSK)
Received: from localhost.localdomain.ru (obninsk.basealt.ru [217.15.195.17])
 by imap.altlinux.org (Postfix) with ESMTPSA id A8E5A36D073B;
 Thu, 23 Jan 2025 20:44:17 +0300 (MSK)
From: Egor Ignatov <egori@altlinux.org>
To: grub-devel@gnu.org
Subject: [PATCH 1/3] fs/xfs: Handle root inode read failure in grub_xfs_mount
Date: Thu, 23 Jan 2025 20:44:13 +0300
Message-ID: <20250123174415.1251915-2-egori@altlinux.org>
X-Mailer: git-send-email 2.42.4
In-Reply-To: <20250123174415.1251915-1-egori@altlinux.org>
References: <20250123174415.1251915-1-egori@altlinux.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=194.107.17.57; envelope-from=egori@altlinux.org;
 helo=vmicros1.altlinux.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
Yi1jb3JlL2ZzL3hmcy5jIHwgMiArKwogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy94ZnMuYyBiL2dydWItY29yZS9mcy94ZnMuYwppbmRl
eCA4ZTAyYWI0YTMwLi43YzkwM2YwMWEzIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMveGZzLmMK
KysrIGIvZ3J1Yi1jb3JlL2ZzL3hmcy5jCkBAIC0xMDUzLDYgKzEwNTMsOCBAQCBncnViX3hmc19t
b3VudCAoZ3J1Yl9kaXNrX3QgZGlzaykKIAkgICAgICAgZ3J1Yl9jcHVfdG9fYmU2NChkYXRhLT5z
YmxvY2sucm9vdGlubykpOwogCiAgIGdydWJfeGZzX3JlYWRfaW5vZGUgKGRhdGEsIGRhdGEtPmRp
cm9wZW4uaW5vLCAmZGF0YS0+ZGlyb3Blbi5pbm9kZSk7CisgIGlmIChncnViX2Vycm5vKQorICAg
IGdvdG8gZmFpbDsKIAogICByZXR1cm4gZGF0YTsKICBmYWlsOgotLSAKMi40Mi40CgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
