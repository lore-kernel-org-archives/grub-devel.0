Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9817EC25B75
	for <grub-devel@archiver.kernel.org>; Mon,  3 Jun 2024 21:37:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sEFMR-0002Q1-Eh; Mon, 03 Jun 2024 17:36:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hector.cao@canonical.com>)
 id 1sEFMK-0002PC-Gt
 for grub-devel@gnu.org; Mon, 03 Jun 2024 17:36:53 -0400
Received: from smtp-relay-canonical-1.canonical.com ([185.125.188.121])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hector.cao@canonical.com>)
 id 1sEFMI-00088O-Ch
 for grub-devel@gnu.org; Mon, 03 Jun 2024 17:36:52 -0400
Received: from localhost.localdomain (1.general.hector.uk.vpn [10.172.192.134])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPSA id A2C633F07A; 
 Mon,  3 Jun 2024 21:36:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1717450606;
 bh=KQSwuUuaiCARF+osh2bqcYVdCCxHAiKF7hmyfmuLsbc=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=e26WLnFQF+Bi9dJGkPhOIOULBhpV+mYjnUI70rT+JgvDIjpWEYq/iPRB9DYG02WJI
 HbD+b52qs3oqVJmVw06Zx1x/xJVjKfcAQSSMCnUxpaTNGpt/kqJVm1FYllum/ygDpK
 IMQNDwZyQkFJ0DkAtVlri+EZYT8j4zkyi5RoU+Xvp1piZn6EB8OPUqrqB9mAztihTI
 S7rnegOfeH+pEPtdYMmYogRoswevRnSWNd67TRm5evfFNUxn9dmAy1keD+52vsoS8U
 7xTLZjYSObJ6Mr2KYEOo567TYI7ptQgGgj4PysAiuBJU0k+PUvDiy7315HDf15c7V5
 IL8InihZ56xwQ==
From: Hector Cao <hector.cao@canonical.com>
To: grub-devel@gnu.org
Cc: Hector Cao <hector.cao@canonical.com>
Subject: [PATCH v1 0/1] Fix missing measurements on confidential computing
 enabled platform
Date: Mon,  3 Jun 2024 23:36:22 +0200
Message-Id: <20240603213622.1281778-1-hector.cao@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.121;
 envelope-from=hector.cao@canonical.com;
 helo=smtp-relay-canonical-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

Q2hhbmdlcyBmcm9tIHYwOgogIC0gQWRkIFNPQiBsaW5lCiAgLSBDb21wbGlhbnQgd2l0aCBncnVi
IGNvZGluZyBzdHlsZQoKSGVjdG9yIENhbyAoMSk6CiAgRml4IG1pc3NpbmcgbWVhc3VyZW1lbnRz
IG9uIGNvbmZpZGVudGlhbCBjb21wdXRpbmcgZW5hYmxlZCBwbGF0Zm9ybQoKIGdydWItY29yZS9j
b21tYW5kcy9lZmkvdHBtLmMgfCA3ICsrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlv
bnMoKykKCi0tIAoyLjM5LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
