Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 67E4DC3ABCC
	for <grub-devel@archiver.kernel.org>; Tue, 13 May 2025 11:05:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uEnRY-0000e0-Fw; Tue, 13 May 2025 07:05:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uEnRT-0000do-RS
 for grub-devel@gnu.org; Tue, 13 May 2025 07:04:59 -0400
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uEnRS-0005Bu-8v
 for grub-devel@gnu.org; Tue, 13 May 2025 07:04:59 -0400
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-442eb5d143eso5533985e9.0
 for <grub-devel@gnu.org>; Tue, 13 May 2025 04:04:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747134295; x=1747739095; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=VQkPfvfQXQmqcoVdXhHTXITy00L79Z8OjYeu6pBLtP4=;
 b=m9ZC0yV37DyCH5b4zFmr3kKyhJFrK6AudB4CST56Tpp4Qp8DiuqlFpyZtolzTDpuZH
 RSe4+bbdkFr/IEuyG55g7D8382vxFUAhkaWeZ+qLt386NLSD2ZNDWxhzKgK5WKNIKe2K
 M7BPQ3cwHwpoSRyZsN1h87z6lBJnW0xkxImYTWAl8vEoEQTu0TWuf6vZBpGrjoMSY4/n
 mtSXmWb9Fnc6Ch8fWsMm33+HOyZMJZulzv1n1ul/gKNbnvyM8T7cCcQudzIG8nnKvvZP
 0nmvWLZ5Zj1ALJFAJo6GfepNPoyMO3NLdI+oMG1GX19PkD9yjWI3X82kXLuLqghEMdMg
 nc3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747134295; x=1747739095;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=VQkPfvfQXQmqcoVdXhHTXITy00L79Z8OjYeu6pBLtP4=;
 b=Gqlbp5jyt7oqdEy3S4N8kvgeJ2EPDCG5OWORDFEMfvlomFRb40++P2/P2xWXdE/jrH
 wUAm1UtmJjgrCsNdk39VcB3dUErfPD9EfeaM7v51gC/H2ZgtVqmwrp6SyYErfQbAdbSw
 Vwq+J1YS/AZbEQua52hT7Hm5QLztQNr8K2BF0fxZ1zRsIfKewMSSR1wHoNhpC90Jz5Oq
 lwaLrhDdSKI6qT1NyXNvV2+xpUogn+auN8h2tbc8lDeypy5TJ4aRDXcbwBdaCtG8VL9A
 jC4MIvzzcsB+JjFaLf2AL4/Vk4bzuA7z61qvpWwBMbsSkgpnId7j6NP8goezXIQGYkhz
 wlNA==
X-Gm-Message-State: AOJu0Yzcm9jqqMQtOqjl3OwIjoftW3DtOEMhE5sHs+JX6YfjvTWlKPtt
 jhfZbEWKSnZZhEwZFdDG/e2INBcwv2MvfNyHNJJk16s405GQmuJrds0KBwPA
X-Gm-Gg: ASbGncsn63eAGbYftqSG8DGv+iYx5SgmWzN5EHeaiD78+I+N21MCHblfFjuDu8uWjjn
 Tu2DumsujXzMWYQx7qcrJWyZW13aNMneXlbLdLsSGZ6OvwugTfzd07JMZQqoBuF4vBoZB4/7n6u
 F6h2RixS79Pu1Ec9vD8AyL4N6L+NOqhmtwLTeRUj880nM14GpdpLG2HudVF5tD+6+pdSrqLc/fl
 9JAJTM6Y7G7oxx2u6KD4ACYbjeWp2UvRNMLW0ew2u1wEul0Zwgx6ICjoFWWJVXb+36R6SYRlCZ5
 EtgUVwlnv6mo1+hu+bdcbYnx/IgSB4whUyBbxVUd0anJ2IowcaMxc6ykFZ0eKggugkZYcDqmQQ2
 t
X-Google-Smtp-Source: AGHT+IHmM3AP6spCh60ConHD03d1ujawTpLFbNCQRLG5naQ2dch6SsJHx70A9LApFjwzkrzsHIMfig==
X-Received: by 2002:a05:600c:46c3:b0:43c:f44c:72a6 with SMTP id
 5b1f17b1804b1-442d6d18bdcmr155364885e9.2.1747134295059; 
 Tue, 13 May 2025 04:04:55 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.22])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-442cd32f2a8sm204577285e9.14.2025.05.13.04.04.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 13 May 2025 04:04:54 -0700 (PDT)
From: khaalid cali <khaliidcaliy@gmail.com>
X-Google-Original-From: khaalid cali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: khaalid <khaliidcaliy@gmail.com>
Subject: [PATCH 2/2] disk/efi/efidisk: Fix memory leak
Date: Tue, 13 May 2025 11:04:31 +0000
Message-ID: <20250513110431.1605-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wm1-x32a.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

RnJvbToga2hhYWxpZCA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KCk9uIHR3byBwbGFjZXMgaWYg
YGdydWJfZWZpX2ZpbmRfbGFzdF9kZXZpY2VfcGF0aGAgZmFpbHMsIHRoZW4gYGRwYCBpcwpsZWFr
ZWQuCgpTaWduZWQtb2ZmLWJ5OiBLaGFsaWQgQWxpIDxraGFsaWlkY2FsaXlAZ21haWwuY29tPgot
LS0KIGdydWItY29yZS9kaXNrL2VmaS9lZmlkaXNrLmMgfCA2ICsrKysrKwogMSBmaWxlIGNoYW5n
ZWQsIDYgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2VmaS9lZmlk
aXNrLmMgYi9ncnViLWNvcmUvZGlzay9lZmkvZWZpZGlzay5jCmluZGV4IDNiNWVkNTY5MS4uNmM2
ZmEzNzRjIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZGlzay9lZmkvZWZpZGlzay5jCisrKyBiL2dy
dWItY29yZS9kaXNrL2VmaS9lZmlkaXNrLmMKQEAgLTEzMCw3ICsxMzAsMTAgQEAgZmluZF9wYXJl
bnRfZGV2aWNlIChzdHJ1Y3QgZ3J1Yl9lZmlkaXNrX2RhdGEgKmRldmljZXMsCiAKICAgbGRwID0g
Z3J1Yl9lZmlfZmluZF9sYXN0X2RldmljZV9wYXRoIChkcCk7CiAgIGlmICghIGxkcCkKKyAgewor
ICAgIGdydWJfZnJlZShkcCk7CiAgICAgcmV0dXJuIDA7CisgIH0KIAogICBsZHAtPnR5cGUgPSBH
UlVCX0VGSV9FTkRfREVWSUNFX1BBVEhfVFlQRTsKICAgbGRwLT5zdWJ0eXBlID0gR1JVQl9FRklf
RU5EX0VOVElSRV9ERVZJQ0VfUEFUSF9TVUJUWVBFOwpAQCAtMTYzLDcgKzE2NiwxMCBAQCBpc19j
aGlsZCAoc3RydWN0IGdydWJfZWZpZGlza19kYXRhICpjaGlsZCwKIAogICBsZHAgPSBncnViX2Vm
aV9maW5kX2xhc3RfZGV2aWNlX3BhdGggKGRwKTsKICAgaWYgKCEgbGRwKQorICB7CisgICAgZ3J1
Yl9mcmVlKGRwKTsKICAgICByZXR1cm4gMDsKKyAgfQogCiAgIGxkcC0+dHlwZSA9IEdSVUJfRUZJ
X0VORF9ERVZJQ0VfUEFUSF9UWVBFOwogICBsZHAtPnN1YnR5cGUgPSBHUlVCX0VGSV9FTkRfRU5U
SVJFX0RFVklDRV9QQVRIX1NVQlRZUEU7Ci0tIAoyLjQ5LjAKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
