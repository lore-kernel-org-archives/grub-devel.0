Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BB506C83F07
	for <grub-devel@archiver.kernel.org>; Mon,  7 Jul 2025 15:23:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uYngN-0007wk-GI; Mon, 07 Jul 2025 11:23:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnFn-0000Ry-Ia
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:55:35 -0400
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnFl-0007e4-J9
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:55:35 -0400
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-3a6e2d85705so1452096f8f.0
 for <grub-devel@gnu.org>; Mon, 07 Jul 2025 07:55:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1751900131; x=1752504931; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=U74npcNVxVLDbGJ++kCTc4Q58o76ANMVERGpFERyEzY=;
 b=b3Oe5ocZAtwZ2ms4rmZW9dOf3qL/fb9ntcpA2f9uKOsxfdZhaPcWcG27Zh82iNJG5v
 tD7Q5mJ7yOkthl+of1MOzVsJASPwOvTr5PMgQmE+0wxPzicyrepgbGJDvg/1QtOBpdnB
 zyK5fT/eTw8J4STOPirUUJhfC3cEFEsDwV1Dgs6v5xoUiqebvvENIlqDx9ZuCsM9FZ9h
 6BY7hbQ/v0V77L+EcxYuBXqCcuUX1uX0WNTpURN+uscTaH85jUiKOiV7vuJKHmXAyxZl
 hO8HZtxnXr+RRkDpJHYKJ1wg5hUcD7BL8zG5gqdqzB6p/YOiwbLa/HWgcikVbimajAQW
 Au8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751900131; x=1752504931;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=U74npcNVxVLDbGJ++kCTc4Q58o76ANMVERGpFERyEzY=;
 b=JYElEC2L7dstlCZIS0mG373cuo0hGr8kh73CrANYYJ3Bh1bXdsWLGN6+2t8IvE641B
 JuT6BnvlTgGQJqmmRWsflfjgCmyFLWcmtUBbTTYL6dKN+sV4hFe3mUcnw1gmtqvJCN2j
 sJMShCuAWWCmtlCvDoekpjf+FwmCQ1mDML3uH8O6x1qPgPPz9M3i7ESVYgfKTNWhVQCo
 RQ9qVnSrHYXorHuOBNNLSwe6Pgz8NKwMc2yn0KH9fGLjP8YA+JdsDYHonbVVHG+7mzlO
 mBE7Bm7Bz49GRmq1HT7o1rUXTfTPO4LuB3Tb2JZJxLaaExsJduElSE7Y8MMmQxZ28RXq
 iguw==
X-Gm-Message-State: AOJu0YwyiK7qsKtqkLha2KdopKv1Xpz5woC+UcyPXsYE4q+wuz9U2KbY
 3eurejswxrcMpIihxn/ZLxGYz5LUH/tQV6wDrBVjrbcx+2HdldXntsFsv33lP6xP
X-Gm-Gg: ASbGncsLMmfA57/Iub8YkH/dhlGqohEghUKsqyp40HQyCKc0/WVvfLNJEpeLQuteN1c
 cYrrXAxg/n8hkxU3O/msTYPQQIXaG1ySW5LTQdYOXukypiNb9uZMo6VpGsoFadeSFE/p3V6T1nB
 B9+3bkNmGEEHr0VNT09vZJmUguhhgCi6FgraAe/mwY5k9Kj+VyLUU6vaolrkzreYKhcw6N5XhHS
 t8U4pNEQdE5IQEFVxoRo/NshOd98baMo10ihdqP1/M28RwN6UOWoKOVmmGTwaHy59iWG9QuSbHP
 n9Nj6gYMj+9C+l5nHxdFl9ZuTF6ji1V7Fsnb1mmHCA3Udo7x2l4k79walVSma62UQ+gYmiVFGAN
 xF6i6DVw3OsaR/qwvyh004rpZ1Q==
X-Google-Smtp-Source: AGHT+IGpsAoZLgIbtxgM3yYXrqz0etVQ2UPHTDfESrznWIgxMALwJNVD6hE0OICp5I3u68BOvLkdqA==
X-Received: by 2002:a05:6000:2904:b0:3a6:f2da:7fe5 with SMTP id
 ffacd0b85a97d-3b49aa8cbe2mr7750025f8f.55.1751900131061; 
 Mon, 07 Jul 2025 07:55:31 -0700 (PDT)
Received: from localhost (92-184-98-90.mobile.fr.orangecustomers.net.
 [92.184.98.90]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3b47285d877sm10349145f8f.101.2025.07.07.07.55.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Jul 2025 07:55:30 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v14 09/15] gcry: Ignore sign-compare warnings
Date: Mon,  7 Jul 2025 14:52:15 +0000
Message-ID: <20250707145318.97596-10-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250707145318.97596-1-phcoder@gmail.com>
References: <20250707145318.97596-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=phcoder@gmail.com; helo=mail-wr1-x42f.google.com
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
ZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgppbmRleCAyZDBmY2U0YmUu
LmIzZjcxMTk2YSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCisrKyBi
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
cyc7CiAgIGNwcGZsYWdzID0gJyQoQ1BQRkxBR1NfR0NSWSknOwogfTsKIApAQCAtMjU2MSw3ICsy
NTYxLDcgQEAgbW9kdWxlID0gewogICBjb21tb24gPSBsaWIvbGliZ2NyeXB0X3dyYXAvbWVtLmM7
CiAgIGNvbW1vbiA9IGxpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvbWQuYzsKIAotICBjZmxhZ3Mg
PSAnJChDRkxBR1NfR0NSWSkgLVduby1yZWR1bmRhbnQtZGVjbHMgLVduby1zaWduLWNvbXBhcmUg
LVduby11bnVzZWQtYnV0LXNldC12YXJpYWJsZSc7CisgIGNmbGFncyA9ICckKENGTEFHU19HQ1JZ
KSAtV25vLXJlZHVuZGFudC1kZWNscyAtV25vLXVudXNlZC1idXQtc2V0LXZhcmlhYmxlJzsKICAg
Y3BwZmxhZ3MgPSAnJChDUFBGTEFHU19HQ1JZKSc7CiB9OwogCkBAIC0yNTczLDcgKzI1NzMsNyBA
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
