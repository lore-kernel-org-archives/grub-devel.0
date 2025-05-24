Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 94C93C5AE59
	for <grub-devel@archiver.kernel.org>; Sat, 24 May 2025 20:26:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uIvQc-0007ag-O5; Sat, 24 May 2025 16:25:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uIvQT-0007Iv-89
 for grub-devel@gnu.org; Sat, 24 May 2025 16:25:02 -0400
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uIvQR-0002JX-BF
 for grub-devel@gnu.org; Sat, 24 May 2025 16:25:00 -0400
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-32909637624so11531641fa.1
 for <grub-devel@gnu.org>; Sat, 24 May 2025 13:24:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748118297; x=1748723097; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=0IA866Pipxi/7v5QhYqHwLKoMDOEV37xbunwBOS070o=;
 b=R+LfiRvOK9kFWnbJz0fz9XoGFruK360AxaGYBoOmc05BRJbW6xkrH9zYd1bXwF1pI8
 TFHWHGUntC8vi1pL64z98nZZBZ64TPL9czNYmIyCi6LMyUEmVJ+dIXwFisaTaBRsRxNJ
 7utNvsZm3p5Nvur9R1ykW/8ybraTMQDf6TYtlGuMot6tJaM9QfmADk64qbWeDbfEGnBS
 WtjbtnB1wXkfx2hNhs60h01oc+iKFjoBkNv/STSwPH0sRcMJG+eGJ+L/rkyAGtJIXgqU
 sUbUG2w5F/1fk/OdYRyoBYGdysBaD0xVh3C4GBdSWUZT3F/aQT77Rxp1JaDoCc3ri6hc
 bQIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748118297; x=1748723097;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=0IA866Pipxi/7v5QhYqHwLKoMDOEV37xbunwBOS070o=;
 b=EF11s78AUTmsPHuO4fnsAPeZQPA8njo1nwWCHB5WIdOhE2sQEfiWh7xpPXaLDljPIr
 XQrVo1DRolAHdUJC2LguC5AvSZNOrG8u+ehBImmtoP1wL2RAZkuaYE8X2xXLg5YvKJeL
 aeMh6f0AoK9N/4E5tq2rqpFn2477LP373v/8gQQEM5egEa0P0Vqq8diNuE+ioGxNEHEc
 wAukx/MbbAAU/Bk/qDBe8ewgsmhatc5UvMYdAHI0DMzjMaohUEM6aPcvxnyyLp512eYx
 PHPbPPCvgh9g7ax2JHFzKLYppWTKAQQDBwXSH9C2aQeeXGpBikwyDN4byrAPLJrFEhU9
 OIKA==
X-Gm-Message-State: AOJu0Yxb8tISZIKT2t1Gcforu3tVA9OZ/7J76dhXh+kTfOL0VuT3fqpi
 CgSJXaezj+fZIXKGQHM2X5YBguuxgIjKWSpeaQwAvXE8ImBwXjmKxYF2n8zbGQ==
X-Gm-Gg: ASbGncs5CqppVXwjEAUcN6JIamw1/7DdTRQEEdUpCHAMCJnbZMs+oRj0VJRn3jwJxKd
 i1wvTOE1QE0+TOYQP185r9QTrV0aP8J1/sOjEtSgpA/EjqaYXSCLhW7A4BcNj2/3v2vtgANJo+P
 8pAEVk2dgWc+DalBIRkFDZYOrEH7hvS8uaUB8mNI0dYvN3P7N0BZsN/HNF3zcOIOSsb1TcxvCYI
 KN2efJQG1x2iP5wMoh65zXapNpWxKEWVvd+PhnUWg4IxyY+7Zm9vQD+cGMKYWSE+SvgjE/HiHPK
 jiXjreF3F05hu90OuvTTXcEq7qLgNe9CgnZevert9u2t4Uv1hSC9a61c/i2FwW4lQg==
X-Google-Smtp-Source: AGHT+IHUg5PV+5k8P74KMrJlEKIV388LKmimBMU4Iz3yRdtfNGHQPyjwlwg5bROTLbvdQ6WQSggOzw==
X-Received: by 2002:a05:651c:1608:b0:30b:efa3:b105 with SMTP id
 38308e7fff4ca-3295b9f2defmr10915651fa.19.1748118296970; 
 Sat, 24 May 2025 13:24:56 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-328084caa90sm40724311fa.43.2025.05.24.13.24.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 24 May 2025 13:24:56 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v13 13/13] libgcrypt: Don't use 64-bit division on platforms
 where it's slow
Date: Sat, 24 May 2025 20:23:05 +0000
Message-ID: <20250524202424.840406-14-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250524202424.840406-1-phcoder@gmail.com>
References: <20250524202424.840406-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22a;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22a.google.com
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

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogLi4uL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wN19kaXNhYmxlXzY0ZGl2LnBhdGNoICB8IDE1
ICsrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDE1IGluc2VydGlvbnMoKykKIGNyZWF0
ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzA3X2Rpc2FibGVf
NjRkaXYucGF0Y2gKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVz
LzA3X2Rpc2FibGVfNjRkaXYucGF0Y2ggYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVz
LzA3X2Rpc2FibGVfNjRkaXYucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAw
MDAwLi5iYjQ3YmRmYWIKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlw
dC1wYXRjaGVzLzA3X2Rpc2FibGVfNjRkaXYucGF0Y2gKQEAgLTAsMCArMSwxNSBAQAorRG9uJ3Qg
dXNlIDY0LWJpdCBkaXZpc2lvbiBvbiBwbGF0Zm9ybXMgd2hlcmUgaXQncyBzbG93CisKK2RpZmYg
LS1naXQgYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC9tcGkvbG9uZ2xvbmcuaCBiL2dydWItY29y
ZS9saWIvbGliZ2NyeXB0L21waS9sb25nbG9uZy5oCitpbmRleCAyMWJkMWE3ZWYuLjY3MjQ0ODcy
NCAxMDA2NDQKKy0tLSBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvbXBpL2xvbmdsb25n
LmgKKysrKyBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvbXBpL2xvbmdsb25nLmgKK0BA
IC0xNzExLDcgKzE3MTEsNyBAQCB0eXBlZGVmIHVuc2lnbmVkIGludCBVVEl0eXBlIF9fYXR0cmli
dXRlX18gKChtb2RlIChUSSkpKTsKKyAgIH0gd2hpbGUgKDApCisgCisgLyogVXNlIGRvdWJsZSB3
b3JkIHR5cGUgaWYgYXZhaWxhYmxlLiAqLworLSNpZiAhZGVmaW5lZCAodWRpdl9xcm5uZCkgJiYg
ZGVmaW5lZCAoVURXdHlwZSkKKysjaWYgIWRlZmluZWQgKHVkaXZfcXJubmQpICYmIGRlZmluZWQg
KFVEV3R5cGUpICYmICFkZWZpbmVkKF9fYXJtX18pICYmICFkZWZpbmVkKF9fbWlwc19fKSAmJiAh
ZGVmaW5lZChfX3Bvd2VycGNfXykKKyAjICBkZWZpbmUgdWRpdl9xcm5uZChxLCByLCBuaCwgbmws
IGQpIFwKKyAgIGRvIHsJCQkJCQkJCQlcCisgICAgIFVXdHlwZSBfX2QgPSAoZCk7CQkJCQkJCVwK
LS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
