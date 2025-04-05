Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E4F2FC36010
	for <grub-devel@archiver.kernel.org>; Sat,  5 Apr 2025 17:46:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u17b8-000077-S8; Sat, 05 Apr 2025 13:46:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u17b8-00006x-03
 for grub-devel@gnu.org; Sat, 05 Apr 2025 13:46:26 -0400
Received: from mail-lf1-x12e.google.com ([2a00:1450:4864:20::12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u17b6-0003Fi-EJ
 for grub-devel@gnu.org; Sat, 05 Apr 2025 13:46:25 -0400
Received: by mail-lf1-x12e.google.com with SMTP id
 2adb3069b0e04-548409cd2a8so3464068e87.3
 for <grub-devel@gnu.org>; Sat, 05 Apr 2025 10:46:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743875181; x=1744479981; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=dddOxbTGlHAY4T3qtmGXPCYn4/P+qzr7d7nx55+My34=;
 b=T4MIJIk65CenA/V+mnecrxbQe1bUWcFtz325gXZbmVcymsVIEa3AsjJLquG+D7Ccbp
 ZzruJZj82nzHhefYML9f8GjPxvhxC5QYXjUBdQQrVAf+dHdfap5c2CmTvKpZyqvQMUZr
 Z/cThBf+cOrHTKiP2QqF02gkUS15VmGiT8AsrsV6bs+oSB2qLX5UUfJOUjAnUZgSAjlN
 ctu7Zq0rvgtW+nG2uSGgsEp7ULFA43B8aBIfbZsJ40EnbMiRmeN4yLWFCJTel6lQ4N9G
 JvzSiq851Wvhh2+M/DunTl8Mj+F+zVqwrGhk4gfyxlHLLeG8fdxa4CSp7M8NRR4ej3Ko
 bnuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743875181; x=1744479981;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=dddOxbTGlHAY4T3qtmGXPCYn4/P+qzr7d7nx55+My34=;
 b=b/7E6mLUp6l2H10v6txnedyuXm3VGXtBHDekTpy/oK0HWhfNKyafzeRim4RZCqLnJw
 008DwbWt3qkdf5ssb9M+GyMRq2PjmyDt81s0NfsH4ivC+PFlrxkQcLyOzOcIjgwqmPDA
 k87VM4SGmOR26oWOA0R9zMjeAL9J80QDWiSLsKpnd25dPVO+BCCRrDcVn3JM9iLsyIYH
 MSO9f2XlRelNXPW/3HllZi0q583D8AXtlxXOgKf4ShL22pmZN0VSEhDBVFWMnPySadOw
 itUR7QTUuQDjdiZ4/TIgiGRvHnEsI7Oow8/qZrAkTw60WiOI7a5j9OCliJJr7uEdm8eh
 68CQ==
X-Gm-Message-State: AOJu0Yz0qjBB2gSGz8r0NAx11rPW74hbIn/Fc5A4U06GNpMofuroa3Pp
 Jg2onQ85QdBIY+qUDcA94d9hKHmegcthiCMhySf/D7C91T6JZEz082wrpw==
X-Gm-Gg: ASbGnct9TqxsyQAeo2LMsp8WwZHNHcLSB4C05ObAtCMgPhYLIirEyeNZ/xdtm5dDSC6
 cz/M3SF3zHA1jCnR8uh0eqfHJJydCa+VIoPAYM5DBVCfXYwo0agqqxDogOms5ibw1Uujk+HQsUJ
 E5LMhK0AABLsb1gFaGoBCY26mbpzEsT/WIIXkYZqgpnvqv6ScGM1TNwtIHTkQA+A6mLpgYaZU85
 +pNEaoNRwUX7uKZo8X/VvzsvaAShqZlNQ93zDknJrQH8TgjfYCzni/NvnyV6RT8jhAysZbfYBXv
 9weqyFLZI0tIWk8Y2J5AyzcdsWkCjiAyZchUgXbztiU8QY6b
X-Google-Smtp-Source: AGHT+IH38jEqiEBWBjamnSwAjZH++J6af7ilxr9rTglXUjps+V6XYGHZr6/suTUv/IMQiB7HeEIaZw==
X-Received: by 2002:a05:6512:398c:b0:549:b0f3:439e with SMTP id
 2adb3069b0e04-54c22776f28mr1867096e87.19.1743875180490; 
 Sat, 05 Apr 2025 10:46:20 -0700 (PDT)
Received: from localhost ([194.4.164.112]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54c1e5c234dsm738130e87.94.2025.04.05.10.46.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Apr 2025 10:46:19 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH] datetime: Specify license in emu module
Date: Sat,  5 Apr 2025 20:45:23 +0300
Message-ID: <20250405174607.667618-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12e;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12e.google.com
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

T3RoZXIgcGxhdGZvcm1zIHNwZWNpZnkgbGljZW5zZSBpbiBwbGF0Zm9ybS1zcGVjaWZpYyBmaWxl
cyBidXQgY29ycmVzcG9uZGluZwpjb2RlIGZvciBlbXUgaXMgaW4ga2VybmVsLCBzbyBkYXRldGlt
ZSBlbmRzIHVwIHdpdGhvdXQgbGljZW5zZSBzZWN0aW9uLgoKU2lnbmVkLW9mZi1ieTogVmxhZGlt
aXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xpYi9kYXRl
dGltZS5jIHwgNSArKysrKwogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKQoKZGlmZiAt
LWdpdCBhL2dydWItY29yZS9saWIvZGF0ZXRpbWUuYyBiL2dydWItY29yZS9saWIvZGF0ZXRpbWUu
YwppbmRleCA5MTIwMTI4Y2EuLjhmMDkyMmZiMCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xpYi9k
YXRldGltZS5jCisrKyBiL2dydWItY29yZS9saWIvZGF0ZXRpbWUuYwpAQCAtMjEsNiArMjEsMTEg
QEAKICNpbmNsdWRlIDxncnViL2kxOG4uaD4KICNpbmNsdWRlIDxncnViL21pc2MuaD4KICNpbmNs
dWRlIDxncnViL21tLmg+CisjaWZkZWYgR1JVQl9NQUNISU5FX0VNVQorI2luY2x1ZGUgPGdydWIv
ZGwuaD4KKworR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYzKyIpOworI2VuZGlmCiAKIHN0YXRpYyBj
b25zdCBjaGFyICpjb25zdCBncnViX3dlZWtkYXlfbmFtZXNbXSA9CiB7Ci0tIAoyLjQ5LjAKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
