Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 12A2DC3600B
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 21:13:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txuWj-00036P-Q3; Thu, 27 Mar 2025 17:12:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1txuWe-00035W-87
 for grub-devel@gnu.org; Thu, 27 Mar 2025 17:12:32 -0400
Received: from woodpecker.gentoo.org ([140.211.166.183] helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1txuWb-0000Qz-SL
 for grub-devel@gnu.org; Thu, 27 Mar 2025 17:12:31 -0400
Received: from localhost.localdomain (unknown
 [IPv6:2001:470:1f10:a2:665d:271d:525b:dd1e])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id 6EA3D3431AE;
 Thu, 27 Mar 2025 21:12:16 +0000 (UTC)
From: Mike Gilbert <floppym@gentoo.org>
To: grub-devel@gnu.org
Cc: Mike Gilbert <floppym@gentoo.org>,
	Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH 1/2] build: remove extra_deps.lst from EXTRA_DIST
Date: Thu, 27 Mar 2025 17:12:12 -0400
Message-ID: <20250327211213.1163805-1-floppym@gentoo.org>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=140.211.166.183; envelope-from=floppym@gentoo.org;
 helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

VGhpcyBmaWxlIGlzIGF1dG8tZ2VuZXJhdGVkIGJhc2VkIG9uIHRoZSBzZWxlY3RlZCBwbGF0Zm9y
bSBhbmQgc2hvdWxkCm5vdCBiZSBpbmNsdWRlZCBpbiB0aGUgc291cmNlIHRhcmJhbGwuCgpGaXhl
czogNjc0NDg0MGIgKGJ1aWxkOiBUcmFjayBleHBsaWNpdCBtb2R1bGUgZGVwZW5kZW5jaWVzIGlu
IE1ha2VmaWxlLmNvcmUuZGVmKQpTaWduZWQtb2ZmLWJ5OiBNaWtlIEdpbGJlcnQgPGZsb3BweW1A
Z2VudG9vLm9yZz4KLS0tCiBjb25mL01ha2VmaWxlLmV4dHJhLWRpc3QgfCAxIC0KIDEgZmlsZSBj
aGFuZ2VkLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5leHRyYS1k
aXN0IGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CmluZGV4IGQ5ZTJiOGNjNy4uNWU3MTI2Zjk4
IDEwMDY0NAotLS0gYS9jb25mL01ha2VmaWxlLmV4dHJhLWRpc3QKKysrIGIvY29uZi9NYWtlZmls
ZS5leHRyYS1kaXN0CkBAIC0yMSw3ICsyMSw2IEBAIEVYVFJBX0RJU1QgKz0gY29uZi9pMzg2LWN5
Z3dpbi1pbWctbGQuc2MKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVm
CiBFWFRSQV9ESVNUICs9IGdydWItY29yZS9NYWtlZmlsZS5nY3J5LmRlZgogCi1FWFRSQV9ESVNU
ICs9IGdydWItY29yZS9leHRyYV9kZXBzLmxzdAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvZ2Vu
bW9kZGVwLmF3awogRVhUUkFfRElTVCArPSBncnViLWNvcmUvZ2VubW9kLnNoLmluCiBFWFRSQV9E
SVNUICs9IGdydWItY29yZS9nZW5zeW1pbmZvLnNoLmluCi0tIAoyLjQ5LjAKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
