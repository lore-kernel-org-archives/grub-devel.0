Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 103D0E7718B
	for <grub-devel@archiver.kernel.org>; Mon, 23 Dec 2024 20:48:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tPpLq-0004rc-Sm; Mon, 23 Dec 2024 15:48:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yuriz@vodafonemail.de>)
 id 1tPpLm-0004r0-3R
 for grub-devel@gnu.org; Mon, 23 Dec 2024 15:48:26 -0500
Received: from mr4.vodafonemail.de ([145.253.228.164])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yuriz@vodafonemail.de>)
 id 1tPpLk-0004fj-Jm
 for grub-devel@gnu.org; Mon, 23 Dec 2024 15:48:25 -0500
Received: from smtp.vodafone.de (unknown [10.0.0.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by mr4.vodafonemail.de (Postfix) with ESMTPS id 4YH98j0K96z1y46;
 Mon, 23 Dec 2024 20:48:21 +0000 (UTC)
Received: from tachyon.qrv-systems.net
 (ip-095-222-025-162.um34.pools.vodafone-ip.de [95.222.25.162])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp.vodafone.de (Postfix) with ESMTPSA id 4YH98Y66CRz9rw2;
 Mon, 23 Dec 2024 20:48:10 +0000 (UTC)
Received: from freedom.qrv-systems.net (freedom [192.168.0.65])
 by tachyon.qrv-systems.net (Postfix) with ESMTP id 64D1C2E00C4;
 Mon, 23 Dec 2024 21:48:10 +0100 (CET)
Received: by freedom.qrv-systems.net (Postfix, from userid 516)
 id 25E2A1F036B; Mon, 23 Dec 2024 21:48:10 +0100 (CET)
From: Yuri Zaporozhets <yuriz@qrv-systems.net>
To: grub-devel@gnu.org
Cc: Yuri Zaporozhets <yuriz@qrv-systems.net>
Subject: [PATCH] mm.h: duplicate inclusion of <grub/err.h>
Date: Mon, 23 Dec 2024 21:47:18 +0100
Message-ID: <20241223204807.3432-1-yuriz@qrv-systems.net>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-purgate-type: clean
X-purgate: clean
X-purgate-size: 477
X-purgate-ID: 155817::1734986896-3A7FB466-551DBD9C/0/0
Received-SPF: pass client-ip=145.253.228.164;
 envelope-from=yuriz@vodafonemail.de; helo=mr4.vodafonemail.de
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9,
 HEADER_FROM_DIFFERENT_DOMAINS=0.165, RCVD_IN_DNSWL_LOW=-0.7,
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

VGhlIGhlYWRlciBpcyBpbmNsdWRlZCB0d2ljZS4gRml4IHRoYXQuCgpTaWduZWQtb2ZmLWJ5OiBZ
dXJpIFphcG9yb3poZXRzIDx5dXJpekBxcnYtc3lzdGVtcy5uZXQ+Ci0tLQogaW5jbHVkZS9ncnVi
L21tLmggfCAxIC0KIDEgZmlsZSBjaGFuZ2VkLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEv
aW5jbHVkZS9ncnViL21tLmggYi9pbmNsdWRlL2dydWIvbW0uaAppbmRleCBlMTMzNmQxYzIuLjUx
ZWMwYjhmOSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL21tLmgKKysrIGIvaW5jbHVkZS9ncnVi
L21tLmgKQEAgLTIzLDcgKzIzLDYgQEAKICNpbmNsdWRlIDxncnViL2Vyci5oPgogI2luY2x1ZGUg
PGdydWIvdHlwZXMuaD4KICNpbmNsdWRlIDxncnViL3N5bWJvbC5oPgotI2luY2x1ZGUgPGdydWIv
ZXJyLmg+CiAjaW5jbHVkZSA8Y29uZmlnLmg+CiAKICNpZm5kZWYgTlVMTAotLSAKMi40My4wCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
