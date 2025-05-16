Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5F550C3ABD8
	for <grub-devel@archiver.kernel.org>; Fri, 16 May 2025 19:12:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uG0TI-00063T-8Z; Fri, 16 May 2025 15:11:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uG0TG-000614-Bu
 for grub-devel@gnu.org; Fri, 16 May 2025 15:11:50 -0400
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uG0TE-0008Ij-Li
 for grub-devel@gnu.org; Fri, 16 May 2025 15:11:50 -0400
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-3a0ebf39427so2295772f8f.3
 for <grub-devel@gnu.org>; Fri, 16 May 2025 12:11:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747422706; x=1748027506; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=mTqgfl+7OkVL4EFOc2Z7A2UMG/vLxqls/EwDXEYB9bY=;
 b=OroAkIs/3ABpekwXl+W5hO8cQ2Ij7QB0z4+fgT+ZXAyeylCd1ALGT2IukqBUz22AM1
 rHvIbMeO2c+Q2YId70pd3uV024bRzdHN0MIfU6FuhmCw7B7OIpttu8ZOExtGcvQ77NYU
 tzgIDHOX2o5JNWb2npVashdcMfVfotAoAnWbmCQ75cAn3j7SGQGzcP6ZK0z4lzDHA579
 Qp3x0xSq1I/iTJDVTODIkyvhxlkaszg9C2iCsa0PZEHMGd8XEsxT7dxT36VjeeymbDMV
 UYYPh0MRRssnla/WmWbqyCCIALUnATM8wgpgwH1EbOjuMqvZ1lxXsmOnN4eTtRJrJX+o
 9E+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747422706; x=1748027506;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=mTqgfl+7OkVL4EFOc2Z7A2UMG/vLxqls/EwDXEYB9bY=;
 b=shN0nRCWLrc7Jmy2V0mmqzrwS5Kfk97Dp6dh2ednQ4Jw830rAMyq5ArMiO2M75Ci2U
 0B3dQj+dPvCwVN73KBF4EPlL1gq/xX59vM4vbfHeSCnfcSQaJqNJrkTvVUVreDPNog6y
 wzIw04W0dBqUzne/tRd0QYYTrZ+OgY4cz2lIqJfAVWbKEUfsH2DzhyJrUOLnmWLtrJpv
 Js1Vbm45+bppCvCxzo80tjF16GUCGsfYsdpWAlyQ5A9oeEIgDEFkXsGbhfmamDqXHWHh
 9mZ9Dqmg3LLuhsXnFRTBodRYDL+p09PIRYlMkpitUxgXj8i8v6MOPUj6dIxTIPD0ddJp
 /vVA==
X-Gm-Message-State: AOJu0YxT4TnbW11Z1uADarj8PIqjYYHpECkQ0ctcRxtXIb7g6aGK1jsY
 tO9p8iCq/Qu4/IQ/KPk/tpN822pKx0xEg8/lC2B+6tAh7AM4H/IZd/R+DaZ1OEY0
X-Gm-Gg: ASbGncssdUk/SE/cbzxuU9iM8rUlULx6FhfiWtBX5YAEW1e3jY97gMiGTTWYmmYZCuo
 73vRpdpa875pwaAykHd/m09l5CEv6KQpRL5+fHATlQqtz2s6EGqZiY0Kapc0ZXjreI4D4RXvW8+
 k5uWx68ENHsMP9TloK/YXira/03XAb7bnQXIBveYKwi1G8wPywJ2DsALRcNUrCE+C7hJOvW2sB8
 htMMTKV3E6Iwu80ZEOavvC78UD8rBU9OcQ7gzq0M92IE2zSyHefKmGxctH3C+KaR0V/MRwxwhie
 PFXd3NuM/N0KIt8eHRZaZx9NX7X6UZZRk0QM5qFjaWp2kaRHuhBULjSrJY4xmfS28A==
X-Google-Smtp-Source: AGHT+IE+EPo2UFUbNkvM+1KXnuYKOVkUpmyaj/a5IOWRQZHWAIGKb0ttETnCKxfN3VpBHJop+lq2hg==
X-Received: by 2002:a05:6000:2012:b0:3a0:b58c:dd8 with SMTP id
 ffacd0b85a97d-3a35c82fa3bmr4227202f8f.30.1747422706404; 
 Fri, 16 May 2025 12:11:46 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.11])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-442f33691f2sm115243175e9.3.2025.05.16.12.11.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 16 May 2025 12:11:46 -0700 (PDT)
From: khaalid cali <khaliidcaliy@gmail.com>
X-Google-Original-From: khaalid cali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: khaalid <khaliidcaliy@gmail.com>
Subject: [PATCH v2 2/3] loader/efi/linux: Fix memory leak
Date: Fri, 16 May 2025 19:10:55 +0000
Message-ID: <20250516191119.2307-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wr1-x42d.google.com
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

RnJvbToga2hhYWxpZCA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KCkZyZWUgIm1lbXBhdGgiIGlu
IGNhc2Ugb2YgZmFpbHVyZXMuCgpTaWduZWQtb2ZmLWJ5OiBLaGFsaWQgQWxpIDxraGFsaWlkY2Fs
aXlAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgfCA2ICsrKy0t
LQogMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYg
LS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9l
ZmkvbGludXguYwppbmRleCA3YzdkYjNlM2EuLjUwN2QzYTM0MyAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2xvYWRlci9lZmkvbGludXguYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5j
CkBAIC0yMTMsNyArMjEzLDcgQEAgZ3J1Yl9hcmNoX2VmaV9saW51eF9ib290X2ltYWdlIChncnVi
X2FkZHJfdCBhZGRyLCBncnViX3NpemVfdCBzaXplLCBjaGFyICphcmdzKQogCQkJICAodm9pZCAq
KSBhZGRyLCBzaXplLCAmaW1hZ2VfaGFuZGxlKTsKICAgaWYgKHN0YXR1cyAhPSBHUlVCX0VGSV9T
VUNDRVNTKQorICAgeworICAgIGdydWJfZnJlZSAobWVtcGF0aCk7CiAgICAgcmV0dXJuIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX0JBRF9PUywgImNhbm5vdCBsb2FkIGltYWdlIDB4JWx4Iiwgc3RhdHVz
KTsKKyAgIH0KICAgICAKQEAgLTIzMiw3ICsyMzIsNyBAQCBncnViX2FyY2hfZWZpX2xpbnV4X2Jv
b3RfaW1hZ2UgKGdydWJfYWRkcl90IGFkZHIsIGdydWJfc2l6ZV90IHNpemUsIGNoYXIgKmFyZ3Mp
CiAgICAgZ3J1Yl9lZmlfYWxsb2NhdGVfYW55X3BhZ2VzIChHUlVCX0VGSV9CWVRFU19UT19QQUdF
UyAobGVuKSk7CiAgIGlmICghbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnMpCisgICB7CisgICAg
Z3J1Yl9mcmVlIChtZW1wYXRoKTsKICAgICByZXR1cm4gZ3J1Yl9lcnJubzsKKyAgIH0KIApAQCAt
MjQ4LDcgKzI0OCw3IEBAIGdydWJfYXJjaF9lZmlfbGludXhfYm9vdF9pbWFnZSAoZ3J1Yl9hZGRy
X3QgYWRkciwgZ3J1Yl9zaXplX3Qgc2l6ZSwgY2hhciAqYXJncykKICAgZ3J1Yl9lZmlfZnJlZV9w
YWdlcyAoKGdydWJfYWRkcl90KSBsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9ucywKIAkJICAgICAg
IEdSVUJfRUZJX0JZVEVTX1RPX1BBR0VTIChsZW4pKTsKICAgbG9hZGVkX2ltYWdlLT5sb2FkX29w
dGlvbnMgPSBOVUxMOworICBncnViX2ZyZWUgKG1lbXBhdGgpOwogdW5sb2FkOgogICBiLT51bmxv
YWRfaW1hZ2UgKGltYWdlX2hhbmRsZSk7CiAKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
