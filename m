Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4F0D7C54FB3
	for <grub-devel@archiver.kernel.org>; Sat, 24 May 2025 20:25:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uIvQG-0006uM-Iv; Sat, 24 May 2025 16:24:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uIvQE-0006qZ-Db
 for grub-devel@gnu.org; Sat, 24 May 2025 16:24:46 -0400
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uIvQC-0002Gd-Ub
 for grub-devel@gnu.org; Sat, 24 May 2025 16:24:46 -0400
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-551fe46934eso1129407e87.1
 for <grub-devel@gnu.org>; Sat, 24 May 2025 13:24:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748118283; x=1748723083; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=4X8+UBvdGTK3BPLiCnZoiAX9cehrAai7GSuJh9cazTs=;
 b=dCTp5UL+KMRN9hokpnVp1gPAJZa0TnRVGt0uM4GXUNb2+j1wXgjeZlkedy9OJ3/65w
 PCf3k4wmU2PzWDQxM3wnP0f/NPxTvRTiQ5Gkq6K2bl3uni4fPJnw+jmV6MPBY4dQZt5T
 3DPgqfoW86LSLiwRAbEPro4Y0qoieH3IMHZWXuhOccpZYuaSftH62AWc8u08URaTecUg
 /9MIPZGdJ94X+QzOBeGV5O0ndEWS14tv58pRi/2yPXs2XePTj18S2y7VpcAQapr94N0Y
 oLAq4qnCs/aiSjN31mrAiBncNcZ3eO2agCa7xzzGh6WMc8TKDAGhel0hVU9gKaUjLFzR
 J/pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748118283; x=1748723083;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=4X8+UBvdGTK3BPLiCnZoiAX9cehrAai7GSuJh9cazTs=;
 b=V7xfIhQ9M8pSbhuXWHYC5yKzePY//7tPGelI1ncB9C3OsmECtEWMB+/R2g93AP2oxV
 cFJch1zvqfAbIJlgLc5GqqZ3NN+8qIRjBCzb83e6bZKjuff4t3KLsa2tB0H6WBj/htMi
 Y6n33KbkF+/dGFmF54r3xSVk0YNIUuEMTyfQim+W218RkJapAOjc1GuGk6e/TQREkR23
 FdQHHIk7gkhSD0F9IZ54IK/pWmoKhB9iI3GNLycq6BCjTfJgdlZFZRWhFpZu3xOLdlBV
 EC2Kri2ag7rVdeuZ2lX0igXKsjFVRRovvYzfM7lYUKL5+UG8pEBKHg5FG2h5Ar/luuRL
 RfDw==
X-Gm-Message-State: AOJu0YzwMvDMV6GVl7/2kBJCSLCkkw/dZhavAQG0Fer1menCxDnTcX+U
 v4a6t8sQ9uueQeiq/craF83Vx1R/0bfHBpT6TuM+hM2O93llOUFSIR/l/zOUFw==
X-Gm-Gg: ASbGncvVV76HeUxUxEu2dJa0Lf5t720WmYBNDl85Va0zEdor9kQmmnK0HsAeOFor/Jb
 +Kl5pbtnDX59MXssMU48CIcEaPG2rC1mIeDcvs1eY888HhdYaVRST4xwny7P5b+QnzYVkBsutqs
 ZwoDgatn80mfRrbyLTDEDSc5W6bkyxYpPjETCrM/KQH3HZafxmtaha42/If3f2mJbIjqsQfblaF
 9WuPldeb5ppkEaXOCS7qrTVtzAnjKJVi2tLVu5mGuvz76SabZkg12A8dRnNOwit7oIf8mkMH8/w
 TtgfdfLEF9rouWFKxphIeDuqQh4/q1v8p9YHW9oq+yAvptfGWK9EflhCO0xtrO7bvQ==
X-Google-Smtp-Source: AGHT+IHVJ+GJc4eMIGRZhYhHZNrPiz8tD77XJZ/RMKfiWbtgb6yfnd9IvSr1awAK9q6kgrrDFsDDmA==
X-Received: by 2002:ac2:4e09:0:b0:550:e692:611b with SMTP id
 2adb3069b0e04-5521c3291admr1161516e87.16.1748118282455; 
 Sat, 24 May 2025 13:24:42 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-550e6f163e2sm4475587e87.6.2025.05.24.13.24.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 24 May 2025 13:24:40 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v13 03/13] b64dec: Add harness for compilation in GRUB
 environment
Date: Sat, 24 May 2025 20:22:55 +0000
Message-ID: <20250524202424.840406-4-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250524202424.840406-1-phcoder@gmail.com>
References: <20250524202424.840406-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::134;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x134.google.com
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
