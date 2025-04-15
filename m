Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9A76AC369AB
	for <grub-devel@archiver.kernel.org>; Tue, 15 Apr 2025 23:02:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4pHl-0007BM-CA; Tue, 15 Apr 2025 19:01:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4pFn-0005Nv-6j
 for grub-devel@gnu.org; Tue, 15 Apr 2025 18:59:47 -0400
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4pFl-0007tF-8L
 for grub-devel@gnu.org; Tue, 15 Apr 2025 18:59:42 -0400
Received: by mail-lf1-x12b.google.com with SMTP id
 2adb3069b0e04-5498d2a8b89so6174802e87.1
 for <grub-devel@gnu.org>; Tue, 15 Apr 2025 15:59:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744757978; x=1745362778; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=t4tLie7lwhKCgObTRcmOBMmKqn+aih5gIUFPTsjSGIs=;
 b=aH3LkCCCaHnhoHjLp9RouTXf5MrUW63eSZa5cviXuTzhV6SPrCv4H5wbz3Pea4817R
 sgd5td6egv/X4BVmMxZ65djuJ08bVJ9rFIuG+dV2Nhf0bA1hJrVcqxxcl915M7jigQhY
 d+2KvYKpArcmP1f68rIQSCMnfknmYhMHBX8PGlHCzEJ3ASjDquYdt+S2B8VWp0YnQePA
 f/ylioRJ/HwzSBGH9JVnH6MFs4ho7oFJcerrecQ4nw5Ep3uM8oXELU9DUp0s4SIiSDnA
 E9oERxbG4aS4QC3cHy/gwW07ufA0sEfNt53/TKbXvD6LIfFmb0YZAMcCBDtQJ+YD1I4G
 a3Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744757978; x=1745362778;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=t4tLie7lwhKCgObTRcmOBMmKqn+aih5gIUFPTsjSGIs=;
 b=Tf8ZBmaBYXITCOCUrXI45Ia4qY5htuP5+KCRVwJzpRErKOcyC1MbGraZ0u/ggFIEW6
 8FhoAqYoPbh4uHczco6T1/7Cjn6rPzNsnlo9beTz3iRaitDmpLVcpTukKe9NAKMKWC1A
 c+FP1IHq6t5aHv7blecGOFOcOIrYydehTaI+Oqb6gsajaDBZ4xpKjWLylR4zJmZxNB7h
 SAyqs7LzmeU5pOvQtEnBJUXJDi/c8dwvmWDl5isQriCKXC2O8vmOTN45qNhamU3QN8bh
 bs9ps0SD4lRU9G1X6KfAJzDcSOEldjG/c7ET9a4JdqjcEPo0+eU37/cfifpHMKs5nDPu
 zK9w==
X-Gm-Message-State: AOJu0Yxnr5yT3KQfYVqqvGiFP7WCkw24k71be2gj6AcxllkhYXctTHzx
 9rO62klX+oGXVXOlpvk2rJ82aslngiGQ48zboABrhjIyv1ZmVjzMtayidIoS
X-Gm-Gg: ASbGncscQumjkGJkBxPJfTz6mGNDiyn0/tnWO17hs/qzG3BAwunXcul1U79Yh6Q5QOO
 u8y9BtVD35IzSFl6RD4GV1LC2MHYUAUQWr35VjFH41OyvJA0Vfpkq2LrrRfHF5RKt8iwVH6oHWP
 If348aLyaro5RZ9SbIf4GPBS19wylYRxgxKh+iURyihm6vZER9GxUIsY1+0lfREIG6WyRgxnxvV
 yx1roxlYAWIsbHFtZxnoTpshr0QnoPoLqAUQqyW2oAlEGv0cO2dnYdu2Z7feqb6UxO7j4zJptwG
 3zHVra1nPigLGBZCa47FYkFYxGSoWE2rapgTrIyATgwZwmlCF0G2z94=
X-Google-Smtp-Source: AGHT+IEO71M0r1IJcKGKjgJRgslQWyAn6lqTQAHN8RNGT2HNLn1cmqeeiZOBlIF/nTbDlu7hgJNcXQ==
X-Received: by 2002:a05:6512:3e20:b0:54a:cc73:1460 with SMTP id
 2adb3069b0e04-54d604d2216mr153056e87.1.1744757977538; 
 Tue, 15 Apr 2025 15:59:37 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54d3d5207bcsm1525123e87.253.2025.04.15.15.59.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Apr 2025 15:59:36 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v12 07/13] libgcrypt: Fix coverity warnings
Date: Tue, 15 Apr 2025 22:57:02 +0000
Message-ID: <20250415225914.361036-8-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250415225914.361036-1-phcoder@gmail.com>
References: <20250415225914.361036-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12b;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12b.google.com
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
