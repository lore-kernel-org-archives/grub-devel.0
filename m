Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D1A65C4167B
	for <grub-devel@archiver.kernel.org>; Mon,  6 Nov 2023 14:11:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r00Jr-00056y-BA; Mon, 06 Nov 2023 09:11:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phil@hands.com>) id 1qzufX-0006Ci-TE
 for grub-devel@gnu.org; Mon, 06 Nov 2023 03:09:11 -0500
Received: from free.hands.com ([78.129.164.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phil@hands.com>) id 1qzufN-0006gF-7J
 for grub-devel@gnu.org; Mon, 06 Nov 2023 03:09:08 -0500
Received: from nimble.hk.hands.com (p5b08cc82.dip0.t-ipconnect.de
 [91.8.204.130])
 by free.hands.com (Postfix) with ESMTPSA id A82A62A93B
 for <grub-devel@gnu.org>; Mon,  6 Nov 2023 08:08:40 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=hands.com;
 s=202202.hands; t=1699258120;
 bh=knnPnmhiYjriLbqKH+CBBY44gyr+u+fGazc1jMXsrks=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=mOBcxzJ0762RSx+7dH8PKpgBKX+FCLK8FKRSGqRUzmLP1VD6SrDkR6EzhNl6LwmlY
 FXOI7GZLfZ4UyBXZ0Hqg5F+Pl1CkSDp9MHF8Mmtpj7/PkCYSmxSArdA8Z9tnI07nHt
 T3oTjou+k+nS2N5GtjvG0rYiFOh7G2PbHqpltDDa3kfYffuSIuqrT6hunwDRN+dj5w
 IKIxNlYfml5xhL8kqUpl2j/VbfhrM6CWe/ycl9xdh1O+wwWmc7sy9z8iuzS7OPFS3p
 MlN2OPzCoc4TLyXHpDkgWr49YEG5FPL/TbGK4GbEhYsBPFa4vwFOl/CZVjPqHXz9MZ
 /vFRTNHrnoxQg==
Received: from phil (uid 1000) (envelope-from phil@hands.com) id 123229
 by nimble.hk.hands.com (DragonFly Mail Agent v0.13 on nimble);
 Mon, 06 Nov 2023 09:08:39 +0100
From: Philip Hands <phil@hands.com>
To: grub-devel@gnu.org
Cc: ailiop@suse.com,
	Philip Hands <phil@hands.com>
Subject: Re: [PATCH] fs/xfs: add large extent counters incompat feature support
Date: Mon,  6 Nov 2023 09:07:49 +0100
Message-Id: <20231106080748.1635387-1-phil@hands.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20231026095339.31802-1-ailiop@suse.com>
References: <20231026095339.31802-1-ailiop@suse.com>
MIME-Version: 1.0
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
X-Mailman-Approved-At: Mon, 06 Nov 2023 09:11:09 -0500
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

VGVzdGVkLWJ5OiBQaGlsaXAgSGFuZHMgPHBoaWxAaGFuZHMuY29tPgoKKGZpcnN0LXRpbWUgaW5j
b21wZXRlbmNlIHdpdGggZ2l0IHNlbmQtZW1haWwgbG9zdCB0aGlzIGZyb20gcHJldmlvdXMgbWFp
bCkKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
