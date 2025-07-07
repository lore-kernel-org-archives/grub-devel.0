Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 34D50C8303C
	for <grub-devel@archiver.kernel.org>; Mon,  7 Jul 2025 15:26:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uYniv-00031h-Hq; Mon, 07 Jul 2025 11:25:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnFg-0000D4-RG
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:55:29 -0400
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnFf-0007d7-0q
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:55:28 -0400
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-3a6cdc27438so2721419f8f.2
 for <grub-devel@gnu.org>; Mon, 07 Jul 2025 07:55:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1751900124; x=1752504924; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=t4tLie7lwhKCgObTRcmOBMmKqn+aih5gIUFPTsjSGIs=;
 b=Wz9tgWivKZW5M0Fbibn9n5202ZsvJ37FsxNhv7nZJpeQBbFDwPcunb8QmO38edsJPy
 8n2IA+csLbm8b/Vktq+pFsIgDVO/oecqxoLHF2hub0Vaf0a7bFJ9NYgRmWv6zEsNjRDC
 ujKr5/K9D4+VeMGLHkhX0FS3Hi/Qe3PRxMbTDJS5ZnIR02Z3Pf4It6nk2JZdA2iabeIG
 mi8nEw2CDfY2L03yEl2VNrdtuKAvLzlAp3EXktIRvsiks4BS7/W2Vdk7F+z3dSPFukNH
 yhPD1vOY5m81GbO95W2UK216ZmhP65rjO9JLEDCJW23AOgLl8mAXfXkYBhNNUdkx0+o8
 G1dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751900124; x=1752504924;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=t4tLie7lwhKCgObTRcmOBMmKqn+aih5gIUFPTsjSGIs=;
 b=YboiekBIBIG1EuaV/Em9OErv4e0kAfKNOqc03QCwLStfAbFiEa2A0P+NiWngB24tzP
 S+kBiqjb8jKiPlme1WvdSF/BTB/YofYgdm2s1Jk1pJtx2pYa0Wr5wZOTqzDjeD4pfG3E
 08Cyy+y9H14e0Hcj2HSxgRx3gIYlenKBKvJaUAVELaDdHxsmeyDXzgi0kixW8PvcvnYl
 UJq2RSXsEqr1Mai0pXBE2F/zxpuGmeqF7mPsdjVZ0w+5TJovAACc7sH5GtZPoguHCBqz
 9Yw52B8Jf4EOXPnLb9THXpfk4nI52Ouq904wmMUEk7W0i3XSTQYoboZtg8pWaENV61Ec
 pTLA==
X-Gm-Message-State: AOJu0YwBg69AqegZiJvKLimOY8DyfBQF8ZzKDperEV2g7gJRXoNHMiw9
 NxLPbOgrkx2A4ghFd+105L+thLBKJ9vB/NgOTPIvdXg7Zf5ztTLxZqkA7nPCJjh0
X-Gm-Gg: ASbGncv9tBjT5eRiXT5p1H9gsz5xjKG2wfyq8jfPC78pYsqZHGJJ4CmFSgD9Ue8B7EK
 s4u8puSjrX+HUr1TEe7XbjqwGXR9g7HWwXrUEmGeZO2sDTdB5txTUjUaWmjf3XzqEs7M81pcPcG
 iQmNuXkQFClSla/F9KrcCTMJx07paUnRxxo9UMvZEvxgWtdtrw7Y0MPwbkap2u9C6cIiSc6V4y1
 F8gCZYTZ0cbI2nbleMhdZVaFEF2qJZQoZu4JKpfA1Z7gWs6zj23uhXgL0V8H/IWDEqf9gRnmhwl
 lSXDRDVDCPSBbP/wHLQiDuqzLg/MxD6Yk5SVwk4VXMv26jF9Clm2o1k+M91dxWPZqUOiay7MSsG
 DG8riRrOA1/Zgmx36gRJYDnr4tg==
X-Google-Smtp-Source: AGHT+IGV/n0FH8ACddZJsx6j2rvPDV7eNyhIYfkXPte3V0I79lPTJX4m+97f6hKpDR6H5iAeXi01Hg==
X-Received: by 2002:a05:6000:2f85:b0:3a4:e5fa:73f0 with SMTP id
 ffacd0b85a97d-3b4970195f6mr9517465f8f.20.1751900124127; 
 Mon, 07 Jul 2025 07:55:24 -0700 (PDT)
Received: from localhost (92-184-98-90.mobile.fr.orangecustomers.net.
 [92.184.98.90]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3b46d4c8619sm10296869f8f.0.2025.07.07.07.55.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Jul 2025 07:55:23 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v14 07/15] libgcrypt: Fix coverity warnings
Date: Mon,  7 Jul 2025 14:52:13 +0000
Message-ID: <20250707145318.97596-8-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250707145318.97596-1-phcoder@gmail.com>
References: <20250707145318.97596-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=phcoder@gmail.com; helo=mail-wr1-x42b.google.com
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
