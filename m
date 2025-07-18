Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D3ACAC83F17
	for <grub-devel@archiver.kernel.org>; Fri, 18 Jul 2025 08:39:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ucgcf-000735-CM; Fri, 18 Jul 2025 04:39:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ucgcP-0006jr-Fm
 for grub-devel@gnu.org; Fri, 18 Jul 2025 04:39:01 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ucgcN-0000s6-Qi
 for grub-devel@gnu.org; Fri, 18 Jul 2025 04:39:01 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-3a507e88b0aso1244059f8f.1
 for <grub-devel@gnu.org>; Fri, 18 Jul 2025 01:38:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1752827938; x=1753432738; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to; bh=q9AQsb2OjNf/wy76vfVIJ1G/t+xaJTO6vJ/fBgw5pFo=;
 b=Xgn0UoXCQw8wum33LOSpGprdKV2pXf856cu8UAKas/PmMr0aqLanMlIlQOm9WwWn6i
 upOm7tMefPLeIgvCK1jHKDS4dYkfUv3B6m/8PhcSdaf11eEokSnoN051aXVvshgX4Zqv
 SEhUXvarmeZ94X1nYECWXDbh9XrJqDS9ivh0Iqrkl3B4fhrgZGG9sPGOehk02SjJP8AT
 e8xQgQ7OMxvucyLdN7iMvic63XHdTvD6RnCTKNlVxskAfBTI4u1M/ffrwi9Yqo7y+jNm
 +YYPvn5s95+870P3BC8BB+7Hcng214uIdH+tTHyRqdGCr2n6AqONanYnZaO9BGetY6eB
 ygrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752827938; x=1753432738;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=q9AQsb2OjNf/wy76vfVIJ1G/t+xaJTO6vJ/fBgw5pFo=;
 b=Q1XEn2+y985cpuqdWG/LZIVVjAj6ztY57ZENqfaU9Tt/s8GkBOou0O/ymg8Cuwc3qW
 n6Ff97oHelLZOHRUFkR7B/4utQdAq9YJyLRoFyme03ODozp7/SoGYcPiG4IYVeHEnW5M
 fu3aOk+8B5EmYK6YZvJT8NdKA1ERbaajSmnJWr/nzuWN3UNQDfuxioINLPwW7cdkVnmD
 LZeX3a9+jZNUnzUJzROofY9HyWbpwFFwjMymr4GK1/RsCcJz7k+exetspKmvrtQnCgT3
 wtwwvuY/OQVUzRXyvYOyolD+a15mLr1Iao+PNpgOm4wjPJ3XQd5veoLaTFPvgSp2PqB5
 j4tw==
X-Gm-Message-State: AOJu0YxYxlB1oO+RJPoKX/TS8O3tfVNcRo9sTKjyGGuKoViPGwA2C5o0
 eSjjvuc1s4nBiG1r+YLMDyftbxbpjnE+INGZxh5V/BBYAjUU2t8Kxsw7ogWWroIOgPgG95F0rwr
 N3ztG
X-Gm-Gg: ASbGncssslvIJViciDYN5I8X4y8FV5nPB5L52iiTfP0vOAN1+s60I9izk/v35V+gmsm
 qCGb04Bs7xJCx56I38jt0txb1BUtKMETDifG19uzPUlOisoVTXmdk1l7yNDMN9mfTY+5vVvvEpg
 rv65JuDq3L5hO+VbrWWMB9jcxxra2b2r/NTTaJA1z/YSdG6DLCp4OGNpQ7M9VPuSVpVmOctv3x/
 mNDwIWbXTPlFy55S9LOtJjl4EKA6bJ4WQbK05fJIQYUpjaiK9OWHEzstA2TagxNdROpwvROW/sQ
 Hg4XzgN1EhfcwFc062cD90mmIZX/PAkGRUIcmhMTDR31/Y6NkPJ9hEc35MP3UDcai7uYMyL+hlo
 S9qsuTKCKgAWENajXIEyxECcBdqBovL0qfRyfvsYJThH24aBTZw==
X-Google-Smtp-Source: AGHT+IGJrKP6QkY8vCUjtVpxULQbBBMyElncp4LZ5qUlvqcxOMUughMC7fTwZ+iHPO9XuZD7G6DE5Q==
X-Received: by 2002:a05:6000:4606:b0:3a5:1240:6802 with SMTP id
 ffacd0b85a97d-3b60e53f7f2mr8165380f8f.57.1752827938135; 
 Fri, 18 Jul 2025 01:38:58 -0700 (PDT)
Received: from localhost (111-240-134-99.dynamic-ip.hinet.net.
 [111.240.134.99]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-759cb76d691sm799183b3a.103.2025.07.18.01.38.57
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Jul 2025 01:38:57 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [RFC PATCH 5/6] libgcrypt-grub: fix a typo in blake2.c
Date: Fri, 18 Jul 2025 16:38:40 +0800
Message-ID: <20250718083841.9275-6-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250718083841.9275-1-glin@suse.com>
References: <20250718083841.9275-1-glin@suse.com>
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
Cc: Gary Lin <glin@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Rml4IHRoZSB0eXBvOiBVU0VfQVZYIC0+IFVTRV9BVlg1MTIKClNpZ25lZC1vZmYtYnk6IEdhcnkg
TGluIDxnbGluQHN1c2UuY29tPgotLS0KIC4uLi8xMF9maXhfYmxha2UyX3R5cG8ucGF0Y2ggICAg
ICAgICAgICAgICAgICB8IDI4ICsrKysrKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAy
OCBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5
cHQtcGF0Y2hlcy8xMF9maXhfYmxha2UyX3R5cG8ucGF0Y2gKCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzEwX2ZpeF9ibGFrZTJfdHlwby5wYXRjaCBiL2dydWIt
Y29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMTBfZml4X2JsYWtlMl90eXBvLnBhdGNoCm5ldyBm
aWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMC4uOTM0ZWZkYmM2Ci0tLSAvZGV2L251bGwK
KysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8xMF9maXhfYmxha2UyX3R5cG8u
cGF0Y2gKQEAgLTAsMCArMSwyOCBAQAorRnJvbSBhN2JiMGM4NGNhN2YxNGUyNWZhNDc4MWJmZjFj
ZGVkYmMxZDIwNTEwIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbTogR2FyeSBMaW4gPGds
aW5Ac3VzZS5jb20+CitEYXRlOiBGcmksIDE4IEp1bCAyMDI1IDE1OjMyOjEzICswODAwCitTdWJq
ZWN0OiBbUEFUQ0ggMS8yXSBsaWJnY3J5cHQtZ3J1YjogZml4IGEgdHlwbyBpbiBibGFrZTIuYwor
CitGaXggdGhlIHR5cG86IFVTRV9BVlggLT4gVVNFX0FWWDUxMgorCitTaWduZWQtb2ZmLWJ5OiBH
YXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KKy0tLQorIGdydWItY29yZS9saWIvbGliZ2NyeXB0LWdy
dWIvY2lwaGVyL2JsYWtlMi5jIHwgMiArLQorIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigr
KSwgMSBkZWxldGlvbigtKQorCitkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQt
Z3J1Yi9jaXBoZXIvYmxha2UyLmMgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhl
ci9ibGFrZTIuYworaW5kZXggMjgyOWZjZTczLi40N2Y1YjNjMWYgMTAwNjQ0CistLS0gYS9ncnVi
LWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9ibGFrZTIuYworKysrIGIvZ3J1Yi1jb3Jl
L2xpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvYmxha2UyLmMKK0BAIC04MzIsNyArODMyLDcgQEAg
c3RhdGljIGdjcnlfZXJyX2NvZGVfdCBibGFrZTJzX2luaXRfY3R4KHZvaWQgKmN0eCwgdW5zaWdu
ZWQgaW50IGZsYWdzLAorICNpZmRlZiBVU0VfQVZYCisgICBjLT51c2VfYXZ4ID0gISEoZmVhdHVy
ZXMgJiBIV0ZfSU5URUxfQVZYKTsKKyAjZW5kaWYKKy0jaWZkZWYgVVNFX0FWWAorKyNpZmRlZiBV
U0VfQVZYNTEyCisgICBjLT51c2VfYXZ4NTEyID0gISEoZmVhdHVyZXMgJiBIV0ZfSU5URUxfQVZY
NTEyKTsKKyAjZW5kaWYKKyAKKy0tIAorMi40My4wCisKLS0gCjIuNDMuMAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
