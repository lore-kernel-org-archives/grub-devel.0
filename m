Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 634C0CAC58E
	for <grub-devel@archiver.kernel.org>; Mon, 15 Sep 2025 09:10:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uy5DW-0003v7-PF; Mon, 15 Sep 2025 05:09:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uy5DP-0003u0-Ix
 for grub-devel@gnu.org; Mon, 15 Sep 2025 05:09:40 -0400
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uy5D7-0005PF-TY
 for grub-devel@gnu.org; Mon, 15 Sep 2025 05:09:39 -0400
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-3ebc706eb7bso120304f8f.3
 for <grub-devel@gnu.org>; Mon, 15 Sep 2025 02:09:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1757927354; x=1758532154; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=2JXzgix1x5Ufq/A+AxNQywTH2SUiZIj+Ti9/bpVxHws=;
 b=F+8+T24LgnnbBqeheWbr0eCeqe4mA6zhKXzElRwrQj96D6A4am0EjVuAGZz9SzTazl
 2+jlwHp9TYS9Txcxgjf/CjxwPE/vsrlZNAktPx2uwvgNDU1AOtcnJKK3gzbzGuVbQ+A/
 5UMqbmhCQxqCyXc02TVKDB1HQvx/NzbjcV03s9rwq9of6KfYvT7rMTaw6PtVZVXNGiid
 D0RWBfE1eIe/GpARMLf4UYB4VeKC2N5DFICe2ap3VWnhmyjZdFWp86BbWUUVDdQXiY9t
 VRdZjzI2HfJcj375Fpu7crF/d0R1NQBd5EKXJKg0pjhc3kc1w884h6LaGvQ5qVpkFNkS
 tCAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757927354; x=1758532154;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=2JXzgix1x5Ufq/A+AxNQywTH2SUiZIj+Ti9/bpVxHws=;
 b=hGtgrICpwNR9OxEFR7T+RZw+25OyVGE25OwU+OavXC5yFQblzjuydCHbwBGBw/a844
 m9X25i9n6j+LLL/3xzQvkMC1TTRDrSWwqxdN2ZpJ8s7G9w0ohV8Mpu/eTmimnZO4ZmmW
 AxHiNvSxAAvk8W7Up/RUduyBvCx3Q1/SH6k+KEid8zE+//BvDiQlT6kTFdNkVjYyZ+3P
 gVucsp0sNmD6hFwmib0TOVvpkiz6zckmE0q522z+247GDdWBoiSnWHV0e1S5sULOI9dl
 0D+39pxU4FEEDyBgZg570hmAN6i0qOs+xB2lFNlxhMzOaj6xiHzqxsINUtf99i2oZ5bq
 5FEg==
X-Gm-Message-State: AOJu0YxydDoaoBrOu3gte+wVnbxFB0hFJF4Z2+VdFXHIh+7rx8+xPryl
 77LghFfVEjkNIL5kgKnHP/RlMPo/X/Uxc15bZkahxcyQ7dYnfeSMW/boyXwnJCbJZt4PCEiz9gf
 WdN0D
X-Gm-Gg: ASbGnctNW3Fj4KX/aWEfa3L8qbvKjjjWZQSjRx1YzYX4YsqJYxp4Rpib5ZpLJOkQb1h
 KYKpOF8YIYCDpi8nlfc2ODPTW+6Rq09XxXmgPSA3j2EPMPgnNCr6aKx9tyBHJyQbClSlDY5wUvf
 pPxKK2Yk+xVxAQU2wjSHxvFivJHf1x4yKHbXJHmS/XMPIQlHBfVseCyaqet/GKkOnAqghPVJr/U
 Phx+8vuQOruZovPs6QfLbgjf9X8FaMTOALVuaZLaK4QQPVOCW/dsFj7OVUDYEOFs8/81S6DmcwC
 buiNSpIEXbk3UEKP7oSytj2OHM6yn36K3aWuWuWYyzYjPsueLFf55Hfqf0gHOZz+y14W0RVBUqj
 4RfeICZMD70a99/jJJqG77585HZwl81P11sQCtQQbUEEyqElBC42wHERUomt9rPojaBEk2W+n9B
 tFf1VFKHQ6fD1yEYU5R7sAUthKUA==
X-Google-Smtp-Source: AGHT+IFvDCFNae+0Mgp+yZwiT1BULXVzzT4aZV7JW7jPkjrcjqYOnR15NstXmGBtB/is/JLi9/XOmQ==
X-Received: by 2002:a05:6000:2509:b0:3d9:70cc:6dd0 with SMTP id
 ffacd0b85a97d-3e765a05342mr10300384f8f.33.1757927354121; 
 Mon, 15 Sep 2025 02:09:14 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-1db4-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1db4:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-25d794ef60asm94750095ad.122.2025.09.15.02.09.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 15 Sep 2025 02:09:13 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 8/9] 00_header.in: wire grub.cfg to use env_block when
 present
Date: Mon, 15 Sep 2025 17:08:47 +0800
Message-ID: <20250915090848.131937-9-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250915090848.131937-1-mchang@suse.com>
References: <20250915090848.131937-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42e.google.com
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
OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Ci0tLQogdXRpbC9ncnViLmQvMDBfaGVh
ZGVyLmluIHwgMjYgKysrKysrKysrKysrKysrKysrKysrKystLS0KIDEgZmlsZSBjaGFuZ2VkLCAy
MyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5k
LzAwX2hlYWRlci5pbiBiL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgppbmRleCBmODZiNjliYWQu
LjlkMzZmZWRhMyAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluCisrKyBiL3V0
aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgpAQCAtNDYsNiArNDYsMTMgQEAgY2F0IDw8IEVPRgogaWYg
WyAtcyBcJHByZWZpeC9ncnViZW52IF07IHRoZW4KICAgbG9hZF9lbnYKIGZpCisKK2lmIFsgIlwk
e2Vudl9ibG9ja30iIF0gOyB0aGVuCisgIHNldCBlbnZfYmxvY2s9IihcJHtyb290fSlcJHtlbnZf
YmxvY2t9IgorICBleHBvcnQgZW52X2Jsb2NrCisgIGxvYWRfZW52IC1mICJcJHtlbnZfYmxvY2t9
IgorZmkKKwogRU9GCiBpZiBbICJ4JEdSVUJfQlVUVE9OX0NNT1NfQUREUkVTUyIgIT0gIngiIF07
IHRoZW4KICAgICBjYXQgPDxFT0YKQEAgLTU0LDcgKzYxLDExIEBAIGlmIGNtb3N0ZXN0ICRHUlVC
X0JVVFRPTl9DTU9TX0FERFJFU1MgOyB0aGVuCiBlbGlmIFsgIlwke25leHRfZW50cnl9IiBdIDsg
dGhlbgogICAgc2V0IGRlZmF1bHQ9Ilwke25leHRfZW50cnl9IgogICAgc2V0IG5leHRfZW50cnk9
Ci0gICBzYXZlX2VudiBuZXh0X2VudHJ5CisgICBpZiBbICJcJHtlbnZfYmxvY2t9IiBdIDsgdGhl
bgorICAgICBzYXZlX2VudiAtZiAiXCR7ZW52X2Jsb2NrfSIgbmV4dF9lbnRyeQorICAgZWxzZQor
ICAgICBzYXZlX2VudiBuZXh0X2VudHJ5CisgICBmaQogICAgc2V0IGJvb3Rfb25jZT10cnVlCiBl
bHNlCiAgICBzZXQgZGVmYXVsdD0iJHtHUlVCX0RFRkFVTFR9IgpAQCAtNjUsNyArNzYsMTEgQEAg
ZWxzZQogaWYgWyAiXCR7bmV4dF9lbnRyeX0iIF0gOyB0aGVuCiAgICBzZXQgZGVmYXVsdD0iXCR7
bmV4dF9lbnRyeX0iCiAgICBzZXQgbmV4dF9lbnRyeT0KLSAgIHNhdmVfZW52IG5leHRfZW50cnkK
KyAgIGlmIFsgIlwke2Vudl9ibG9ja30iIF0gOyB0aGVuCisgICAgIHNhdmVfZW52IC1mICJcJHtl
bnZfYmxvY2t9IiBuZXh0X2VudHJ5CisgICBlbHNlCisgICAgIHNhdmVfZW52IG5leHRfZW50cnkK
KyAgIGZpCiAgICBzZXQgYm9vdF9vbmNlPXRydWUKIGVsc2UKICAgIHNldCBkZWZhdWx0PSIke0dS
VUJfREVGQVVMVH0iCkBAIC05Myw3ICsxMDgsMTIgQEAgZmkKIGZ1bmN0aW9uIHNhdmVkZWZhdWx0
IHsKICAgaWYgWyAteiAiXCR7Ym9vdF9vbmNlfSIgXTsgdGhlbgogICAgIHNhdmVkX2VudHJ5PSJc
JHtjaG9zZW59IgotICAgIHNhdmVfZW52IHNhdmVkX2VudHJ5CisgICAgaWYgWyAiXCR7ZW52X2Js
b2NrfSIgXSA7IHRoZW4KKyAgICAgIHNhdmVfZW52IC1mICJcJHtlbnZfYmxvY2t9IiBzYXZlZF9l
bnRyeQorICAgIGVsc2UKKyAgICAgIHNhdmVfZW52IHNhdmVkX2VudHJ5CisgICAgZmkKKwogICBm
aQogfQogCi0tIAoyLjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
