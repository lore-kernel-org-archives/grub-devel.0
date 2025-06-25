Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DFCF8C77B7C
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 06:44:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUJqQ-0007SA-GZ; Wed, 25 Jun 2025 02:42:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUJqM-0007Qa-53
 for grub-devel@gnu.org; Wed, 25 Jun 2025 02:42:51 -0400
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUJqD-0007Q4-EN
 for grub-devel@gnu.org; Wed, 25 Jun 2025 02:42:49 -0400
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-ad93ff9f714so225775066b.2
 for <grub-devel@gnu.org>; Tue, 24 Jun 2025 23:42:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1750833759; x=1751438559; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=uW/8Rsodcgl8nOU62gpEQGUEK695sPLdoXe0VN/kR/8=;
 b=YLa2J58pFTSe+FoMi9YbLdwGq3QUj6WdRxZUEGIVZUUmXquyE4lSJqNoiRxYJsNL1f
 lraUNk1mqr/O6/b/850v2+9ObQYoKreIyKlktOqAjZVfgvKlhpRu7XDZmT6dn930pil8
 PU5ZGxLMboWSU44Nf54MRkWa1sYJgF52io3As=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750833759; x=1751438559;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=uW/8Rsodcgl8nOU62gpEQGUEK695sPLdoXe0VN/kR/8=;
 b=N/taLQb0Yg0k7WuqtRlJqjodQpzCQFUg2JXua4JRATM90ey9QfXW+e3CJ7Rg/XGXbw
 IEs9fLi8GG4Vn4aaR3I2ISwpHofQWVwg8fdAHJ6C5q46BmPi5qUrOzvAlyFE8sLkz6Pj
 Ry9D/oJEP1v60HinE0YuHOfxSXfPBITHzPoSEnr3yZNqiB08hiW57uRVxIHa4XEmmGHQ
 vpnGMAf9Qm7M9ehqhAQ3vv9d6DA/Se4xGCQQSPGfvO3I7aclBXHuUimkTs6DZFqIsnZM
 Xv6Rgbs873a29aCm7n+/rnmhEU4YPmYM8nKVkirXn1FoZHUlX/ux/aRHc0OC0Zn+HnqN
 esjQ==
X-Gm-Message-State: AOJu0YyvY0fCzm681/Wyz/FwNlL2s9gaYFQko1m9MvVFsdvsDnniyNrd
 xXQksYeR2+89o+CknoJJtmo3BkAY3n4pH8tQdZQVc9gFAKeLLs4+kRKRQ+bW5K+KPQfR39p9lEt
 9+h+07L4AwA==
X-Gm-Gg: ASbGnct2s0Tei8UU/24EQX2vyWzT2zrODAh0CTRFQoEq7MGSTpScQB4bWNEIXH8YhXU
 lxb0zkLDaw/zLStYnrmTWALoQOKhRFr2gXsAJhWS7gwybVzAHXDKpZpIDCmTkKH8I02BnHllTBC
 t1FuKvhxGMIe+s3ACGa3Byt4iHTbOp3iRMe3FRJl7ylYvRObVXZQiFF9xC5pbP3Xm0fUJ1ynDEq
 vMsOwBsie2cbW21IW0MKTzN/MvGWkwU7cYHtSLfjcr6KQxqML2/Fv2QVFZFWsdOO8+9LH6Y0bSn
 h190FuKtIyfumdg3Y9pYvUOZEZmZSopXqICGOJBvuelgIIXJhrdSvjVcSQ7DxnW9i99qn4zdlhk
 BNzBsKAHtIeiXPXnQXTUWsTt7FA==
X-Google-Smtp-Source: AGHT+IF5C+O9NXBLqZRKWgWX8MLa/9z43i1ZXqTon02kCGs8zRKcJy44ZwhSjZxm9NL3KbnXsLyWvg==
X-Received: by 2002:a17:906:7956:b0:ae0:b239:7fcc with SMTP id
 a640c23a62f3a-ae0bea8113amr192363366b.58.1750833758946; 
 Tue, 24 Jun 2025 23:42:38 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-ae0a1f704ecsm302430666b.97.2025.06.24.23.42.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 24 Jun 2025 23:42:38 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v3 6/6] loader/efi/linux: Correctly terminate LoadOptions field
Date: Wed, 25 Jun 2025 07:42:27 +0100
Message-ID: <20250625064229.17960-6-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250625064229.17960-1-frediano.ziglio@cloud.com>
References: <20250625064229.17960-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::630;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ej1-x630.google.com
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

SWYgYSBzaW1wbGUgc3RyaW5nIGZvciBhcmd1bWVudHMgYXJlIHBhc3NlZCBpdCBzaG91bGQgYmUg
TlVMCnRlcm1pbmF0ZWQuIFRoaXMgaXMgdHJ1ZSBmb3Igb3RoZXIgY29kZSBidXQgbm90IGZvciAi
bGludXgiCmNvbW1hbmQuCgpTaWduZWQtb2ZmLWJ5OiBGcmVkaWFubyBaaWdsaW8gPGZyZWRpYW5v
LnppZ2xpb0BjbG91ZC5jb20+Ci0tLQpDaGFuZ2VzIHNpbmNlIHYxCi0gcmVtb3ZlIHVzZWxlc3Mg
YXNzaWdubWVudC4KCkNoYW5nZXMgc2luY2UgdjIKLSBzcGxpdCBjaGFuZ2VzOwotIGNvcnJlY3Qg
c3BhY2luZy4KLS0tCiBncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIHwgMiArKwogMSBmaWxl
IGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIv
ZWZpL2xpbnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCmluZGV4IDlkZjQ5MTUw
ZS4uZTUzNTkzNDA4IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCisr
KyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKQEAgLTIzMSw2ICsyMzEsOCBAQCBncnVi
X2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKGdydWJfYWRkcl90IGFkZHIsIGdydWJfc2l6ZV90
IHNpemUsIGNoYXIgKmFyZ3MpCiAKICAgbGVuID0gZ3J1Yl91dGY4X3RvX3V0ZjE2IChsb2FkZWRf
aW1hZ2UtPmxvYWRfb3B0aW9ucywgbGVuLAogCQkJICAgIChncnViX3VpbnQ4X3QgKikgYXJncywg
KGdydWJfc2l6ZV90KSAtMSwgTlVMTCk7CisgIC8qIE5VTCB0ZXJtaW5hdGUgKi8KKyAgKChncnVi
X2VmaV9jaGFyMTZfdCAqKSBsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9ucylbbGVuKytdID0gMDsK
ICAgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnNfc2l6ZSA9IGxlbiAqIHNpemVvZiAoZ3J1Yl9l
ZmlfY2hhcjE2X3QpOwogCiAgIGdydWJfZHByaW50ZiAoImxpbnV4IiwgInN0YXJ0aW5nIGltYWdl
ICVwXG4iLCBpbWFnZV9oYW5kbGUpOwotLSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
