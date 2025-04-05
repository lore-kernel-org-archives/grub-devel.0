Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 56EE7C36010
	for <grub-devel@archiver.kernel.org>; Sat,  5 Apr 2025 18:03:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u17qi-0002GJ-4f; Sat, 05 Apr 2025 14:02:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u17qf-0002G0-UU
 for grub-devel@gnu.org; Sat, 05 Apr 2025 14:02:29 -0400
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u17qd-0005GE-Ut
 for grub-devel@gnu.org; Sat, 05 Apr 2025 14:02:29 -0400
Received: by mail-lf1-x131.google.com with SMTP id
 2adb3069b0e04-5499614d3d2so3481765e87.3
 for <grub-devel@gnu.org>; Sat, 05 Apr 2025 11:02:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743876145; x=1744480945; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=5A4GHyONiz4fAJUeVQ0qP4n+TgvtWJQ9HvAIlr90Pl4=;
 b=h9lQpXp7qS4X7L6KCyM6w9jzurj57yfD1xyraHr0MFJUc9iz2KNTWGsiUCaFybYNef
 dzbX6WM7SyQMihpJxLZYlVvVgpC2JMeemg3EawCCbW9rJZderXijfdclC0SKUG9QI6rX
 IkQ7MPmJaAU9BfCYtG3HceWrxCmBp3fJlcen/c+gAa6+dC+OfIntrI6qihtk/7Yqzhzr
 NCiQFzFiJcCPrAlFN4WkJNt4gcYdNTRdrH5TcN9Z/j4+ZP1JO/CupMmJ/OliMBqcaS30
 wQsH2DxUCfjYuBLqoOhROlpbNnwVFoWPnQCSNVd5Gbld/csAGLT6zLZY1Q2M1Gwi6inT
 VLyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743876145; x=1744480945;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=5A4GHyONiz4fAJUeVQ0qP4n+TgvtWJQ9HvAIlr90Pl4=;
 b=lTVDYES3WMa56sDfo5ucBtIywdi59vt4Uy5k3kk5W144eH61qYsft/QytmZBis5pWL
 MB/IdnamA1T8PnuACxhFwOCYHdCI2WtUzsZYYxW0H3+Q/OgSmpMHJBifQYkfkfXSE8+w
 PwxYnfyEOlJlpYjyc2CzE+khB4RgsY2X+oHMttGZzRznkg0y+alerdLWWwWXhFFDymE2
 MqerDcNJ3mX30kA1gUzOgB4ZSnHgqQwmQ/S3sKgMnaHEZJz3r3DckPDyoZQDHP4qk2oU
 HwNQ7CNreI3o5z/gOf1wGgQFo0cHfawswRkxCy96a90IGucVX7ig3q3dd1lgPPGTfPXF
 Bg9Q==
X-Gm-Message-State: AOJu0YygKbxs0VjtK8IJwBCWN/VOPtIy0qybqtaoBLo5pJMm3Q30e6HW
 2TUa2QtNHeeOlHDnqcXUlCc8p2lUL6IuIdFpPnh+i8U9Eqz6YSbYJTXR0Q==
X-Gm-Gg: ASbGncsIPxNwFezxxdV4W+Ie5t1DQ0bbWgJm6ze984v0CAx2tOkga4PYJP/s0JNpgyT
 uxq3vdViGT4Jgvw5SsssFhUlpTX9Q5dvVJkAntrMj01ELIlKbAsokhy8Urc120fkvb3o3X8W8BB
 20Rs6l6vyh+TOk6rx04vv5RrplH40F4XHHlVdMu9f21LX7VEwXnl7LwBk015ZKkb7C2whnOwK+K
 zhfuUyoEEYglcARCX8lKhL49fyHHgyX27WXhW0AJRHFZk1Jo+zXBUZJ8blKYqcg05X3xzSlobaB
 PkQdrse3fEaJ4cSYbB57nRGkqv0vwVYT154uiA==
X-Google-Smtp-Source: AGHT+IGqvufdGyaWWMeylkhB9qonVL4/ixCXJvhdMrF10GjT1DAYNM/H+JAdVtEhAcoz95FPakMhwQ==
X-Received: by 2002:a05:6512:696:b0:542:91a5:2478 with SMTP id
 2adb3069b0e04-54c232fa97bmr2160386e87.32.1743876145197; 
 Sat, 05 Apr 2025 11:02:25 -0700 (PDT)
Received: from localhost ([194.4.164.112]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54c1e5cc52csm742133e87.105.2025.04.05.11.02.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Apr 2025 11:02:24 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH] loongarch64: Use la.pcrel instead of la.
Date: Sat,  5 Apr 2025 21:01:53 +0300
Message-ID: <20250405180206.670646-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::131;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x131.google.com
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

bGEucGNyZWwgdW5saWtlIGxhIHNob3VsZCB3b3JrIGV2ZW4gYWJvdmUgNEdpQiBtYXJrLgoKU2ln
bmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQog
Z3J1Yi1jb3JlL2tlcm4vbG9vbmdhcmNoNjQvZWZpL3N0YXJ0dXAuUyB8IDQgKystLQogMSBmaWxl
IGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUva2Vybi9sb29uZ2FyY2g2NC9lZmkvc3RhcnR1cC5TIGIvZ3J1Yi1jb3JlL2tlcm4v
bG9vbmdhcmNoNjQvZWZpL3N0YXJ0dXAuUwppbmRleCA4N2NmYjIzZWEuLmE2NDc2YjM2MCAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vbG9vbmdhcmNoNjQvZWZpL3N0YXJ0dXAuUworKysgYi9n
cnViLWNvcmUva2Vybi9sb29uZ2FyY2g2NC9lZmkvc3RhcnR1cC5TCkBAIC0yNiw5ICsyNiw5IEBA
IEZVTkNUSU9OKF9zdGFydCkKIAkgKiBFRklfU1lTVEVNX1RBQkxFIGFuZCBFRklfSEFORExFIGFy
ZSBwYXNzZWQgaW4gJGExLyRhMC4KIAkgKi8KIAotCWxhIAkJJGEyLCBFWFRfQyhncnViX2VmaV9p
bWFnZV9oYW5kbGUpCisJbGEucGNyZWwJJGEyLCBFWFRfQyhncnViX2VmaV9pbWFnZV9oYW5kbGUp
CiAJc3QuZAkJJGEwLCAkYTIsIDAKLQlsYQkJJGEyLCBFWFRfQyhncnViX2VmaV9zeXN0ZW1fdGFi
bGUpCisJbGEucGNyZWwJJGEyLCBFWFRfQyhncnViX2VmaV9zeXN0ZW1fdGFibGUpCiAJc3QuZAkJ
JGExLCAkYTIsIDAKIAogCWIJCUVYVF9DKGdydWJfbWFpbikKLS0gCjIuNDkuMAoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
