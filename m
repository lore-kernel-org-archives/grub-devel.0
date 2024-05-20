Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A78E8C25B79
	for <grub-devel@archiver.kernel.org>; Mon, 20 May 2024 17:22:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s96hS-0002uG-W9; Mon, 20 May 2024 13:21:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s96hL-0002ti-6g
 for grub-devel@gnu.org; Mon, 20 May 2024 13:21:19 -0400
Received: from out30-113.freemail.mail.aliyun.com ([115.124.30.113])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s96hG-000719-2J
 for grub-devel@gnu.org; Mon, 20 May 2024 13:21:17 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1716225669; h=From:To:Subject:Date:Message-Id:MIME-Version;
 bh=7klSKY4+u9UItQ2pChPnqKI/XA4KadP+cNd/3Ie6XqI=;
 b=uJ+cJvb/wZrGsCoop2QBHlNOUArfLr2Aer4ZmO/ubcO4TSvqI+5aYTEyOIupcHGksvtON5uOYsmW5RpBKN9q5s7WQzWAH1hdqOZZZj2vKPBsflyVnuJSxTobYFMXYn5Vl3oMMiDpXMYvx655zYfJQAv2IxGQs8q13L0ZwGx7hYc=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R111e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037067113;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=9; SR=0;
 TI=SMTPD_---0W6v4zzI_1716225666; 
Received: from
 x31i01179.sqa.na131.tbsite.net(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W6v4zzI_1716225666) by smtp.aliyun-inc.com;
 Tue, 21 May 2024 01:21:08 +0800
From: Gao Xiang <hsiangkao@linux.alibaba.com>
To: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Axtens <dja@axtens.net>, Zhang Boyang <zhangboyang.id@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: Yifan Zhao <zhaoyifan@sjtu.edu.cn>, Gao Xiang <hsiangkao@linux.alibaba.com>
Subject: [PATCH v15 1/3] safemath: Add ALIGN_UP_OVF() that checks for {over,
 under}flow
Date: Tue, 21 May 2024 01:20:57 +0800
Message-Id: <20240520172059.3388710-2-hsiangkao@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20240520172059.3388710-1-hsiangkao@linux.alibaba.com>
References: <20240520172059.3388710-1-hsiangkao@linux.alibaba.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=115.124.30.113;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-113.freemail.mail.aliyun.com
X-Spam_score_int: -174
X-Spam_score: -17.5
X-Spam_bar: -----------------
X-Spam_report: (-17.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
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

VGhlIGZvbGxvd2luZyBFUk9GUyBwYXRjaCB3aWxsIHVzZSB0aGlzIGhlbHBlciB0byBoYW5kbGUg
b3ZlcmZsb3cKQUxJR05fVVAoKSBjYXNlcy4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRh
bmllbC5raXBlckBvcmFjbGUuY29tPgpTaWduZWQtb2ZmLWJ5OiBHYW8gWGlhbmcgPGhzaWFuZ2th
b0BsaW51eC5hbGliYWJhLmNvbT4KLS0tCiBpbmNsdWRlL2dydWIvc2FmZW1hdGguaCB8IDE2ICsr
KysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxNiBpbnNlcnRpb25zKCspCgpkaWZmIC0t
Z2l0IGEvaW5jbHVkZS9ncnViL3NhZmVtYXRoLmggYi9pbmNsdWRlL2dydWIvc2FmZW1hdGguaApp
bmRleCBmYmQ5YjU5MjUuLmJiOGE1YjM5YyAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3NhZmVt
YXRoLmgKKysrIGIvaW5jbHVkZS9ncnViL3NhZmVtYXRoLmgKQEAgLTMyLDYgKzMyLDIyIEBACiAK
ICNkZWZpbmUgZ3J1Yl9jYXN0KGEsIHJlcykJZ3J1Yl9hZGQgKChhKSwgMCwgKHJlcykpCiAKKy8q
CisgKiBJdCdzIGNhbGxlcidzIHJlc3BvbnNpYmlsaXR5IHRoYXQgYGFsaWduYCBzaG91bGQgbm90
IGVxdWFsIHRvIDAgYW5kCisgKiBpdCBtdXN0IGJlIGEgcG93ZXIgb2YgMi4KKyAqLworI2RlZmlu
ZSBBTElHTl9VUF9PVkYodiwgYWxpZ24sIHJlcykgCQkJXAorKHsJCQkJCQkJXAorICBib29sIF9f
ZmFpbGVkOwkJCQkJXAorICB0eXBlb2YodikgX19hID0gKCh0eXBlb2YodikpKGFsaWduKSAtIDEp
OwkJXAorCQkJCQkJCVwKKyAgX19mYWlsZWQgPSBncnViX2FkZCAodiwgX19hLCByZXMpOwkJCVwK
KyAgaWYgKF9fZmFpbGVkID09IGZhbHNlKQkJCQlcCisgICAgewkJCQkJCQlcCisgICAgICAqKHJl
cykgJj0gfl9fYTsJCQkJCVwKKyAgICB9CQkJCQkJCVwKK19fZmFpbGVkO30pCisKICNlbHNlCiAj
ZXJyb3IgZ2NjIDUuMSBvciBuZXdlciBvciBjbGFuZyA4LjAgb3IgbmV3ZXIgaXMgcmVxdWlyZWQK
ICNlbmRpZgotLSAKMi4zOS4zCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
