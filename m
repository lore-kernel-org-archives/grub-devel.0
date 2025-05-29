Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AE87DC5AD49
	for <grub-devel@archiver.kernel.org>; Thu, 29 May 2025 16:18:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uKfxe-0007BY-KT; Thu, 29 May 2025 12:18:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uKfxc-00079X-GZ
 for grub-devel@gnu.org; Thu, 29 May 2025 12:18:28 -0400
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uKfxE-0003tH-7y
 for grub-devel@gnu.org; Thu, 29 May 2025 12:18:05 -0400
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-450ccda1a6eso9834755e9.2
 for <grub-devel@gnu.org>; Thu, 29 May 2025 09:18:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748535482; x=1749140282; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=iQ9oXnUv8QnCiD0sqVcl8SMsrh/xTPUB74F/yQD7d6Y=;
 b=bDVT7rV+rU5BrY1SHiXFMQ/HDVrgWrR0zzog8gUmkLhRJuAKCbahLhhRRXSEHn2pPF
 r9REPSMDH936fpC35oz4QJzUVZHfZCOlgkMsVVeKJqyYsB9sCadZ9Z1HJv9GcZYprqFP
 urTD11GIBrjQ8yi6oXqXRMnT6Ii1vUf+VBJPFx8iL6Lr9dJt9ZBcxXj90vXG2oKi3Ln1
 d476AyfKbBGVkhwyoPANNBlInK2quhW5DN1rPC0R42AxnnKJofX6n6EQFxCEZ2Cw8Ntz
 cEN/d/Qi2JoyX9vtQ10Q1OMqslmvmkLKjMm5wGpyJNJNn4WZxChcTNdXur5RBUFEPcDy
 h1kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748535482; x=1749140282;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=iQ9oXnUv8QnCiD0sqVcl8SMsrh/xTPUB74F/yQD7d6Y=;
 b=fCLncuycHccmUCtNbPwKAHNIKUFalrYE1weFRjkbDm4NpJV3lik2t7nnMnFcqI2qLC
 Bxq3hS12mGhsLXw9l2H4zuH5t+5UiLxBk4GipkLysFalXPvxNdj/V/YbgExLf3RDEXSb
 wG0dhJu1RutWELCYn2jSlAT5jLdTcqlNHwg8gOBCIwJ8JQww3DZl8drGTKtYIPBBTjsX
 WGF013uDMgUAvQw7byvYr5x0yE/s/pz4GofEoxJVULMbJXv3QyZjozvI83Dixh5l3HfN
 cpKNf2tMuBsxlSQsOmaYpmK1Y6hFWKcj2sXvK4i1PmzSVypmokOvsVs+QGtFY5vQx+7e
 r9tg==
X-Gm-Message-State: AOJu0YzXGrlEOGwjfhi1Z3OTD+4TiWJLmELKeucTA2CfP+B+XV9+J4DA
 TJELbIXT6PXkB5GXm9i1rseQffMqMpUcGzhEHT2QGj5my6e3uwnCOUBaIjQ/uKK7
X-Gm-Gg: ASbGnct3h0aak6cUaMN5V1WGifj9kBQLgrEO3DpVbaE9fUUACPhwXHqlIKlsPEs8K+R
 uArwrLFekFEcuzlgUzXfcuxSbmqc9YNxyrnKZEubpsE9FjXVOfLwIno6Bvtjwr8guEqK3RAr7gg
 h0C4IAj+4MUZSwyBdFjXhdM26DR1On6oH6j+BxJQQxhhW2yTUMx2CeFRg3SiLI5KnezY4i30SXN
 +A+BFjhdu7ZVTjC4Tqt3qV2ljhXT8RiyO2lmhLMlfNRbp15P9C3+dmZWuvGQ/J1auxfXlITMy24
 tpxAmRhak8WJy8GzGZ6qavfry4XfCaIJ54NuZ9mSbnmyuagzAAC07gtavTQG1zF8yg==
X-Google-Smtp-Source: AGHT+IH3qATrO+2hHvuB+Khf35dc8HoDp0nb/GaPgE8b8bMGRUs+MIlGG+memc9C1r92ZAmMmI+zlg==
X-Received: by 2002:a05:600c:4688:b0:43c:f8fe:dd82 with SMTP id
 5b1f17b1804b1-450d655ebcfmr3565175e9.18.1748535481532; 
 Thu, 29 May 2025 09:18:01 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.22])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-450cfc78133sm23331705e9.35.2025.05.29.09.18.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 29 May 2025 09:18:01 -0700 (PDT)
From: Khalid Ali <khaliidcaliy@gmail.com>
X-Google-Original-From: Khalid Ali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: Khalid Ali <khaliidcaliy@gmail.com>
Subject: [RESEND PATCH] UEFI: Fix several memory leaks of UEFI handles
Date: Thu, 29 May 2025 16:17:06 +0000
Message-ID: <20250529161715.991-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wm1-x334.google.com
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

Rml4IHBvc3NpYmxlIGFuZCBhYnNvbHV0ZSBtZW1vcnkgbGVha3Mgb2YgImhhbmRsZXMiCnJldHVy
bmVkIGJ5IGdydWJfZWZpX2xvY2F0ZV9oYW5kbGUoKSB1c2luZyBncnViX21hbGxvYygpLgoKU2ln
bmVkLW9mZi1ieTogS2hhbGlkIEFsaSA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KLS0tCiBncnVi
LWNvcmUvY29tbWFuZHMvZWZpL2xzZWZpLmMgfCAxICsKIGdydWItY29yZS9jb21tYW5kcy9lZmkv
dHBtLmMgICB8IDIgKysKIGdydWItY29yZS90ZXJtL2VmaS9zZXJpYWwuYyAgICB8IDQgKystLQog
Z3J1Yi1jb3JlL3ZpZGVvL2VmaV9nb3AuYyAgICAgIHwgMiArLQogNCBmaWxlcyBjaGFuZ2VkLCA2
IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL2VmaS9sc2VmaS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCmluZGV4
IDdiODMxNmQ0MS4uZjRjMTAzOTJkIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvZWZp
L2xzZWZpLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCkBAIC0xMjksNiAr
MTI5LDcgQEAgZ3J1Yl9jbWRfbHNlZmkgKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9f
ICgodW51c2VkKSksCiAKICAgICB9CiAKKyAgZ3J1Yl9mcmVlIChoYW5kbGVzKTsKICAgcmV0dXJu
IDA7CiB9CiAKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9lZmkvdHBtLmMgYi9ncnVi
LWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jCmluZGV4IGNiYWM2OTg2Ni4uY2IzOWI3YmJhIDEwMDY0
NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jCisrKyBiL2dydWItY29yZS9jb21t
YW5kcy9lZmkvdHBtLmMKQEAgLTExMiw2ICsxMTIsNyBAQCBncnViX3RwbV9oYW5kbGVfZmluZCAo
Z3J1Yl9lZmlfaGFuZGxlX3QgKnRwbV9oYW5kbGUsCiAgICAgICBncnViX3RwbV92ZXJzaW9uID0g
MTsKICAgICAgICpwcm90b2NvbF92ZXJzaW9uID0gMTsKICAgICAgIGdydWJfZHByaW50ZiAoInRw
bSIsICJUUE0gaGFuZGxlIEZvdW5kLCB2ZXJzaW9uOiAxXG4iKTsKKyAgICAgIGdydWJfZnJlZSAo
aGFuZGxlcyk7CiAgICAgICByZXR1cm4gMTsKICAgICB9CiAKQEAgLTEyNCw2ICsxMjUsNyBAQCBn
cnViX3RwbV9oYW5kbGVfZmluZCAoZ3J1Yl9lZmlfaGFuZGxlX3QgKnRwbV9oYW5kbGUsCiAgICAg
ICBncnViX3RwbV92ZXJzaW9uID0gMjsKICAgICAgICpwcm90b2NvbF92ZXJzaW9uID0gMjsKICAg
ICAgIGdydWJfZHByaW50ZiAoInRwbSIsICJUUE0gaGFuZGxlIEZvdW5kLCB2ZXJzaW9uOiAyXG4i
KTsKKyAgICAgIGdydWJfZnJlZSAoaGFuZGxlcyk7CiAgICAgICByZXR1cm4gMTsKICAgICB9CiAK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS90ZXJtL2VmaS9zZXJpYWwuYyBiL2dydWItY29yZS90ZXJt
L2VmaS9zZXJpYWwuYwppbmRleCA1ZGZkMmQ4NmMuLmU0MDliOGQ1ZSAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL3Rlcm0vZWZpL3NlcmlhbC5jCisrKyBiL2dydWItY29yZS90ZXJtL2VmaS9zZXJpYWwu
YwpAQCAtMTY5LDEzICsxNjksMTMgQEAgZ3J1Yl9lZmlzZXJpYWxfaW5pdCAodm9pZCkKIAogICAg
ICAgcG9ydCA9IGdydWJfemFsbG9jIChzaXplb2YgKCpwb3J0KSk7CiAgICAgICBpZiAoIXBvcnQp
Ci0JcmV0dXJuOworCWJyZWFrOwogCiAgICAgICBwb3J0LT5uYW1lID0gZ3J1Yl9tYWxsb2MgKHNp
emVvZiAoImVmaVhYWFhYWFhYWFhYWFhYWFhYWFhYIikpOwogICAgICAgaWYgKCFwb3J0LT5uYW1l
KQogCXsKIAkgIGdydWJfZnJlZSAocG9ydCk7Ci0JICByZXR1cm47CisJICBicmVhazsKIAl9CiAg
ICAgICBncnViX3NucHJpbnRmIChwb3J0LT5uYW1lLCBzaXplb2YgKCJlZmlYWFhYWFhYWFhYWFhY
WFhYWFhYWCIpLAogCQkgICAgICJlZmklZCIsIG51bV9zZXJpYWwrKyk7CmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvdmlkZW8vZWZpX2dvcC5jIGIvZ3J1Yi1jb3JlL3ZpZGVvL2VmaV9nb3AuYwppbmRl
eCA5NDUyZjVlNTguLjFhZDJlNzA5ZCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL3ZpZGVvL2VmaV9n
b3AuYworKysgYi9ncnViLWNvcmUvdmlkZW8vZWZpX2dvcC5jCkBAIC05NCw3ICs5NCw3IEBAIGNo
ZWNrX3Byb3RvY29sICh2b2lkKQogICBnb3BfaGFuZGxlID0gMDsKIAogICBncnViX2RwcmludGYg
KCJ2aWRlbyIsICJHT1A6IG5vIHVzYWJsZSBtb2RlXG4iKTsKLQorICBncnViX2ZyZWUgKGhhbmRs
ZXMpOwogICByZXR1cm4gMDsKIH0KIAotLSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
