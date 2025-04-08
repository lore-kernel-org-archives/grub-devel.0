Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B1E95C369A2
	for <grub-devel@archiver.kernel.org>; Tue,  8 Apr 2025 15:17:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2AhO-0001Gy-Ne; Tue, 08 Apr 2025 11:17:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2AhL-0001GX-NM
 for grub-devel@gnu.org; Tue, 08 Apr 2025 11:17:12 -0400
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2AhH-0008Da-RI
 for grub-devel@gnu.org; Tue, 08 Apr 2025 11:17:09 -0400
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-43d2d952eb1so38724035e9.1
 for <grub-devel@gnu.org>; Tue, 08 Apr 2025 08:17:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744125425; x=1744730225; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=BrH9kLwIhx7YzhGdiDoCF1Zr89+FKKZNyNR/25YdT98=;
 b=jrTmNMFw8GlLdrq6FZKSBtg51tzCJk4RjtXjuGgWyQ3+SpyPxb/XJrjZoMivJRcGBh
 VSdDvqxICHus2a9GYEwVqGW70kV0xRzGpVCIsD+ziYtWtKB0akIiZzzDT39B4brYxDXn
 WV4QvBtsZu2jFGYJM8OINuG9AEiDx5HRfA2GRIfmLvBsm3JU417nZQqWbikaAXKkHZHM
 KzLZ/BISTgz+EpTrCJgvNzhj4GYUoMvwOzqayOuXVLOyX6tQB/6A0dxzHnMlHK2uuEYX
 tZrnwzZKfI/w9f6+Gp1C9n+1o7Ixa5VX74YoDIkbuzb6jiHoqDhW+ngkuqhj4r9Ek5zR
 VPeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744125425; x=1744730225;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=BrH9kLwIhx7YzhGdiDoCF1Zr89+FKKZNyNR/25YdT98=;
 b=jm1IHW92e3Jvl9QpPRoSYi6w3cSISzv0rq8DlgvmjrsutuKrxSCpI+BBiLWS0HLrsP
 bwSpjKy0eTWmSb8qynHgQM5bAkJKKg+r97Rkvn4cPlhHgpTaDbwL2I9+maIdKx89vOdo
 AjgKUClxAVK2CBNHb2Cmi9Y8F9gm+2kUk/wZBijsPzeuqywrS37NP8aPO6Dys1bpYzej
 LAXbALSgPNtV40c/rzonFLfRvx/ElpKIIalf8JG+8fQAq4FuzxpOCyF0DrEvEVsJ+0W7
 ULco+tBITEL4TlsuAIVtl/M41BKIO6QLNoeACuJEOJRc+5+HrR0xZMUXrrPHb9mdGzXG
 V80Q==
X-Gm-Message-State: AOJu0YwZsl6gojdtUhD3iK+ORqZQpOMdyYuZ0J7XWazM62ruJ9GaagyW
 WtCI7/E0pja9+YdNGwJWsNJ+M1j332yVKbKLe7K+cy/S3G5j7YCBtMUOoQKc
X-Gm-Gg: ASbGnctGZgVMMkjMpaor50Q+gYKGeP8Hv5WRP0xFdrd0wJ7hZfiOQe+ZJgf6bFg0D6q
 cI0ZYZV1/+qLDgsuMIFNL8caC83X3U1lu8nfTIYdKe4dsRAq8c8GUfHDRVaAO2MFXD8rCGRbsfX
 1z21fFUR5T6x0tCGAeyIM+pIuAiM7kv1amJRZAJEsL/32O77A1zyNaYaQUQriSRex6ypVr9Z2vf
 WhUQYdYCnirYwa25Y9zwxI+6aY7BJHdbFiYUWUmsZjkZHzO/Cv4s4FxGk9TOjsroao77Kk3Zlxh
 6bAvxn4isWB1yq5qNxPtTuiFnA3NYOsVIao=
X-Google-Smtp-Source: AGHT+IEC+ywTZS9t4gmUENOEp2k2twxjBM+4akey+PyvxO3+tGN6pDmTTDKinlRJUypcCM5q9FQI0Q==
X-Received: by 2002:a05:600c:a013:b0:43c:f8fc:f686 with SMTP id
 5b1f17b1804b1-43ee0616fedmr154148865e9.3.1744125424672; 
 Tue, 08 Apr 2025 08:17:04 -0700 (PDT)
Received: from localhost ([5.166.19.28]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43ec163156bsm32055725e9.7.2025.04.08.08.17.03
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Apr 2025 08:17:04 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH 0/3] Use -shared compilation instead of -Wl,-r
Date: Tue,  8 Apr 2025 15:16:22 +0000
Message-ID: <20250408151657.3303174-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x32f.google.com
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

LVdsLC1yIGlzIGEgcGFydGlhbCBsaW5raW5nIGFuZCB0aGlzIGZpbGUgaXMgb25seSBpbnRlbmRl
ZCBhcyBpbnRlcm1lZGlhdGUKcmVzdWx0IGZvciBsaW5rZXIsIG5vdCByZWFsbHkgaW50ZW5kZWQg
Zm9yIGFueSBvdGhlciB1c2UuIFRvIG1ha2UgdGhlbQp1c2FibGUgd2UgZW5kIHVwIGRvaW5nIGFs
bCB0aGUgbGlua2VyIGpvYiB0d2ljZSBvdmVyOiBpbiBta2ltYWdlIGFuZAppbiBydW50aW1lLiAt
c2hhcmVkIG9uIHRoZSBvdGhlciBoYW5kIGlzIG1lYW50IHRvIGJlIGxvYWRlZCBhbmQgcmVsb2Nh
dGVkCmFuZCBoZW5jZSBpdCdzIHNpbXBsZXIgdG8gdXNlLgoKVGVzdGVkIG9uCmkzODYtcGMsIHg4
Nl82NC1lZmksIHBvd2VycGMtaWVlZTEyNzUsIGFybS1lZmksIHJpc2N2NjQtZWZpLAphcm02NC1l
ZmksIHNwYXJjNjQtaWVlZTEyNzUsIG1pcHNlbC1sb29uZ3NvbiwgbWlwcy1tYWx0YSBhbmQKbG9v
bmdhcmNoNjQtZWZpIHVzaW5nIHFlbXUKClRlc3RlZCBvbiBpYTY0LWVmaSB1c2luZyBza2kKVGVz
dGVkIG9uIGVtdQoKQ291bGRuJ3QgdGVzdCBvbiByaXNjdjMyIGFzIEkgY291bGRuJ3QgZmluZCBy
aXNjdjMyLWVmaSBmb3IgcWVtdSwgb3IgYW55CmJvYXJkIGZvciB0aGlzIG1hdHRlci4KCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
