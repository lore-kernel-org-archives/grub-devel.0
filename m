Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 902EDC88E5C
	for <grub-devel@archiver.kernel.org>; Mon, 26 Jan 2026 08:20:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vkHp4-0005qW-Lp; Mon, 26 Jan 2026 03:19:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vkHov-0005k7-Gj
 for grub-devel@gnu.org; Mon, 26 Jan 2026 03:19:37 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vkHou-0002Lp-1q
 for grub-devel@gnu.org; Mon, 26 Jan 2026 03:19:37 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4801d7c72a5so30983825e9.0
 for <grub-devel@gnu.org>; Mon, 26 Jan 2026 00:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1769415568; x=1770020368; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=lr7qteYILX4IYAQ+EoZL/UtRjSN8ZZg6jD24QB1oCTk=;
 b=cjizKFAxx8fSGaoVRsoh2SsqV7r/j/aHvgTPWkQOomHwQ9DxuVj4k3aEcFCuhNrlOd
 OroUH5COWGzTNXUACXjlCbzYCLwdXkKRtr3OaJQE9JfRjA47s8mXdi4NnKmsbHJrLH2L
 0f6JNYGeAvsNe0pwNRsaQITZqTDuV1O1v1Qe9nbcQJAjuTc5zvrk1xZD/KhORes3LcEn
 WYQyj8Gm6NcW0mTk3OgT3kXWMw4hywMVU6SIdf6G8l5eWDE2YTZC79Rc/4w4NygExkEb
 otn0Aguj+0fzf+2EuMYwRDMPrfgql+7UN3xT71WW22NRGasfFZk7/EWd3LrixXps90J9
 aYng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1769415568; x=1770020368;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=lr7qteYILX4IYAQ+EoZL/UtRjSN8ZZg6jD24QB1oCTk=;
 b=Slr1ZEqcBx8lVoQ6FY4TIL8/VruCH2qr5+SpXPqGCwsfJLffQ49km0372zpDVWbPdH
 OmP1rVKXtfEApU40zfmDBVP6FokDZ0dB943eqaaN/QywgL4eh2U/lS/DCjsH5IQuwq3D
 mqyPmRDOWKAW2EUwEwS3LsKVOjuO9xqbn2rcwPJvBydOVrKAS7cixwly48NlOkyiFJ5c
 n0tdUFfolKhirQlRk27Lz4t3jD3hcO3Cy5vmrLafXrji6o8bMTVWwm9Mxmyw4gmJ4qTx
 AkRcFcWNVdE6LDFSQZBKIYrhRctLkAPYCFTWeR5+EgPvh3lbBMOx7JUomULU3lIWd0RV
 UGWw==
X-Gm-Message-State: AOJu0YxVzIl3RwM0zzswhWSXlu42Rhpkmn3CY/r78hsJF+++kCW1LrN2
 5zwjJNqhdqgKoW5UsG0GYYfSa9+FiyYC9sK4e04Tn0wpY2w3gfa2MgQtd4A0OCb9ZIp+CzTpMY2
 S73UC
X-Gm-Gg: AZuq6aImTs2m//o4ScqtxXU42qyfoSY9rwVcR/TNrROHu2jWnGR8qU7pTgHAFaazqTY
 AIvca55JTJ7qlvTw/Ci0iw335bIQOGsWE33hTo/8srz4l7t8b4+RkSwE2ot6cVUnt6DQxMSkm9a
 v/SJAui5b6fLjR1z/s1QAvJNBGwAJCYrMv9i/Ia8R6IlqTw6AuL12MVY7HXtYfh9Mr5NJxTq8ud
 u7v8EBfILMhwYUvStfzamcO1GDpmh8cBpIzovCU3Nj6chT2eEJHJpPdAzv/IvU9z3sp4vf9p0Zd
 a3+O5MDZH/kz4Gehl4MIacIfOOI5POASvb/8OFY0GPbXLxMbv3jm64zONDfuC2kdl/CgMmVejKG
 n/6wZAO++iWFQ4iQvUeBjRfWm/NcA32gSpqyqdLIgmsoXyxmmy43B6B1iPz9iYB/PICNTwq8lwO
 M4cgyrRS/ylrwWDMub2oYP6tHPKLaCSxzDBKBVnuKL1aYcl67j/ENkDGdV6qrlGnnSCj3uQ7vzC
 AX6riU=
X-Received: by 2002:a05:600c:4ec8:b0:471:1765:839c with SMTP id
 5b1f17b1804b1-4805cf5f978mr59805385e9.20.1769415568282; 
 Mon, 26 Jan 2026 00:19:28 -0800 (PST)
Received: from localhost
 (2001-b011-300c-180a-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:180a:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8231873e77bsm8687620b3a.56.2026.01.26.00.19.27
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 26 Jan 2026 00:19:27 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] 00_header: Omit loading efi_uga on non-x86 EFI platforms
Date: Mon, 26 Jan 2026 16:19:24 +0800
Message-ID: <20260126081924.271609-1-mchang@suse.com>
X-Mailer: git-send-email 2.52.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=mchang@suse.com; helo=mail-wm1-x32c.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hlbiBib290aW5nIHRoZSBhcm02NC1lZmkgdGFyZ2V0LCBHUlVCIHByaW50cyB0aGUgZXJyb3Ig
bWVzc2FnZSB0aGF0Cm1heSBkaXNydXB0IHRoZSBib290IHByb2Nlc3M6CgplcnJvcjogLi4vLi4v
Z3J1Yi1jb3JlL2ZzL2J0cmZzLmM6ZmluZF9wYXRoOjIxNjM6ZmlsZQpgL2Jvb3QvZ3J1YjIvYXJt
NjQtZWZpL2VmaV91Z2EubW9kJyBub3QgZm91bmQuCgpUaGlzIGlzIGludHJvZHVjZWQgYnkgdGhl
IGNvbW1pdDoKCmVhMGI3NmRjNCB1dGlsL2dydWIuZC8wMF9oZWFkZXIuaW46IERpc2FibGUgbG9h
ZGluZyBhbGxfdmlkZW8gZm9yIEVGSQoKSG93ZXZlciB0aGUgZWZpX3VnYSBtb2R1bGUgaXMgb25s
eSBlbmFibGVkIGZvciB4ODZfNjQtZWZpIGFuZCBpMzg2LWVmaS4KVGhlIHNjcmlwdCBzaG91bGQg
dGhlcmVmb3JlIGNoZWNrIHRoZSBDUFUgdGFyZ2V0IGJlZm9yZSBhdHRlbXB0aW5nIHRvCmxvYWQg
aXQuCgpTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Ci0tLQog
dXRpbC9ncnViLmQvMDBfaGVhZGVyLmluIHwgNCArKystCiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNl
cnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLmQvMDBfaGVh
ZGVyLmluIGIvdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluCmluZGV4IDc3ODM0Y2ZhZi4uNzM3MTMy
ZTkwIDEwMDY0NAotLS0gYS91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4KKysrIGIvdXRpbC9ncnVi
LmQvMDBfaGVhZGVyLmluCkBAIC0xMzUsNyArMTM1LDkgQEAgZWxzZSAjIEdSVUJfRk9SQ0VfRUZJ
X0FMTF9WSURFTyBpcyBub3Qgc2V0IHRydWUKICAgICBjYXQgPDxFT0YKICAgaWYgWyB4XCRncnVi
X3BsYXRmb3JtID0geGVmaSBdOyB0aGVuCiAgICAgaW5zbW9kIGVmaV9nb3AKLSAgICBpbnNtb2Qg
ZWZpX3VnYQorICAgIGlmIFsgeFwkZ3J1Yl9jcHUgPSB4eDg2XzY0IC1vIHhcJGdydWJfY3B1ID0g
eGkzODYgXTsgdGhlbgorICAgICAgICBpbnNtb2QgZWZpX3VnYQorICAgIGZpCiAgIGVsaWYgWyB4
XCRmZWF0dXJlX2FsbF92aWRlb19tb2R1bGUgPSB4eSBdOyB0aGVuCiBFT0YKIGZpICMgZW5kIEdS
VUJfRk9SQ0VfRUZJX0FMTF9WSURFTwotLSAKMi41Mi4wCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
