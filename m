Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3B3CCC54E49
	for <grub-devel@archiver.kernel.org>; Sun,  3 Mar 2024 17:17:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rgpTD-0001K3-Tm; Sun, 03 Mar 2024 12:17:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1rgpTB-0001Jk-HT
 for grub-devel@gnu.org; Sun, 03 Mar 2024 12:17:49 -0500
Received: from smtp232.sjtu.edu.cn ([202.120.2.232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1rgpT9-0007Kp-9C
 for grub-devel@gnu.org; Sun, 03 Mar 2024 12:17:49 -0500
Received: from proxy188.sjtu.edu.cn (smtp188.sjtu.edu.cn [202.120.2.188])
 by smtp232.sjtu.edu.cn (Postfix) with ESMTPS id E299D1008DC8F;
 Mon,  4 Mar 2024 01:17:43 +0800 (CST)
Received: from zhaoyf.ipads-lab.se.sjtu.edu.cn (unknown [202.120.40.82])
 by proxy188.sjtu.edu.cn (Postfix) with ESMTPSA id A027737C956;
 Mon,  4 Mar 2024 01:17:39 +0800 (CST)
From: Yifan Zhao <zhaoyifan@sjtu.edu.cn>
To: development@efficientek.com
Cc: grub-devel@gnu.org, dkiper@net-space.pl, hsiangkao@linux.alibaba.com,
 zhaoyifan@sjtu.edu.cn
Subject: [PATCH v4~v2 Interdiff] Introduce EROFS support
Date: Mon,  4 Mar 2024 01:17:39 +0800
Message-ID: <20240303171739.801243-1-zhaoyifan@sjtu.edu.cn>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20240303171558.800691-1-zhaoyifan@sjtu.edu.cn>
References: <20240303171558.800691-1-zhaoyifan@sjtu.edu.cn>
MIME-Version: 1.0
Received-SPF: pass client-ip=202.120.2.232; envelope-from=zhaoyifan@sjtu.edu.cn;
 helo=smtp232.sjtu.edu.cn
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_SORBS_WEB=1.5,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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

VGhpcyBpbnRlcmRpZmYgc2hvd3MgdGhlIHNsaWdodCBjaGFuZ2UgYmV0d2VlbiB2NCBhbmQgdjIg
Zm9yIHJlZmVyZW5jZS4KCkludGVyZGlmZiBhZ2FpbnN0IHYyOgpkaWZmIC0tZ2l0IGEvSU5TVEFM
TCBiL0lOU1RBTEwKaW5kZXggZWI4MTMxNGQxLi41NDUwMTViYTIgMTAwNjQ0Ci0tLSBhL0lOU1RB
TEwKKysrIGIvSU5TVEFMTApAQCAtODMsNyArODMsNyBAQCBQcmVyZXF1aXNpdGVzIGZvciBtYWtl
LWNoZWNrOgogICAgIGV4ZmF0IEZVU0UgZmlsZXN5c3RlbQogKiBUaGUgZm9sbG93aW5nIGFyZSBE
ZWJpYW4gbmFtZWQgcGFja2FnZXMgcmVxdWlyZWQgbW9zdGx5IGZvciB0aGUgZnVsbAogICBzdWl0
ZSBvZiBmaWxlc3lzdGVtIHRlc3RpbmcgKGJ1dCBzb21lIGFyZSBuZWVkZWQgYnkgb3RoZXIgdGVz
dHMgYXMgd2VsbCk6Ci0gIC0gYnRyZnMtcHJvZ3MsIGRvc2ZzdG9vbHMsIGVyb2ZzX3V0aWxzLCBl
MmZzcHJvZ3MsIGV4ZmF0LXV0aWxzLCBmMmZzLXRvb2xzLAorICAtIGJ0cmZzLXByb2dzLCBkb3Nm
c3Rvb2xzLCBlcm9mcy11dGlscywgZTJmc3Byb2dzLCBleGZhdC11dGlscywgZjJmcy10b29scywK
ICAgICBnZW5yb21mcywgaGZzcHJvZ3MsIGpmc3V0aWxzLCBuaWxmcy10b29scywgbnRmcy0zZywg
cmVpc2VyZnNwcm9ncywKICAgICBzcXVhc2hmcy10b29scywgcmVpc2VyZnNwcm9ncywgdWRmdG9v
bHMsIHhmc3Byb2dzLCB6ZnMtZnVzZQogICAtIGV4ZmF0LWZ1c2UsIGlmIG5vdCB1c2luZyB0aGUg
ZXhmYXQga2VybmVsIG1vZHVsZQpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL2Vyb2ZzLmMgYi9n
cnViLWNvcmUvZnMvZXJvZnMuYwppbmRleCAxZDQ0ODYyYjguLmRlNTdhYWE1ZSAxMDA2NDQKLS0t
IGEvZ3J1Yi1jb3JlL2ZzL2Vyb2ZzLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL2Vyb2ZzLmMKQEAgLTE4
MywxMyArMTgzLDcgQEAgc3RydWN0IGdydWJfZXJvZnNfZGlyZW50CiAgIGdydWJfdWludDhfdCBy
ZXNlcnZlZDsKIH0gR1JVQl9QQUNLRUQ7CiAKLWVudW0KLXsKLSAgQkhfTWV0YSwKLSAgQkhfTWFw
cGVkLAotfTsKLQotI2RlZmluZSBFUk9GU19NQVBfTUFQUEVEICgxIDw8IEJIX01hcHBlZCkKKyNk
ZWZpbmUgRVJPRlNfTUFQX01BUFBFRCAweDAyCiAKIHN0cnVjdCBncnViX2Vyb2ZzX21hcF9ibG9j
a3MKIHsKLS0gCjIuNDQuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
