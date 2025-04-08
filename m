Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 33214C3600C
	for <grub-devel@archiver.kernel.org>; Tue,  8 Apr 2025 13:19:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u28qc-0005gK-Re; Tue, 08 Apr 2025 09:18:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u28pu-0005H7-5o
 for grub-devel@gnu.org; Tue, 08 Apr 2025 09:17:55 -0400
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u28pq-0007qh-J0
 for grub-devel@gnu.org; Tue, 08 Apr 2025 09:17:53 -0400
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-54af20849bbso3077267e87.0
 for <grub-devel@gnu.org>; Tue, 08 Apr 2025 06:17:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744118268; x=1744723068; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=t4tLie7lwhKCgObTRcmOBMmKqn+aih5gIUFPTsjSGIs=;
 b=AIh4AInAAb/1kQsFMUt3G/MDQpN8xU1FVq2l3zNhLk6IgEyKb6qWAKexH8ANErf4/X
 O4/Z407oN3RCV+fU9jUeMmD1ia3+SBTj+EkH1mE5Ad5IZZS627RLGES0FwWuDkUBiTif
 s1AOucOTwGceTdm0fKIkfXh4ynr7zNjgc7IQ6qDz5hPKtjSG0zFEbunSpJK/Eqp38/nz
 WUQO84bPPVCSKSM/okKi/G65E8Hwwq4uHMcZR+EXcNYPindnbLm5cU1SC7+TPwzWBBUQ
 8WUR3ITnHnzivwdFSVPPPWb2G58hT2GeK3QRPIe1YORjZ9XQgoe0RN93+XUWXLmQ7+6z
 FnLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744118268; x=1744723068;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=t4tLie7lwhKCgObTRcmOBMmKqn+aih5gIUFPTsjSGIs=;
 b=oZlw0VZ46PFxfUSrp0f1ANovsUWvr3A1/XOMd8yPFbLDE4SCNtLrw5s1y6DqEs+uP4
 r/Sw9/vcK6FRDvpnJjSIkjVO0Jhse0sQN6QMW3cKkR2uOHSqBNBZqgCklBAHqjIe5zlH
 2+4p/dGPIu7t1nQYaDS8AfgMLYeBptfeAnCW9sZ+Z0+jWz4uVLNPY3GWiJ/PRlZa2j8K
 O8EJAvZ0hGDLfkkmgkxelgSk94CVk0SQSeYOH6FccnEOY7rcQZwJMuFgulObu7tbZeYJ
 hpVd9BaO8chHWKleG0Ht1WNLFd1X8WtNK80PQR3Oa12885qZ+/QNKjxJ3ypKJ4qaL14/
 RLbg==
X-Gm-Message-State: AOJu0YxemZpY8T0Hy5p7+nge21sEau8wAqk8ZSvMWAMeUx4era0im8oQ
 dvx/x1U1lntaxs80dwm05B0cW6euOgNqQWFQ5ULQ+IgGdAj9KqNgF1vrKWDJ
X-Gm-Gg: ASbGncuympXcQIEl+T06auDv5RrlqYRz6p8W/1TsqTTaMH2oct+t7V+Dg1VFOn1P13I
 GWkvJhCSrwLFN5DyFhX1QPE4bqf2E1xVV7vqEBqXhclhHxI8PtFkGJZaxTjQqMEiaegx2PrTrm/
 V40/UbH8lo8J+Jp7Xp7xLMZZBsfm9RCtnOBxMI5NpWmEbD16aCtKOZCHRz9XkE7+OQXZZQpfX7/
 gQLvmgZfuvcohIyIZDfKbdSIVe4sTBLcuXBvIAh3WXHMGvu237uvwsg+NInTIcgD3kFZefciPq2
 3FtaimJ86xki009F1vH7jnBiTfuv/p7dITnCuUG0BMHl9qi5aIpf2Qq89nM=
X-Google-Smtp-Source: AGHT+IHDHf4TFGPrTuQn8sUIziE+XH4z/mPEiN9yBiyCvyNeqm/HgqKRNaCfvnDgYxWFHezpJU6YBw==
X-Received: by 2002:a05:6512:39c7:b0:545:1d13:c063 with SMTP id
 2adb3069b0e04-54c227787famr4344207e87.14.1744118268248; 
 Tue, 08 Apr 2025 06:17:48 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54c1e5c2099sm1524542e87.88.2025.04.08.06.17.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Apr 2025 06:17:47 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v9 07/11] libgcrypt: Fix coverity warnings
Date: Tue,  8 Apr 2025 16:13:12 +0300
Message-ID: <20250408131720.3294860-8-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250408131720.3294860-1-phcoder@gmail.com>
References: <20250408131720.3294860-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::136;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x136.google.com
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
LQogLi4uL2xpYmdjcnlwdC1wYXRjaGVzLzAzX21waXV0aWxfYWxsb2MucGF0Y2ggIHwgMjAgKysr
KysrKysrKwogLi4uL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wM19zZXhwX2ZyZWUucGF0Y2ggIHwg
MzcgKysrKysrKysrKysrKysrKysrKwogMiBmaWxlcyBjaGFuZ2VkLCA1NyBpbnNlcnRpb25zKCsp
CiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wM19t
cGl1dGlsX2FsbG9jLnBhdGNoCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJn
Y3J5cHQtcGF0Y2hlcy8wM19zZXhwX2ZyZWUucGF0Y2gKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
bGliL2xpYmdjcnlwdC1wYXRjaGVzLzAzX21waXV0aWxfYWxsb2MucGF0Y2ggYi9ncnViLWNvcmUv
bGliL2xpYmdjcnlwdC1wYXRjaGVzLzAzX21waXV0aWxfYWxsb2MucGF0Y2gKbmV3IGZpbGUgbW9k
ZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi43MDE0ZjgyN2QKLS0tIC9kZXYvbnVsbAorKysgYi9n
cnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzAzX21waXV0aWxfYWxsb2MucGF0Y2gKQEAg
LTAsMCArMSwyMCBAQAorRml4IE5VTEwgcG9pbnRlciBkZXJlZmVyZW5jZSBpbiBjYXNlIG9mIGZh
aWxlZCBhbGxvYworCitDSUQjIDM2OTAwMQorCitTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJi
aW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KKworZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIv
bGliZ2NyeXB0L21waS9tcGl1dGlsLmMgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC9tcGkvbXBp
dXRpbC5jCitpbmRleCAzYTM3MjM3NGYuLmRjNTNkYjA5ZCAxMDA2NDQKKy0tLSBhL2dydWItY29y
ZS9saWIvbGliZ2NyeXB0LWdydWIvbXBpL21waXV0aWwuYworKysrIGIvZ3J1Yi1jb3JlL2xpYi9s
aWJnY3J5cHQtZ3J1Yi9tcGkvbXBpdXRpbC5jCitAQCAtNDMyLDYgKzQzMiw5IEBAIF9nY3J5X21w
aV9hbGxvY19saWtlKCBnY3J5X21waV90IGEgKQorIAlpbnQgbiA9IChhLT5zaWduKzcpLzg7Cisg
CXZvaWQgKnAgPSBfZ2NyeV9pc19zZWN1cmUoYS0+ZCk/IHh0cnltYWxsb2Nfc2VjdXJlIChuKQor
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIDogeHRyeW1hbGxvYyAobik7
CisrCWlmICggIXAgKSB7CisrICAgICAgICAgICAgX2djcnlfZmF0YWxfZXJyb3IgKEdQR19FUlJf
RU5PTUVNLCBOVUxMKTsKKysJfQorIAltZW1jcHkoIHAsIGEtPmQsIG4gKTsKKyAJYiA9IG1waV9z
ZXRfb3BhcXVlKCBOVUxMLCBwLCBhLT5zaWduICk7CisgICAgIH0KZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDNfc2V4cF9mcmVlLnBhdGNoIGIvZ3J1Yi1jb3Jl
L2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wM19zZXhwX2ZyZWUucGF0Y2gKbmV3IGZpbGUgbW9kZSAx
MDA2NDQKaW5kZXggMDAwMDAwMDAwLi4zMzU1MmVmNTQKLS0tIC9kZXYvbnVsbAorKysgYi9ncnVi
LWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzAzX3NleHBfZnJlZS5wYXRjaApAQCAtMCwwICsx
LDM3IEBACitzZXhwOiBBZGQgbWlzc2luZyBmcmVlIG9uIGVycm9yIHBhdGgKKworQ0lEIyA1NDE0
NzUKKworU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5j
b20+CisKK2RpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC9zcmMvc2V4cC5jIGIv
Z3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQvc3JjL3NleHAuYworaW5kZXggZDE1ZjFhNzkwLi4yNTA1
NTlmNzUgMTAwNjQ0CistLS0gYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL3NyYy9zZXhw
LmMKKysrKyBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvc3JjL3NleHAuYworQEAgLTEx
NTcsNiArMTE1NywxNyBAQCBkb192c2V4cF9zc2NhbiAoZ2NyeV9zZXhwX3QgKnJldHNleHAsIHNp
emVfdCAqZXJyb2ZmLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIH0gICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFwKKyAgICAgICAgICAgICAgICAgICAg
ICAgIH0gd2hpbGUgKDApCisgCisrI2RlZmluZSBNQUtFX1NQQUNFX0VYVFJBX0NMRUFOVVAobiwg
Y2xlYW51cCkgIGRvIHsJCQkJXAorKyAgICAgICAgICAgICAgICAgICAgICAgICAgICBncGdfZXJy
X2NvZGVfdCBfbXNfZXJyID0gbWFrZV9zcGFjZSAoJmMsIChuKSk7IFwKKysgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgaWYgKF9tc19lcnIpICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBcCisrICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgeyAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgXAorKyAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgZXJyID0gX21zX2VycjsgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFwKKysgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICplcnJvZmYgPSBwIC0gYnVmZmVyOyAgICAgICAg
ICAgICAgICAgICAgICBcCisrCQkJCWNsZWFudXA7CQkJCSAgIFwKKysgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIGdvdG8gbGVhdmU7ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICBcCisrICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfSAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgXAorKyAgICAgICAgICAgICAgICAgICAgICAgfSB3aGls
ZSAoMCkKKysKKyAgIC8qIFRoZSBTVE9SRV9MRU4gbWFjcm8gaXMgdXNlZCB0byBzdG9yZSB0aGUg
bGVuZ3RoIE4gYXQgYnVmZmVyIFAuICovCisgI2RlZmluZSBTVE9SRV9MRU4ocCxuKSBkbyB7CQkJ
CQkJICAgXAorIAkJCSAgICBEQVRBTEVOIGFzaG9ydCA9IChuKTsJCQkgICBcCitAQCAtMTM2OCw3
ICsxMzc5LDcgQEAgZG9fdnNleHBfc3NjYW4gKGdjcnlfc2V4cF90ICpyZXRzZXhwLCBzaXplX3Qg
KmVycm9mZiwKKyAgICAgICAgICAgICAgICAgICBnb3RvIGxlYXZlOworICAgICAgICAgICAgICAg
ICB9CisgCistICAgICAgICAgICAgICBNQUtFX1NQQUNFIChkYXRhbGVuKTsKKysgICAgICAgICAg
ICAgIE1BS0VfU1BBQ0VfRVhUUkFfQ0xFQU5VUCAoZGF0YWxlbiwgeGZyZWUgKGI2NGJ1ZikpOwor
ICAgICAgICAgICAgICAgKmMucG9zKysgPSBTVF9EQVRBOworICAgICAgICAgICAgICAgU1RPUkVf
TEVOIChjLnBvcywgZGF0YWxlbik7CisgICAgICAgICAgICAgICBmb3IgKGkgPSAwOyBpIDwgZGF0
YWxlbjsgaSsrKQotLSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
