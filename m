Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 38086C8303D
	for <grub-devel@archiver.kernel.org>; Fri,  4 Jul 2025 14:07:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uXh3k-0006V5-KY; Fri, 04 Jul 2025 10:06:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uXh3b-0006I5-07
 for grub-devel@gnu.org; Fri, 04 Jul 2025 10:06:29 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uXh3Z-0002Fy-9O
 for grub-devel@gnu.org; Fri, 04 Jul 2025 10:06:26 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-454b1d0a115so3175895e9.2
 for <grub-devel@gnu.org>; Fri, 04 Jul 2025 07:06:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1751637983; x=1752242783; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=37jU8v4V1FT7f43jpm0x5PbKPY/YtUdB+RoxOqVDOeM=;
 b=kgi3mVIy0ZWlC0ndgJVf2JopmP+nBxPnk956sKn2/nyQabCMl4JGMMEMpJpJrlW/EB
 srMaR3mXErm8+3YrUYd0o39i4TwEOCFYTGHj7v9D/D/gxZQrmCWyHziR8KW34CL30ehz
 nzVN9vziBFcJOySP9k4Eki2L8bieLs3en9NVY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751637983; x=1752242783;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=37jU8v4V1FT7f43jpm0x5PbKPY/YtUdB+RoxOqVDOeM=;
 b=hrO8CcI7KlATeKBKPZncKxxTSO+BV5Amz1XMiwGp2G4BxAQOqLgDVv7tkaQi1LSquU
 iGYL/wJCj1yE4Dt0TPwVrV4RdAKSi8dm2B2eAKM35cObGeUWbnioF3Et23SqlGxqp67y
 zdoSR3BZdiB+LTJ9j4C4uTneGKctpUzl/SZ6VKRDuyR35r2udyyie+jMbnZoLmcTWFaZ
 t4ivQq2Gjx/AwjSuU71c2YmghZdubTcqt5Q0g1CIIlO5KoJtzoR3n3XhelVmbVXAC9sf
 07x/Ugdtpi64zOptPkRwPQnTn/bRmtQ499oYvd8ILO/24YwBMpZvm+nluCHmdz0VLv0w
 lNRg==
X-Gm-Message-State: AOJu0YxJVy4JfBpnh0liYZOGOaSQUTaoE9c5apGQWKTs2gZNbRBiDsX8
 IOB91vNxr0mLQJ7GUCwM/q4MYL66sfpgQ9MScvpjQhC8JDGO7QvtH38lPpq6LioCcJW1TetheJX
 Ea5MNXMnWCQ==
X-Gm-Gg: ASbGncst9RTWZSI95OgxKcb2ecfrJlmJZgafJYj0nIIoSLTYr6075xplSm6WhP54kX7
 jtbfWajF8nQ60THOwvoVssnyHEdNxk+4QQGhTYr9KfQ8UjG6b1t70xdZbtz1ZLn4B72k0R3aNUH
 VCNtx6NSYNH+HytCJHiy9+u+IyGhlHrF8sJDljQ6WwqYh8K643SoVeKDqF7I++iYfLZ/KrvMeKJ
 mtQhgyXm7MPpIZpSvgUhdjAcxW14vjrBGraJe81xYwdSkK1UBCLYu2fQXTRkEyMyYevfVfQtAi6
 Zx2z25oMbHn2auL2x7IVmw6/DAlG1sIyU2xbZNMYPOjA+4ED99HPsXA7+stn1fzX+J7FBwOWtzG
 jIpLHzlzxia2gUNvoTiBTfNIWM4OB2Q==
X-Google-Smtp-Source: AGHT+IGakqLlN0VqL28aLFi702VJWqDA2luocLmKqgFo+/z0ZprAAPCtrKBWKapniMTWUlkq39gEWQ==
X-Received: by 2002:a05:6000:41f8:b0:3a5:8a68:b81b with SMTP id
 ffacd0b85a97d-3b49703e3c0mr1989248f8f.44.1751637982362; 
 Fri, 04 Jul 2025 07:06:22 -0700 (PDT)
Received: from localhost.localdomain (253.226.6.51.dyn.plus.net.
 [51.6.226.253]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3b47030ba29sm2553761f8f.2.2025.07.04.07.06.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Jul 2025 07:06:21 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH] arm64/xen: Consider alignment calling
 grub_arch_efi_linux_boot_image
Date: Fri,  4 Jul 2025 15:06:16 +0100
Message-ID: <20250704140619.352303-1-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-wm1-x332.google.com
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

VGhlIFhlbiBpbWFnZSBpcyBsb2FkZWQgYWxpZ25tZW50LCBub3QgYWx3YXlzIGF0ICJzdGFydCIu
CgpTaWduZWQtb2ZmLWJ5OiBGcmVkaWFubyBaaWdsaW8gPGZyZWRpYW5vLnppZ2xpb0BjbG91ZC5j
b20+Ci0tLQogZ3J1Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5fYm9vdC5jIHwgMTAgKysrKysrKy0t
LQogMSBmaWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYg
LS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2FybTY0L3hlbl9ib290LmMgYi9ncnViLWNvcmUvbG9h
ZGVyL2FybTY0L3hlbl9ib290LmMKaW5kZXggOGRiMWQ5ZGIwLi4yNmZmZDk3OTQgMTAwNjQ0Ci0t
LSBhL2dydWItY29yZS9sb2FkZXIvYXJtNjQveGVuX2Jvb3QuYworKysgYi9ncnViLWNvcmUvbG9h
ZGVyL2FybTY0L3hlbl9ib290LmMKQEAgLTI0NywxMyArMjQ3LDE3IEBAIGZhaWw6CiBzdGF0aWMg
Z3J1Yl9lcnJfdAogeGVuX2Jvb3QgKHZvaWQpCiB7CisgIGdydWJfYWRkcl90IHN0YXJ0OworCiAg
IGdydWJfZXJyX3QgZXJyID0gZmluYWxpemVfcGFyYW1zX3hlbl9ib290ICgpOwogICBpZiAoZXJy
KQogICAgIHJldHVybiBlcnI7CiAKLSAgcmV0dXJuIGdydWJfYXJjaF9lZmlfbGludXhfYm9vdF9p
bWFnZSAoeGVuX2h5cGVydmlzb3ItPnN0YXJ0LAotCQkJCQkgIHhlbl9oeXBlcnZpc29yLT5zaXpl
LAotCQkJCQkgIHhlbl9oeXBlcnZpc29yLT5jbWRsaW5lKTsKKyAgc3RhcnQgPSB4ZW5fYm9vdF9h
ZGRyZXNzX2FsaWduICh4ZW5faHlwZXJ2aXNvci0+c3RhcnQsCisJCQkJICB4ZW5faHlwZXJ2aXNv
ci0+YWxpZ24pOworICByZXR1cm4gZ3J1Yl9hcmNoX2VmaV9saW51eF9ib290X2ltYWdlIChzdGFy
dCwKKwkJCQkJIHhlbl9oeXBlcnZpc29yLT5zaXplLAorCQkJCQkgeGVuX2h5cGVydmlzb3ItPmNt
ZGxpbmUpOwogfQogCiBzdGF0aWMgdm9pZAotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
