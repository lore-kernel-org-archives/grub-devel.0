Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 983FCC8303D
	for <grub-devel@archiver.kernel.org>; Fri,  4 Jul 2025 14:06:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uXh38-0005ys-Ed; Fri, 04 Jul 2025 10:05:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uXh2d-0005po-L7
 for grub-devel@gnu.org; Fri, 04 Jul 2025 10:05:33 -0400
Received: from mail-wr1-x442.google.com ([2a00:1450:4864:20::442])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uXh2b-0001OE-QQ
 for grub-devel@gnu.org; Fri, 04 Jul 2025 10:05:27 -0400
Received: by mail-wr1-x442.google.com with SMTP id
 ffacd0b85a97d-3a6e2d85705so429352f8f.0
 for <grub-devel@gnu.org>; Fri, 04 Jul 2025 07:05:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1751637923; x=1752242723; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=q0akXTA0AblLpxcCrOdvP8ArYmtIBjpqDkaUsw2la/g=;
 b=Msv3tDoDYlbQqi/gXjU+drVOyEntgkyyzvwMhDjyaFagOVnz2nu3cLLaDaJLQG59Nn
 nXOIrKJ8iBUqVyo3hlBp31XwxWv2n56swlLDngvQ7nNVvEUe4vFHXbBgtDV08SZMHLg4
 ZJ+Vs6pVobg53YaslWsB1KieOM/vzYiaXDXHo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751637923; x=1752242723;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=q0akXTA0AblLpxcCrOdvP8ArYmtIBjpqDkaUsw2la/g=;
 b=HtmxmC99uxiW/9GeKBYErj2BuZu7vjDv/fv4d6EnxTRtkis0gISCERBCeuC0Dzq5gl
 JMFSPdXFi/ADJ2y1Z3NtOKrW3VEwL1EbbpbjtU4lhm+wC5nbyS+dT31RoyVcy+HfzOMb
 Pr01qroSVfN5v3CqQjxDSp1zMCblE8U3ybsgjLtkCaE7WoxHm/4JZ6M3aFmxnfKHBz9f
 XsGv0AhyAVglyY4dpuX9+aiG9RvwfPAAbNnscie7U98+/iw6TSNL9wZIuucVG9ngRG1H
 og2tclClyz2Ch/2x4hFJmmCd0OeyN2ShrTJjjaoz3wNV1rIbptVutAEi3mC8IVppyqo3
 Jo5g==
X-Gm-Message-State: AOJu0YzukgNIanThISk02Jlsc9nm0gQJx0/C/OPYd4rej/iyGK2O+yi1
 D2muhIwolJ+A7W1p29OpdfFm/sQ8egJFMe1sMXMji1wMA4vlDqx5EBsDKoH/Mc/tKoZ5PEQUhbe
 bjvfRRLkN619R
X-Gm-Gg: ASbGnctbhiVIywv9TKCNUW+FmfoZB81TeVz7VlnPSoWK3xZTw4A1SEMYKF/5IpQB7Pe
 sJZ66H2g7VLwOK4XSnf1RbqGiZAO61T0kbcAT7QxIFqX4uXBI2D1e6tmYu13Ki6iNCyNjHxcRvk
 PiWghr9QU/KUWfzLwnZK6//jsKPFn6FxPk0YZT9BZE6uF0JWUoivAmoG04Pu3NFxpbcwGfjEpQq
 AoVXlxT9aUvh4+lKg1qHIsa+8twaRF1PZfng0jDcjTQB/9nUzSmJDOvlwVUaCFLVe8/4hNseP0d
 wtOy+Om5kQ2sVQVQg7pLwV07m3OkMnTiH0h6vNNFEYFaVHyBeHptSiyJc1+PBJefkOYwvvCKeSr
 euv1W/q6pv5dsN/nSTJIgxYGhYCCzrA==
X-Google-Smtp-Source: AGHT+IHRosof987pKm1rJWZEzI0+xK+XDFHZ93bQGhM6qupmNBZAHSuHx3N/t6HmU1p37jxUaPoJXA==
X-Received: by 2002:a5d:584b:0:b0:3a4:d0dc:184d with SMTP id
 ffacd0b85a97d-3b4965fa18amr2521377f8f.27.1751637921947; 
 Fri, 04 Jul 2025 07:05:21 -0700 (PDT)
Received: from localhost.localdomain (253.226.6.51.dyn.plus.net.
 [51.6.226.253]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-454a997b1ecsm56919025e9.11.2025.07.04.07.05.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Jul 2025 07:05:21 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH] arm64/xen: Use bool instead of int
Date: Fri,  4 Jul 2025 15:05:12 +0100
Message-ID: <20250704140516.352156-1-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::442;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-wr1-x442.google.com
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

TW9yZSByZWFkYWJsZSwgY291bGQgY29uc3VtZSBsZXNzIHNwYWNlLgoKU2lnbmVkLW9mZi1ieTog
RnJlZGlhbm8gWmlnbGlvIDxmcmVkaWFuby56aWdsaW9AY2xvdWQuY29tPgotLS0KIGdydWItY29y
ZS9sb2FkZXIvYXJtNjQveGVuX2Jvb3QuYyB8IDE0ICsrKysrKystLS0tLS0tCiAxIGZpbGUgY2hh
bmdlZCwgNyBpbnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9sb2FkZXIvYXJtNjQveGVuX2Jvb3QuYyBiL2dydWItY29yZS9sb2FkZXIvYXJtNjQveGVu
X2Jvb3QuYwppbmRleCA3MzFmMTkxM2EuLjhkYjFkOWRiMCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2xvYWRlci9hcm02NC94ZW5fYm9vdC5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvYXJtNjQveGVu
X2Jvb3QuYwpAQCAtNjcsNyArNjcsNyBAQCBzdHJ1Y3QgeGVuX2Jvb3RfYmluYXJ5CiB7CiAgIHN0
cnVjdCB4ZW5fYm9vdF9iaW5hcnkgKm5leHQ7CiAgIHN0cnVjdCB4ZW5fYm9vdF9iaW5hcnkgKipw
cmV2OwotICBpbnQgaXNfaHlwZXJ2aXNvcjsKKyAgYm9vbCBpc19oeXBlcnZpc29yOwogCiAgIGdy
dWJfYWRkcl90IHN0YXJ0OwogICBncnViX3NpemVfdCBzaXplOwpAQCAtNzksNyArNzksNyBAQCBz
dHJ1Y3QgeGVuX2Jvb3RfYmluYXJ5CiAKIHN0YXRpYyBncnViX2RsX3QgbXlfbW9kOwogCi1zdGF0
aWMgaW50IGxvYWRlZDsKK3N0YXRpYyBib29sIGxvYWRlZDsKIAogc3RhdGljIHN0cnVjdCB4ZW5f
Ym9vdF9iaW5hcnkgKnhlbl9oeXBlcnZpc29yOwogc3RhdGljIHN0cnVjdCB4ZW5fYm9vdF9iaW5h
cnkgKm1vZHVsZV9oZWFkOwpAQCAtMzA2LDcgKzMwNiw3IEBAIGFsbF9iaW5hcmllc191bmxvYWQg
KHZvaWQpCiBzdGF0aWMgZ3J1Yl9lcnJfdAogeGVuX3VubG9hZCAodm9pZCkKIHsKLSAgbG9hZGVk
ID0gMDsKKyAgbG9hZGVkID0gZmFsc2U7CiAgIGFsbF9iaW5hcmllc191bmxvYWQgKCk7CiAgIGdy
dWJfZmR0X3VubG9hZCAoKTsKICAgZ3J1Yl9kbF91bnJlZiAobXlfbW9kKTsKQEAgLTQxMCw3ICs0
MTAsNyBAQCBncnViX2NtZF94ZW5fbW9kdWxlIChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1
dGVfXygodW51c2VkKSksCiAgIGlmICghbW9kdWxlKQogICAgIHJldHVybiBncnViX2Vycm5vOwog
Ci0gIG1vZHVsZS0+aXNfaHlwZXJ2aXNvciA9IDA7CisgIG1vZHVsZS0+aXNfaHlwZXJ2aXNvciA9
IGZhbHNlOwogICBtb2R1bGUtPmFsaWduID0gNDA5NjsKIAogICBncnViX2RwcmludGYgKCJ4ZW5f
bG9hZGVyIiwgIkluaXQgbW9kdWxlIGFuZCBub2RlIGluZm9cbiIpOwpAQCAtNDY2LDcgKzQ2Niw3
IEBAIGdydWJfY21kX3hlbl9oeXBlcnZpc29yIChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1
dGVfXyAoKHVudXNlZCkpLAogICBpZiAoIXhlbl9oeXBlcnZpc29yKQogICAgIHJldHVybiBncnVi
X2Vycm5vOwogCi0gIHhlbl9oeXBlcnZpc29yLT5pc19oeXBlcnZpc29yID0gMTsKKyAgeGVuX2h5
cGVydmlzb3ItPmlzX2h5cGVydmlzb3IgPSB0cnVlOwogICB4ZW5faHlwZXJ2aXNvci0+YWxpZ24K
ICAgICA9IChncnViX3NpemVfdCkgbGgucGVfaW1hZ2VfaGVhZGVyLm9wdGlvbmFsX2hlYWRlci5z
ZWN0aW9uX2FsaWdubWVudDsKIApAQCAtNDc0LDcgKzQ3NCw3IEBAIGdydWJfY21kX3hlbl9oeXBl
cnZpc29yIChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICBp
ZiAoZ3J1Yl9lcnJubyA9PSBHUlVCX0VSUl9OT05FKQogICAgIHsKICAgICAgIGdydWJfbG9hZGVy
X3NldCAoeGVuX2Jvb3QsIHhlbl91bmxvYWQsIDApOwotICAgICAgbG9hZGVkID0gMTsKKyAgICAg
IGxvYWRlZCA9IHRydWU7CiAgICAgfQogCiBmYWlsOgpAQCAtNDgyLDcgKzQ4Miw3IEBAIGZhaWw6
CiAgICAgZ3J1Yl9maWxlX2Nsb3NlIChmaWxlKTsKICAgaWYgKGdydWJfZXJybm8gIT0gR1JVQl9F
UlJfTk9ORSkKICAgICB7Ci0gICAgICBsb2FkZWQgPSAwOworICAgICAgbG9hZGVkID0gZmFsc2U7
CiAgICAgICBhbGxfYmluYXJpZXNfdW5sb2FkICgpOwogICAgICAgZ3J1Yl9kbF91bnJlZiAobXlf
bW9kKTsKICAgICB9Ci0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
