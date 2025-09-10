Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 54332CA101F
	for <grub-devel@archiver.kernel.org>; Wed, 10 Sep 2025 12:54:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uwKL2-00073b-CY; Wed, 10 Sep 2025 08:54:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hector.cao@canonical.com>)
 id 1uwG8I-0003Nq-9L
 for grub-devel@gnu.org; Wed, 10 Sep 2025 04:24:51 -0400
Received: from smtp-relay-canonical-0.canonical.com ([185.125.188.120])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hector.cao@canonical.com>)
 id 1uwG8A-0007Xl-7K
 for grub-devel@gnu.org; Wed, 10 Sep 2025 04:24:50 -0400
Received: from localhost.localdomain (2.general.hector.uk.vpn [10.172.192.135])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-0.canonical.com (Postfix) with ESMTPSA id 57A263FBC2
 for <grub-devel@gnu.org>; Wed, 10 Sep 2025 08:24:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1757492676;
 bh=zUWhMoQjR8jSieQ2e6nnxVq9Tr74de30lwSWicVIlCI=;
 h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=uV+lNHRwrqq9nx9t1/ojMoHOQcSIPCt7bFWFPja+bZ5TLZLXNJ9eX73HGs9EisA2z
 67n56c4Hr153sM1/s8hkOjT8EYMtVbiW9fYkpsp6lnKM5sazbKMYEtHOPIAAl4uWs7
 uAhMp9pxmbC33TMZkE9DOVmKmIowDBVsbMv5tSl/h0oxq1qvyzscjIHHbMHtoNo4A5
 JXH/aj6SzX8kMBW9K0pBYZGNmmC89i1iWhDhCpeHDAhhUEekpMUm2FGHTWkA1BUWmJ
 KSauNmKDZBdpfC+/ymgNqjchZSG1+ZnOzqOYabjBXpqSjoR8txVc3gntNiH3q2iAHV
 mBuRHNQzPzglw==
From: Hector Cao <hector.cao@canonical.com>
To: grub-devel@gnu.org
Subject: [RFC PATCH 0/2] Fix cross migration issue with missing features: pdcm,
 arch-capabilities
Date: Wed, 10 Sep 2025 10:24:30 +0200
Message-ID: <20250910082432.14764-1-hector.cao@canonical.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <CABjvBV7wgfSv-OjGf_L2t9ranXfzTQTSBdRAFODpHH-nFcLFig@mail.gmail.com>
References: <CABjvBV7wgfSv-OjGf_L2t9ranXfzTQTSBdRAFODpHH-nFcLFig@mail.gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.120;
 envelope-from=hector.cao@canonical.com;
 helo=smtp-relay-canonical-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 10 Sep 2025 08:54:13 -0400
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

SGVsbG8sCgpTaW5jZSBpdCBpcyBhIGJsb2NraW5nIGlzc3VlIGZvciB1cywgd2Ugd2VudCBmdXJ0
aGVyIGFuZCBlbmRlZCB1cCB3aXRoIGEgc29sdXRpb24gYWxvbmcgWzFdCnRoYXQgYWxsb3dzIHVz
IHRvIGdldCBvdXQgb2YgdGhpcyBzaXR1YXRpb24uCgpUaGUgaWRlYSBpcyB0byBhZGQgY29tcGF0
aWJpbGl0eSBwcm9wZXJ0aWVzIHRvIHJlc3RvcmUgbGVnYWN5IGJlaGF2aW9ycyBmb3IgbWFjaGlu
ZSB0eXBlcwp3aXRoIG9sZGVyIHZlcnNpb25zIG9mIFFFTVUgKDwxMC4xKS4gMiBjb21wYXRpYmxp
dHkgcHJvcGVydGllcyBoYXZlIGJlZW4gYWRkZWQgdG8gYWRkcmVzcwpyZXNwZWN0aXZlbHkgdGhl
IDIgbWlzc2luZyBmZWF0dXJlcywgZWFjaCBvbmUgaXMgZG9uZSBpbiBhIHNlcGFyYXRlIHBhdGNo
LgoKV2Uga25vdyB0aGF0IDEwLjEgaGFzIGJlZW4gcmVsZWFzZWQgYW5kIGl0J3MgZmluYWwsIGJ1
dCB3b3JraW5nIG9uIGEgc29sdXRpb24gdG93YXJkcyAxMS4wCndvdWxkIGFsbG93IGV2ZXJ5b25l
IHRvIHNldHRsZSBvbiB0aGUgZml4IGFuZCBldmVuIGNvbnNpZGVyIGJhY2twb3J0aW5nIHdoZXJl
IG5vdCB5ZXQgcmVsZWFzZWQKbGlrZSBVYnVudHUgMjUuMTAgZm9yIHVzLgoKSXQgaXMgaW1wb3J0
YW50IHRvIGhhdmUgdXBzdHJlYW0gc3VwcG9ydCBnb2luZyBmb3J3YXJkIGluIHRoaXMgb3IgYW55
IG90aGVyIHdheQphbmQgdGhlcmVmb3JlIHJlYWNoIG91dCB3aXRoIHRoaXMgUkZDIHRvIGFzayB5
b3UgdG8gdGhpbmsgYWJvdXQgaXQgd2l0aCB1cy4KClsxXSBodHRwczovL2dpdGxhYi5jb20vcWVt
dS1wcm9qZWN0L3FlbXUvLS9ibG9iL21hc3Rlci9kb2NzL2RldmVsL21pZ3JhdGlvbi9jb21wYXRp
YmlsaXR5LnJzdAoKSGVjdG9yIENhbyAoMik6CiAgdGFyZ2V0L2kzODY6IGFkZCBjb21wYXRpYmls
aXR5IHByb3BlcnR5IGZvciBhcmNoX2NhcGFiaWxpdGllcwogIHRhcmdldC9pMzg2OiBhZGQgY29t
cGF0aWJpbGl0eSBwcm9wZXJ0eSBmb3IgcGRjbSBmZWF0dXJlCgogaHcvY29yZS9tYWNoaW5lLmMg
ICAgIHwgIDIgKysKIG1pZ3JhdGlvbi9taWdyYXRpb24uaCB8IDIzICsrKysrKysrKysrKysrKysr
KysrKysrCiBtaWdyYXRpb24vb3B0aW9ucy5jICAgfCAgNiArKysrKysKIHRhcmdldC9pMzg2L2Nw
dS5jICAgICB8IDE3ICsrKysrKysrKysrKysrLS0tCiB0YXJnZXQvaTM4Ni9rdm0va3ZtLmMgfCAg
NSArKysrLQogNSBmaWxlcyBjaGFuZ2VkLCA0OSBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygt
KQoKLS0gCjIuNDUuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
