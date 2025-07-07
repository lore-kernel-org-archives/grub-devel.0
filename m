Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D4B32C8303C
	for <grub-devel@archiver.kernel.org>; Mon,  7 Jul 2025 15:25:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uYniK-00020y-LJ; Mon, 07 Jul 2025 11:25:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnFS-0008Bs-Kh
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:55:15 -0400
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnFQ-0007Yv-Qn
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:55:14 -0400
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4537fdec33bso20087445e9.1
 for <grub-devel@gnu.org>; Mon, 07 Jul 2025 07:55:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1751900111; x=1752504911; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=4X8+UBvdGTK3BPLiCnZoiAX9cehrAai7GSuJh9cazTs=;
 b=Nu+2ucqEj1QDL13hu6ZjPvH8qtfmbpjRQMinLETLroEyGVrmnWLJ3jabLuQDe9+16P
 qZGD2bFC9sdP1aiLSVX6on/7p696CxIk5T80sjlDXY62bHthz05hs5JVBG9A8VvBMfd6
 ZBuz02SIhoWNoETwho5G/mF93Oa9pxzU1G5/Qa2DDXHMezhEojfgK757jpplvmIPjabO
 MSltm/b1u5la6B9J/LlbL+ueJX25eCmprzaGVk0C/3vtT3Qb150wos0Wg4fFQDHEk8+I
 JG3hJl1KExzsgdB+CLXRrPEMFZq18Jp1cXiV8qkOZt3zgsaP/d0WSsP6oABKYkxVcH5d
 yO3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751900111; x=1752504911;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=4X8+UBvdGTK3BPLiCnZoiAX9cehrAai7GSuJh9cazTs=;
 b=UF9wqfsL7jSdcilkMuAbRptl+pfUJxXXnQ5zxSRzkDXYYERjAuz3aQ16DWLkReAY//
 oGbEYRBP1nSgzBjKwIF9oZqaBuSC6hE7XeeMgXZ7jeafOCtieKg8H2S5OQ/bB6hUoebN
 6WfxPbUJpHq4s4eFctT2Lv6/fXzwTKXiNvO8u+1xI8prrTLZQtPlRLP35gH+LoKAZDez
 LRNOFr+wjECoK//3Qb8SJtq7/2MWskArIl9jGkh97gVI+lXtsg4pBmOHMVhVq4tdYobg
 CZYmTTIs6HPwmv8D59ALNL2jslNifeflkuqfiaqsLidpa48ZRpjyNbSenHhd4cYT9FSl
 D/gw==
X-Gm-Message-State: AOJu0YxIEZHyDo24bRmuFWxh0TtWMOJsJOFMU4yKxkI5Uwa07qIHO46t
 NvSLITibeseifKYD7tUsVwjyZkJ2H/S9VT5ikY3WLsuJozUG7sYoLiBWlwjpxL50
X-Gm-Gg: ASbGncuV8FIPej5V+70/HWTHsEPlkbfVSKgRBmntTepOp8dCPz265lbqxVlrL2AkH5W
 mCdhoB8OwjUNc5bUAE9Rxb6nNgvSCAZCm1KiuYTF0/rKlr4HX5FSNo1gFVCDW3djFfb6qSHqN+9
 gKa1MgmOkWSLnNsOrlPxVYC13nUc4IBizOg/GonkaAKt4ZZj4xvUZ45rWl7h1c5JDGmgy4Bz+Ky
 RS2SgxaMquo2cThKTTx1QPtC6YTFNEBU6gqXNqiMj2f0q7ElFR0oOr1k7uB5+JanRPMYJydUlyt
 N5tC5F+GRRUpjpCc46HEbTUkkr8HAQCxlxJiWj3YG8BU1AOkCNrqwVM/ubAKRsBjrKWT9OoHCEe
 EImLcDXBaPSXEH8BHFoTDVGuNJQ==
X-Google-Smtp-Source: AGHT+IGyJO7DztjYXVRooioozx5/CwrJ+f9u6J0U+jdVTXjSqzcNik4YGS2mUG7LA0jz3lRncjscMQ==
X-Received: by 2002:a05:600c:4686:b0:442:f12f:bd9f with SMTP id
 5b1f17b1804b1-454b4eb82f0mr120794375e9.27.1751900110343; 
 Mon, 07 Jul 2025 07:55:10 -0700 (PDT)
Received: from localhost (92-184-98-90.mobile.fr.orangecustomers.net.
 [92.184.98.90]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3b471b9736bsm10595392f8f.60.2025.07.07.07.55.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Jul 2025 07:55:09 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v14 03/15] b64dec: Add harness for compilation in GRUB
 environment
Date: Mon,  7 Jul 2025 14:52:09 +0000
Message-ID: <20250707145318.97596-4-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250707145318.97596-1-phcoder@gmail.com>
References: <20250707145318.97596-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x329.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogZ3J1Yi1jb3JlL2xpYi9ncGdydC1pbnQuaCB8IDI0ICsrKysrKysrKysrKysrKysrKysrKysr
KwogMSBmaWxlIGNoYW5nZWQsIDI0IGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBn
cnViLWNvcmUvbGliL2dwZ3J0LWludC5oCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9ncGdy
dC1pbnQuaCBiL2dydWItY29yZS9saWIvZ3BncnQtaW50LmgKbmV3IGZpbGUgbW9kZSAxMDA2NDQK
aW5kZXggMDAwMDAwMDAwLi40NWQ2MzU4MGIKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUv
bGliL2dwZ3J0LWludC5oCkBAIC0wLDAgKzEsMjQgQEAKKyNpbmNsdWRlIDxncnViL2NyeXB0by5o
PgorCitzdHJ1Y3QgX2dwZ3J0X2I2NHN0YXRlCit7CisgIGludCBpZHg7CisgIGludCBxdWFkX2Nv
dW50OworICBjaGFyICp0aXRsZTsKKyAgdW5zaWduZWQgY2hhciByYWRidWZbNF07CisgIHVuc2ln
bmVkIGludCBjcmM7CisgIGdwZ19lcnJfY29kZV90IGxhc3RlcnI7CisgIHVuc2lnbmVkIGludCBm
bGFnczsKKyAgdW5zaWduZWQgaW50IHN0b3Bfc2VlbjoxOworICB1bnNpZ25lZCBpbnQgaW52YWxp
ZF9lbmNvZGluZzoxOworICB1bnNpZ25lZCBpbnQgdXNpbmdfZGVjb2RlcjoxOworfTsKKworI2Rl
ZmluZSBfZ3BncnRfYjY0ZGVjX3N0YXJ0IGdwZ3J0X2I2NGRlY19zdGFydAorI2RlZmluZSB4dHJ5
c3RyZHVwIGdydWJfc3RyZHVwCisjZGVmaW5lIHh0cnljYWxsb2MgZ3J1Yl9jYWxsb2MKKyNkZWZp
bmUgeGZyZWUgZ3J1Yl9mcmVlCisjZGVmaW5lIF9ncGdydF9iNjRkZWNfZmluaXNoIGdwZ3J0X2I2
NGRlY19maW5pc2gKKyNkZWZpbmUgZ3BncnRfYXNzZXJ0KGV4cHIpICgoZXhwcik/ICh2b2lkKTAg
XAorICAgICAgICAgOiBfZ2NyeV9hc3NlcnRfZmFpbGVkICgjZXhwciwgX19GSUxFX18sIF9fTElO
RV9fLCBfX0ZVTkNUSU9OX18pKQorI2RlZmluZSBfZ3BncnRfYjY0ZGVjX3Byb2MgZ3BncnRfYjY0
ZGVjX3Byb2MKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
