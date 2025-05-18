Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B8110C3ABC9
	for <grub-devel@archiver.kernel.org>; Sun, 18 May 2025 19:49:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uGk0J-0001XY-6P; Sun, 18 May 2025 15:48:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uGk0G-0001X1-29
 for grub-devel@gnu.org; Sun, 18 May 2025 15:48:57 -0400
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uGk0E-0000KR-ML
 for grub-devel@gnu.org; Sun, 18 May 2025 15:48:55 -0400
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-43edb40f357so29489575e9.0
 for <grub-devel@gnu.org>; Sun, 18 May 2025 12:48:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747597731; x=1748202531; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=5Ud5wNkAmvXYqDpJqHDJaN1F5vx8X8wC3hOMGEyMkeQ=;
 b=QflFUx14XOjpKo5EWhT20oDvD81sSiWZYfiru77llw+VNdmr5cgQBHrhTEkY+d7XZp
 xo9TdM1f6hO498+es8lHMNJVc6/0xKLGXxtIKCy7Ne/J7Gj4hhFP3ws6cGEBTEGitTnl
 mRbQxjoQ5W/LDI4gk8/r3zH3v8Jmh+LqacsohPUpkCzi9/cbb2Qo0rG6tAh/7LRyRa5B
 oPBgbVol5kYwt8iUHWWD4wSoplFyQBV4vmcpNWUm07dCLAp536yTmycxXxBkMOBwidk/
 SJ5TUSOItI+OpXStVXECKEg6QzBWKmYFdSp5V57NvvYz2Lb4xhR/lnBgvYXXIj1bB1ZN
 w2YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747597731; x=1748202531;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=5Ud5wNkAmvXYqDpJqHDJaN1F5vx8X8wC3hOMGEyMkeQ=;
 b=syuW+6rculuDNUVaD9DEytfpdh4dQ1JhLh6I6R2YUEIkGpLt7FqiHhpM7bsXfKwzfY
 lDCjJjc+ZbeJ/IFkQz0XpVUNcdrq5dUy1Qhz3epTvQ+YkoK0pvR9CzGMmVxSzmKnPLRn
 zGBx/IpvC42MA2wyVAw2hOsal3MD9QQ5Q1/46y4f1l6DSxv1J/RMQzXDyxVSAsAff+HH
 yT+oYx7GLLYrcJysVN+MSJNlM/yoQsrPYocDIlteb5GMc9SA7t0kErozeJpPlHIdAWIM
 itL2jbtLCNDYiiGiMErOBRPrSfOqrSUuAW89hL2EdkPQrKvy0YE96nlo+VYVhXWV/5Rj
 TaUA==
X-Gm-Message-State: AOJu0Yz/igc+tXaO27Qljsr43DYlo4nsMEcFj70CGzjhGOOjieQvDFqj
 /Legh9dIVtJgA+x4E9dpmE5vC5VGRTTkp0jiv/Nw0laWkFw3ozr3q47DYPQq1w==
X-Gm-Gg: ASbGncuk2ulZ1hXesM8TKJrt7fBWvSnwnh582GWqRst+3DH+KBDHyla/1Z8hJeRmjFY
 d9YWhYlEkUXoKt1HAjo1Aqojwq7PndZACBA5OhsLAtVH6aNsD+psSKgqNHi4SD/9J+Kd7TvkbWL
 EFXmVFnJDwM71XPUVNIhO2XIytIzWnSARryXi611+zr7AZ+KpThjPiCawmbppjVkQAyNZMj937J
 tQbPYbTjFPrw0xpVVjgRLyNF5wVbpho4zBPlp154rfFjFqhM/PF1WDDoFWMCJV5m3mXFWi+Nu/v
 TlLalRMrQP9EhgKK39t6RH1JhH49BNKqIo5xVfqdyLXyLpVvwYM2ILTekiwofP3/6tTwBwO6Eqe
 O
X-Google-Smtp-Source: AGHT+IE7aPFTURWIJVrjwo1tvsRfbl4y/CZf4NPUwG2Xx/qHAIO+fOZxJq/rJVTikzhY7pAxYjdhlQ==
X-Received: by 2002:a05:6000:230a:b0:3a3:64d2:cee2 with SMTP id
 ffacd0b85a97d-3a364d2d10dmr5913038f8f.45.1747597731126; 
 Sun, 18 May 2025 12:48:51 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.11])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3a35ca4d204sm10355714f8f.10.2025.05.18.12.48.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 18 May 2025 12:48:50 -0700 (PDT)
From: khaalid cali <khaliidcaliy@gmail.com>
X-Google-Original-From: khaalid cali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: khaalid <khaliidcaliy@gmail.com>
Subject: [RFC PATCH 2/2] include/efi/efi: Add the prototype
Date: Sun, 18 May 2025 19:48:16 +0000
Message-ID: <20250518194823.1546-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wm1-x32e.google.com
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

RnJvbToga2hhYWxpZCA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KClRoZSBmdW5jdGlvbiBwcm90
b3R5cGUuCgpTaWduZWQtb2ZmLWJ5OiBraGFhbGlkIDxraGFsaWlkY2FsaXlAZ21haWwuY29tPgot
LS0KIGluY2x1ZGUvZ3J1Yi9lZmkvZWZpLmggfCAzICsrKwogMSBmaWxlIGNoYW5nZWQsIDMgaW5z
ZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lZmkvZWZpLmggYi9pbmNsdWRl
L2dydWIvZWZpL2VmaS5oCmluZGV4IGE1Y2Q5OWU1YS4uM2MzOGUyODM0IDEwMDY0NAotLS0gYS9p
bmNsdWRlL2dydWIvZWZpL2VmaS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9lZmkvZWZpLmgKQEAgLTEx
NSw2ICsxMTUsOSBAQCBpbnQKIEVYUE9SVF9GVU5DIChncnViX2VmaV9jb21wYXJlX2RldmljZV9w
YXRocykgKGNvbnN0IGdydWJfZWZpX2RldmljZV9wYXRoX3QgKmRwMSwKIAkJCQkJICAgICBjb25z
dCBncnViX2VmaV9kZXZpY2VfcGF0aF90ICpkcDIpOwogCit2b2lkIAorRVhQT1JUX0ZVTkMgKGdy
dWJfZWZpX3BlcnJvcikgKGdydWJfZXJyX3QgZXJyLCBjb25zdCBjaGFyICpzLCBncnViX2VmaV9z
dGF0dXNfdCBzdGF0dXMpOworCiBleHRlcm4gdm9pZCAoKkVYUE9SVF9WQVIoZ3J1Yl9lZmlfbmV0
X2NvbmZpZykpIChncnViX2VmaV9oYW5kbGVfdCBobmQsCiAJCQkJCQljaGFyICoqZGV2aWNlLAog
CQkJCQkJY2hhciAqKnBhdGgpOwotLSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
