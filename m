Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 12492D7360A
	for <grub-devel@archiver.kernel.org>; Sat, 30 Nov 2024 21:46:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tHVI9-0001q1-Mf; Sat, 30 Nov 2024 16:46:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1tHVI5-0001pU-T8
 for grub-devel@gnu.org; Sat, 30 Nov 2024 16:46:15 -0500
Received: from mail.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]
 helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1tHVI3-0005Md-Ln
 for grub-devel@gnu.org; Sat, 30 Nov 2024 16:46:13 -0500
From: Mike Gilbert <floppym@gentoo.org>
To: grub-devel@gnu.org
Cc: ardb@kernel.org,
	Mike Gilbert <floppym@gentoo.org>
Subject: [PATCH] efi: stub out __grub_efi_api when GRUB_UTIL is defined
Date: Sat, 30 Nov 2024 16:45:56 -0500
Message-ID: <20241130214556.1549529-1-floppym@gentoo.org>
X-Mailer: git-send-email 2.47.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

bXNfYWJpIGlzIG5vdCBhIHZhbGlkIGF0dHJpYnV0ZSBvbiB4MzIgKF9feDg2XzY0X18gJiYgX19J
TFAzMl9fKS4KVGhpcyBBQkkgc2hvdWxkIGJlIHVubmVjZXNzYXJ5IGZvciB1dGlscyBhbnl3YXku
CgpCdWc6IGh0dHBzOi8vYnVncy5nZW50b28ub3JnLzkyNzgyNgpTaWduZWQtb2ZmLWJ5OiBNaWtl
IEdpbGJlcnQgPGZsb3BweW1AZ2VudG9vLm9yZz4KLS0tCiBpbmNsdWRlL2dydWIvZWZpL2FwaS5o
IHwgNCArKysrCiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEv
aW5jbHVkZS9ncnViL2VmaS9hcGkuaCBiL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKaW5kZXggYjY4
NmU4YWZlLi44YjcwYmU1ZTcgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKKysr
IGIvaW5jbHVkZS9ncnViL2VmaS9hcGkuaApAQCAtNTkwLDYgKzU5MCw3IEBAIHR5cGVkZWYgZ3J1
Yl9lZmlfdWludG5fdCBncnViX2VmaV9zdGF0dXNfdDsKICAqIGFubm90YXRpb24uIChUaGlzIGlu
Y2x1ZGVzIHByb3RvY29scyBpbXBsZW1lbnRlZCBieSBHUlVCIHRoYXQgYXJlIGluc3RhbGxlZAog
ICogaW50byB0aGUgRUZJIHByb3RvY29sIGRhdGFiYXNlLikKICAqLworI2lmICFkZWZpbmVkKEdS
VUJfVVRJTCkKICNpZiBkZWZpbmVkKF9faTM4Nl9fKQogI2RlZmluZSBfX2dydWJfZWZpX2FwaQkJ
CV9fYXR0cmlidXRlX18oKHJlZ3Bhcm0oMCkpKQogI2VsaWYgZGVmaW5lZChfX3g4Nl82NF9fKQpA
QCAtNTk3LDYgKzU5OCw5IEBAIHR5cGVkZWYgZ3J1Yl9lZmlfdWludG5fdCBncnViX2VmaV9zdGF0
dXNfdDsKICNlbHNlCiAjZGVmaW5lIF9fZ3J1Yl9lZmlfYXBpCiAjZW5kaWYKKyNlbHNlIC8qIGRl
ZmluZWQoR1JVQl9VVElMKSAqLworI2RlZmluZSBfX2dydWJfZWZpX2FwaQorI2VuZGlmCiAKICNk
ZWZpbmUgR1JVQl9FRklfRVJST1JfQ09ERSh2YWx1ZSkJXAogICAoKCgoZ3J1Yl9lZmlfc3RhdHVz
X3QpIDEpIDw8IChzaXplb2YgKGdydWJfZWZpX3N0YXR1c190KSAqIDggLSAxKSkgfCAodmFsdWUp
KQotLSAKMi40Ny4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
