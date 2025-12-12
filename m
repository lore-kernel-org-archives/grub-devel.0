Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7D7FAD4336B
	for <grub-devel@archiver.kernel.org>; Fri, 12 Dec 2025 06:24:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vTwZU-0005ms-48; Fri, 12 Dec 2025 01:24:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vTwZS-0005mM-V0
 for grub-devel@gnu.org; Fri, 12 Dec 2025 01:24:06 -0500
Received: from mail-qt1-x82f.google.com ([2607:f8b0:4864:20::82f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vTwZR-0000g1-8L
 for grub-devel@gnu.org; Fri, 12 Dec 2025 01:24:06 -0500
Received: by mail-qt1-x82f.google.com with SMTP id
 d75a77b69052e-4f1b4bb40aaso4934921cf.3
 for <grub-devel@gnu.org>; Thu, 11 Dec 2025 22:24:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1765520643;
 x=1766125443; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=faV3Fig7uFk9mnBjCm3c5Wc3Vx2+FARTjVox0HwYjUA=;
 b=wA3jYdbP62pUMc171kC2Ia8mNmfPN4fpvlQwvQrJXyzRknaoozHLXDQalbJ06Qq42+
 SUo56XfS+DPkGZvaAXyaSVwA9Uib71+q645gDIier0FiKt4rRe176MWfN6K6PmTwZ8xM
 dElBy6Ot9sMbWGqGqPADIuvsE4ygdC4w7cXAQQd1qvKXvVR4T3DZRQZJzl8B3i4DWbIj
 lfBYeyg78avQ3CyxzfeqYpLB4grS+O3ZMf7kBvsZEczJ9T6p6P8Svd/ibwhkO5wBQ77Z
 CEq9QxSOG0DVaXKxdV7pCqMn0jAl3qCRw0a3a8R7stFNUVYbOnRDfLjGOABolvY7+Fzr
 ufnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1765520643; x=1766125443;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=faV3Fig7uFk9mnBjCm3c5Wc3Vx2+FARTjVox0HwYjUA=;
 b=neZ8QvWQvTFxKB8S8n/B5tRqBigXL5LZWKQngNLzWxuzom8o+nsU9v6CHSOcNpTmm7
 B2dGkoHCKmWE1h2fxLGvZXszGf1sF8xl473sBbc17d70ONndfUPyM5ANceWPtd2JaQ5B
 COAE7FSFC+IoxrJfrtzJWdJjDcvvFyHc9s7VmEdT5tvGuePYtM4mPFSqeEH1DO8mySa0
 zaLz6OtFokyPCKKciDLokG99nynpf+iLrC2sFEkqGFu737NaFi01q+M6G8o/NWDQzqSB
 kjbIXsFgg6Tg63PM/B4qkFPez2aqny2QC0Ws+W/EPHMAVVTDy4v4Y6hV8aYstwQVwEdj
 IADQ==
X-Gm-Message-State: AOJu0YyL8L0vkgkVabQ3a7bSyacUhXcV6VUQjaC+kJjOgKprSHXA9wKx
 e+bMu6zw4wvLL0PKynx0EdGLbYAFjZi3lbf/YnNQkSpbiPxWg70pzr4IQ8XP8d1O8MtNumOw327
 FaBw=
X-Gm-Gg: AY/fxX4lpCZuH2evVjHOfJJprWrrW39yKe01t1hYJ4mz53zk6PrUlRwqK9woxAuWzjl
 ISKm71qpZCY1fl+04eFsjg181LmLQO7gNZNGrvJ+2xhFsJYzb+EY6Ps1/TiLCQsO7TU5QeqI62H
 a1LdsuzuIrufp7kkHCPLCqpIIqt3oTB6oerxxjJd7lBB84OjfiIj8n4XaafYSShHEPvSUMOJaMt
 K5CXXJcw14CVB6xIjIYtKjL67JNXx6IFCkvT8M+uDjZ4UOsuYZpiJ3xcBugM32ZYfXxwv6PhvDw
 j8LBZvJe7keb4YK3C9xBNI7oG9KdM8/yAGhUnjdgmiiCkb40nN/2P+p6vn++m9SknXPimAEhN0q
 PUyY90T2VwVlODg//sx1XPNI7s6AH3Xv4WXUrmIZFie77GJQjMjwmOGdSh0uCXu3cnDBg/XPhfv
 GhUQ/dXiY3WiTjy7l4pw795XKFoKJiDSxk8Fk=
X-Google-Smtp-Source: AGHT+IFGNSnfipE8nG3Xl/MNnqKyyQ4dwUju34hA2rjTg33VZl51JRseWwU2xj74N0UY3SO2GBCcgQ==
X-Received: by 2002:ac8:5fce:0:b0:4f1:ab63:c508 with SMTP id
 d75a77b69052e-4f1d0505647mr12444951cf.25.1765520643430; 
 Thu, 11 Dec 2025 22:24:03 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4f1c7bd717bsm24248121cf.12.2025.12.11.22.24.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 11 Dec 2025 22:24:02 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH grub] tests/util/grub-fs-tester: Use CSMACINTOSH encoding
 instead of macroman
Date: Fri, 12 Dec 2025 00:23:49 -0600
Message-Id: <20251212062349.2101591-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82f;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82f.google.com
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

RnJvbSBEZWJpYW4gMTIgdG8gMTMsIHJlY29kZSBoYWQgYSBtYWpvciBvdmVyaGF1bCBhbmQgbm93
IGRvZXMgbm90IHN1cHBvcnQKdGhlIG1hY3JvbWFuIGVuY29kaW5nLiBJdHMgdW5jbGVhciBpZiB0
aGlzIGlzIGEgYnVnIG9yIGludGVudGlvbmFsLgpSZWdhcmRsZXNzLCB1c2UgdGhlIENTTUFDSU5U
T1NIIGVuY29kaW5nIGluc3RlYWQgYXMgTWFjUm9tYW4gYW5kIGl0IGFyZQphbGlhc2VzIGFuZCBD
U01BQ0lOVE9TSCBpcyBzdXBwb3J0ZWQgb24gYm90aCBEZWJpYW4gMTIgYW5kIDEzLgoKU2lnbmVk
LW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KLS0t
CiB0ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIHwgNCArKystCiAxIGZpbGUgY2hhbmdlZCwg
MyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9n
cnViLWZzLXRlc3Rlci5pbiBiL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KaW5kZXggNzE5
OTMyMmM2MWQ1Li4xZjgwZTgyMDNmZmEgMTAwNjQ0Ci0tLSBhL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10
ZXN0ZXIuaW4KKysrIGIvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbgpAQCAtNzQzLDcgKzc0
Myw5IEBAIGZvciBMT0dTRUNTSVpFIGluICQocmFuZ2UgIiRNSU5MT0dTRUNTSVpFIiAiJE1BWExP
R1NFQ1NJWkUiIDEpOyBkbwogCQkgICAgZGQgaWY9L2Rldi91cmFuZG9tIG9mPSIke01PVU5UREVW
SUNFfSIgYnM9MSBzZWVrPSQoKDB4NDY4KSkgY29udj1ub3RydW5jIGNvdW50PTgKIAkJICAgIE1P
VU5URlM9Imhmc3BsdXMiOzsKIAkJeCJoZnMiKQotCQkgICAgIm1rZnMuaGZzIiAtYiAkQkxLU0la
RSAtdiAiYGVjaG8gJEZTTEFCRUwgfHJlY29kZSB1dGY4Li5tYWNyb21hbmAiIC1oICIke01PVU5U
REVWSUNFfSIKKwkJICAgICMgQ1NNQUNJTlRPU0ggaXMgYW4gYWxpYXMgZm9yIE1hY1JvbWFuIHdo
aWNoIGlzIHRoZQorCQkgICAgIyBlbmNvZGluZyB1c2VkIG9uIEhGUworCQkgICAgIm1rZnMuaGZz
IiAtYiAkQkxLU0laRSAtdiAiYGVjaG8gJEZTTEFCRUwgfCByZWNvZGUgdXRmOC4uQ1NNQUNJTlRP
U0hgIiAtaCAiJHtNT1VOVERFVklDRX0iCiAJCSAgICBkZCBpZj0vZGV2L3VyYW5kb20gb2Y9IiR7
TU9VTlRERVZJQ0V9IiBicz0xIHNlZWs9JCgoMHg0NzQpKSBjb252PW5vdHJ1bmMgY291bnQ9OAog
CQkgICAgTU9VTlRPUFRTPSJpb2NoYXJzZXQ9dXRmOCxjb2RlcGFnZT1tYWNyb21hbiwiCiAJCSAg
ICA7OwotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
