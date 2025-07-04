Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C181DC83F03
	for <grub-devel@archiver.kernel.org>; Fri,  4 Jul 2025 08:39:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uXbxC-0000zt-AY; Fri, 04 Jul 2025 04:39:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uXbx9-0000nr-4E
 for grub-devel@gnu.org; Fri, 04 Jul 2025 04:39:27 -0400
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uXbx7-0004s5-4b
 for grub-devel@gnu.org; Fri, 04 Jul 2025 04:39:26 -0400
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-3a510432236so452753f8f.0
 for <grub-devel@gnu.org>; Fri, 04 Jul 2025 01:39:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1751618361; x=1752223161; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=xsB7MJ89o+8aI/Weayu67ZZccj1lN26NYFMuhq7j/fQ=;
 b=LLFihKH516Dqz+W6f8zBgOX1tJ24pjL7Np2abodFgX2HqdjzRa/WXgJaKGrtAiEg+2
 ve8QfK+whMlrvVQq/flvHK+fccMH33KKZ4Sm7xkkCspDXn9SIlqHAeFK51nYmLlZ6FZS
 J2C6yg4E3zQnsHOXEaupkEk7XfPhA2yrC3+L8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751618361; x=1752223161;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=xsB7MJ89o+8aI/Weayu67ZZccj1lN26NYFMuhq7j/fQ=;
 b=qUvDCMd6kGm5e1ueOYcg6DOjQDVczHqU5o6y/1TyrF6/VSREp+hEICgc6v7620XGLA
 w+C9P2Y0vaeMCriBFnLplktCD3qOmMrtuni/22UNdQoMP1hop0rrEtV3H/IbvLNKCFlJ
 wBByGSvMZW+jM/YuQWi1kI1p6bM6QGhTWbzJWNtXdNJJNRrq8x/AcS6AK9QyXgdk/1Og
 LopmjPz+VjwqBpIh16Ox1iJWHxeZX4JN/KbzZrTXQnfEpFnPQp3un44ixsNQer60VnCH
 wru73m7cUvTb2N0qlY8gtJrm3aEXeqMpDdKtkoo5GYi6SS5ITFioHD4kxDfI9dUHAdh1
 KKWw==
X-Gm-Message-State: AOJu0YzIHIAAcoN3Gy+6l3Y/jWuHNDiVSJv3wtsIi8af3Ekumg+QNVtW
 BLuvw01tHn8GDi3vbEkCP8HqUj1YTpYDjlbOLrzBgNmGPpXs+I3W6jWWD4+upm5Bh5ZytJdtheu
 Soz3BneQ=
X-Gm-Gg: ASbGncsBHc/3J9TOGFYZjF+1j1cYBlC3vcwZhSBNStLUdwgFJJ015txah6quqpHrys3
 zIGPP4ShSL5AZVEcXtBjpkmpTvsez0MKrSPT0fw6ff0HWAr7sO5s9acZAK5BGeT0aMwthROvjvM
 WHFe9AGFtfd+Hlm47QznyiVZzfpVErGoqXd+2oc/BeppXcHCmNybiYhrGJYlIzTy5P641Giid7I
 zXRgOTVi64aXenPKByxtIlMVTwzwDZL7hW62jCj05dCp1nouKTtGsaKv/swxieIzvbO2T7qhkcU
 ztkM/HOXneW51BSxcv4D68qXJuIIcT/BnPxjLEfsTA2Z8UwiQCZBUydLHleFuIZdw7OYhsaHLox
 vMHeV2Z3HsbHjapbQoHGUCMpIpYZhcA==
X-Google-Smtp-Source: AGHT+IGIRvvylLEfYmMX/4DYvgbU0nLzroZou7HoWLv7SZnKUDlyqq5Sagk6QETTHqp8gfOaciQMBw==
X-Received: by 2002:a05:6000:400b:b0:3ab:27f9:e4f with SMTP id
 ffacd0b85a97d-3b497031623mr1188743f8f.35.1751618361469; 
 Fri, 04 Jul 2025 01:39:21 -0700 (PDT)
Received: from localhost.localdomain (253.226.6.51.dyn.plus.net.
 [51.6.226.253]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3b471b9651dsm1920331f8f.65.2025.07.04.01.39.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Jul 2025 01:39:21 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH] arm64/xen: Delete correctly all modules loaded by xen_module
Date: Fri,  4 Jul 2025 09:39:08 +0100
Message-ID: <20250704083912.10665-1-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-wr1-x42e.google.com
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

V2UgbmVlZCB0byB1c2UgRk9SX0xJU1RfRUxFTUVOVFNfU0FGRSBpbnN0ZWFkIG9mIEZPUl9MSVNU
X0VMRU1FTlRTCmFzIHNpbmdsZV9iaW5hcnlfdW5sb2FkLCBjYWxsZWQgZHVyaW5nIHRoZSBsb29w
LCBpcyBjaGFuZ2luZwp0aGUgbGlzdCB1c2luZyBncnViX2xpc3RfcmVtb3ZlLgpHaXZlbiB0aGUg
ZW52aXJvbm1lbnQgcHJvYmFibHkgdGhlIG9sZCBjb2RlIHNpbXBseSBkZWxldGVkIG9ubHkgdGhl
CmZpcnN0IG1vZHVsZSBvbiB0aGUgbGlzdCBub3QgZnJlZWluZyBhbGwgdGhlIG90aGVycy4KClNp
Z25lZC1vZmYtYnk6IEZyZWRpYW5vIFppZ2xpbyA8ZnJlZGlhbm8uemlnbGlvQGNsb3VkLmNvbT4K
LS0tCiBncnViLWNvcmUvbG9hZGVyL2FybTY0L3hlbl9ib290LmMgfCA0ICsrLS0KIDEgZmlsZSBj
aGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5fYm9vdC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9hcm02NC94
ZW5fYm9vdC5jCmluZGV4IDI2ZTE0NzJjOS4uNzMxZjE5MTNhIDEwMDY0NAotLS0gYS9ncnViLWNv
cmUvbG9hZGVyL2FybTY0L3hlbl9ib290LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9hcm02NC94
ZW5fYm9vdC5jCkBAIC0yOTAsOSArMjkwLDkgQEAgc2luZ2xlX2JpbmFyeV91bmxvYWQgKHN0cnVj
dCB4ZW5fYm9vdF9iaW5hcnkgKmJpbmFyeSkKIHN0YXRpYyB2b2lkCiBhbGxfYmluYXJpZXNfdW5s
b2FkICh2b2lkKQogewotICBzdHJ1Y3QgeGVuX2Jvb3RfYmluYXJ5ICpiaW5hcnk7CisgIHN0cnVj
dCB4ZW5fYm9vdF9iaW5hcnkgKmJpbmFyeSwgKm5leHRfYmluYXJ5OwogCi0gIEZPUl9MSVNUX0VM
RU1FTlRTIChiaW5hcnksIG1vZHVsZV9oZWFkKQorICBGT1JfTElTVF9FTEVNRU5UU19TQUZFIChi
aW5hcnksIG5leHRfYmluYXJ5LCBtb2R1bGVfaGVhZCkKICAgewogICAgIHNpbmdsZV9iaW5hcnlf
dW5sb2FkIChiaW5hcnkpOwogICB9Ci0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
