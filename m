Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4D4D8C0218B
	for <grub-devel@archiver.kernel.org>; Thu, 23 Jan 2025 17:45:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tb1Fi-0003C6-8I; Thu, 23 Jan 2025 12:44:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <egori@altlinux.org>)
 id 1tb1Fg-0003Bb-QJ
 for grub-devel@gnu.org; Thu, 23 Jan 2025 12:44:24 -0500
Received: from vmicros1.altlinux.org ([194.107.17.57])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <egori@altlinux.org>) id 1tb1Fe-00022g-4N
 for grub-devel@gnu.org; Thu, 23 Jan 2025 12:44:24 -0500
Received: from imap.altlinux.org (imap.altlinux.org [194.107.17.38])
 by vmicros1.altlinux.org (Postfix) with ESMTP id CE7DD72C90B;
 Thu, 23 Jan 2025 20:44:17 +0300 (MSK)
Received: from localhost.localdomain.ru (obninsk.basealt.ru [217.15.195.17])
 by imap.altlinux.org (Postfix) with ESMTPSA id C5F1936D073D;
 Thu, 23 Jan 2025 20:44:17 +0300 (MSK)
From: Egor Ignatov <egori@altlinux.org>
To: grub-devel@gnu.org
Subject: [PATCH 3/3] fs/xfs: Propagate incorrect inode error from
 grub_xfs_read_inode
Date: Thu, 23 Jan 2025 20:44:15 +0300
Message-ID: <20250123174415.1251915-4-egori@altlinux.org>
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

VGhlIGluY29ycmVjdCBpbm9kZSBlcnJvciBmcm9tIGdydWJfeGZzX3JlYWRfaW5vZGUgZGlkIG5v
dCBwcm9wYWdhdGUgYmVjYXVzZQpncnViX3ByaW50X2Vycm9yKCkgcmVzZXR0ZWQgZ3J1Yl9lcnJu
bywgYW5kIGdydWJfeGZzX2l0ZXJhdGVfZGlyKCkgZGlkIG5vdApoYW5kbGUgaXQgYXQgYWxsLgoK
U2lnbmVkLW9mZi1ieTogRWdvciBJZ25hdG92IDxlZ29yaUBhbHRsaW51eC5vcmc+Ci0tLQogZ3J1
Yi1jb3JlL2ZzL3hmcy5jIHwgMTQgKysrKysrKysrKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCAxMiBp
bnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy94
ZnMuYyBiL2dydWItY29yZS9mcy94ZnMuYwppbmRleCBiYTMxNTU5YzVjLi42MGFiYTFkZDhkIDEw
MDY0NAotLS0gYS9ncnViLWNvcmUvZnMveGZzLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL3hmcy5jCkBA
IC03ODAsNyArNzgwLDYgQEAgc3RhdGljIGludCBpdGVyYXRlX2Rpcl9jYWxsX2hvb2sgKGdydWJf
dWludDY0X3QgaW5vLCBjb25zdCBjaGFyICpmaWxlbmFtZSwKICAgZmRpcm8gPSBncnViX21hbGxv
YyAoZ3J1Yl94ZnNfZnNoZWxwX3NpemUoY3R4LT5kaXJvLT5kYXRhKSArIDEpOwogICBpZiAoIWZk
aXJvKQogICAgIHsKLSAgICAgIGdydWJfcHJpbnRfZXJyb3IgKCk7CiAgICAgICByZXR1cm4gMDsK
ICAgICB9CiAKQEAgLTc5Miw3ICs3OTEsNiBAQCBzdGF0aWMgaW50IGl0ZXJhdGVfZGlyX2NhbGxf
aG9vayAoZ3J1Yl91aW50NjRfdCBpbm8sIGNvbnN0IGNoYXIgKmZpbGVuYW1lLAogICBlcnIgPSBn
cnViX3hmc19yZWFkX2lub2RlIChjdHgtPmRpcm8tPmRhdGEsIGlubywgJmZkaXJvLT5pbm9kZSk7
CiAgIGlmIChlcnIpCiAgICAgewotICAgICAgZ3J1Yl9wcmludF9lcnJvciAoKTsKICAgICAgIGdy
dWJfZnJlZSAoZmRpcm8pOwogICAgICAgcmV0dXJuIDA7CiAgICAgfQpAQCAtODMyLDkgKzgzMCwx
MyBAQCBncnViX3hmc19pdGVyYXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRpciwKIAkvKiBT
eW50aGVzaXplIHRoZSBkaXJlbnRyaWVzIGZvciBgLicgYW5kIGAuLicuICAqLwogCWlmIChpdGVy
YXRlX2Rpcl9jYWxsX2hvb2sgKGRpcm8tPmlubywgIi4iLCAmY3R4KSkKIAkgIHJldHVybiAxOwor
CWVsc2UgaWYgKGdydWJfZXJybm8pCisJICByZXR1cm4gMDsKIAogCWlmIChpdGVyYXRlX2Rpcl9j
YWxsX2hvb2sgKHBhcmVudCwgIi4uIiwgJmN0eCkpCiAJICByZXR1cm4gMTsKKwllbHNlIGlmIChn
cnViX2Vycm5vKQorCSAgcmV0dXJuIDA7CiAKIAlmb3IgKGkgPSAwOyBpIDwgaGVhZC0+Y291bnQg
JiYKIAkgICAgIChncnViX3VpbnQ4X3QgKikgZGUgPCAoKGdydWJfdWludDhfdCAqKSBkaXIgKyBn
cnViX3hmc19mc2hlbHBfc2l6ZSAoZGlyLT5kYXRhKSk7IGkrKykKQEAgLTg3NSw2ICs4NzcsOSBA
QCBncnViX3hmc19pdGVyYXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRpciwKIAkgICAgICB9
CiAJICAgIGRlLT5uYW1lW2RlLT5sZW5dID0gYzsKIAorCSAgICBpZiAoZ3J1Yl9lcnJubykKKwkg
ICAgICByZXR1cm4gMDsKKwogCSAgICBkZSA9IGdydWJfeGZzX2lubGluZV9uZXh0X2RlKGRpci0+
ZGF0YSwgaGVhZCwgZGUpOwogCSAgfQogCWJyZWFrOwpAQCAtOTgyLDYgKzk4NywxMSBAQCBncnVi
X3hmc19pdGVyYXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRpciwKIAkJICAgIGdydWJfZnJl
ZSAoZGlyYmxvY2spOwogCQkgICAgcmV0dXJuIDE7CiAJCSAgfQorCQllbHNlIGlmIChncnViX2Vy
cm5vKQorCQkgIHsKKwkJICAgIGdydWJfZnJlZSAoZGlyYmxvY2spOworCQkgICAgcmV0dXJuIDA7
CisJCSAgfQogCiAJCS8qCiAJCSAqIFRoZSBleHBlY3RlZCBudW1iZXIgb2YgZGlyZWN0b3J5IGVu
dHJpZXMgaXMgb25seSB0cmFja2VkIGZvciB0aGUKLS0gCjIuNDIuNAoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
