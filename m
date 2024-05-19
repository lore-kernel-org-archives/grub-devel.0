Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3F7CEC25B75
	for <grub-devel@archiver.kernel.org>; Sun, 19 May 2024 16:06:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s8j38-0006d2-Bj; Sun, 19 May 2024 12:06:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1s8j31-0006c8-7z
 for grub-devel@gnu.org; Sun, 19 May 2024 12:06:07 -0400
Received: from zenith.ipv6.plouf.fr.eu.org ([2001:7a8:6d23:1::1] helo=zenith)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1s8j2w-00012M-7n
 for grub-devel@gnu.org; Sun, 19 May 2024 12:06:07 -0400
Received: from [192.168.0.252] (helo=chantecler)
 by zenith with esmtp (Exim 4.89)
 (envelope-from <pascal@plouf.fr.eu.org>) id 1s8j1z-0003ix-EH
 for grub-devel@gnu.org; Sun, 19 May 2024 18:05:55 +0200
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
To: <grub-devel@gnu.org>
Date: Sun, 19 May 2024 17:50:10 +0200
Subject: [PATCH][Bugfix] debian/grub.d/05_debian_theme: quote background
 image pathname in output
Message-Id: <E1s8j1z-0003ix-EH@zenith>
Received-SPF: pass client-ip=2001:7a8:6d23:1::1;
 envelope-from=pascal@plouf.fr.eu.org; helo=zenith
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, FSL_HELO_NON_FQDN_1=0.001,
 HELO_NO_DOMAIN=0.125, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBpcyByZXF1aXJlZCBpZiB0aGUgcGF0aG5hbWUgY29udGFpbnMgc3BhY2VzIG9yIGdydWIg
c2hlbGwKbWV0YWNoYXJhY3RlcnMsIGVsc2UgdGhlIGdlbmVyYXRlZCBjb25maWcgZmlsZSBjaGVj
ayB3aWxsIGZhaWwuCgpTaWduZWQtb2ZmLWJ5OiBQYXNjYWwgSGFtYm91cmcgPHBhc2NhbEBwbG91
Zi5mci5ldS5vcmc+Ci0tLQogdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluIHwgMiArLQogMSBmaWxl
IGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdXRp
bC9ncnViLmQvMDBfaGVhZGVyLmluIGIvdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluCmluZGV4IDZh
MzE2YTViYS4uZjg2YjY5YmFkIDEwMDY0NAotLS0gYS91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4K
KysrIGIvdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluCkBAIC0yNzUsNyArMjc1LDcgQEAgRU9GCiAJ
cHJlcGFyZV9ncnViX3RvX2FjY2Vzc19kZXZpY2UgYCR7Z3J1Yl9wcm9iZX0gLS10YXJnZXQ9ZGV2
aWNlICIkR1JVQl9CQUNLR1JPVU5EImAKIAljYXQgPDwgRU9GCiBpbnNtb2QgJHJlYWRlcgotYmFj
a2dyb3VuZF9pbWFnZSAtbSBzdHJldGNoIGBtYWtlX3N5c3RlbV9wYXRoX3JlbGF0aXZlX3RvX2l0
c19yb290ICIkR1JVQl9CQUNLR1JPVU5EImAKK2JhY2tncm91bmRfaW1hZ2UgLW0gc3RyZXRjaCAi
YG1ha2Vfc3lzdGVtX3BhdGhfcmVsYXRpdmVfdG9faXRzX3Jvb3QgIiRHUlVCX0JBQ0tHUk9VTkQi
YCIKIEVPRgogICAgIGZpCiBmaQotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
