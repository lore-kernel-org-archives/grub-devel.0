Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 723FCCA1005
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 06:48:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utKnC-0004Ul-Mb; Tue, 02 Sep 2025 02:46:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1utKmp-00043g-P5
 for grub-devel@gnu.org; Tue, 02 Sep 2025 02:46:40 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1utKmn-0001JA-KP
 for grub-devel@gnu.org; Tue, 02 Sep 2025 02:46:35 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-3dae49b117bso140637f8f.1
 for <grub-devel@gnu.org>; Mon, 01 Sep 2025 23:46:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756795591; x=1757400391; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=bNd9Ov9nkkIULh3gkveDCZWd2WUk+O/6ZvDSEX6xNog=;
 b=DVQxuqLUsdCChsp+B0zpwoDUoB6djv3ObfccHaI8YBWBK/GgC+fLaOjvDjzlbxZyBu
 AJxfrYYI/wk0F2LwPNLforKuCPK7ofBySgEm9/tprt7irWInGqcIf9fiZcI5i77OpnV/
 5KbxSh7auE0iTTd8XC2CxQO6W1aDUfIWAdf8BQq0qdf7lnhIS0cBuLJ1+xGyawbYrEel
 nuulHvy4ruQ72J95GKSysKOBhZODgx3sigwo6txJdWQCjkx0532QEszhjOU5ymNrpRnk
 Qa5WjQuLBnSK7BZ2RY8DWfjdNd0i7vrW/hilt94ZZE2P3HEj7S1l8DtQ2vHzbn0M7kIK
 QPZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756795591; x=1757400391;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=bNd9Ov9nkkIULh3gkveDCZWd2WUk+O/6ZvDSEX6xNog=;
 b=R2d+LENLRum130eBPdcYFA0uwim4zJ018QWR6Z04XmWx/YB/k7QE2jFkll1lRwLLHr
 pwa1Gx9UosC5fyVXOXIyzSeav+B5ql5hQC2hYWUdwp9O3VcdmvNYJBMA/B2RA8wysVZW
 auHEWqxltYNGZAAJZLyBzw0LhJN7fzd2y9mt8XIJQciCT/SKS+sBf2srp6t0Bx1Kw0hM
 IKNjQxvbYcao8sPdBplVbpt9C5w/vcR5+XXy3LCQ3dGZkIHR8TjWLQJLRxmhorr02IR6
 YtHbwl0ikf3SznIHFBcXMqR/aIId/tNxgFpc2PsqEqwGzthK1B4OmWx5H5vhTP5CdiJM
 L4Cw==
X-Gm-Message-State: AOJu0YzEEPrVdd6pEtdYN/XEL3sFmGJ9QG/nIryLNKh6b4ktciB6Wott
 lvNrWEHRM9Y6wKL9ElgQn5fj9Av6kfh0tBRydoQ4wH4iK/qCosEjEFIlRqlpTRzkfwUKXw14q3c
 8i9Sr
X-Gm-Gg: ASbGncsWHQHMCj1LAgiFG+W3DeJc2PMzZvTo/CW4cjs6hxfrObZVDxYqzDw5+bM7a1A
 L+Xy4jYfIy2/thY+RQ4Vz3qsCt3l09UbP7E9VW4Rre+dQ0wzVXmM7W85iG0tqOWOHL0UWoVDT0m
 oQOeOgzUd2LsOqn+HuzfTKU6I1cdyHMjIYN+66qpbzzZSPhQFZ54nehseGzvoKJZO/zWcOEM+b/
 f2PcKknGR0VjmOtyjkJez749umGTPAaQRTLD7NzjaQOzxLqvwllyC9hgoC36EfrSnbJbdyIx5CA
 JCnfSIjOj0N7VvbpSNh+lqpZRvtKvf2EbXCmfSRPqFRMHZYs7ta3zGaCQb3T3e48oLwX3e6RHW4
 I25H1EzR85s1/a9oKXG2mO78zPc97Fq02G/syMguH7lB3kO7sdAaqldb4ciFKj4/NazeG4vlhKD
 FtD1W/Ymm2aWmzLpvOigZONIq9fA==
X-Google-Smtp-Source: AGHT+IGsV+pqWKroujpDOZFuHVZrZkGStsXvuygNAclMztKaE/E6C9s4D8UueIFoLuLu2HdyKohm5Q==
X-Received: by 2002:a05:6000:1a8c:b0:3c9:24f5:4711 with SMTP id
 ffacd0b85a97d-3d1def66f6dmr7891407f8f.43.1756795591581; 
 Mon, 01 Sep 2025 23:46:31 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-f28d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f28d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-24903705be3sm123773685ad.18.2025.09.01.23.46.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 01 Sep 2025 23:46:31 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 8/8] 00_header.in: wire grub.cfg to use env_block when present
Date: Tue,  2 Sep 2025 14:46:04 +0800
Message-ID: <20250902064605.206895-9-mchang@suse.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20250902064605.206895-1-mchang@suse.com>
References: <20250902064605.206895-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=mchang@suse.com; helo=mail-wr1-x430.google.com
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
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBleHRlbmRzIHRoZSBnZW5lcmF0ZWQgZ3J1Yi5jZmcgc28gdGhhdCBpdCBjYW4g
dXNlIHRoZQpleHRlcm5hbCBlbnZpcm9ubWVudCBibG9jayB3aGVuIHRoZSB2YXJpYWJsZSBlbnZf
YmxvY2sgaXMgZGVmaW5lZC4KRHVyaW5nIGJvb3QsIGlmIGVudl9ibG9jayBpcyBzZXQsIGdydWIu
Y2ZnIGJ1aWxkcyBhIGRldmljZSBwYXRoIGZvciBpdCwKZXhwb3J0cyB0aGUgdmFyaWFibGUsIGFu
ZCB0aGVuIGxvYWRzIGl0cyBjb250ZW50cyBpbiBhZGRpdGlvbiB0byB0aGUKbm9ybWFsIGdydWJl
bnYgZmlsZS4KCldoZW4gR1JVQiB3cml0ZXMgdmFyaWFibGVzIHN1Y2ggYXMgbmV4dF9lbnRyeSBv
ciBzYXZlZF9lbnRyeSwgdGhlIHNhdmUKY29tbWFuZHMgYXJlIGNoYW5nZWQgdG8gd3JpdGUgaW50
byBlbnZfYmxvY2sgaWYgaXQgaXMgc2V0LCBhbmQgdG8gZmFsbApiYWNrIHRvIHRoZSBncnViZW52
IGZpbGUgb3RoZXJ3aXNlLiBJbiB0aGlzIHdheSB0aGUgZXh0ZXJuYWwgZW52aXJvbm1lbnQKYmxv
Y2sgaXMgdXNlZCBhdXRvbWF0aWNhbGx5LCBhbmQgZXhpc3RpbmcgY29tbWFuZHMgbGlrZSBzYXZl
ZGVmYXVsdCBvcgpzYXZlX2VudiBkbyBub3QgbmVlZCB0byBjaGFuZ2UuCgpTaWduZWQtb2ZmLWJ5
OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClJldmlld2VkLWJ5OiBOZWFsIEdvbXBh
IDxuZ29tcGExM0BnbWFpbC5jb20+Ci0tLQogdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluIHwgMjYg
KysrKysrKysrKysrKysrKysrKysrKystLS0KIDEgZmlsZSBjaGFuZ2VkLCAyMyBpbnNlcnRpb25z
KCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5p
biBiL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgppbmRleCBmODZiNjliYWQuLjlkMzZmZWRhMyAx
MDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluCisrKyBiL3V0aWwvZ3J1Yi5kLzAw
X2hlYWRlci5pbgpAQCAtNDYsNiArNDYsMTMgQEAgY2F0IDw8IEVPRgogaWYgWyAtcyBcJHByZWZp
eC9ncnViZW52IF07IHRoZW4KICAgbG9hZF9lbnYKIGZpCisKK2lmIFsgIlwke2Vudl9ibG9ja30i
IF0gOyB0aGVuCisgIHNldCBlbnZfYmxvY2s9IihcJHtyb290fSlcJHtlbnZfYmxvY2t9IgorICBl
eHBvcnQgZW52X2Jsb2NrCisgIGxvYWRfZW52IC1mICJcJHtlbnZfYmxvY2t9IgorZmkKKwogRU9G
CiBpZiBbICJ4JEdSVUJfQlVUVE9OX0NNT1NfQUREUkVTUyIgIT0gIngiIF07IHRoZW4KICAgICBj
YXQgPDxFT0YKQEAgLTU0LDcgKzYxLDExIEBAIGlmIGNtb3N0ZXN0ICRHUlVCX0JVVFRPTl9DTU9T
X0FERFJFU1MgOyB0aGVuCiBlbGlmIFsgIlwke25leHRfZW50cnl9IiBdIDsgdGhlbgogICAgc2V0
IGRlZmF1bHQ9Ilwke25leHRfZW50cnl9IgogICAgc2V0IG5leHRfZW50cnk9Ci0gICBzYXZlX2Vu
diBuZXh0X2VudHJ5CisgICBpZiBbICJcJHtlbnZfYmxvY2t9IiBdIDsgdGhlbgorICAgICBzYXZl
X2VudiAtZiAiXCR7ZW52X2Jsb2NrfSIgbmV4dF9lbnRyeQorICAgZWxzZQorICAgICBzYXZlX2Vu
diBuZXh0X2VudHJ5CisgICBmaQogICAgc2V0IGJvb3Rfb25jZT10cnVlCiBlbHNlCiAgICBzZXQg
ZGVmYXVsdD0iJHtHUlVCX0RFRkFVTFR9IgpAQCAtNjUsNyArNzYsMTEgQEAgZWxzZQogaWYgWyAi
XCR7bmV4dF9lbnRyeX0iIF0gOyB0aGVuCiAgICBzZXQgZGVmYXVsdD0iXCR7bmV4dF9lbnRyeX0i
CiAgICBzZXQgbmV4dF9lbnRyeT0KLSAgIHNhdmVfZW52IG5leHRfZW50cnkKKyAgIGlmIFsgIlwk
e2Vudl9ibG9ja30iIF0gOyB0aGVuCisgICAgIHNhdmVfZW52IC1mICJcJHtlbnZfYmxvY2t9IiBu
ZXh0X2VudHJ5CisgICBlbHNlCisgICAgIHNhdmVfZW52IG5leHRfZW50cnkKKyAgIGZpCiAgICBz
ZXQgYm9vdF9vbmNlPXRydWUKIGVsc2UKICAgIHNldCBkZWZhdWx0PSIke0dSVUJfREVGQVVMVH0i
CkBAIC05Myw3ICsxMDgsMTIgQEAgZmkKIGZ1bmN0aW9uIHNhdmVkZWZhdWx0IHsKICAgaWYgWyAt
eiAiXCR7Ym9vdF9vbmNlfSIgXTsgdGhlbgogICAgIHNhdmVkX2VudHJ5PSJcJHtjaG9zZW59Igot
ICAgIHNhdmVfZW52IHNhdmVkX2VudHJ5CisgICAgaWYgWyAiXCR7ZW52X2Jsb2NrfSIgXSA7IHRo
ZW4KKyAgICAgIHNhdmVfZW52IC1mICJcJHtlbnZfYmxvY2t9IiBzYXZlZF9lbnRyeQorICAgIGVs
c2UKKyAgICAgIHNhdmVfZW52IHNhdmVkX2VudHJ5CisgICAgZmkKKwogICBmaQogfQogCi0tIAoy
LjUwLjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
