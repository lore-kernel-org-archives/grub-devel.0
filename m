Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EDF3AC83F1A
	for <grub-devel@archiver.kernel.org>; Mon, 21 Jul 2025 16:33:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1udtMc-0006ch-2P; Mon, 21 Jul 2025 12:27:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1udtLA-00049F-8K
 for grub-devel@gnu.org; Mon, 21 Jul 2025 12:26:16 -0400
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1udtL5-0002Cq-8O
 for grub-devel@gnu.org; Mon, 21 Jul 2025 12:26:11 -0400
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-45618ddd62fso47020815e9.3
 for <grub-devel@gnu.org>; Mon, 21 Jul 2025 09:26:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1753115165; x=1753719965; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=+tvXu/KSoyNDaPPt+FKhBKavEUNXErnJanFBx4q93/k=;
 b=EnxEWMm9UMw9qK4t/ezxuE+GChVmdfD7dKUwygY3CsBInv68COBr05X3I8zHk++hyR
 hQV68a4LDqxAbSAcjjwOowNAru5eMRzaGhGd0UafKW5i4sOY58S0pnlwmuus2r0xDCkc
 llL+o9Z2Ud4ENrnP7pT6ZyFiS5ZN9zTQgSHpA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1753115165; x=1753719965;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=+tvXu/KSoyNDaPPt+FKhBKavEUNXErnJanFBx4q93/k=;
 b=H1VKZJMlQiHDCQW2A6SupHKwBsecBJlO0WP+GIatfl0Qac9xk9KCY5uhWAn26rMGD9
 5gryD+1kY1H3h1EKv8VWan91yCrtprCW+swnnc9hMfhoC4xblspWxDrmdMP5Be2yqHxG
 qv0qHF/gefYB54vkFtpoP8QZmzqSjeZcE2ette2o9W0VcMRVIeaEwHDods4yycPS/N3v
 HLsX+/kGa+fI43qEB34OyMQklUJay0IG+m+73PWd40n9t88O4WudX7Coqf/Ki22hsRW0
 0VwZtolOCv0O3/t/8ZNxncN56vhJZ0YCLuijrozAoHPGY47FuNZFcIEe/dtymHRoaqAJ
 VS5g==
X-Gm-Message-State: AOJu0YzH208SRbaGx7M/jhQRTeOnlxt1f+wIc66JURRifoEHNqjiFsSw
 DLTXqn3ktIeCX9JnbLIqIoegfdBEty73NnuiV4jzXJWjFsBNP3L+Wzqvj9mGVOiQkwcS59Apxwz
 7QZ4QC0w=
X-Gm-Gg: ASbGnctY5oT+T4iZsApbDmf48RRBOImalmrbJABDFa8tLgINZRYJ+1EihM1zHUJeKrH
 7eowc1rUJfPHQPvKGPPB1JD5D0fY0Tnhxs4RvEjfObUfq/jqRssYIfttae6g9bS+EBDPE32FYsC
 OJKp63RUrPnWQaKNleCYxcxuIbIyVtmlIk/LunFuXh1TDHcQmt1dIGPA27SdjAFAajybbI4dx/B
 +L9pdt8dVNX5+sNu+1OM+brsa8pn/2GUBSMeVfK0wxnUDzpjMnOkKULoP0Gq3juGlpQQ9ewYtuA
 yRl3FK5J9u1Ovj+NDe+s1dOs93BdBA/JcrT6cchx9bl1B1WIv8Y3gZttMYfNHMML6x1yGItRcCL
 NGlqeSiUiXdOTV49Bj6qnXabZHwrePffR3giT+bkIfTk3JCc60g1ofwYD8ymm6BIHJi3JM5s=
X-Google-Smtp-Source: AGHT+IEUJwN4ZQ3qUG3yb39DWOKCxrV2Fqf/0CgjEn/pQ4q7R7wkZ6dxA9h9NughSBr0IDVToaB54A==
X-Received: by 2002:a05:600c:4ed3:b0:43c:fe5e:f03b with SMTP id
 5b1f17b1804b1-4562e3cac86mr217655395e9.30.1753115164780; 
 Mon, 21 Jul 2025 09:26:04 -0700 (PDT)
Received: from localhost.localdomain (111.142.125.91.dyn.plus.net.
 [91.125.142.111]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3b61ca4d7efsm10941191f8f.67.2025.07.21.09.26.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Jul 2025 09:26:04 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH] arm64/xen: Set correctly bootargs property for modules
Date: Mon, 21 Jul 2025 17:25:57 +0100
Message-ID: <20250721162559.460454-1-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-wm1-x331.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

ImNtZGxpbmVfc2l6ZSIgYWxyZWFkeSBhY2NvdW50IGZvciBOVUwgdGVybWluYXRvciwgeW91IGNh
biBzZWUKdGhpcyBpbiAieGVuX2Jvb3RfYmluYXJ5X2xvYWQiLgpUaGUgc2FtZSBwcm9wZXJ0eSBp
cyBzZXQgY29ycmVjdGx5IGZvciBYZW4gY29tbWFuZCBsaW5lLgoKU2lnbmVkLW9mZi1ieTogRnJl
ZGlhbm8gWmlnbGlvIDxmcmVkaWFuby56aWdsaW9AY2xvdWQuY29tPgotLS0KIGdydWItY29yZS9s
b2FkZXIvYXJtNjQveGVuX2Jvb3QuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlv
bigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvYXJtNjQv
eGVuX2Jvb3QuYyBiL2dydWItY29yZS9sb2FkZXIvYXJtNjQveGVuX2Jvb3QuYwppbmRleCAxNGFm
ZWMxNDMuLmVkMjJiNDllMCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5f
Ym9vdC5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvYXJtNjQveGVuX2Jvb3QuYwpAQCAtMTc0LDcg
KzE3NCw3IEBAIHByZXBhcmVfeGVuX21vZHVsZV9wYXJhbXMgKHN0cnVjdCB4ZW5fYm9vdF9iaW5h
cnkgKm1vZHVsZSwgdm9pZCAqeGVuX2Jvb3RfZmR0KQogCQkgICAgbW9kdWxlLT5jbWRsaW5lLCBt
b2R1bGUtPmNtZGxpbmUsIG1vZHVsZS0+Y21kbGluZV9zaXplKTsKIAogICAgICAgcmV0dmFsID0g
Z3J1Yl9mZHRfc2V0X3Byb3AgKHhlbl9ib290X2ZkdCwgbW9kdWxlX25vZGUsICJib290YXJncyIs
Ci0JCQkJICBtb2R1bGUtPmNtZGxpbmUsIG1vZHVsZS0+Y21kbGluZV9zaXplICsgMSk7CisJCQkJ
ICBtb2R1bGUtPmNtZGxpbmUsIG1vZHVsZS0+Y21kbGluZV9zaXplKTsKICAgICAgIGlmIChyZXR2
YWwpCiAJcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0lPLCAiZmFpbGVkIHRvIHVwZGF0ZSBG
RFQiKTsKICAgICB9Ci0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
