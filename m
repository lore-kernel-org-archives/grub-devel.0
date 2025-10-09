Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C86D8CCD188
	for <grub-devel@archiver.kernel.org>; Thu,  9 Oct 2025 07:20:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v6kvm-0007lv-6q; Thu, 09 Oct 2025 03:19:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kvj-0007lC-SZ
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:15 -0400
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kva-0000LT-4w
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:15 -0400
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-61cc281171cso1200201a12.0
 for <grub-devel@gnu.org>; Thu, 09 Oct 2025 00:19:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759994342; x=1760599142; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=QHiN1C7l4dG0Eq87cStDnjuuFcvA5lk3UmGFwqnLn80=;
 b=B1mJavjvyWJAlI/xDAH+ODOim76+Xn4Sxvotdl3SPXSwMcnE5rlKt9oiHetEFZR7Kx
 ocWrf37+cCu//+wX8QRmTNUJFyeeUDw5NWjWPpSkQKwpg1rr5gLGNvsHUpHXOj8xD8gU
 ugjI4iQUpC8a2a8m/UyyzeTv2Pal+aKcGnoG3jZ+raH0piYIJgUyG/rsfXGL3tJKa0PX
 Xz/eiCVvNc5WR2OYYpyLNmxsh90jAARSTWlA1qEa80e/+gA5jElh+lyR75u+VwtFPKph
 CORuWdZZgaFpvDfzZaEelYxcHrC+Yv56h34QdnXqyCwyO1peQD5BqST9gutSMLQkOjij
 9/aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759994342; x=1760599142;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=QHiN1C7l4dG0Eq87cStDnjuuFcvA5lk3UmGFwqnLn80=;
 b=Xwz7nTB+vQAL1DVuXT6Ug5o1JyXAv8HJkGf8Ir5NvUB+xDI5DKRktCaSu+W4LyX1cj
 xFnrk7EUp+wsj1ZFv11GQBmJTXsQ6OI+NpeIRMEnk7PdMbL1N3R/3CF9sX7OYOI2D+u8
 LGJjeNM2Owvropl9+GmC4Z+qqE5tgx7KZUF0v4hnDD80uzgeKa2XGHTnQrtfHpG7Id0r
 jgM/6mhV3iUVvNda9m53a9Xdo+2rWWIAaIm3gA2r+k/MQ7aRJRnLuX7Lf8W5EEcVVDfR
 mM7YeMxJO37NyZnoE6Q6HLcXGQlFtNKZU09d5/Sm82OwdJrk937bzY0SiXBGUFKFwCOQ
 Q7yg==
X-Gm-Message-State: AOJu0YzSFaZ+cYUfDhSPPwQu1Xudww4RT0Z2M5zRkJZiqoFEO6yVYbQ7
 1Lm6L+wlLcMrDcvGZ2vftGcKZNInpH4I0731pNE+6JDTI8jYUBXRn9PyzK0JQES0k5EOm4vZwUe
 LAEtO
X-Gm-Gg: ASbGncthV+nXY9r0SLwB8PLSLtBl6DnBN+JBTXvnRFdD4+dSuol9NSOD0Uz9guhDWGY
 Jz2zd5eFO+Cq2E0jmuoZ31otWm8d3IzFoWrMblwqKjwyK/jN8GGF/JnuD6vHaGU5m7fhKr3GgEn
 JzTVyO9qIHmAXq9yIhOilbPXhaVcqRotdmtT8ScN7v5G3cs80344r5u6HUmQb6GdOy1M1RI1SLx
 Ujr77pfHzv54nKw4WFFThwhuum97gWP06ll9Ilxq04fqk2oP2SG82Qf0h4GJ37xPTpBUbDzM8UA
 x1BBwPUrqkxLosRacIQrsLW5i4tnUvyZB3yz0HQ2Ay3Pv9bV+QVo2sChPCkMNnfo3ENFwP27Jhu
 b20jAePHLe/211eWmrJUJ4XN5HZVxpsA4CuEz+vhvJ2Xu/qe+E+WZKR+MC8Ls+BsMzF49A4Iip8
 R3SNH/YlWhXBifCqjFq4fMS5xq6QdjwQkQRXrBh0c=
X-Google-Smtp-Source: AGHT+IFf+xROkFfgcWV8Gcr4UbbqElryxhwtIR3718zpwahg8c3EUVShqXfO1VQInkCFEiwpKz27rw==
X-Received: by 2002:a17:907:9612:b0:b41:b0c4:e74c with SMTP id
 a640c23a62f3a-b50ac0cc075mr675178866b.33.1759994342401; 
 Thu, 09 Oct 2025 00:19:02 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-b341-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:b341:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 a640c23a62f3a-b486970b0c7sm1905573566b.57.2025.10.09.00.19.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 09 Oct 2025 00:19:01 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 02/12] tests: add z modifier printf tests
Date: Thu,  9 Oct 2025 15:18:35 +0800
Message-ID: <20251009071845.318828-3-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251009071845.318828-1-mchang@suse.com>
References: <20251009071845.318828-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::533;
 envelope-from=mchang@suse.com; helo=mail-ed1-x533.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkIHVuaXQgdGVzdHMgZm9yICV6ZCwgJXp1IGFuZCAlenggdG8gdmVyaWZ5IHNpemVfdCBhbmQg
c3NpemVfdApmb3JtYXR0aW5nIG1hdGNoZXMgc3lzdGVtIHNucHJpbnRmLgoKU2lnbmVkLW9mZi1i
eTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgotLS0KIHRlc3RzL3ByaW50Zl91bml0
X3Rlc3QuYyB8IDEwICsrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCsp
CgpkaWZmIC0tZ2l0IGEvdGVzdHMvcHJpbnRmX3VuaXRfdGVzdC5jIGIvdGVzdHMvcHJpbnRmX3Vu
aXRfdGVzdC5jCmluZGV4IDA5OGMyOWZkOS4uZjJkZTE4N2IwIDEwMDY0NAotLS0gYS90ZXN0cy9w
cmludGZfdW5pdF90ZXN0LmMKKysrIGIvdGVzdHMvcHJpbnRmX3VuaXRfdGVzdC5jCkBAIC0yMCw2
ICsyMCw3IEBACiAjaW5jbHVkZSA8c3RyaW5nLmg+CiAjaW5jbHVkZSA8Z3J1Yi90ZXN0Lmg+CiAj
aW5jbHVkZSA8Z3J1Yi9taXNjLmg+CisjaW5jbHVkZSA8c3RkaW50Lmg+CiAKICNkZWZpbmUgTVNH
ICJwcmludGYgdGVzdCBmYWlsZWQ6ICVzLCAlcyIsIHJlYWwsIGV4cGVjdGVkCiAKQEAgLTczLDYg
Kzc0LDE1IEBAIHByaW50Zl90ZXN0ICh2b2lkKQogICBncnViX3NucHJpbnRmIChyZWFsLCBzaXpl
b2YgKHJlYWwpLCAiJSUwJWRkICIsIDEpOwogICBzbnByaW50ZiAoZXhwZWN0ZWQsIHNpemVvZiAo
ZXhwZWN0ZWQpLCAiJSUwJWRkICIsIDEpOwogICBncnViX3Rlc3RfYXNzZXJ0IChzdHJjbXAgKHJl
YWwsIGV4cGVjdGVkKSA9PSAwLCBNU0cpOworICBncnViX3NucHJpbnRmIChyZWFsLCBzaXplb2Yg
KHJlYWwpLCAiJXpkICV6ZCAlemQiLCAoc3NpemVfdCkgLTEsIChzc2l6ZV90KSAoU0laRV9NQVgg
Pj4gMSksIChzc2l6ZV90KSA0Mik7CisgIHNucHJpbnRmIChleHBlY3RlZCwgc2l6ZW9mIChleHBl
Y3RlZCksICIlemQgJXpkICV6ZCIsIChzc2l6ZV90KSAtMSwgKHNzaXplX3QpIChTSVpFX01BWCA+
PiAxKSwgKHNzaXplX3QpIDQyKTsKKyAgZ3J1Yl90ZXN0X2Fzc2VydCAoc3RyY21wIChyZWFsLCBl
eHBlY3RlZCkgPT0gMCwgTVNHKTsKKyAgZ3J1Yl9zbnByaW50ZiAocmVhbCwgc2l6ZW9mIChyZWFs
KSwgIiV6dSAlenUgJXp1IiwgKHNpemVfdCkgMCwgKHNpemVfdCkgU0laRV9NQVgsIChzaXplX3Qp
IDQyKTsKKyAgc25wcmludGYgKGV4cGVjdGVkLCBzaXplb2YgKGV4cGVjdGVkKSwgIiV6dSAlenUg
JXp1IiwgKHNpemVfdCkgMCwgKHNpemVfdCkgU0laRV9NQVgsIChzaXplX3QpIDQyKTsKKyAgZ3J1
Yl90ZXN0X2Fzc2VydCAoc3RyY21wIChyZWFsLCBleHBlY3RlZCkgPT0gMCwgTVNHKTsKKyAgZ3J1
Yl9zbnByaW50ZiAocmVhbCwgc2l6ZW9mIChyZWFsKSwgIiV6eCAlenggJXp4IiwgKHNzaXplX3Qp
IChTSVpFX01BWCA+PiAxKSwgKHNpemVfdCkgU0laRV9NQVgsIChzaXplX3QpIDB4ZGVhZGJlZWZV
KTsKKyAgc25wcmludGYgKGV4cGVjdGVkLCBzaXplb2YgKGV4cGVjdGVkKSwgIiV6eCAlenggJXp4
IiwgKHNzaXplX3QpIChTSVpFX01BWCA+PiAxKSwgKHNpemVfdCkgU0laRV9NQVgsIChzaXplX3Qp
IDB4ZGVhZGJlZWZVKTsKKyAgZ3J1Yl90ZXN0X2Fzc2VydCAoc3RyY21wIChyZWFsLCBleHBlY3Rl
ZCkgPT0gMCwgTVNHKTsKIH0KIAogR1JVQl9VTklUX1RFU1QgKCJwcmludGZfdW5pdF90ZXN0Iiwg
cHJpbnRmX3Rlc3QpOwotLSAKMi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
