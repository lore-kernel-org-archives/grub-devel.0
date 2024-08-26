Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5BAB2C5321E
	for <grub-devel@archiver.kernel.org>; Mon, 26 Aug 2024 12:45:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1siZ5i-0002gB-8i; Mon, 26 Aug 2024 08:45:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1siZ5e-0002ei-Vh
 for grub-devel@gnu.org; Mon, 26 Aug 2024 08:44:59 -0400
Received: from 20.mo561.mail-out.ovh.net ([178.33.47.94])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1siZ5d-0007My-C2
 for grub-devel@gnu.org; Mon, 26 Aug 2024 08:44:58 -0400
Received: from director9.ghost.mail-out.ovh.net (unknown [10.108.25.134])
 by mo561.mail-out.ovh.net (Postfix) with ESMTP id 4Wsr3q1nCwz1Rbq
 for <grub-devel@gnu.org>; Mon, 26 Aug 2024 12:44:55 +0000 (UTC)
Received: from ghost-submission-6684bf9d7b-wc6gv (unknown [10.111.182.240])
 by director9.ghost.mail-out.ovh.net (Postfix) with ESMTPS id B61491FECA;
 Mon, 26 Aug 2024 12:44:54 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.101])
 by ghost-submission-6684bf9d7b-wc6gv with ESMTPSA
 id GH0CJsZ4zGZZHAAAxM6yXA
 (envelope-from <sergii.dmytruk@3mdeb.com>); Mon, 26 Aug 2024 12:44:54 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-101G004946c1353-04ee-4e41-95ed-2198aeaf41e2,
 3CB806F6B2F81E5451CD8484CA7EDC666794A900) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.182.154
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>,
 trenchboot-devel@googlegroups.com
Subject: [PATCH 06/24] i386/memory: Define GRUB_PAGE_MASK constant and
 GRUB_PAGE_{UP, DOWN} macros
Date: Mon, 26 Aug 2024 15:44:16 +0300
Message-ID: <d994881c42803f27a11a08a6adaf6a1304ad897c.1724676214.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1724676214.git.sergii.dmytruk@3mdeb.com>
References: <cover.1724676214.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 8702924805761184924
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddruddvkedgheegucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefuvghrghhiihcuffhmhihtrhhukhcuoehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomheqnecuggftrfgrthhtvghrnhephfehfeehudeileeikeffgfffgfefuddtveelvedvhfffgfelvdfgtddutdehfeeinecukfhppeduvdejrddtrddtrddupddujeeirdduuddurddukedvrdduheegpdefjedrheelrddugedvrddutddunecuvehluhhsthgvrhfuihiivgepudenucfrrghrrghmpehinhgvthepuddvjedrtddrtddruddpmhgrihhlfhhrohhmpehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomhdpnhgspghrtghpthhtohepuddprhgtphhtthhopehgrhhusgdquggvvhgvlhesghhnuhdrohhrghdpoffvtefjohhsthepmhhoheeiuddpmhhouggvpehsmhhtphhouhht
DKIM-Signature: a=rsa-sha256; bh=2994jnqE/V8poXgVwDP+2YTLSCWCMSMvWDUG70nkcMY=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1724676295; v=1;
 b=NS1qDtCGhBeYh8gnLrUKy5Jfkyfv+9qp76TyCAFWZSbYEDlNTJkf/d7Kv7kAPDtgPTzc5aKX
 gbzoa16zTmJwc/gNRmISvxU4eeEDD/eLdhZX2tB0s0UaDkAnfYzvKVMZGZrfXQ6OglHa7S3cxL1
 2KHajYhMgSr2TFtUgcxwFcdcQ/M0wW+6lem+UeQY/IavlFkr7PIb6elD4M6lKTXoGLvxc+RiyeY
 y/EKJUMEZxauqwrYBI0giA4NGOcgVak+qAo87O4xPG2t93Du9Mm9a4JgY+hjWa/zOhiW90py9hz
 ed5IcNdLflIl4beYayVx0j3vvmeCMPyMIsX5QptpmYZ0w==
Received-SPF: pass client-ip=178.33.47.94;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=20.mo561.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

RnJvbTogS3J5c3RpYW4gSGViZWwgPGtyeXN0aWFuLmhlYmVsQDNtZGViLmNvbT4KClN1YnNlcXVl
bnQgcGF0Y2hlcyB3aWxsIHVzZSB0aG9zZSBtYWNyb3MgYW5kIGNvbnN0YW50LgoKU2lnbmVkLW9m
Zi1ieTogS3J5c3RpYW4gSGViZWwgPGtyeXN0aWFuLmhlYmVsQDNtZGViLmNvbT4KLS0tCiBpbmNs
dWRlL2dydWIvaTM4Ni9tZW1vcnkuaCB8IDUgKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2Vy
dGlvbnMoKykKCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaTM4Ni9tZW1vcnkuaCBiL2luY2x1
ZGUvZ3J1Yi9pMzg2L21lbW9yeS5oCmluZGV4IGM2NDUyOTYzMC4uNTZmNjQ4NTViIDEwMDY0NAot
LS0gYS9pbmNsdWRlL2dydWIvaTM4Ni9tZW1vcnkuaAorKysgYi9pbmNsdWRlL2dydWIvaTM4Ni9t
ZW1vcnkuaApAQCAtMjIsNiArMjIsNyBAQAogCiAjZGVmaW5lIEdSVUJfUEFHRV9TSElGVAkJMTIK
ICNkZWZpbmUgR1JVQl9QQUdFX1NJWkUJCSgxVUwgPDwgR1JVQl9QQUdFX1NISUZUKQorI2RlZmlu
ZSBHUlVCX1BBR0VfTUFTSwkJKH4oR1JVQl9QQUdFX1NJWkUgLSAxKSkKIAogLyogVGhlIGZsYWcg
Zm9yIHByb3RlY3RlZCBtb2RlLiAgKi8KICNkZWZpbmUgR1JVQl9NRU1PUllfQ1BVX0NSMF9QRV9P
TgkJMHgxCkBAIC00Myw4ICs0NCwxMiBAQAogCiAjZGVmaW5lIEdSVUJfTU1BUF9NQUxMT0NfTE9X
IDEKIAorI2luY2x1ZGUgPGdydWIvbWlzYy5oPgogI2luY2x1ZGUgPGdydWIvdHlwZXMuaD4KIAor
I2RlZmluZSBHUlVCX1BBR0VfVVAocCkJCUFMSUdOX1VQIChwLCBHUlVCX1BBR0VfU0laRSkKKyNk
ZWZpbmUgR1JVQl9QQUdFX0RPV04ocCkJQUxJR05fRE9XTiAocCwgR1JVQl9QQUdFX1NJWkUpCisK
IHN0cnVjdCBncnViX2U4MjBfbW1hcF9lbnRyeQogewogICBncnViX3VpbnQ2NF90IGFkZHI7Ci0t
IAoyLjQ2LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
