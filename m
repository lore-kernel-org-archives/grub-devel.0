Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9DF51C369AB
	for <grub-devel@archiver.kernel.org>; Tue, 15 Apr 2025 10:38:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4dg9-0008Uv-6H; Tue, 15 Apr 2025 06:38:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4dfj-0008H8-MR
 for grub-devel@gnu.org; Tue, 15 Apr 2025 06:37:44 -0400
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4dfh-0002Z8-Sy
 for grub-devel@gnu.org; Tue, 15 Apr 2025 06:37:43 -0400
Received: by mail-lf1-x131.google.com with SMTP id
 2adb3069b0e04-54b10594812so6271570e87.1
 for <grub-devel@gnu.org>; Tue, 15 Apr 2025 03:37:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744713460; x=1745318260; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=E/sjAC3SQKfJG9SRIPODZ8wOFkJwxtNYljEA+8fJ0BM=;
 b=HHUq8qdTWp57lK4dMgPvMEn3nwpf+CaROlZO0tGm35UCSe/U8OHqBCfQTy9/AIMQLV
 JQKQiuZ5LBvrggwLznecu4xVQemGfA6Jaqc/YwZaTycfVbWybsYZop3jKjtaLmM91KYt
 bmSw6kDC4OnFPGFkeK0NGjGMg7oycBLNR93VfLmCz8HmmLHKGtPVP8MVGkdY6I+6iB/I
 GN97iPpVfg2KnBDKJKkel5Tv+P96PAJ3iit3sXVib0MCv+SdK6waNc7GkD1EhwalONfC
 yoOY8vGJX8KFJeib1AAEGIqmr2IuusalyHZw4OTM6h1dJWngWcBxnZfhPGFD9VV1zizn
 fOWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744713460; x=1745318260;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=E/sjAC3SQKfJG9SRIPODZ8wOFkJwxtNYljEA+8fJ0BM=;
 b=nRMwlytvSXs1mgFS4tyjM8T6uk65czJ+NCGTtI20PUwdmEawZsl0m5LkixExvcGzql
 IkPez4nMGZBcH9nvW8DABVxaVRVaSbYREPZaywe3wSN5F3Zf41aVjJ++7DXzzMLbPJ/Q
 mooqk7DXAiZQNI0cd90vQQNLQYH21c/gdFT7eg0qza+BsY63XgrDmEGKz9CiXOKRgj5N
 VtPtNDbz4m5EPcKIYsxb8DxVP6GeavU/DRWhVv55ems1oVYFOcrgTgKNJiZBUT7mySQn
 QW67R/fmwfxEYn7tkd7muNsGd0SAQzQBLsPXVJjTFbmMOnr9RgpYPvMvtmufi2eZG9Nh
 fV8Q==
X-Gm-Message-State: AOJu0Yw4gD+XGdj37ecBz8gbC3YSfp8tF+PC9B3PyiAJJndIbvqTw/7R
 GLaf8ljXGRMi1Mrz+6F1jD/1sUAx8+vgRw2xujKNwrGuI6j3FQX+MAE5cwA8
X-Gm-Gg: ASbGncucyQt5HjkYeHrh0xroyTfd3dcblVFt7sroAZmA3B9+f8pVpSpPbfG74S5EY48
 W0cQVSZtzX3WoJjogxi70JyLHjfe9hI43LA1j+cr5ljh+e9DG2x42fQOAo4s+94Jsxuhs40XIvr
 0HFkbrVe7ISELqs4J83WbD2O48P1d9w8XH1ftoyYliXVJSQe1aIb2CUvS9mKpcXtwHTbKdmSYK5
 H31S5Ioui+AxhKEDSjOseD1g9zWfJs4m8vj4SZA2wDESWKWRc/t55A4pfGdeQzRssV4lyYcKumO
 Xvq8T7aQ4+aR/4gqN88QbFFbDScyPPnwkYrhcIwKPsOIdi4571NoZr4=
X-Google-Smtp-Source: AGHT+IFLgFXEmZzu93u0tc+04GGOpSpb0irWZKiriV0HTR5DWMO6c07lCc9iPRetcJ4GT/EFp/OIlw==
X-Received: by 2002:a05:6512:2341:b0:549:8f15:db18 with SMTP id
 2adb3069b0e04-54d4529d972mr4335133e87.28.1744713459710; 
 Tue, 15 Apr 2025 03:37:39 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54d3d23ac22sm1431325e87.96.2025.04.15.03.37.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Apr 2025 03:37:39 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v11 11/14] gcry: Ignore sign-compare warnings
Date: Tue, 15 Apr 2025 10:35:45 +0000
Message-ID: <20250415103710.116109-12-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250415103710.116109-1-phcoder@gmail.com>
References: <20250415103710.116109-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::131;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x131.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_FILL_THIS_FORM_SHORT=0.01 autolearn=ham autolearn_force=no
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

bGliZ2NyeXB0IGl0c2VsZiBpcyBjb21waWxlZCB3aXRoIC1Xbm8tc2lnbi1jb21wYXJlLgpEbyB0
aGUgc2FtZSBmb3IgY29uc2lzdGVuY3kKClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVu
a28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGNvbmYvTWFrZWZpbGUuY29tbW9uICAgICAgICB8
ICAyICstCiBncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgfCAxMCArKysrKy0tLS0tCiB1dGls
L2ltcG9ydF9nY3J5LnB5ICAgICAgICAgfCAgMiArLQogMyBmaWxlcyBjaGFuZ2VkLCA3IGluc2Vy
dGlvbnMoKyksIDcgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5jb21t
b24gYi9jb25mL01ha2VmaWxlLmNvbW1vbgppbmRleCAwZGY0ZDZlN2EuLjRkMzhmZjAzNCAxMDA2
NDQKLS0tIGEvY29uZi9NYWtlZmlsZS5jb21tb24KKysrIGIvY29uZi9NYWtlZmlsZS5jb21tb24K
QEAgLTgxLDcgKzgxLDcgQEAgQ1BQRkxBR1NfR05VTElCID0gLUkkKHRvcF9idWlsZGRpcikvZ3J1
Yi1jb3JlL2xpYi9nbnVsaWIgLUkkKHRvcF9zcmNkaXIpL2dydWItY28KIENGTEFHU19QT1NJWCA9
IC1mbm8tYnVpbHRpbgogQ1BQRkxBR1NfUE9TSVggPSAtSSQodG9wX3NyY2RpcikvZ3J1Yi1jb3Jl
L2xpYi9wb3NpeF93cmFwCiAKLUNGTEFHU19HQ1JZID0gLVduby1lcnJvcj1zaWduLWNvbXBhcmUg
LVduby1taXNzaW5nLWZpZWxkLWluaXRpYWxpemVycyAtV25vLXJlZHVuZGFudC1kZWNscyAtV25v
LXVuZGVmICQoQ0ZMQUdTX1BPU0lYKQorQ0ZMQUdTX0dDUlkgPSAtV25vLXNpZ24tY29tcGFyZSAt
V25vLW1pc3NpbmctZmllbGQtaW5pdGlhbGl6ZXJzIC1Xbm8tcmVkdW5kYW50LWRlY2xzIC1Xbm8t
dW5kZWYgJChDRkxBR1NfUE9TSVgpCiBDUFBGTEFHU19HQ1JZID0gLUkkKHRvcF9zcmNkaXIpL2dy
dWItY29yZS9saWIvbGliZ2NyeXB0X3dyYXAgJChDUFBGTEFHU19QT1NJWCkgLURfR0NSWVBUX0lO
X0xJQkdDUllQVD0xIC1EX0dDUllQVF9DT05GSUdfSF9JTkNMVURFRD0xIC1JJCh0b3Bfc3JjZGly
KS9pbmNsdWRlL2dydWIvZ2NyeXB0CiAKIENQUEZMQUdTX0VGSUVNVSA9IC1JJCh0b3Bfc3JjZGly
KS9ncnViLWNvcmUvZWZpZW11L3J1bnRpbWUKZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmls
ZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgppbmRleCA3NzBmNmUwYzUu
LjU2ZTQwNzM3NiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCisrKyBi
L2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgpAQCAtOTc1LDcgKzk3NSw3IEBAIG1vZHVsZSA9
IHsKIG1vZHVsZSA9IHsKICAgbmFtZSA9IHBncDsKICAgY29tbW9uID0gY29tbWFuZHMvcGdwLmM7
Ci0gIGNmbGFncyA9ICckKENGTEFHU19HQ1JZKSAtV25vLXJlZHVuZGFudC1kZWNscyAtV25vLXNp
Z24tY29tcGFyZSc7CisgIGNmbGFncyA9ICckKENGTEFHU19HQ1JZKSAtV25vLXJlZHVuZGFudC1k
ZWNscyc7CiAgIGNwcGZsYWdzID0gJyQoQ1BQRkxBR1NfR0NSWSknOwogfTsKIApAQCAtMjE4NCw3
ICsyMTg0LDcgQEAgbW9kdWxlID0gewogICBuYW1lID0gZHNhX3NleHBfdGVzdDsKICAgY29tbW9u
ID0gdGVzdHMvZHNhX3NleHBfdGVzdC5jOwogCi0gIGNmbGFncyA9ICckKENGTEFHU19HQ1JZKSAt
V25vLXJlZHVuZGFudC1kZWNscyAtV25vLXNpZ24tY29tcGFyZSc7CisgIGNmbGFncyA9ICckKENG
TEFHU19HQ1JZKSAtV25vLXJlZHVuZGFudC1kZWNscyc7CiAgIGNwcGZsYWdzID0gJyQoQ1BQRkxB
R1NfR0NSWSknOwogfTsKIApAQCAtMjE5Miw3ICsyMTkyLDcgQEAgbW9kdWxlID0gewogICBuYW1l
ID0gcnNhX3NleHBfdGVzdDsKICAgY29tbW9uID0gdGVzdHMvcnNhX3NleHBfdGVzdC5jOwogCi0g
IGNmbGFncyA9ICckKENGTEFHU19HQ1JZKSAtV25vLXJlZHVuZGFudC1kZWNscyAtV25vLXNpZ24t
Y29tcGFyZSc7CisgIGNmbGFncyA9ICckKENGTEFHU19HQ1JZKSAtV25vLXJlZHVuZGFudC1kZWNs
cyc7CiAgIGNwcGZsYWdzID0gJyQoQ1BQRkxBR1NfR0NSWSknOwogfTsKIApAQCAtMjU1Niw3ICsy
NTU2LDcgQEAgbW9kdWxlID0gewogICBjb21tb24gPSBsaWIvbGliZ2NyeXB0X3dyYXAvbWVtLmM7
CiAgIGNvbW1vbiA9IGxpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvbWQuYzsKIAotICBjZmxhZ3Mg
PSAnJChDRkxBR1NfR0NSWSkgLVduby1yZWR1bmRhbnQtZGVjbHMgLVduby1zaWduLWNvbXBhcmUg
LVduby11bnVzZWQtYnV0LXNldC12YXJpYWJsZSc7CisgIGNmbGFncyA9ICckKENGTEFHU19HQ1JZ
KSAtV25vLXJlZHVuZGFudC1kZWNscyAtV25vLXVudXNlZC1idXQtc2V0LXZhcmlhYmxlJzsKICAg
Y3BwZmxhZ3MgPSAnJChDUFBGTEFHU19HQ1JZKSc7CiB9OwogCkBAIC0yNTY4LDcgKzI1NjgsNyBA
QCBtb2R1bGUgPSB7CiAgIGNvbW1vbiA9IGxpYi9saWJnY3J5cHQtZ3J1Yi9zcmMvc2V4cC5jOwog
ICBjb21tb24gPSBsaWIvYjY0ZGVjLmM7CiAKLSAgY2ZsYWdzID0gJyQoQ0ZMQUdTX0dDUlkpIC1X
bm8tcmVkdW5kYW50LWRlY2xzIC1Xbm8tc2lnbi1jb21wYXJlJzsKKyAgY2ZsYWdzID0gJyQoQ0ZM
QUdTX0dDUlkpIC1Xbm8tcmVkdW5kYW50LWRlY2xzJzsKICAgY3BwZmxhZ3MgPSAnJChDUFBGTEFH
U19HQ1JZKSc7CiB9OwogCmRpZmYgLS1naXQgYS91dGlsL2ltcG9ydF9nY3J5LnB5IGIvdXRpbC9p
bXBvcnRfZ2NyeS5weQppbmRleCAxYmUxOGNmOTEuLmE0NDExZWNiOSAxMDA2NDQKLS0tIGEvdXRp
bC9pbXBvcnRfZ2NyeS5weQorKysgYi91dGlsL2ltcG9ydF9nY3J5LnB5CkBAIC01NTEsNyArNTUx
LDcgQEAgZm9yIGNpcGhlcl9maWxlIGluIGNpcGhlcl9maWxlczoKICAgICAgICAgICAgICAgICAg
ICAgY29uZnV0aWwud3JpdGUgKCIgIGNvbW1vbiA9IGdydWItY29yZS9saWIvbGliZ2NyeXB0LWdy
dWIvY2lwaGVyLyVzO1xuIiAlIHNyYykKICAgICAgICAgICAgIGlmIG1vZG5hbWUgPT0gImdjcnlf
ZWNjIjoKICAgICAgICAgICAgICAgICBjb25mLndyaXRlICgiICBjb21tb24gPSBsaWIvbGliZ2Ny
eXB0LWdydWIvbXBpL2VjLmM7XG4iKQotICAgICAgICAgICAgICAgIGNvbmYud3JpdGUgKCIgIGNm
bGFncyA9ICckKENGTEFHU19HQ1JZKSAtV25vLXJlZHVuZGFudC1kZWNscyAtV25vLXNpZ24tY29t
cGFyZSc7XG4iKQorICAgICAgICAgICAgICAgIGNvbmYud3JpdGUgKCIgIGNmbGFncyA9ICckKENG
TEFHU19HQ1JZKSAtV25vLXJlZHVuZGFudC1kZWNscyc7XG4iKQogICAgICAgICAgICAgZWxpZiBt
b2RuYW1lID09ICJnY3J5X3Jpam5kYWVsIiBvciBtb2RuYW1lID09ICJnY3J5X21kNCIgb3IgbW9k
bmFtZSA9PSAiZ2NyeV9tZDUiIG9yIG1vZG5hbWUgPT0gImdjcnlfcm1kMTYwIiBvciBtb2RuYW1l
ID09ICJnY3J5X3NoYTEiIG9yIG1vZG5hbWUgPT0gImdjcnlfc2hhMjU2IiBvciBtb2RuYW1lID09
ICJnY3J5X3NoYTUxMiIgb3IgbW9kbmFtZSA9PSAiZ2NyeV90aWdlciI6CiAgICAgICAgICAgICAg
ICAgIyBBbGlnbm1lbnQgY2hlY2tlZCBieSBoYW5kCiAgICAgICAgICAgICAgICAgY29uZi53cml0
ZSAoIiAgY2ZsYWdzID0gJyQoQ0ZMQUdTX0dDUlkpIC1Xbm8tY2FzdC1hbGlnbic7XG4iKTsKLS0g
CjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
