Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 59F50CF58D5
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 19:50:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLoBa-0007Ac-3c; Wed, 19 Nov 2025 14:49:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vLoBY-0007AB-GC
 for grub-devel@gnu.org; Wed, 19 Nov 2025 14:49:48 -0500
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vLoBX-0000Fv-0W
 for grub-devel@gnu.org; Wed, 19 Nov 2025 14:49:48 -0500
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-641677916b5so135369a12.0
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 11:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763581785;
 x=1764186585; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=0BOH/sEkx8yoXBNIBWhx+4fHbdeL11ouYwPMbZmxkkU=;
 b=E2CqY1hb3ZyhIYR7lLMP7agr4Zyt51Ekrj1+8F4b8exywG/nLJ/urD73lHPCLy8yL8
 F/+1+Mqu9py3uIOQQ0axW6pkuBWIZixKxSjaUtaw1V7wTmuG4gLBvt0Ui6EkIJtrHEg7
 39Log+8ujh7++GpEYV9JaJuY1AlK2xjyQ6r95YE+Qo7wxEHfqt8J/P+KmLOufPY9cDZh
 jfmKlAprrMWQFYdCDS093l0s3baY02dPehsy6PuGyeVy8ecHX3lthbG0YH8I8rCNVLTb
 PztT5BVQm/G6p7lAeEW/9CKQshcMZp6ckshQXUyFgRNsMR2FBmFRNwFpkmFPm6UOIccm
 yPbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763581785; x=1764186585;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=0BOH/sEkx8yoXBNIBWhx+4fHbdeL11ouYwPMbZmxkkU=;
 b=qtHJ6fmugNfGDTuQ0709Rs4EfBz3bqu6k12orZsKNJtn2kKTBOYexjrXHKe/h0g9rX
 Tgdexgl17l4430/yZ6Yj98RrHxQQ34IvYom8N7tno4DrqjrmBwD/AahxIeWblFlpZ9si
 wxMW+JFSDjLEW5QmElrTSuRcgbyWrwXJBnBQLOGagR6YbMNf19ey9iXi8/F2zvQ7p4/r
 YFlZRmT0Ixvrz8Nruu29pykN7T6OQdzBBvFYlkfBp+cK6sSGPmMcDdplEU/lX1kdbWNZ
 9ogdYuu1Jv6e4VyI9OwsiWYGjesQLtg52Ak6UgmKNgAVgiruC6VWYJFnQhYINC1Qp9hM
 QJRA==
X-Gm-Message-State: AOJu0YyDLfZZP0R9XKbaAgvgKB3A4BlIy6EhaIfo04VRwmRa84gy/50l
 t1ApIX/MqBD1qIqzlEuWM0riV5iDRH5Z03OquTK/Z3AkmL1L9s/eBhgNx3GrN8gpcQ2KhYqOLLx
 gg6/KJQ==
X-Gm-Gg: ASbGncvgg4b45liSEb0GzCp7dgqZATlqwxS7CatP23653NEF/9LaRqLA8fWBVZ6awdr
 lXz0NXK7Udv0ltSLen6BTc5+1Kljsb9S57/b6w69yia6CaS+AtcNBfd/eM9USneBysDS6DUtMxN
 M1bu3wa2LVqpFGKXtQqEBKFN2VoWJt1GZlSsd6hYhUZnuMX4/BI/fo2wU6NJIvOx4xEGGpQ4RnH
 sPfIc3vp+qusvfeRRTA14rgcoIGpwWL1BhAA7N3fb9n06QwEvGqayEZK9rYnloErOcgnWNPCaeM
 bJAoDxu4GNB3Ij0n3HXcJFbpLKwghCAmwWzEvTLuTht0I83N6Bi3RvIFAIhYagnrgEoViXtEBTn
 Fc4x5I/N1igunh1G+sW2U4LqNqoO1BGv7cMrrC4SS3rIJWQxJwy9WYBqIHgCFZ57HGaUG2ywQBH
 gHoV80kvlRpUHxMqE2Aueo4Sf/NayxnQq2a3RVIQy5WqRRiwt8F+3nzhyA
X-Google-Smtp-Source: AGHT+IEmbp39YYEon74xAelhNCKNzcna3MPB19i6xykmdbfpWF70KABVFg7Znl+TyF3lPJQUhjOB0w==
X-Received: by 2002:a05:6402:2355:b0:634:5381:530b with SMTP id
 4fb4d7f45d1cf-645363dfd4dmr522106a12.13.1763581785473; 
 Wed, 19 Nov 2025 11:49:45 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-645363c56a4sm358343a12.15.2025.11.19.11.49.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Nov 2025 11:49:45 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Mike Gilbert <floppym@gentoo.org>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 3/4] bootstrap: Condense and simplify LINGUAS generation
Date: Wed, 19 Nov 2025 13:49:20 -0600
Message-Id: <3678bd68c4b69a0936f2f29003736240a7efca27.1763581254.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1763581254.git.development@efficientek.com>
References: <cover.1763581254.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52e;
 envelope-from=development@efficientek.com; helo=mail-ed1-x52e.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

UmVtb3ZlIHVubmVjZXNzYXJ5IHN1YnNoZWxscy4gTG9vcCBvdmVyIGF1dG9nZW5lcmF0ZWQgcG8g
ZmlsZXMgb25seSBvbmNlLgpVc2UgZXhpc3RpbmcgTElOR1VBUyBjcmVhdGVkIGJ5IGJvb3RzdHJh
cCBpbnN0ZWFkIG9mIGZpbmRpbmcgcG8gZmlsZXMKYWdhaW4uCgpTaWduZWQtb2ZmLWJ5OiBHbGVu
biBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIGJvb3RzdHJhcC5j
b25mIHwgMjMgKysrKysrKysrKystLS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNl
cnRpb25zKCspLCAxMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ib290c3RyYXAuY29uZiBi
L2Jvb3RzdHJhcC5jb25mCmluZGV4IDc5ZDQyNDhjODRhYS4uNDBlMGIwY2Y0N2JiIDEwMDY0NAot
LS0gYS9ib290c3RyYXAuY29uZgorKysgYi9ib290c3RyYXAuY29uZgpAQCAtMTEzLDE3ICsxMTMs
MTYgQEAgYm9vdHN0cmFwX2VwaWxvZ3VlICgpIHsKICAgICAjIGxhbmd1YWdlcy4KICAgICBhdXRv
Z2VuZXJhdGVkPSJlbkBxdW90IGVuQGhlYnJldyBkZUBoZWJyZXcgZW5AY3lyaWxsaWMgZW5AZ3Jl
ZWsgZW5AYXJhYmljIGVuQHBpZ2xhdGluIGRlX0NIIgogCi0gICAgZm9yIHggaW4gJGF1dG9nZW5l
cmF0ZWQ7IGRvCi0gICAgICBybSAtZiAicG8vJHgucG8iOwotICAgIGRvbmUKLQotICAgICgKLSAg
ICAgICgKLSAgICAgICAgY2QgcG8gJiYgbHMgKi5wb3wgY3V0IC1kLiAtZjEKLSAgICAgICAgZm9y
IHggaW4gJGF1dG9nZW5lcmF0ZWQ7IGRvCi0gICAgICAgICAgICBlY2hvICIkeCI7Ci0gICAgICAg
IGRvbmUKLSAgICAgICkgfCBzb3J0IHwgdW5pcSB8IHhhcmdzCi0gICAgKSA+cG8vTElOR1VBUwor
ICAgIHsKKyAgICAgICMgTk9URTogeGFyZ3MgaGFzIG5vIFBPU0lYIGNvbXBsaWFudCB3YXkgdG8g
YXZvaWQgcnVubmluZyB0aGUgcHJvZ3JhbQorICAgICAgIyBnaXZlbiBhcyBhbiBhcmd1bWVudCB3
aGVuIHRoZXJlIGFyZSBubyBpbnB1dCBsaW5lcy4gU28gZW5zdXJlIHRoYXQKKyAgICAgICMgYmFz
ZW5hbWUgaXMgYWx3YXlzIHJ1biB3aXRoIGF0IGxlYXN0IG9uZSBhcmd1bWVudCwgdGhlIGVtcHR5
IHN0cmluZywKKyAgICAgICMgYW5kIGlnbm9yZSB0aGUgZmlyc3QgbGluZSBvZiBvdXRwdXQuCisg
ICAgICBscyBwby8qLnBvIHwgeGFyZ3MgLUwgMTAwIGJhc2VuYW1lIC1zIC5wbyAtYSAiIiB8IHRh
aWwgLW4gKzIKKyAgICAgIGZvciB4IGluICRhdXRvZ2VuZXJhdGVkOyBkbworICAgICAgICBybSAt
ZiAicG8vJHgucG8iCisgICAgICAgIGVjaG8gIiR4IgorICAgICAgZG9uZQorICAgIH0gfCBzb3J0
IHwgdW5pcSB8IHhhcmdzID5wby9MSU5HVUFTCiAgIGZpCiB9Ci0tIAoyLjM0LjEKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
