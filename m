Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CC8E9C54F30
	for <grub-devel@archiver.kernel.org>; Sat, 24 May 2025 20:25:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uIvQU-0007J9-Ek; Sat, 24 May 2025 16:25:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uIvQO-000799-Lk
 for grub-devel@gnu.org; Sat, 24 May 2025 16:24:56 -0400
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uIvQM-0002IZ-Cr
 for grub-devel@gnu.org; Sat, 24 May 2025 16:24:56 -0400
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-551efcb745eso1157913e87.2
 for <grub-devel@gnu.org>; Sat, 24 May 2025 13:24:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748118292; x=1748723092; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=E/sjAC3SQKfJG9SRIPODZ8wOFkJwxtNYljEA+8fJ0BM=;
 b=K6B5oCYJpapmWcUqKMC2w5/qLfsZkWD13EM2ImASWW2VR4dd4oLcFDHQn7DjkT5BOZ
 +GLvqBY34DTVMtzVqTxyUeG8zYphq1SJ1YhXpJfEHJKEUBzbKbysVsUxwN5c2S3krsr5
 s0TIkkarpjuRQH/hfZ41BX2cXtvYBudmNT1ZstvpVqIcV78BzdJYQF3fE7RFCyrqer42
 laa/VS63CsYWQFJa4TPqLV/1byqtZSxuPClLA5LaW9bdowOxiS0m+pobKnIBXqLwqwSs
 zeva7JfkjHax4pOfxobFOj86GtqBEsFl/7htkLZgOa1fC9YUfAj20fNZpmoP2HvNnrxo
 ulrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748118292; x=1748723092;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=E/sjAC3SQKfJG9SRIPODZ8wOFkJwxtNYljEA+8fJ0BM=;
 b=R0DCKonb4D/f9FAsI6U75W4t38yF5VrdC44lAQ9q6CrzgXFfSsl5gWRrcqZWesEfpQ
 COjsVoVLsUCM3kXq5VPY3K4rV/5WGTovwBv8e5O+rrZCzuA1Vidyo0y6z8QptRSQAKZZ
 XEAXT0N5IHxm5O5pSAFYjhHbbvGObDDYN5Ri8/kUuBV9WUUiGtJkVYjq24K60vgF+LvF
 g7x7KF4zNGMFsXEckb2jaOI4dxrMQcDurqSI60YOHzca0q9bxF8MFB9+pxMY5JJtz3EQ
 vNyHuY4JUz9FgfRZbLvV7nsknOrNi7nl13B7gqW7FAYWE3vEaC4hcjyMtB10bEwpBk2A
 GlPA==
X-Gm-Message-State: AOJu0YyynQ0QF/xMBzBt+OpyoD2oQvOLRr7u8+zwv8umCG9qC8IjjGFY
 VU+PlcR6JrdrWskE/PZ3h+SyomY1RqeAPgS7OcXGFwQ3gw6A7UrvsJYbG7buLw==
X-Gm-Gg: ASbGncu4Wp9cWi6DUvGvd2CUHzydPdUWZOl/cF5R3VyjanRa9RyPLHFCYFZWlsmPke4
 FiqEcYqzn025a0BKRkhJuLwsPbPetrb2MNlo1l14cKqX9yPanLQqscbrutOyO1P1doOTfCRCLXt
 nUZh26KRpNkofpweoigojqaREnGCMpxArEO0G9jdJbqJaPm9QApfC2nBU/uVRx+Rg7zm9raJmye
 C9xiCofOpGFEnVqfVD34MhR3+AIgYIKKAfSOD2KfCy9E64ff9+n1Ye8Kn5vU2Yero51FITHB5fb
 0bCwNdyexN1ufZuy19XCPcW8DBZWxjFC0TWXcrnkiOiRF7NNTuBMNvaO2kMWGBKZhEgrsPqC2tY
 E
X-Google-Smtp-Source: AGHT+IHYwV1U+UJBCANFNO6B3N1qh6bynFJc0Pp1iTigV7QSAhZDuETbFuDyxtHvzwRphgtpLrOM4w==
X-Received: by 2002:a05:6512:3c8e:b0:552:1c1b:556 with SMTP id
 2adb3069b0e04-5521c7ae35emr1106205e87.24.1748118291547; 
 Sat, 24 May 2025 13:24:51 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-550e7017e79sm4407276e87.154.2025.05.24.13.24.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 24 May 2025 13:24:50 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v13 09/13] gcry: Ignore sign-compare warnings
Date: Sat, 24 May 2025 20:23:01 +0000
Message-ID: <20250524202424.840406-10-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250524202424.840406-1-phcoder@gmail.com>
References: <20250524202424.840406-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::136;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x136.google.com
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
