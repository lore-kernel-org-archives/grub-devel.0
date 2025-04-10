Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 66F4BC3601E
	for <grub-devel@archiver.kernel.org>; Thu, 10 Apr 2025 10:46:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2pQ2-0000pR-H0; Thu, 10 Apr 2025 06:46:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2pPv-0000n0-UD
 for grub-devel@gnu.org; Thu, 10 Apr 2025 06:45:59 -0400
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2pPt-0004VL-Fg
 for grub-devel@gnu.org; Thu, 10 Apr 2025 06:45:55 -0400
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-43cf05f0c3eso4918275e9.0
 for <grub-devel@gnu.org>; Thu, 10 Apr 2025 03:45:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744281950; x=1744886750; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=CSVPl3QsgSz80a41LWpj0oLoCGFjU6EujTHFiJVI4jg=;
 b=abIi4Ii5JOUkahiyD7kfvFG5Y8+MEIGZ0GPcl49Nf3k7Lx8yR9HrtWKfTMPFls88jV
 +O0hWrTO3XHgI+K9j38hCqeZmGEEg7z54bTSxogktkdv3SB5WJ97qV62hPwXEMnSeOVZ
 dZl9IFuggXBxailv7CjuW8wxI8aIwlBwa8/Vz7nyvSM6pc6z7xMUWILs76pakHAg4AvD
 9NZxZaRJndw54enGZFP3VCOQSmuXYVSI+PhDGoAXhV6xBoJcka7v4eVnR6QWPayHM01I
 Iuj2IRMhQIdryuU4jECF9pCnx58INDr4Jovc2aJTATVCiUoEziTjGKxtGpvPAKldylcd
 1aDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744281950; x=1744886750;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=CSVPl3QsgSz80a41LWpj0oLoCGFjU6EujTHFiJVI4jg=;
 b=Y335374xJGYOQyQwLvG/y5Vc3yQMa+xs95YCBGzckSXfGMTVyn0AHI05gMLJQXtIET
 LEp23mt/7TwMFEx4yxYdHURhljgHxoh1/ZJIC9XoUDiK0mtqjyA+w9Q40dd9Tv6UxJmx
 dx40Wxpjawq6Wz2sitas8oteenmTJv59J0JQ3xKN94f5KfyTNsDIS+RjaAClzg/YUcux
 InKLzCIyCECgRJ1TFf/XaPJKRETU6UD0cjeKHUdKhly7OKGOtM/uRvOPzsbxzoRoa/z2
 g/4Rn9aj521Wb6UnxWvmQvFhdZbzmTrQ7atmZpM5u6qivjiWAfPafzxFTOK+kvV5xfA3
 r4dQ==
X-Gm-Message-State: AOJu0YynQh8wboLBWolcSIRBNizG95T5/7RF6h4AQekoHwMDRbT+209V
 At0rhwGtObORPxMSNpcMTNK5RhH9xp2k+MV4ccqMvC0U6WlL43466Kfz/W0i
X-Gm-Gg: ASbGncsGt3v7zGgdLQ1ZvMOSP0dKDBHtFHY5V38gdf0KgimiWY6xX7rS4hQBY2+ZRJB
 BZ5irGHk2qRVlKIi32mcwNmN68CtAEG4w72fiyGmvSZuwscfYHdmTOvVoeggS0jigtg9pG3oi08
 CIznZtOf9FQiHEFMSLDzp3axGsjtNEaL0/vvtRfcPoJff4p2X15mZOo3sSVYtnJcN3B/AY+qRHU
 uuJn3/DR30Vilekg9OrWoaBrng1SlV1BCcx9iq68dYHTaOss97thTV+FGRRtqSlcZ6vTKVhxuXL
 1WLT+hq1+9UrHrLe61PZTyoXBsa6Iv8=
X-Google-Smtp-Source: AGHT+IFrUKRWrF4aDe6zwuKFhkil4U4i6NfHdjK60oAbiOl32mJGp3V9KfwsRVK6pa66e6t6W97cNw==
X-Received: by 2002:a05:600c:68c9:b0:43c:f8fc:f697 with SMTP id
 5b1f17b1804b1-43f3191c679mr13603225e9.9.1744281950121; 
 Thu, 10 Apr 2025 03:45:50 -0700 (PDT)
Received: from localhost ([5.166.19.28]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43f205ecac8sm50819975e9.4.2025.04.10.03.45.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Apr 2025 03:45:49 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH] ia64: Disable optimizations using floating-point arithmetics
Date: Thu, 10 Apr 2025 13:45:37 +0300
Message-ID: <20250410104545.3758686-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x331.google.com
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

VGhleSBkb24ndCB3b3JrIGluIHNraSBlbXVsYXRvciBhbmQgd2UgZG9uJ3QgcmVhbGx5IG5lZWQg
dGhlbQoKU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5j
b20+Ci0tLQogY29uZmlndXJlLmFjICAgICAgICAgICAgICAgIHwgNCArKy0tCiBncnViLWNvcmUv
TWFrZWZpbGUuY29yZS5kZWYgfCAyICstCiAyIGZpbGVzIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygr
KSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1cmUu
YWMKaW5kZXggMjVmM2ZmOTMyLi5lY2I4YmM2NjYgMTAwNjQ0Ci0tLSBhL2NvbmZpZ3VyZS5hYwor
KysgYi9jb25maWd1cmUuYWMKQEAgLTkzMyw5ICs5MzMsOSBAQCBpZiB0ZXN0IHgiJHBsYXRmb3Jt
IiAhPSB4ZW11IDsgdGhlbgogCQkgICAgICAgICBbZ3J1Yl9jdl90YXJnZXRfY2Nfc29mdF9mbG9h
dD0iLW1hcmNoPXJ2NjRpbWFjX3ppY3NyX3ppZmVuY2VpIC1tYWJpPWxwNjQiXSwgW10pCiAgICAg
ZmkKICAgICBpZiB0ZXN0ICJ4JHRhcmdldF9jcHUiID0geGlhNjQ7IHRoZW4KLSAgICAgICBDRkxB
R1M9IiRUQVJHRVRfQ0ZMQUdTIC1tbm8taW5saW5lLWZsb2F0LWRpdmlkZSAtbW5vLWlubGluZS1z
cXJ0IC1XZXJyb3IiCisgICAgICAgQ0ZMQUdTPSIkVEFSR0VUX0NGTEFHUyAtbW5vLWlubGluZS1p
bnQtZGl2aWRlIC1tbm8taW5saW5lLWZsb2F0LWRpdmlkZSAtbW5vLWlubGluZS1zcXJ0IC1XZXJy
b3IiCiAgICAgICAgQUNfQ09NUElMRV9JRkVMU0UoW0FDX0xBTkdfUFJPR1JBTShbW11dLCBbW11d
KV0sCi0JCSAgICAgICAgIFtncnViX2N2X3RhcmdldF9jY19zb2Z0X2Zsb2F0PSItbW5vLWlubGlu
ZS1mbG9hdC1kaXZpZGUgLW1uby1pbmxpbmUtc3FydCJdLCBbXSkKKwkJICAgICAgICAgW2dydWJf
Y3ZfdGFyZ2V0X2NjX3NvZnRfZmxvYXQ9Ii1tbm8taW5saW5lLWludC1kaXZpZGUgLW1uby1pbmxp
bmUtZmxvYXQtZGl2aWRlIC1tbm8taW5saW5lLXNxcnQiXSwgW10pCiAgICAgZmkKICAgICBpZiB0
ZXN0ICJ4JHRhcmdldF9jcHUiID0geHNoNDsgdGhlbgogICAgICAgIENGTEFHUz0iJFRBUkdFVF9D
RkxBR1MgLW00LW5vZnB1IC1XZXJyb3IiCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZpbGUu
Y29yZS5kZWYgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKaW5kZXggNGM2MjY5YzJiLi5m
MGI5ZWE0OGEgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgorKysgYi9n
cnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKQEAgLTU3LDcgKzU3LDcgQEAga2VybmVsID0gewog
ICB4ODZfNjRfZWZpX2xkZmxhZ3MgICAgICAgPSAnLXNoYXJlZCc7CiAgIHg4Nl82NF9lZmlfc3Ry
aXBmbGFncyAgICA9ICctLXN0cmlwLXVubmVlZGVkIC1LIHN0YXJ0IC1SIC5ub3RlIC1SIC5jb21t
ZW50IC1SIC5ub3RlLmdudS5nb2xkLXZlcnNpb24nOwogCi0gIGlhNjRfZWZpX2NmbGFncyA9ICct
ZnNob3J0LXdjaGFyIC1mbm8tYnVpbHRpbiAtZnBpYyAtbWlubGluZS1pbnQtZGl2aWRlLW1heC10
aHJvdWdocHV0JzsKKyAgaWE2NF9lZmlfY2ZsYWdzID0gJy1mc2hvcnQtd2NoYXIgLWZuby1idWls
dGluIC1mcGljJzsKICAgaWE2NF9lZmlfbGRmbGFncyA9ICctc2hhcmVkJzsKICAgaWE2NF9lZmlf
c3RyaXBmbGFncyA9ICctLXN0cmlwLXVubmVlZGVkIC1LIHN0YXJ0IC1SIC5ub3RlIC1SIC5jb21t
ZW50IC1SIC5ub3RlLmdudS5nb2xkLXZlcnNpb24nOwogCi0tIAoyLjQ5LjAKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
