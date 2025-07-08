Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 61A0FC8303C
	for <grub-devel@archiver.kernel.org>; Tue,  8 Jul 2025 20:55:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZFGJ-0007lQ-Sz; Tue, 08 Jul 2025 16:50:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZDwn-00051i-PW
 for grub-devel@gnu.org; Tue, 08 Jul 2025 15:25:50 -0400
Received: from mail-lf1-x135.google.com ([2a00:1450:4864:20::135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZDwi-0001rF-Jf
 for grub-devel@gnu.org; Tue, 08 Jul 2025 15:25:45 -0400
Received: by mail-lf1-x135.google.com with SMTP id
 2adb3069b0e04-54d98aa5981so6311487e87.0
 for <grub-devel@gnu.org>; Tue, 08 Jul 2025 12:25:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1752002738; x=1752607538; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=F4vwW1ke+X7jffaB/56EXPzyLYuwrViDCBAVrxjSfJo=;
 b=X9N1N/zFFEfsCoWNHwwLdq9WRg0+ks/g2ewmLjL/v1wTk2ObPt0FgItRWtS2vaVcKQ
 Ys1XeOkTwUKYfHFZeykFVkrcfMo7VmUSijl/91ubk1SNXCvE2+AnLEg3NmkYzKkh1GC6
 VQ1hMqGD2IapxJnQZJS8c8tezIf0tpytIdZ7U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752002738; x=1752607538;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=F4vwW1ke+X7jffaB/56EXPzyLYuwrViDCBAVrxjSfJo=;
 b=YkaehqErywQ5YX44pijo9MmoFOOcl9JHIjsDHygcU+47faVJVOsSFaQJoWkjFxhFvk
 M6fLOydm+FEYdFeiPkGSxsMHr6hY2e21Obj4aThEPxWa+0W5a3TID2/bY1RLMpGnU7bp
 ZAmRUhwqQDjgWQKH7bGA4tek/YqCNTW5pbk4tcAXX5WHPDgtdg0jX1NJJiKSLmxElB8l
 t7VxcQT+Ez98dJGtlhRcFnXnCELzUMv1ApP5lJSbxVmCHKYpQUaOsLMt2uoX7B95pCRF
 GxOxQGbyvUNorSgOYYJjCE9WogxC2rWuP6KF44ZzI3f4KCZII9SsBCu2lj852lmrs/+s
 1Vuw==
X-Gm-Message-State: AOJu0Yy66/HMVvJV1pkXVP2A3Ctkq72IcI3ndBYCF2GwnEWYDNgwE1cX
 UQWmeAMjJa+E3hciY90BAehn2ExBIpjNU1XXhH6vaM4ZwAwYRxhbKpXnT231NtTfCm1nqBsK/02
 NtDV6ZvbRUg==
X-Gm-Gg: ASbGncsvw9UT2cIdiyPLKd1K26aPkG1x+Q8ydA1RMRsTmJBzxGVfRQ17vUKXFHBGFoF
 FPzm4ulqEXn4J/k265ESUoO6CLUJsflaX6ncDHpueZ8C0Pmb8YVd+rNHWyavxN5p+dNWfcFhuoZ
 uy11UWHgUKjX5pnmv77zRMl3HjF5aenXgJZTf61HiEMbt3/KSHiYrBsM3uFOF+9Mwz3wR4OPXVd
 Ja2BRHcpPSEf8RY5H8g4y/8r8fuCZqMrs5egEpcLfl5TTU0NMkiHPHfF0aLkTsptT53sGm2wH9o
 +1wYYJcTsQfNGc033T5T0N7PzS6k8e2GQBqk7vtJniNal1QzACkXNQpaMPsR/38cZn3Gz3Hysqt
 E0sw4Lsi+RpdGNKsDAhmUOo5MpK3ZT4TvSAkOX0EN
X-Google-Smtp-Source: AGHT+IGM4Fic+3EYGgy+k9uv4MNkzqWf2xBzbjnFKQqf8y6Ka7nNngH05Rsyra3I/5u110xlIp1hsA==
X-Received: by 2002:a05:600c:83c4:b0:450:d04e:22d6 with SMTP id
 5b1f17b1804b1-454b4e6bbdcmr141898725e9.7.1751971431184; 
 Tue, 08 Jul 2025 03:43:51 -0700 (PDT)
Received: from localhost.localdomain (253.226.6.51.dyn.plus.net.
 [51.6.226.253]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3b470caa1a2sm12440085f8f.42.2025.07.08.03.43.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Jul 2025 03:43:50 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [RFC PATCH 2/5] kern/list: Add a grub_list_append function
Date: Tue,  8 Jul 2025 11:43:34 +0100
Message-ID: <20250708104340.20020-3-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250708104340.20020-1-frediano.ziglio@cloud.com>
References: <20250708104340.20020-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::135;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-lf1-x135.google.com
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

QWRkIGFuIGVsZW1lbnQgYXQgdGhlIGVuZCBvZiBhIGxpc3QuCgpTaWduZWQtb2ZmLWJ5OiBGcmVk
aWFubyBaaWdsaW8gPGZyZWRpYW5vLnppZ2xpb0BjbG91ZC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tl
cm4vbGlzdC5jIHwgMTAgKysrKysrKysrKwogaW5jbHVkZS9ncnViL2xpc3QuaCAgIHwgIDEgKwog
MiBmaWxlcyBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2tlcm4vbGlzdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vbGlzdC5jCmluZGV4IDA5NzYxYjBlNS4uYzVi
ZGFmOTRiIDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9saXN0LmMKKysrIGIvZ3J1Yi1jb3Jl
L2tlcm4vbGlzdC5jCkBAIC00Myw2ICs0MywxNiBAQCBncnViX2xpc3RfcHVzaCAoZ3J1Yl9saXN0
X3QgKmhlYWQsIGdydWJfbGlzdF90IGl0ZW0pCiAgICpoZWFkID0gaXRlbTsKIH0KIAordm9pZAor
Z3J1Yl9saXN0X2FwcGVuZCAoZ3J1Yl9saXN0X3QgKmhlYWQsIGdydWJfbGlzdF90IGl0ZW0pCit7
CisgIHdoaWxlICgqaGVhZCkKKyAgICBoZWFkID0gJigqaGVhZCktPm5leHQ7CisgIGl0ZW0tPnBy
ZXYgPSBoZWFkOworICBpdGVtLT5uZXh0ID0gTlVMTDsKKyAgKmhlYWQgPSBpdGVtOworfQorCiB2
b2lkCiBncnViX2xpc3RfcmVtb3ZlIChncnViX2xpc3RfdCBpdGVtKQogewpkaWZmIC0tZ2l0IGEv
aW5jbHVkZS9ncnViL2xpc3QuaCBiL2luY2x1ZGUvZ3J1Yi9saXN0LmgKaW5kZXggMDk0ZWFmOWNk
Li5jMTFjMTgwYTcgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9saXN0LmgKKysrIGIvaW5jbHVk
ZS9ncnViL2xpc3QuaApAQCAtMzMsNiArMzMsNyBAQCBzdHJ1Y3QgZ3J1Yl9saXN0CiB0eXBlZGVm
IHN0cnVjdCBncnViX2xpc3QgKmdydWJfbGlzdF90OwogCiB2b2lkIEVYUE9SVF9GVU5DKGdydWJf
bGlzdF9wdXNoKSAoZ3J1Yl9saXN0X3QgKmhlYWQsIGdydWJfbGlzdF90IGl0ZW0pOwordm9pZCBF
WFBPUlRfRlVOQyhncnViX2xpc3RfYXBwZW5kKSAoZ3J1Yl9saXN0X3QgKmhlYWQsIGdydWJfbGlz
dF90IGl0ZW0pOwogdm9pZCBFWFBPUlRfRlVOQyhncnViX2xpc3RfcmVtb3ZlKSAoZ3J1Yl9saXN0
X3QgaXRlbSk7CiBncnViX3NpemVfdCBFWFBPUlRfRlVOQyhncnViX2xpc3RfbGVuZ3RoKSAoZ3J1
Yl9saXN0X3QgaGVhZCk7CiAKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
