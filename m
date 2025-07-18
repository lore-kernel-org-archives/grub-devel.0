Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C185BC83F34
	for <grub-devel@archiver.kernel.org>; Fri, 18 Jul 2025 08:40:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ucgcV-0006kP-5V; Fri, 18 Jul 2025 04:39:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ucgcK-0006fl-O3
 for grub-devel@gnu.org; Fri, 18 Jul 2025 04:38:58 -0400
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ucgcI-0000qV-Ju
 for grub-devel@gnu.org; Fri, 18 Jul 2025 04:38:56 -0400
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-3a51481a598so944167f8f.3
 for <grub-devel@gnu.org>; Fri, 18 Jul 2025 01:38:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1752827933; x=1753432733; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to; bh=pY1m1BHm2AHnPTCxm4xWkmLSBQ7YdL6v0eqQYSz/jrc=;
 b=fb4IVjKqSYYM23LiF/HEgAC2lNPibxI4fZ4L64pwum41bnRcpn17buIZypuTomjdPH
 LCfIUy19VeJ3bjv/f4XS2sOTJujZ5Sv8jcSPAxCQ0euNfYCdnATz0u66W6wOaDy82MDh
 As1jNxVLZ2qlbLcVl3GFr9rlEoDyIeX37S3e8NIodIRCoQCrrP/jvdbCrznYOwMCbALr
 Zj7nJeARt9w+iqjr32WGRqmrfC9vSdUe7PvvHIa447d2wXXyAOtpEJzdJyNUKhRB/18x
 9aFTuZzA7MnCaDqc+8r4iPzV+drTYLXjm/ydR+X1R0S0wzyHAVWLbcjEyn7dJ7m3Fjvl
 j97w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752827933; x=1753432733;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=pY1m1BHm2AHnPTCxm4xWkmLSBQ7YdL6v0eqQYSz/jrc=;
 b=EB2ofUe6ZlWjzxqO8h0m+MExVxoAaKCRA5y8QqF+3ErPwrYdTClPFV73+o4bXGRvBt
 wTAaM1I5xVRSAmecp7YkcUE9BhGqyWWcEn6dR4k8pAsKDCJaeV1GuMWONh08wUt+chGr
 S3Qv0L7TRtNKtHqN6zM4IovHaYuDECP9ekxqKf8hKNjBWsK9fKLOfEtVzASElOYQlxyT
 vwxAEiDu1PkWEbNpBzJr0/WXrTJTF9NszjukXwEyc7LdEpgLaynG7EI9fE2BQxoqwN2b
 69Wo8GYbq7FlHJ0LCS51HcFGNY9Bvz/uPw+WmUQzWQvjNe9vR3H4Dnm8TVFWybVmd5D2
 72xA==
X-Gm-Message-State: AOJu0YyQTK6UUn32Ja/m0s/joEsGAmKKYbzWmrHvWVnDit17fO8edWqh
 4xPw9kxBtI9IEXXykBnQmzSLsza4KE5h1RXOrkR19B2wnWlK/d4p0H/JdLxDsgWfbITMGDIatRt
 Lm+VW
X-Gm-Gg: ASbGncsWg7W73pYO3TI8StdeHVJ88HwWNfMdBodEqY8UqX2gicroOSvldUiGZFJGW8H
 wlr5vF9XrPzIuCw95aI2Yieb5JfvfW4Xp24UeX1GziHYpwK3beBwDh+Em9vWMDEHRNoh1cTx66Q
 TRbqZdWcyDH1feZh5UVCQkZ0oSmRLwV2RA6ZA0N8ON9u5UPxON/GvbBagrCY2r4deCdLz/rMpZ+
 yhU4TCStUfsaVzY6fem0oVk3g7wdGpYPLADADTdwwvYMG55KtPEWewK9wNDBW/xu+trqTDIw04d
 +V8dMQQ27hA7upq0DoQtsbXwWfhv+VBI4cI5JYXwaSTOwAGX2NnuQFoqDo494/2CZVqcD3KtoQC
 SPiX9nTulnjdc6EBxpErj4U4Rar6Hu3+2+ep8ioLUu9A5QlqtYA==
X-Google-Smtp-Source: AGHT+IEuWf4pMq5KS/wMd2Bp0Y2G1MpfjiMY+QS7jnqzfDAmaPpDftTPZMlmmpveoB9oDUYHFIz1bA==
X-Received: by 2002:a05:6000:491b:b0:3b6:436:b8ea with SMTP id
 ffacd0b85a97d-3b60e4d1dddmr7051261f8f.6.1752827932845; 
 Fri, 18 Jul 2025 01:38:52 -0700 (PDT)
Received: from localhost (111-240-134-99.dynamic-ip.hinet.net.
 [111.240.134.99]) by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-31c9f29e44dsm4642872a91.39.2025.07.18.01.38.52
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Jul 2025 01:38:52 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [RFC PATCH 3/6] libgcrypt-grub: implement _gcry_get_hw_features()
Date: Fri, 18 Jul 2025 16:38:38 +0800
Message-ID: <20250718083841.9275-4-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250718083841.9275-1-glin@suse.com>
References: <20250718083841.9275-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=glin@suse.com; helo=mail-wr1-x42a.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW1wbGVtZW50IF9nY3J5X2dldF9od19mZWF0dXJlcygpIHdpdGggdGhlIGhhcmR3YXJlIGZlYXR1
cmVzIGRldGVjdGlvbgpmdW5jdGlvbiBmcm9tIGxpYmdjcnl0LgoKU2lnbmVkLW9mZi1ieTogR2Fy
eSBMaW4gPGdsaW5Ac3VzZS5jb20+Ci0tLQogLi4uL2xpYmdjcnlwdC1wYXRjaGVzLzA4X2FkZF9o
d2ZlYXR1cmVzLnBhdGNoIHwgNTEgKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQs
IDUxIGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2xpYmdj
cnlwdC1wYXRjaGVzLzA4X2FkZF9od2ZlYXR1cmVzLnBhdGNoCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wOF9hZGRfaHdmZWF0dXJlcy5wYXRjaCBiL2dydWIt
Y29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDhfYWRkX2h3ZmVhdHVyZXMucGF0Y2gKbmV3IGZp
bGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi4zZjM3MWQxZDAKLS0tIC9kZXYvbnVsbAor
KysgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzA4X2FkZF9od2ZlYXR1cmVzLnBh
dGNoCkBAIC0wLDAgKzEsNTEgQEAKK0Zyb20gMTQ2ODIzYmQxNjk1OGQ2YjgzODBjNzliNmVjODhi
ODliNjMzZjBlZSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb206IEdhcnkgTGluIDxnbGlu
QHN1c2UuY29tPgorRGF0ZTogRnJpLCAxOCBKdWwgMjAyNSAxNToyMTo1MSArMDgwMAorU3ViamVj
dDogW1BBVENIIDEvMl0gbGliZ2NyeXB0LWdydWI6IGltcGxlbWVudCBfZ2NyeV9nZXRfaHdfZmVh
dHVyZXMoKQorCitJbXBsZW1lbnQgX2djcnlfZ2V0X2h3X2ZlYXR1cmVzKCkgd2l0aCB0aGUgaGFy
ZHdhcmUgZmVhdHVyZXMgZGV0ZWN0aW9uCitmdW5jdGlvbiBmcm9tIGxpYmdjcnl0LgorCitTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KKy0tLQorIGdydWItY29yZS9saWIv
bGliZ2NyeXB0LWdydWIvc3JjL2h3ZmVhdHVyZXMuYyB8IDI4ICsrKysrKysrKysrKysrKysrKysK
KyAxIGZpbGUgY2hhbmdlZCwgMjggaW5zZXJ0aW9ucygrKQorIGNyZWF0ZSBtb2RlIDEwMDY0NCBn
cnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL3NyYy9od2ZlYXR1cmVzLmMKKworZGlmZiAtLWdp
dCBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvc3JjL2h3ZmVhdHVyZXMuYyBiL2dydWIt
Y29yZS9saWIvbGliZ2NyeXB0LWdydWIvc3JjL2h3ZmVhdHVyZXMuYworbmV3IGZpbGUgbW9kZSAx
MDA2NDQKK2luZGV4IDAwMDAwMDAwMC4uMzNlNzU0YTJlCistLS0gL2Rldi9udWxsCisrKysgYi9n
cnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL3NyYy9od2ZlYXR1cmVzLmMKK0BAIC0wLDAgKzEs
MjggQEAKKysjaW5jbHVkZSA8Y29uZmlnLmg+CisrI2luY2x1ZGUgPHN0ZGlvLmg+CisrI2luY2x1
ZGUgPGN0eXBlLmg+CisrI2luY2x1ZGUgPHN0ZGxpYi5oPgorKyNpbmNsdWRlIDxzdHJpbmcuaD4K
KysjaW5jbHVkZSA8c3RkYXJnLmg+CisrI2luY2x1ZGUgPHVuaXN0ZC5oPgorKworKyNpbmNsdWRl
ICJnMTBsaWIuaCIKKysjaW5jbHVkZSAiaHdmLWNvbW1vbi5oIgorKworK3Vuc2lnbmVkIGludAor
K19nY3J5X2dldF9od19mZWF0dXJlcyh2b2lkKQorK3sKKysgIHN0YXRpYyBib29sIGRldGVjdGVk
OworKyAgc3RhdGljIHVuc2lnbmVkIGludCBod19mZWF0dXJlczsKKysKKysgIGlmIChkZXRlY3Rl
ZCA9PSB0cnVlKQorKyAgICByZXR1cm4gaHdfZmVhdHVyZXM7CisrCisrI2lmIGRlZmluZWQoX194
ODZfNjRfXykKKysgIGh3X2ZlYXR1cmVzID0gX2djcnlfaHdmX2RldGVjdF94ODYoKTsKKysjZW5k
aWYKKysKKysgIGRldGVjdGVkID0gdHJ1ZTsKKysKKysgIHJldHVybiBod19mZWF0dXJlczsKKyt9
CistLSAKKzIuNDMuMAorCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
