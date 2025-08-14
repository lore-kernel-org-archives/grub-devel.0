Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9944FCA0EE4
	for <grub-devel@archiver.kernel.org>; Thu, 14 Aug 2025 06:33:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1umRWI-0006mh-QO; Thu, 14 Aug 2025 02:33:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1umRWD-0006la-OB
 for grub-devel@gnu.org; Thu, 14 Aug 2025 02:32:57 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1umRW9-0006k7-AL
 for grub-devel@gnu.org; Thu, 14 Aug 2025 02:32:57 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-3b9a342e8ffso357401f8f.0
 for <grub-devel@gnu.org>; Wed, 13 Aug 2025 23:32:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1755153171; x=1755757971; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7eyX0x/9+ySS5uknyFn0Qc2K5wTBIamPml0DQV/SBO8=;
 b=JRzyCSDwgI3T8oJymx/ZhUiehqFGHXt0jnAUebYHiQrFU/reLuR/ht45trN43NA5BN
 TSWNWVOPecR9uWmWUizsBLLeW8pAygwrP69pJ+O7PMseRu9wCA6TFzL2MGb3hrLu3vKJ
 3ITFFI2HkLRWpXCBVnCpvaf3XyF7zCVH9cJ4K/pW9Bgo1AHxpHc5N3rQ00Q6f6xITI8R
 CzRD1Lv5t1OuUZh97kHdMrQ8Gipr99n1K+U4pHMcpAN1NI9G07D5noY/xN5w9IBZ6Sle
 fIPvnWvXnBx1brh2Z3v3nFC3NAVNzuHk26NXvFILLMIyCZOCVIHHXRHKftOK3COwA3GS
 8gvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755153171; x=1755757971;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=7eyX0x/9+ySS5uknyFn0Qc2K5wTBIamPml0DQV/SBO8=;
 b=Cq18VZ89ShG5hxDzQYGTkIXjF8pnQwMJbrE4vdjylA8Dj3S6aes35ULTed2G/e+o4x
 zBR6c2uAfxrWLNd0nR9W+yBT881MPIJgje2VM6dNmpR9hrMBFCgQbXV4T7GzkIEvc2fL
 EA4RUvbJAoRntHUzcpofgOPAuwTJGZWpFK8RElz+qaHMFCV0PSYwcPcQQwc6VL853Wst
 fXrsfj/SMFiVJbTsl9GosyOmZUAnLZRdsLzzDAogVHs5kIW8L4bnyQ1TP1fNcZLlvMMt
 tcbvxoRwPm1j0gpi95rfEf9DJkdelahskyHD1Q8eCdGU0OQ21J4Zut7w5ZDX+VEak+x3
 LAKw==
X-Gm-Message-State: AOJu0YzYB4FBndhN3avwgBVXp7nZyF9SprDy27qg4PnuOfiMw4UT2YcS
 DaRmENRCu/4dhOWloW62ZIFTsbDlSVaYE4Wdj/qhBd2BdQzJOltZUZPGwtRDpjpX9UUiERuJ/lL
 sDRSo
X-Gm-Gg: ASbGncspPb7Osz7T3GIKyC+iI9p8Dlb18jbaCZMNBSBg9dh+0euuFPEUS2GFOFwn0Rf
 ZuxqIxiZZrgS4L/LL8vU5BgV/Bc7VOR+JpiiWUz1XweohfCJGwlVc1RuDGgZ7uTomsFyOKc9/16
 Dqx+Bgz/5SLs67Mtqb0so8Ao/Z0oSvZbZgNxn/V4hY6s8nvLwP5W8iDCFwV5ekltakWwfmMfcwi
 IS55ulmVmWGvcdA4qI/NIgu8MR7FmRI22tFMaywoRidJ/Sn1MmT7g6s9H/WpPdXXqoIcxwbpnwc
 Bqz/bIRbygaJpvI90vcxtH0QKMf4XLUttppr0jkW2gJruJfCNIz4ycYo62fFlOvp+OJa4FG1bvE
 aZmN82ALqRDTPnewPvLPR0HFHVeKzedZc5uhtNjoPtaSw61uoBcZ8
X-Google-Smtp-Source: AGHT+IEHciWleL1U2SgYAn+3bDs1AoLUdurNB9Bn0lfDLZlyuT0GDFev1GfHM/UG9DTdnXkIzv72NA==
X-Received: by 2002:a5d:64c8:0:b0:3b6:162a:8e08 with SMTP id
 ffacd0b85a97d-3ba506a1b5fmr1016399f8f.12.1755153170964; 
 Wed, 13 Aug 2025 23:32:50 -0700 (PDT)
Received: from localhost (111-240-155-120.dynamic-ip.hinet.net.
 [111.240.155.120]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-241e8976cb1sm343127255ad.89.2025.08.13.23.32.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 13 Aug 2025 23:32:50 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 2/2] lib/pbkdf2: Optimize PBKDF2 by reusing HMAC handle
Date: Thu, 14 Aug 2025 14:32:42 +0800
Message-ID: <20250814063242.21644-3-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250814063242.21644-1-glin@suse.com>
References: <20250814063242.21644-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=glin@suse.com; helo=mail-wr1-x433.google.com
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Steffen Winterfeldt <snwint@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIHByZXZpb3VzIFBCS0RGMiBpbXBsZW1lbnRhdGlvbiB1c2VkIGdydWJfY3J5cHRvX2htYWNf
YnVmZmVyKCksIHdoaWNoCmFsbG9jYXRlcyBhbmQgZnJlZXMgYW4gSE1BQyBoYW5kbGUgb24gZXZl
cnkgY2FsbC4gVGhpcyBhcHByb2FjaCBjYXVzZWQKc2lnbmlmaWNhbnQgcGVyZm9ybWFuY2Ugb3Zl
cmhlYWQsIHNsb3dpbmcgZG93biB0aGUgYm9vdCBwcm9jZXNzCmNvbnNpZGVyYWJseS4KClRoaXMg
Y29tbWl0IHJlZmFjdG9ycyB0aGUgUEJLREYyIGNvZGUgdG8gdXNlIHRoZSBuZXcgSE1BQyBmdW5j
dGlvbnMsCmFsbG93aW5nIHRoZSBITUFDIGhhbmRsZSBhbmQgaXRzIGJ1ZmZlcnMgdG8gYmUgYWxs
b2NhdGVkIG9uY2UgYW5kIHJldXNlZAphY3Jvc3MgbXVsdGlwbGUgb3BlcmF0aW9ucy4gVGhpcyBj
aGFuZ2Ugc2lnbmlmaWNhbnRseSByZWR1Y2VzIGRpc2sKdW5sb2NraW5nIHRpbWUuCgpJbiBhIFFF
TVUvT1ZNRiB0ZXN0IGVudmlyb25tZW50LCB0aGlzIHBhdGNoIHJlZHVjZWQgdGhlIHRpbWUgdG8g
dW5sb2NrIGEKTFVLUzIoKikgcGFydGl0aW9uIGZyb20gYXBwcm94aW1hdGVseSAxNSBzZWNvbmRz
IHRvIDQgc2Vjb25kcy4KCigqKSBQQktERjIgU0hBMjU2IHdpdGggMzQ1NDk0NCBpdGVyYXRpb25z
CgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUv
bGliL3Bia2RmMi5jIHwgMjEgKysrKysrKysrKysrKy0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwg
MTMgaW5zZXJ0aW9ucygrKSwgOCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
bGliL3Bia2RmMi5jIGIvZ3J1Yi1jb3JlL2xpYi9wYmtkZjIuYwppbmRleCAyOGFhOTZjNDYuLjQx
MGVmZjU4MCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xpYi9wYmtkZjIuYworKysgYi9ncnViLWNv
cmUvbGliL3Bia2RmMi5jCkBAIC0zOSw2ICszOSw3IEBAIGdydWJfY3J5cHRvX3Bia2RmMiAoY29u
c3Qgc3RydWN0IGdjcnlfbWRfc3BlYyAqbWQsCiAJCSAgICB1bnNpZ25lZCBpbnQgYywKIAkJICAg
IGdydWJfdWludDhfdCAqREssIGdydWJfc2l6ZV90IGRrTGVuKQogeworICBzdHJ1Y3QgZ3J1Yl9j
cnlwdG9faG1hY19oYW5kbGUgKmhuZCA9IE5VTEw7CiAgIHVuc2lnbmVkIGludCBoTGVuID0gbWQt
Pm1kbGVuOwogICBncnViX3VpbnQ4X3QgVVtHUlVCX0NSWVBUT19NQVhfTURMRU5dOwogICBncnVi
X3VpbnQ4X3QgVFtHUlVCX0NSWVBUT19NQVhfTURMRU5dOwpAQCAtNDcsNyArNDgsNiBAQCBncnVi
X2NyeXB0b19wYmtkZjIgKGNvbnN0IHN0cnVjdCBnY3J5X21kX3NwZWMgKm1kLAogICB1bnNpZ25l
ZCBpbnQgcjsKICAgdW5zaWduZWQgaW50IGk7CiAgIHVuc2lnbmVkIGludCBrOwotICBnY3J5X2Vy
cl9jb2RlX3QgcmM7CiAgIGdydWJfdWludDhfdCAqdG1wOwogICBncnViX3NpemVfdCB0bXBsZW4g
PSBTbGVuICsgNDsKIApAQCAtNzIsNiArNzIsMTMgQEAgZ3J1Yl9jcnlwdG9fcGJrZGYyIChjb25z
dCBzdHJ1Y3QgZ2NyeV9tZF9zcGVjICptZCwKIAogICBncnViX21lbWNweSAodG1wLCBTLCBTbGVu
KTsKIAorICBobmQgPSBncnViX2NyeXB0b19obWFjX2luaXQgKG1kLCBQLCBQbGVuKTsKKyAgaWYg
KGhuZCA9PSBOVUxMKQorICAgIHsKKyAgICAgIGdydWJfZnJlZSAodG1wKTsKKyAgICAgIHJldHVy
biBHUEdfRVJSX09VVF9PRl9NRU1PUlk7CisgICAgfQorCiAgIGZvciAoaSA9IDE7IGkgLSAxIDwg
bDsgaSsrKQogICAgIHsKICAgICAgIGdydWJfbWVtc2V0IChULCAwLCBoTGVuKTsKQEAgLTg1LDE2
ICs5MiwxMyBAQCBncnViX2NyeXB0b19wYmtkZjIgKGNvbnN0IHN0cnVjdCBnY3J5X21kX3NwZWMg
Km1kLAogCSAgICAgIHRtcFtTbGVuICsgMl0gPSAoaSAmIDB4MDAwMGZmMDApID4+IDg7CiAJICAg
ICAgdG1wW1NsZW4gKyAzXSA9IChpICYgMHgwMDAwMDBmZikgPj4gMDsKIAotCSAgICAgIHJjID0g
Z3J1Yl9jcnlwdG9faG1hY19idWZmZXIgKG1kLCBQLCBQbGVuLCB0bXAsIHRtcGxlbiwgVSk7CisJ
ICAgICAgZ3J1Yl9jcnlwdG9faG1hY193cml0ZSAoaG5kLCB0bXAsIHRtcGxlbik7CiAJICAgIH0K
IAkgIGVsc2UKLQkgICAgcmMgPSBncnViX2NyeXB0b19obWFjX2J1ZmZlciAobWQsIFAsIFBsZW4s
IFUsIGhMZW4sIFUpOworCSAgICBncnViX2NyeXB0b19obWFjX3dyaXRlIChobmQsIFUsIGhMZW4p
OwogCi0JICBpZiAocmMgIT0gR1BHX0VSUl9OT19FUlJPUikKLQkgICAgewotCSAgICAgIGdydWJf
ZnJlZSAodG1wKTsKLQkgICAgICByZXR1cm4gcmM7Ci0JICAgIH0KKwkgIGdydWJfY3J5cHRvX2ht
YWNfZmluYWwgKGhuZCwgVSk7CisJICBncnViX2NyeXB0b19obWFjX3Jlc2V0IChobmQpOwogCiAJ
ICBmb3IgKGsgPSAwOyBrIDwgaExlbjsgaysrKQogCSAgICBUW2tdIF49IFVba107CkBAIC0xMDMs
NiArMTA3LDcgQEAgZ3J1Yl9jcnlwdG9fcGJrZGYyIChjb25zdCBzdHJ1Y3QgZ2NyeV9tZF9zcGVj
ICptZCwKICAgICAgIGdydWJfbWVtY3B5IChESyArIChpIC0gMSkgKiBoTGVuLCBULCBpID09IGwg
PyByIDogaExlbik7CiAgICAgfQogCisgIGdydWJfY3J5cHRvX2htYWNfZnJlZSAoaG5kKTsKICAg
Z3J1Yl9mcmVlICh0bXApOwogCiAgIHJldHVybiBHUEdfRVJSX05PX0VSUk9SOwotLSAKMi40My4w
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
