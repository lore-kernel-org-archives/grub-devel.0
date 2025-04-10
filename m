Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BE594C369A2
	for <grub-devel@archiver.kernel.org>; Thu, 10 Apr 2025 07:55:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2mkv-0004Fu-Ep; Thu, 10 Apr 2025 03:55:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <egori@altlinux.org>)
 id 1u2mkt-0004Fd-79
 for grub-devel@gnu.org; Thu, 10 Apr 2025 03:55:23 -0400
Received: from vmicros1.altlinux.org ([194.107.17.57])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <egori@altlinux.org>) id 1u2mkr-0006NM-1s
 for grub-devel@gnu.org; Thu, 10 Apr 2025 03:55:22 -0400
Received: from imap.altlinux.org (imap.altlinux.org [194.107.17.38])
 by vmicros1.altlinux.org (Postfix) with ESMTP id 4D51972C8CC
 for <grub-devel@gnu.org>; Thu, 10 Apr 2025 10:55:17 +0300 (MSK)
Received: from ews.malta.altlinux.ru (obninsk.basealt.ru [217.15.195.17])
 by imap.altlinux.org (Postfix) with ESMTPSA id 36A2036D01A2;
 Thu, 10 Apr 2025 10:55:17 +0300 (MSK)
From: Egor Ignatov <egori@altlinux.org>
To: grub-devel@gnu.org
Subject: [PATCH] util/grub-install: Include raid5rec module for RAID 4 as well
Date: Thu, 10 Apr 2025 10:55:02 +0300
Message-ID: <20250410075502.2759930-1-egori@altlinux.org>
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

UkFJRCA0IHJlcXVpcmVzIHRoZSBzYW1lIHJlY292ZXJ5IG1vZHVsZSBhcyBSQUlEIDUuIEV4dGVu
ZCB0aGUgY29uZGl0aW9uIHRvCmNvdmVyIGJvdGggUkFJRCBsZXZlbHMuCgpTaWduZWQtb2ZmLWJ5
OiBFZ29yIElnbmF0b3YgPGVnb3JpQGFsdGxpbnV4Lm9yZz4KLS0tCiB1dGlsL2dydWItaW5zdGFs
bC5jIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0p
CgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLWluc3RhbGwuYyBiL3V0aWwvZ3J1Yi1pbnN0YWxsLmMK
aW5kZXggN2RjNTY1N2JiLi4wNjAyNDY1ODkgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1pbnN0YWxs
LmMKKysrIGIvdXRpbC9ncnViLWluc3RhbGwuYwpAQCAtNDU5LDcgKzQ1OSw3IEBAIHByb2JlX21v
ZHMgKGdydWJfZGlza190IGRpc2spCiAgICAgICBpZiAoZGlzay0+ZGV2LT5kaXNrX3JhaWRuYW1l
KQogCWdydWJfaW5zdGFsbF9wdXNoX21vZHVsZSAoZGlzay0+ZGV2LT5kaXNrX3JhaWRuYW1lIChk
aXNrKSk7CiAgICAgfQotICBpZiAocmFpZF9sZXZlbCA9PSA1KQorICBpZiAocmFpZF9sZXZlbCA9
PSA0IHx8IHJhaWRfbGV2ZWwgPT0gNSkKICAgICBncnViX2luc3RhbGxfcHVzaF9tb2R1bGUgKCJy
YWlkNXJlYyIpOwogICBpZiAocmFpZF9sZXZlbCA9PSA2KQogICAgIGdydWJfaW5zdGFsbF9wdXNo
X21vZHVsZSAoInJhaWQ2cmVjIik7Ci0tIAoyLjQyLjQKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
