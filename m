Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B7C8EC25B74
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 19:35:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7gsb-0003CW-8M; Thu, 16 May 2024 15:35:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7gsZ-0003C0-Br
 for grub-devel@gnu.org; Thu, 16 May 2024 15:35:03 -0400
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7gsU-0007XK-KX
 for grub-devel@gnu.org; Thu, 16 May 2024 15:34:59 -0400
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-5751237a79bso476316a12.2
 for <grub-devel@gnu.org>; Thu, 16 May 2024 12:34:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715888097; x=1716492897; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=EG63+UsyKbf/eY3W9JFpCaZInRpLzav8zh/cLehpZR8=;
 b=E/llR5jvDz84ph+6aP9+oDYGxNiE2Hvj0nEw2oYAm+aimLhQYYfqYNN2F//CPr9Dik
 3FEDb+qwAYsbEM6Z++eXAD9OO6VcArY28QFZIxa2ONEQZ6+58BP11xxCDOS6iiUPfaF8
 GIRAVi5mY+dgfhNGwbh0bQ/y4MIjfxu/UUmQ6U+7b5fAk3ZABTf7RQIxFvqUCvPm399p
 19sgur3UdATpP/yjQVv1pTh0dRPlvprxULxO8MINvaA7mwJbueriYnGoOU08pwvbSAyQ
 1V0FW3Ud11waaQ4edphuO0Rv39RBvB6bEOslV18be0EmeCNYr5N5vOiOVQORzFvmO8tc
 DInQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715888097; x=1716492897;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=EG63+UsyKbf/eY3W9JFpCaZInRpLzav8zh/cLehpZR8=;
 b=d25Wae8HZeYyRFfATJ5Rm1h0RS4rfOgVkV5zborRRgnGgmVGzwe4kPTFybdqovAX3k
 TbmQkavbLBWU24u777V3YyqvddZMCEPzkdtbN3zb9VIHa6/TYBBprq/Yy11XSLxCozJD
 DwHuY28wPT2BHO4DUuDpXNVZvlZKKtZXmHoZ59ng4xiVXIxnAxb26qDx4KEmaFD5IUSE
 YkwsKtsN2s3pquYDjrZPoeegYtrVgW29q0rMimZT9/Zz/0pjdZh5hgiZtVx46XcHR74Z
 R/Tli1YT76k9hVHYI3SNxWIgcJmVq5VUYroXpgmOuwZFaGATjIwYq75zhQVQ3r9TOuZU
 i1bg==
X-Gm-Message-State: AOJu0YykOrZlESD42YqGrQ7qI9eVePWPcNvVuxXkm1jhhD9T1jpkNhCQ
 4t+cD0gnesr81mjbqvwcLgBMidXLt1JFnvMaFkIZan3owTdX40qIDeTUDrOc
X-Google-Smtp-Source: AGHT+IF5sXWh+8iiYx0DoiJnKUio9VCu3uzCsmLT4PZdRiiyWUgq+1K24LBEjkvz7KTKXj4tAmr/uw==
X-Received: by 2002:a50:9505:0:b0:572:6846:b899 with SMTP id
 4fb4d7f45d1cf-5734d6b407dmr12728385a12.41.1715888096603; 
 Thu, 16 May 2024 12:34:56 -0700 (PDT)
Received: from localhost ([5.253.206.60]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-5733c322dc2sm10937405a12.88.2024.05.16.12.34.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 May 2024 12:34:56 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 2/3] Don't attempt to do terminal functions on non-functional
 gfxterm
Date: Thu, 16 May 2024 22:34:43 +0300
Message-Id: <20240516193444.4750-2-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240516193444.4750-1-phcoder@gmail.com>
References: <20240516193444.4750-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52c;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x52c.google.com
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

QXR0ZW1wdGluZyB0byBkbyBhbnl0aGluZyBlYXNpbHkgbGVhZHMgdG8gYSBjcmFzaAoKU2lnbmVk
LW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogZ3J1
Yi1jb3JlL3Rlcm0vZ2Z4dGVybS5jIHwgMTIgKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwg
MTIgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS90ZXJtL2dmeHRlcm0uYyBi
L2dydWItY29yZS90ZXJtL2dmeHRlcm0uYwppbmRleCBlODczNGEzODguLjY1MTNhNTI5YiAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL3Rlcm0vZ2Z4dGVybS5jCisrKyBiL2dydWItY29yZS90ZXJtL2dm
eHRlcm0uYwpAQCAtMTAzOCw2ICsxMDM4LDkgQEAgc3RhdGljIHZvaWQKIGdydWJfZ2Z4dGVybV9n
b3RveHkgKHN0cnVjdCBncnViX3Rlcm1fb3V0cHV0ICp0ZXJtIF9fYXR0cmlidXRlX18gKCh1bnVz
ZWQpKSwKIAkJICAgICBzdHJ1Y3QgZ3J1Yl90ZXJtX2Nvb3JkaW5hdGUgcG9zKQogeworICBpZiAo
IXZpcnR1YWxfc2NyZWVuLmZ1bmN0aW9uYWwpCisgICAgcmV0dXJuOworCiAgIGlmIChwb3MueCA+
PSB2aXJ0dWFsX3NjcmVlbi5jb2x1bW5zKQogICAgIHBvcy54ID0gdmlydHVhbF9zY3JlZW4uY29s
dW1ucyAtIDE7CiAKQEAgLTEwNzIsNiArMTA3NSw5IEBAIGdydWJfZ2Z4dGVybV9jbHMgKHN0cnVj
dCBncnViX3Rlcm1fb3V0cHV0ICp0ZXJtKQogewogICBncnViX3ZpZGVvX2NvbG9yX3QgY29sb3I7
CiAKKyAgaWYgKCF2aXJ0dWFsX3NjcmVlbi5mdW5jdGlvbmFsKQorICAgIHJldHVybjsKKwogICAv
KiBDbGVhciB2aXJ0dWFsIHNjcmVlbi4gICovCiAgIGdydWJfdmlydHVhbF9zY3JlZW5fY2xzICh0
ZXJtKTsKIApAQCAtMTExOCw2ICsxMTI0LDkgQEAgc3RhdGljIHZvaWQKIGdydWJfZ2Z4dGVybV9z
ZXRjdXJzb3IgKHN0cnVjdCBncnViX3Rlcm1fb3V0cHV0ICp0ZXJtIF9fYXR0cmlidXRlX18gKCh1
bnVzZWQpKSwKIAkJCWludCBvbikKIHsKKyAgaWYgKCF2aXJ0dWFsX3NjcmVlbi5mdW5jdGlvbmFs
KQorICAgIHJldHVybjsKKwogICBpZiAodmlydHVhbF9zY3JlZW4uY3Vyc29yX3N0YXRlICE9IG9u
KQogICAgIHsKICAgICAgIGlmICh2aXJ0dWFsX3NjcmVlbi5jdXJzb3Jfc3RhdGUpCkBAIC0xMTMy
LDYgKzExNDEsOSBAQCBncnViX2dmeHRlcm1fc2V0Y3Vyc29yIChzdHJ1Y3QgZ3J1Yl90ZXJtX291
dHB1dCAqdGVybSBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiBzdGF0aWMgdm9pZAogZ3J1Yl9n
Znh0ZXJtX3JlZnJlc2ggKHN0cnVjdCBncnViX3Rlcm1fb3V0cHV0ICp0ZXJtIF9fYXR0cmlidXRl
X18gKCh1bnVzZWQpKSkKIHsKKyAgaWYgKCF2aXJ0dWFsX3NjcmVlbi5mdW5jdGlvbmFsKQorICAg
IHJldHVybjsKKwogICByZWFsX3Njcm9sbCAoKTsKIAogICAvKiBSZWRyYXcgb25seSBjaGFuZ2Vk
IHJlZ2lvbnMuICAqLwotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
