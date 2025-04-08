Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41E54C369A5
	for <grub-devel@archiver.kernel.org>; Tue,  8 Apr 2025 18:49:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2E0B-0007Ks-2r; Tue, 08 Apr 2025 14:48:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2Dzw-0007Gf-Iz
 for grub-devel@gnu.org; Tue, 08 Apr 2025 14:48:43 -0400
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2Dzq-0003Ff-DL
 for grub-devel@gnu.org; Tue, 08 Apr 2025 14:48:34 -0400
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-43cf0d787eeso64557965e9.3
 for <grub-devel@gnu.org>; Tue, 08 Apr 2025 11:48:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744138107; x=1744742907; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Xq7ZYiJHeDA93eF2ZUIL+8/z5/2vO9wg0XGu+EhIuqU=;
 b=Hn8n4H7SAFdtQFnrfg1q6tkdEbObN8GtRw39EmYoMhVRSLuL9T6iyYEluijtjKgYX6
 HLBscYAQWAEVKoepCfbfS3hGvHMiyQGRvIY1exR3Dg89klylG3rjTmipQT/e9Qil4vzN
 z8c4r/MC9AH+CXMEahtdSttiGIAkUM1Po2oHttWHSpzoLDFiTCaAA/Y81qb9qb4uZGCE
 8R64wP1vySh9D3U3HTn0fdhAz88dAy7tzAnygeIJGLSv3cume1hsJykKL4mU5JP1OWLt
 CLSn6qVeXZSITTShHMQlL8iLV4jFTpENM4MOw5TY5hTPYAQuD5o6gkDHwHpjYO6+eb1u
 AQxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744138107; x=1744742907;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Xq7ZYiJHeDA93eF2ZUIL+8/z5/2vO9wg0XGu+EhIuqU=;
 b=MPGqfx5ndVGJkUK+uZhMrZ3XZZWvZ7d8rSv5kpDRiscB9NGkNdA1YI4sPohXjpr5ok
 i5cuk6Wk7X4iFM+y59r/aw8OVozD0N0RyyJYcnTa8MpWlwfDdPUUnVnGZnt8PNCKWblV
 va7XmFXnsGK/zYJYfB8Bu6lX8suxQTyZlaayg6v3kxVWZY6mw6M+RcYOg99svsgukDQc
 fYyEl6pxrzabAF216QDj2hKGwnod2eWEDyhuZtMYSoqFkc9tw0sLkAlesGQHvyWoXeMW
 wOE5AMmPlcFbB3B+GW/sN+DOIynR+ZFEPppvyUdgY1oY19ZZkJ4debha01jXLaY8pnoO
 bqZA==
X-Gm-Message-State: AOJu0YzucHnR6mTWrgvaUjijxxm8Pp132CmAjuVHo9d+ZzvzYQ3AQOy+
 MvXur5aAiJvzszrqABLbqm7o6cPX+s1dgIPcsTsHvs+0B6Zfk5OCTNiKihCt
X-Gm-Gg: ASbGncsy0ZZAFqNEm7MO9g/HSd9sa6BGItkY6wt78jWCEJ1dl2G9PIbGIxNg0zW/Xzy
 DzOd4bIaZ50DCkr2rFHyM1EYgKaJGGsWmWQ6NEacE62gjOQtZ7KoYE8IP5fNksycFHtyTeKUnfz
 6+Rz6kzMBxqsy8wz6avSXgfvSq0uS3zeTWXey5hunZzBmvWfaopFQ+q1cFsgjke8vk1zgxOY32Z
 7WJffz5JH4rRoQQuB1hdXnkHU+u9BM0M8A6FfiiX+N0qFJ0KbQkMYsow9zpv8x7R6CebEbYDg6P
 7tw8EuDwAniQsUKB3ji1wng5jUP1btOmkGFMsepR02m3wA==
X-Google-Smtp-Source: AGHT+IHxO+4+Fz4sByuOBPFtlEKP0VI4+UwPb8FwnBEHzDjjrbKRGe//NJYXwNusbxEH86IyWB899A==
X-Received: by 2002:a05:600c:cc4:b0:43d:82c:2b23 with SMTP id
 5b1f17b1804b1-43f1ed33369mr1715945e9.23.1744138107287; 
 Tue, 08 Apr 2025 11:48:27 -0700 (PDT)
Received: from localhost ([5.166.19.28]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43ec163107csm176447605e9.3.2025.04.08.11.48.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Apr 2025 11:48:26 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v10 08/12] Remove now unneeded gcrypt compilation flag
Date: Tue,  8 Apr 2025 18:46:25 +0000
Message-ID: <20250408184800.3517114-9-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250408184800.3517114-1-phcoder@gmail.com>
References: <20250408184800.3517114-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x336.google.com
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

SEFWRV9TVFJUT1VMIGlzIG5vdyBkZWZpbmVkIGluIHN0ZGxpYi5oLiBJbmNsdWRlIGl0IGluIGcx
MGxpYi5oIHJhdGhlciB0aGFuCmRlZmluaW5nIG9uIGNvbW1hbmQgbGluZQoKU2lnbmVkLW9mZi1i
eTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogY29uZi9NYWtl
ZmlsZS5jb21tb24gfCAyICstCiB1dGlsL2ltcG9ydF9nY3J5LnB5ICB8IDEgKwogMiBmaWxlcyBj
aGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9jb25m
L01ha2VmaWxlLmNvbW1vbiBiL2NvbmYvTWFrZWZpbGUuY29tbW9uCmluZGV4IDVjYWRhNDU2OC4u
MGRmNGQ2ZTdhIDEwMDY0NAotLS0gYS9jb25mL01ha2VmaWxlLmNvbW1vbgorKysgYi9jb25mL01h
a2VmaWxlLmNvbW1vbgpAQCAtODIsNyArODIsNyBAQCBDRkxBR1NfUE9TSVggPSAtZm5vLWJ1aWx0
aW4KIENQUEZMQUdTX1BPU0lYID0gLUkkKHRvcF9zcmNkaXIpL2dydWItY29yZS9saWIvcG9zaXhf
d3JhcAogCiBDRkxBR1NfR0NSWSA9IC1Xbm8tZXJyb3I9c2lnbi1jb21wYXJlIC1Xbm8tbWlzc2lu
Zy1maWVsZC1pbml0aWFsaXplcnMgLVduby1yZWR1bmRhbnQtZGVjbHMgLVduby11bmRlZiAkKENG
TEFHU19QT1NJWCkKLUNQUEZMQUdTX0dDUlkgPSAtSSQodG9wX3NyY2RpcikvZ3J1Yi1jb3JlL2xp
Yi9saWJnY3J5cHRfd3JhcCAkKENQUEZMQUdTX1BPU0lYKSAtRF9HQ1JZUFRfSU5fTElCR0NSWVBU
PTEgLURfR0NSWVBUX0NPTkZJR19IX0lOQ0xVREVEPTEgLURIQVZFX1NUUlRPVUw9MSAtSSQodG9w
X3NyY2RpcikvaW5jbHVkZS9ncnViL2djcnlwdAorQ1BQRkxBR1NfR0NSWSA9IC1JJCh0b3Bfc3Jj
ZGlyKS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdF93cmFwICQoQ1BQRkxBR1NfUE9TSVgpIC1EX0dD
UllQVF9JTl9MSUJHQ1JZUFQ9MSAtRF9HQ1JZUFRfQ09ORklHX0hfSU5DTFVERUQ9MSAtSSQodG9w
X3NyY2RpcikvaW5jbHVkZS9ncnViL2djcnlwdAogCiBDUFBGTEFHU19FRklFTVUgPSAtSSQodG9w
X3NyY2RpcikvZ3J1Yi1jb3JlL2VmaWVtdS9ydW50aW1lCiAKZGlmZiAtLWdpdCBhL3V0aWwvaW1w
b3J0X2djcnkucHkgYi91dGlsL2ltcG9ydF9nY3J5LnB5CmluZGV4IDQ4OTM1NmQzNy4uMWJlMThj
ZjkxIDEwMDY0NAotLS0gYS91dGlsL2ltcG9ydF9nY3J5LnB5CisrKyBiL3V0aWwvaW1wb3J0X2dj
cnkucHkKQEAgLTYxNyw2ICs2MTcsNyBAQCBmb3Igc3JjIGluIHNvcnRlZCAob3MubGlzdGRpciAo
b3MucGF0aC5qb2luIChpbmRpciwgInNyYyIpKSk6CiAgICAgaWYgc3JjID09ICJnMTBsaWIuaCI6
CiAgICAgICAgIGZ3LndyaXRlKCIjaW5jbHVkZSA8Y2lwaGVyX3dyYXAuaD5cbiIpCiAgICAgICAg
IGZ3LndyaXRlKCIjaW5jbHVkZSA8Z3J1Yi9jcnlwdG8uaD5cbiIpCisgICAgICAgIGZ3LndyaXRl
KCIjaW5jbHVkZSA8c3RkbGliLmg+XG4iKQogICAgICAgICBmdy53cml0ZSAoZi5yZWFkICgpLnJl
cGxhY2UgKCIocHJpbnRmLGYsYSkiLCAiKF9fcHJpbnRmX18sZixhKSIpLnJlcGxhY2UgKCIjaW5j
bHVkZSBcIi4uL2NvbXBhdC9saWJjb21wYXQuaFwiIiwgIiIpLnJlcGxhY2UoIiNkZWZpbmUgTl8o
YSkgKGEpIiwgIiIpKQogICAgICAgICBmLmNsb3NlICgpCiAgICAgICAgIGZ3LmNsb3NlICgpCi0t
IAoyLjQ5LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
