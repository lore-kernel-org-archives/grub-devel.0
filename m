Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ABBC2D5B165
	for <grub-devel@archiver.kernel.org>; Sat, 13 Dec 2025 20:53:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vUWbm-0000DW-D5; Sat, 13 Dec 2025 15:52:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dilfridge@gentoo.org>)
 id 1vUVoB-0007En-Tq
 for grub-devel@gnu.org; Sat, 13 Dec 2025 15:01:39 -0500
Received: from woodpecker.gentoo.org ([140.211.166.183] helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <dilfridge@gentoo.org>)
 id 1vUVo9-0006qO-GG
 for grub-devel@gnu.org; Sat, 13 Dec 2025 15:01:39 -0500
Received: from pinacolada.nanotube-research.de (unknown
 [IPv6:2001:16e0:27d:501:6c38:28ff:fe51:d58c])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: dilfridge@gentoo.org)
 by smtp.gentoo.org (Postfix) with ESMTPSA id 6BF0B340BBE;
 Sat, 13 Dec 2025 20:01:32 +0000 (UTC)
From: =?UTF-8?q?Andreas=20K=2E=20H=C3=BCttel?= <dilfridge@gentoo.org>
To: grub-devel@gnu.org
Cc: base-system@gentoo.org,
 =?UTF-8?q?Andreas=20K=2E=20H=C3=BCttel?= <dilfridge@gentoo.org>
Subject: [PATCH] grub-install: Allow recursive copying of theme dirs
Date: Sat, 13 Dec 2025 20:59:58 +0100
Message-ID: <20251213200121.2409199-1-dilfridge@gentoo.org>
X-Mailer: git-send-email 2.51.2
MIME-Version: 1.0
Received-SPF: pass client-ip=140.211.166.183;
 envelope-from=dilfridge@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 13 Dec 2025 15:52:53 -0500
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

Z3J1Yi1pbnN0YWxsIGFsbG93cyB0byBwYXNzIGEgcGFyYW1ldGVyIHRvIGluc3RhbGwgYSB0aGVt
ZSBpbiB0aGUgYm9vdCBwYXJ0aXRpb24uClRoaXMgd29ya3MgZmluZSBmb3IgdGhlIGRlZmF1bHQg
c3RhcmZpZWxkIHRoZW1lLiBIb3dldmVyLCBpbiBnZW5lcmFsIHRoZW1lcyBjYW4KY29udGFpbiBz
dWJkaXJlY3RvcmllcywgYXMsIGUuZy4gImljb25zIiwgYW5kIHRoZXNlIGFyZSBub3QgY29waWVk
IGJ5IGdydWItaW5zdGFsbC4KQXMgYSByZXN1bHQsIHRoZSBpY29ucyBhcmUgbWlzc2luZyBvbiB0
aGUgc2NyZWVuLgoKRml4IHRoaXMgYnkgc2ltcGxlIHJlY3Vyc2l2ZSBjb3B5aW5nLgoKU2lnbmVk
LW9mZi1ieTogQW5kcmVhcyBLLiBIw7x0dGVsIDxkaWxmcmlkZ2VAZ2VudG9vLm9yZz4KLS0tCiB1
dGlsL2dydWItaW5zdGFsbC1jb21tb24uYyB8IDExICsrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdl
ZCwgOSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1
Yi1pbnN0YWxsLWNvbW1vbi5jIGIvdXRpbC9ncnViLWluc3RhbGwtY29tbW9uLmMKaW5kZXggYTkx
M2VlNjFjLi5jMWMzYzU3MDQgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1pbnN0YWxsLWNvbW1vbi5j
CisrKyBiL3V0aWwvZ3J1Yi1pbnN0YWxsLWNvbW1vbi5jCkBAIC04MDMsMTMgKzgwMywyMCBAQCBj
b3B5X2FsbCAoY29uc3QgY2hhciAqc3JjZCwKIAkgIHx8IHN0cmNtcCAoZGUtPmRfbmFtZSwgIi4u
IikgPT0gMCkKIAljb250aW51ZTsKICAgICAgIHNyY2YgPSBncnViX3V0aWxfcGF0aF9jb25jYXQg
KDIsIHNyY2QsIGRlLT5kX25hbWUpOwotICAgICAgaWYgKGdydWJfdXRpbF9pc19zcGVjaWFsX2Zp
bGUgKHNyY2YpCi0JICB8fCBncnViX3V0aWxfaXNfZGlyZWN0b3J5IChzcmNmKSkKKyAgICAgIGlm
IChncnViX3V0aWxfaXNfc3BlY2lhbF9maWxlIChzcmNmKSkKIAl7CiAJICBmcmVlIChzcmNmKTsK
IAkgIGNvbnRpbnVlOwogCX0KICAgICAgIGRzdGYgPSBncnViX3V0aWxfcGF0aF9jb25jYXQgKDIs
IGRzdGQsIGRlLT5kX25hbWUpOworICAgICAgaWYgKGdydWJfdXRpbF9pc19kaXJlY3RvcnkgKHNy
Y2YpKQorCXsKKwkgIGdydWJfaW5zdGFsbF9ta2Rpcl9wIChkc3RmKTsKKwkgIGNvcHlfYWxsIChz
cmNmLCBkc3RmKTsKKwkgIGZyZWUgKHNyY2YpOworCSAgZnJlZSAoZHN0Zik7CisJICBjb250aW51
ZTsKKwl9CiAgICAgICBncnViX2luc3RhbGxfY29tcHJlc3NfZmlsZSAoc3JjZiwgZHN0ZiwgMSk7
CiAgICAgICBmcmVlIChzcmNmKTsKICAgICAgIGZyZWUgKGRzdGYpOwotLSAKMi41MS4yCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
