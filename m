Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 416A7C4332F
	for <grub-devel@archiver.kernel.org>; Sun, 12 Nov 2023 03:24:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r215B-0005PD-Sr; Sat, 11 Nov 2023 22:24:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1r215A-0005P2-4r
 for grub-devel@gnu.org; Sat, 11 Nov 2023 22:24:20 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1r2157-0007Wf-Rd
 for grub-devel@gnu.org; Sat, 11 Nov 2023 22:24:19 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4083dbc43cfso23033915e9.3
 for <grub-devel@gnu.org>; Sat, 11 Nov 2023 19:24:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1699759455;
 x=1700364255; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=UqyKD8wmZVlPEDJqnzuS1Pa9fWVnOuKKSuTf8t65dsU=;
 b=G7H4IrOsOeqzgItgX/5jtDY9OlhVNELENXmBJfWKDDzDuDJaGeMHo/+E4XFxk/iAXp
 WN9MtLX0F77Qi1qKa0+MBtotolMeaeETFzf4xmWeRM/mq3wfU3mPymq3e/euOb1HV2hY
 lPN80Dx7agWkQhgJVvEXNksul5iQhcrd9KSV2bN6tcNZ9AOL3hLzrYVCRca/SYtelX8L
 0zVjFJk42kAzJHnkLnYdIBByJAOLaYeYgxeo519aDOSJpljgZd0+TCb1++AK1rtYwHQV
 50Irq83sMcfmfZqmzXpoK92WEjRbvzSGwiOrAW1P0I55OJPwYGi9sZkCxrM/sMqv/NrQ
 p1vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1699759455; x=1700364255;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=UqyKD8wmZVlPEDJqnzuS1Pa9fWVnOuKKSuTf8t65dsU=;
 b=Rchytwx3RsfEzYqE8QZsw8+GcRqr2XxFSODqXiE1uUpY9Z+J98vjyL/pGa0ComFYb8
 UM5CQ0ELOeYYiQMNAnHOEfLhm9qnAsV3h3Ftk7/BSuS66jyfFnFCPTpcYNTp+XjFfmo+
 mfn6G/Z+NMcaQDfXdFtUUcTMHCWL7IBPQpEsjXSmkLOSjbE497nvy/+IN4lyzcaT+Ami
 mVhnZvbGd1PLNsWhX1lptoE+r5swG0hVhM+Elmrd6av9j4PTNB37+oLZ/1aiYlSOHxvl
 SwVWAtu7jjhuNgwOkecBACIuro5NiiWVPvcNbKPVomafdD+bsa6rn39VLe/6iQMIsvbf
 1wAg==
X-Gm-Message-State: AOJu0Yzb8OYifG/ps+ti2qfocTpzxiCiAvgAYtc4CC0A/AWBgmQAsYNP
 2UKwbDk9TQOJuuqwpgldVtKtFhKW6LFlkjiccHs=
X-Google-Smtp-Source: AGHT+IHyFJuBSfFZVdEeKr6zROgEqFnf0T9wLhcdHV7M/l4u5RJIPIZWNkx+rlItoxNpQEE4GRNIeQ==
X-Received: by 2002:a05:600c:a0a:b0:401:b6f6:d90c with SMTP id
 z10-20020a05600c0a0a00b00401b6f6d90cmr2399953wmp.35.1699759455332; 
 Sat, 11 Nov 2023 19:24:15 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 q25-20020a7bce99000000b004068e09a70bsm3710517wmj.31.2023.11.11.19.24.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 11 Nov 2023 19:24:14 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Chris Coulson <chris.coulson@canonical.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH] efi: Initialize canary to non-zero value
Date: Sat, 11 Nov 2023 21:23:42 -0600
Message-Id: <20231112032342.2889770-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=development@efficientek.com; helo=mail-wm1-x335.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

VGhlIGNhbmFyeSwgX19zdGFja19jaGtfZ3VhcmQsIGlzIGluIHRoZSBCU1MgYW5kIHNvIHdpbGwg
Z2V0IGluaXRpYWxpemVkIHRvCnplcm8gaWYgaXQgaXMgbm90IGV4cGxpY2l0bHkgaW5pdGlhbGl6
ZWQuIElmIHRoZSBVRUZJIGZpcm13YXJlIGRvZXMgbm90CnN1cHBvcnQgdGhlIFJORyBwcm90b2Nv
bCwgdGhlbiB0aGUgY2FuYXJ5IHdpbGwgbm90IGJlIHJhbmRvbWl6ZWQgYW5kIHdpbGwKYmUgdXNl
ZCBhcyB6ZXJvLiBUaGlzIHNlZW1zIGxpa2UgYSBwb3NzaWJseSBlYXNpZXIgdmFsdWUgdG8gd3Jp
dGUgYnkgYW4KYXR0YWNrZXIuIEluaXRpYWxpemUgY2FuYXJ5IHRvIHN0YXRpYyByYW5kb20gYnl0
ZXMsIHNvIHRoYXQgaXQgaXMgc3RpbGwKcmFuZG9tIHdoZW4gdGhlcmUgaXMgbm90IFJORyBwcm90
b2NvbC4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2ll
bnRlay5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYyB8IDIgKy0KIDEgZmlsZSBj
aGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9rZXJuL2VmaS9pbml0LmMgYi9ncnViLWNvcmUva2Vybi9lZmkvaW5pdC5jCmluZGV4IDBl
MjhiZWExN2E3Ni4uYjg1ZDk4Y2E0N2ZkIDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9lZmkv
aW5pdC5jCisrKyBiL2dydWItY29yZS9rZXJuL2VmaS9pbml0LmMKQEAgLTQxLDcgKzQxLDcgQEAg
c3RhdGljIGdydWJfZ3VpZF90IHJuZ19wcm90b2NvbF9ndWlkID0gR1JVQl9FRklfUk5HX1BST1RP
Q09MX0dVSUQ7CiAKIHN0YXRpYyBncnViX2VmaV91aW50OF90IHN0YWNrX2Noa19ndWFyZF9idWZb
MzJdOwogCi1ncnViX2FkZHJfdCBfX3N0YWNrX2Noa19ndWFyZDsKK2dydWJfYWRkcl90IF9fc3Rh
Y2tfY2hrX2d1YXJkID0gKGdydWJfYWRkcl90KSAweDkyZjJiN2UyZjE5M2IyNWM7CiAKIHZvaWQg
X19hdHRyaWJ1dGVfXyAoKG5vcmV0dXJuKSkKIF9fc3RhY2tfY2hrX2ZhaWwgKHZvaWQpCi0tIAoy
LjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
