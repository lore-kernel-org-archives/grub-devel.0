Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E2A99C4332F
	for <grub-devel@archiver.kernel.org>; Mon,  6 Nov 2023 04:55:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qzrdi-0004Js-VP; Sun, 05 Nov 2023 23:55:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phil@hands.com>) id 1qzXYl-00011i-3y
 for grub-devel@gnu.org; Sun, 05 Nov 2023 02:28:39 -0500
Received: from free.hands.com ([2001:1b40:5600:ff80:f8ee::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phil@hands.com>) id 1qzXYj-0006LR-75
 for grub-devel@gnu.org; Sun, 05 Nov 2023 02:28:38 -0500
Received: from nimble.hk.hands.com (p5b08cc82.dip0.t-ipconnect.de
 [91.8.204.130])
 by free.hands.com (Postfix) with ESMTPSA id 580EA2A1F4
 for <grub-devel@gnu.org>; Sun,  5 Nov 2023 07:28:16 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=hands.com;
 s=202202.hands; t=1699169296;
 bh=taphlXMw17VLtbpTyvoqXiEWqLO6qOurrI1FkcpepeY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=E+dYOiTOGzS9dSXgr9queCL9xMlML/A19cS/In+yxbgebXhj2u73VP+kV5jJoo0km
 byVWZFnRAEY2PToCwVkJyWNIOn2HTEhE6XCMSGlsX9t9vxG2CMy6ZwDZ6nk0OBcqD2
 aLFzLhYkueu2RjUITpuDNfc57qyugO0t/hFA5VJ5QHPZYQ+HrGME2hYY2l2rU7EWF1
 0/KA6jyukuEh1g7KvhUyY/Sika3pGDHjCU+tfrT1qvIS5mPqz7jxpPBp87BncNV5wZ
 hec0yIgkD0sESpfFGXUThOj1yDWNWlyPDSlAhirrfCNd3kXTp3bycL+HpYYOQ4Kk+o
 El661wycpRd0A==
Received: from phil (uid 1000) (envelope-from phil@hands.com) id 1230c9
 by nimble.hk.hands.com (DragonFly Mail Agent v0.13 on nimble);
 Sun, 05 Nov 2023 08:28:15 +0100
From: Philip Hands <phil@hands.com>
To: nuxi@vault24.org
Cc: grub-devel@gnu.org
Subject: [PATCH v4] fs/xfs: Fix XFS directory extent parsing
Date: Sun,  5 Nov 2023 08:28:15 +0100
Message-Id: <20231105072815.1625214-1-phil@hands.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20231018030347.36174-1-nuxi@vault24.org>
References: <20231018030347.36174-1-nuxi@vault24.org>
MIME-Version: 1.0
Tested-by: Philip Hands <phil@hands.com>
Received-SPF: pass client-ip=2001:1b40:5600:ff80:f8ee::1;
 envelope-from=phil@hands.com; helo=free.hands.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01,
 UNPARSEABLE_RELAY=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 05 Nov 2023 23:55:05 -0500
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

SGF2aW5nIGFwcGxpZWQgdGhlIHBhdGNoZXMgZnJvbToKCiAgMjAyMzEwMTgwMzAzNDcuMzYxNzQt
MS1udXhpQHZhdWx0MjQub3JnCiAgMjAyMzEwMjYwOTUzMzkuMzE4MDItMS1haWxpb3BAc3VzZS5j
b20KCmFuZCB0aGVuIHVzZWQgdGhlIHJlc3VsdCB0byBidWlsZCBEZWJpYW4tSW5zdGFsbGVyLCBh
cyBzZWVuIGhlcmU6CgogIGh0dHBzOi8vc2Fsc2EuZGViaWFuLm9yZy9waGlsaC9ncnViMi8tL3Bp
cGVsaW5lcy81OTYzNDYKCkQtSSdzIGFiaWxpdHkgdG8gaW5zdGFsbCBhIHN5c3RlbSB1c2luZyBh
biBYRlMgZmlsZSBzeXN0ZW0gaXMgcmVzdG9yZWQsCmFzIGlzIHRoZSBhYmlsaXR5IG9mIHRoZSBp
bnN0YWxsZWQgZ3J1YiB0byBzdWJzZXF1ZW50bHkgYm9vdCwKYXMgc2VlbiBoZXJlOgoKICBodHRw
czovL29wZW5xYS5kZWJpYW4ubmV0L3Rlc3RzLzIwMDUwMwoKQ2hlZXJzLCBQaGlsLgotLQpQaGls
aXAgSGFuZHMgLS0gaHR0cHM6Ly9oYW5kcy5jb20vfnBoaWwKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
