Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 73B33C04FFE
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 12:18:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7wX9-0008H0-R0; Fri, 17 May 2024 08:17:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s7wX1-0008FO-PD
 for grub-devel@gnu.org; Fri, 17 May 2024 08:17:52 -0400
Received: from out30-112.freemail.mail.aliyun.com ([115.124.30.112])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s7wWu-0004VN-SM
 for grub-devel@gnu.org; Fri, 17 May 2024 08:17:50 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1715948257; h=From:To:Subject:Date:Message-Id:MIME-Version;
 bh=+TSWHu8oyB9eJBnqr9fWJq9mvDJ5EAAT6Vf0qY6/kQ0=;
 b=e+D8neqPInooDjY1xHGgglDmSMTaBgdfxikpQ3cElQ01kjzPMAbpQ289jx4+yOHzh7O4600zsH2JfxBqvhlUb5vFnbJ3OCB8pHmC+iD6ctlXjnI36B0M+XuowUKiDfwnG4V8K3KHPXQ3NySNWcC9BkzA/MksskgiWJyDGYEKan8=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R171e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037067110;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=8; SR=0;
 TI=SMTPD_---0W6efebb_1715948255; 
Received: from
 x31i01179.sqa.na131.tbsite.net(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W6efebb_1715948255) by smtp.aliyun-inc.com;
 Fri, 17 May 2024 20:17:36 +0800
From: Gao Xiang <hsiangkao@linux.alibaba.com>
To: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 grub-devel@gnu.org
Cc: Yifan Zhao <zhaoyifan@sjtu.edu.cn>, Gao Xiang <hsiangkao@linux.alibaba.com>
Subject: [PATCH v13 1/3] safemath: Add ALIGN_UP_OVF() that checks for {over,
 under}flow
Date: Fri, 17 May 2024 20:17:26 +0800
Message-Id: <20240517121728.3308100-2-hsiangkao@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20240517121728.3308100-1-hsiangkao@linux.alibaba.com>
References: <20240517121728.3308100-1-hsiangkao@linux.alibaba.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=115.124.30.112;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-112.freemail.mail.aliyun.com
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
b3ZlcmZsb3cKQUxJR05fVVAoKSBjYXNlcy4KClNpZ25lZC1vZmYtYnk6IEdhbyBYaWFuZyA8aHNp
YW5na2FvQGxpbnV4LmFsaWJhYmEuY29tPgotLS0KIGluY2x1ZGUvZ3J1Yi9zYWZlbWF0aC5oIHwg
MTYgKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDE2IGluc2VydGlvbnMoKykKCmRp
ZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvc2FmZW1hdGguaCBiL2luY2x1ZGUvZ3J1Yi9zYWZlbWF0
aC5oCmluZGV4IGZiZDliNTkyNS4uYmFhZWEwZWY0IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIv
c2FmZW1hdGguaAorKysgYi9pbmNsdWRlL2dydWIvc2FmZW1hdGguaApAQCAtMzIsNiArMzIsMjIg
QEAKIAogI2RlZmluZSBncnViX2Nhc3QoYSwgcmVzKQlncnViX2FkZCAoKGEpLCAwLCAocmVzKSkK
IAorI2RlZmluZSBBTElHTl9VUF9PVkYodiwgYWxpZ24sIHJlcykgCQkJXAorKHsJCQkJCQkJXAor
ICBib29sIF9fZmFpbGVkOwkJCQkJXAorICB0eXBlb2YodikgYTsJCQkJCQlcCisJCQkJCQkJXAor
ICBfX2ZhaWxlZCA9IGdydWJfc3ViICgodHlwZW9mKHYpKShhbGlnbiksIDEsICZhKTsJXAorICBp
ZiAoX19mYWlsZWQgPT0gZmFsc2UpCQkJCVwKKyAgICB7CQkJCQkJCVwKKyAgICBfX2ZhaWxlZCA9
IGdydWJfYWRkICh2LCBhLCByZXMpOwkJCVwKKyAgICBpZiAoX19mYWlsZWQgPT0gZmFsc2UpCQkJ
CVwKKyAgICAgIHsJCQkJCQkJXAorICAgICAgICAqKHJlcykgJj0gfmE7CQkJCQlcCisgICAgICB9
CQkJCQkJCVwKKyAgICB9CQkJCQkJCVwKK19fZmFpbGVkO30pCisKICNlbHNlCiAjZXJyb3IgZ2Nj
IDUuMSBvciBuZXdlciBvciBjbGFuZyA4LjAgb3IgbmV3ZXIgaXMgcmVxdWlyZWQKICNlbmRpZgot
LSAKMi4zOS4zCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
