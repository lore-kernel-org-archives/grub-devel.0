Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 46D55C4167B
	for <grub-devel@archiver.kernel.org>; Mon,  6 Nov 2023 04:55:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qzrdj-0004Ju-Pj; Sun, 05 Nov 2023 23:55:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phil@hands.com>) id 1qzXdE-0001NZ-If
 for grub-devel@gnu.org; Sun, 05 Nov 2023 02:33:16 -0500
Received: from free.hands.com ([78.129.164.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phil@hands.com>) id 1qzXdC-0007b4-SC
 for grub-devel@gnu.org; Sun, 05 Nov 2023 02:33:16 -0500
Received: from nimble.hk.hands.com (p5b08cc82.dip0.t-ipconnect.de
 [91.8.204.130])
 by free.hands.com (Postfix) with ESMTPSA id 0F1592A1F4
 for <grub-devel@gnu.org>; Sun,  5 Nov 2023 07:33:12 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=hands.com;
 s=202202.hands; t=1699169592;
 bh=taphlXMw17VLtbpTyvoqXiEWqLO6qOurrI1FkcpepeY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=FecGXo9SVKVZGPAoqjSI7VfJgPGk20YW1ZZaB/0qSHUaRWeEz9F/nPlxGe8upnDN/
 C16zA07wEUPIQiam7m1BtGMGof1i/CpjZKbWreiyIwVN92aRBQ86UuiRe9VGq9993Y
 HTTfljmvCZIJS6UxryRAzQZDaW7zn3eP5o/FLvQd2zU2AaLlAuN+D81b4pgqlDnXW5
 tFG6QY92/qYd10k9qMVRkCe4MaCumOGAZXg3OkBXpVHIiSDJeIEk0UPkmE+0HreKsz
 /AjX6/yaW/W2rZhl1A7HhZUdyK7c0vH6xFMFHi7kUTjkFAGCqXI1WXBgu39ddJLt+6
 tF2PwK6UyRdPQ==
Received: from phil (uid 1000) (envelope-from phil@hands.com) id 1230cd
 by nimble.hk.hands.com (DragonFly Mail Agent v0.13 on nimble);
 Sun, 05 Nov 2023 08:33:11 +0100
From: Philip Hands <phil@hands.com>
To: grub-devel@gnu.org
Cc: ailiop@suse.com
Subject: [PATCH] fs/xfs: add large extent counters incompat feature support
Date: Sun,  5 Nov 2023 08:33:11 +0100
Message-Id: <20231105073311.1625325-1-phil@hands.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20231026095339.31802-1-ailiop@suse.com>
References: <20231026095339.31802-1-ailiop@suse.com>
MIME-Version: 1.0
Tested-by: Philip Hands <phil@hands.com>
Received-SPF: pass client-ip=78.129.164.123; envelope-from=phil@hands.com;
 helo=free.hands.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01,
 UNPARSEABLE_RELAY=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 05 Nov 2023 23:55:06 -0500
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
