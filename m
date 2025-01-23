Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 588B0C0218B
	for <grub-devel@archiver.kernel.org>; Thu, 23 Jan 2025 17:45:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tb1Fk-0003Di-5N; Thu, 23 Jan 2025 12:44:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <egori@altlinux.org>)
 id 1tb1Fg-0003Bc-Qp
 for grub-devel@gnu.org; Thu, 23 Jan 2025 12:44:24 -0500
Received: from vmicros1.altlinux.org ([194.107.17.57])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <egori@altlinux.org>) id 1tb1Fe-00022i-4b
 for grub-devel@gnu.org; Thu, 23 Jan 2025 12:44:24 -0500
Received: from imap.altlinux.org (imap.altlinux.org [194.107.17.38])
 by vmicros1.altlinux.org (Postfix) with ESMTP id AA9EE72C8CC;
 Thu, 23 Jan 2025 20:44:17 +0300 (MSK)
Received: from localhost.localdomain.ru (obninsk.basealt.ru [217.15.195.17])
 by imap.altlinux.org (Postfix) with ESMTPSA id 948CF36D073A;
 Thu, 23 Jan 2025 20:44:17 +0300 (MSK)
From: Egor Ignatov <egori@altlinux.org>
To: grub-devel@gnu.org
Subject: [PATCH 0/3] XFS error handling fixes
Date: Thu, 23 Jan 2025 20:44:12 +0300
Message-ID: <20250123174415.1251915-1-egori@altlinux.org>
X-Mailer: git-send-email 2.42.4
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

VGhpcyBwYXRjaHNldCBmaXhlcyBzZXZlcmFsIGlzc3VlcyB3aXRoIGVycm9yIGhhbmRsaW5nIGlu
IHhmcyBtb2R1bGUuCgpFZ29yIElnbmF0b3YgKDMpOgogIGZzL3hmczogSGFuZGxlIHJvb3QgaW5v
ZGUgcmVhZCBmYWlsdXJlIGluIGdydWJfeGZzX21vdW50CiAgZnMveGZzOiBGaXggZ3J1Yl94ZnNf
aXRlcmF0ZV9kaXIgcmV0dXJuIHZhbHVlIGluIGNhc2Ugb2YgZmFpbHVyZQogIGZzL3hmczogUHJv
cGFnYXRlIGluY29ycmVjdCBpbm9kZSBlcnJvciBmcm9tIGdydWJfeGZzX3JlYWRfaW5vZGUKCiBn
cnViLWNvcmUvZnMveGZzLmMgfCAyNyArKysrKysrKysrKysrKysrKysrKysrKy0tLS0KIDEgZmls
ZSBjaGFuZ2VkLCAyMyBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQoKLS0gCjIuNDIuNAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
