Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 04623CD342E
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 08:01:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slOTK-00075O-Eu; Tue, 03 Sep 2024 04:01:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1slOT7-0006xd-3F
 for grub-devel@gnu.org; Tue, 03 Sep 2024 04:00:59 -0400
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1slOT4-0004Vi-Mi
 for grub-devel@gnu.org; Tue, 03 Sep 2024 04:00:52 -0400
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-a8a1acb51a7so102804766b.2
 for <grub-devel@gnu.org>; Tue, 03 Sep 2024 01:00:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1725350447; x=1725955247; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=TcdlWM4ufYCVtH8Swony9PLqZ+fRvEPs4f/LBigS9B0=;
 b=k2/bJ8lFLLa5AGduLYaKc5753/gK5VNGONVCWlioLbqK9DqN8NGbSeBp8Nw9qnGajZ
 hlMJvbxBUeg9KJbp1ZTQF7BIHRYaI6kRZBtKKLXsaZ3yZi6jmc0u/uYnM3XqvCnq9W2B
 rt4b2IYvI9KFBjVU8yvoUoK5zhJ5AlldLgsaM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725350447; x=1725955247;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=TcdlWM4ufYCVtH8Swony9PLqZ+fRvEPs4f/LBigS9B0=;
 b=SXhOs9yCR+5X1WB3Erku1SGmSPDDRk8R2v4dL5R90V6/zN7s/YZP/VimxdVXbmmXPh
 yMtDv05xqaJC9dWvbQWhhU7PMRHETa+ASaF1m6LXenCvm0c68KwDO5Rdk4140QpdwGaU
 A6JrJXbSGxG3P76zP906x+sFj8L0likXl0ZPXcHXG+Bkba5gmcfUeKUgq9n/KlSL+iFE
 /XqGYkP07udSu+8hWTtHwEwVmnTI0EZWUZVULocvYe6ubL0Octn2/ODyzvBjRZLjA0gO
 I6XOhVWwjgpIIMnRXpkeagMSNM55KIgT4zHtY+Z2f0V5zQLxhPmg0FHON95Dde6I7JBe
 b/sA==
X-Gm-Message-State: AOJu0Yy+5wOB4yVPbJ0JSrwfWed8AmUEeQ0nnU/5hHm63dVVtV4VdU77
 R7FmEWqP1kmJy/cGNEVbPFHH/8L19S+kR3IrojE9qZYQsPVhA4YGmXccX3rSUaiQf5CDxu2U51j
 O
X-Google-Smtp-Source: AGHT+IHSyNK5iDyVkPSxVF5jMPBEHmEjqWcula2c2DtLiORK/pZrcjYQ8AMDJIL5VLqOnKfUr1YEww==
X-Received: by 2002:a17:907:97d4:b0:a6f:1443:1e24 with SMTP id
 a640c23a62f3a-a8a1d326055mr185423266b.34.1725350446897; 
 Tue, 03 Sep 2024 01:00:46 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a89891d80fcsm650902966b.181.2024.09.03.01.00.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Sep 2024 01:00:45 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH] loader/efi: Update comment
Date: Tue,  3 Sep 2024 09:00:27 +0100
Message-ID: <20240903080033.2047077-1-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.46.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62c;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ej1-x62c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

VGhlIGZ1bmN0aW9uIGNhbGxlZCBpcyBncnViX3V0ZjhfdG9fdXRmMTYuCgpTaWduZWQtb2ZmLWJ5
OiBGcmVkaWFubyBaaWdsaW8gPGZyZWRpYW5vLnppZ2xpb0BjbG91ZC5jb20+Ci0tLQogZ3J1Yi1j
b3JlL2xvYWRlci9lZmkvbGludXguYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlv
bigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xp
bnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCmluZGV4IGJmYmQ5NWFlZS4uODAz
ZDI1NDFkIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCisrKyBiL2dy
dWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKQEAgLTIxNiw3ICsyMTYsNyBAQCBncnViX2FyY2hf
ZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKGdydWJfYWRkcl90IGFkZHIsIGdydWJfc2l6ZV90IHNpemUs
IGNoYXIgKmFyZ3MpCiAKICAgZ3J1Yl9kcHJpbnRmICgibGludXgiLCAibGludXggY29tbWFuZCBs
aW5lOiAnJXMnXG4iLCBhcmdzKTsKIAotICAvKiBDb252ZXJ0IGNvbW1hbmQgbGluZSB0byBVQ1Mt
MiAqLworICAvKiBDb252ZXJ0IGNvbW1hbmQgbGluZSB0byBVVEYtMTYgKi8KICAgbG9hZGVkX2lt
YWdlID0gZ3J1Yl9lZmlfZ2V0X2xvYWRlZF9pbWFnZSAoaW1hZ2VfaGFuZGxlKTsKICAgaWYgKGxv
YWRlZF9pbWFnZSA9PSBOVUxMKQogICAgIHsKLS0gCjIuNDYuMAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
