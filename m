Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 549EFC25B75
	for <grub-devel@archiver.kernel.org>; Sun, 19 May 2024 03:49:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s8XXT-0006Vn-9k; Sat, 18 May 2024 23:48:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s8XXQ-0006T7-BU
 for grub-devel@gnu.org; Sat, 18 May 2024 23:48:44 -0400
Received: from out30-132.freemail.mail.aliyun.com ([115.124.30.132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s8XXM-0005MH-5f
 for grub-devel@gnu.org; Sat, 18 May 2024 23:48:43 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1716090511; h=From:To:Subject:Date:Message-Id:MIME-Version;
 bh=oCliAFCVQqolx7b4XHavbhFfnXU79Cp/mtVZuDUMMFA=;
 b=dYseBkTHJgW5O9J7uCMVm3n0qlUF6E22FNFlJurRbtWu0WWoRQUB81qu67x29yD831frAKMJ7wka9qHpgIF80sgvXolVzFtsHRfr7+SBhBDKHBIFUk68eUWZytiRX6eJXXKUNB9T4yD3lMNiAVAG6ginp1NKQ9fk64RsQmykb/I=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R231e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037067110;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=9; SR=0;
 TI=SMTPD_---0W6imp4W_1716090505; 
Received: from
 x31i01179.sqa.na131.tbsite.net(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W6imp4W_1716090505) by smtp.aliyun-inc.com;
 Sun, 19 May 2024 11:48:30 +0800
From: Gao Xiang <hsiangkao@linux.alibaba.com>
To: Zhang Boyang <zhangboyang.id@gmail.com>,
 Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 grub-devel@gnu.org
Cc: Yifan Zhao <zhaoyifan@sjtu.edu.cn>, Gao Xiang <hsiangkao@linux.alibaba.com>
Subject: [PATCH v14 NEW ALT 1/3] safemath: Add ALIGN_UP_OVF() that checks for
 {over, under}flow
Date: Sun, 19 May 2024 11:48:24 +0800
Message-Id: <20240519034824.1232896-1-hsiangkao@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <4f20884b-a0e6-4806-815e-8962b1afa17e@linux.alibaba.com>
References: <4f20884b-a0e6-4806-815e-8962b1afa17e@linux.alibaba.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=115.124.30.132;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-132.freemail.mail.aliyun.com
X-Spam_score_int: -174
X-Spam_score: -17.5
X-Spam_bar: -----------------
X-Spam_report: (-17.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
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
b3ZlcmZsb3cKQUxJR05fVVAoKSBjYXNlcy4KClNpZ25lZC1vZmYtYnk6IEdhbyBYaWFuZyA8aHNp
YW5na2FvQGxpbnV4LmFsaWJhYmEuY29tPgotLS0KSGkgRGFuaWVsLAoKSSd2ZSBhbHNvIG1hZGUg
YW5vdGhlciBwYXRjaCB0byBjb25mb3JtIFZsYWRpbWlyJ3MgYW5kCkJveWFuZydzIGNvbW1lbnRz
IGFzIG11Y2ggYXMgSSBjYW4uCgpUaGFua3MsCkdhbyBYaWFuZwoKIGluY2x1ZGUvZ3J1Yi9zYWZl
bWF0aC5oIHwgMTYgKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDE2IGluc2VydGlv
bnMoKykKCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvc2FmZW1hdGguaCBiL2luY2x1ZGUvZ3J1
Yi9zYWZlbWF0aC5oCmluZGV4IGZiZDliNTkyNS4uYmI4YTViMzljIDEwMDY0NAotLS0gYS9pbmNs
dWRlL2dydWIvc2FmZW1hdGguaAorKysgYi9pbmNsdWRlL2dydWIvc2FmZW1hdGguaApAQCAtMzIs
NiArMzIsMjIgQEAKIAogI2RlZmluZSBncnViX2Nhc3QoYSwgcmVzKQlncnViX2FkZCAoKGEpLCAw
LCAocmVzKSkKIAorLyoKKyAqIEl0J3MgY2FsbGVyJ3MgcmVzcG9uc2liaWxpdHkgdGhhdCBgYWxp
Z25gIHNob3VsZCBub3QgZXF1YWwgdG8gMCBhbmQKKyAqIGl0IG11c3QgYmUgYSBwb3dlciBvZiAy
LgorICovCisjZGVmaW5lIEFMSUdOX1VQX09WRih2LCBhbGlnbiwgcmVzKSAJCQlcCisoewkJCQkJ
CQlcCisgIGJvb2wgX19mYWlsZWQ7CQkJCQlcCisgIHR5cGVvZih2KSBfX2EgPSAoKHR5cGVvZih2
KSkoYWxpZ24pIC0gMSk7CQlcCisJCQkJCQkJXAorICBfX2ZhaWxlZCA9IGdydWJfYWRkICh2LCBf
X2EsIHJlcyk7CQkJXAorICBpZiAoX19mYWlsZWQgPT0gZmFsc2UpCQkJCVwKKyAgICB7CQkJCQkJ
CVwKKyAgICAgICoocmVzKSAmPSB+X19hOwkJCQkJXAorICAgIH0JCQkJCQkJXAorX19mYWlsZWQ7
fSkKKwogI2Vsc2UKICNlcnJvciBnY2MgNS4xIG9yIG5ld2VyIG9yIGNsYW5nIDguMCBvciBuZXdl
ciBpcyByZXF1aXJlZAogI2VuZGlmCi0tIAoyLjM5LjMKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
