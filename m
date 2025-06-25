Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EE4FEC7115C
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 13:44:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUQP4-0004ip-OX; Wed, 25 Jun 2025 09:43:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUQP0-0004iC-OD
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:43:03 -0400
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUQOy-0001Fl-BT
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:43:02 -0400
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-60c5b8ee2d9so774810a12.2
 for <grub-devel@gnu.org>; Wed, 25 Jun 2025 06:42:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1750858977; x=1751463777; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=8hAQiZDfZX9KQvVsahwPw5BbJyeQZs7mKeE+IFU3ETQ=;
 b=O6TJK+NzerzQsB0sljj0FESP2n7u8ZUHUKR6hgb6MlTl5ZhvjeSrAgSnFSr3yAtH1P
 uUGhJqcmX1hD0S8pxkfn7aFV8r1B2MgJjYmBeEjQJAOiUGVanw1sA1DUYIyA3m5QknkV
 2pB3Duvn4mesn6vtcWGbibLRzHwYtZthrlMRQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750858977; x=1751463777;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=8hAQiZDfZX9KQvVsahwPw5BbJyeQZs7mKeE+IFU3ETQ=;
 b=LPahuU6wUqz4a1iEKgwP1liXgxHthIhRGBIhBscHQOOkzVKO56RTqp8aWkLWBo/PB/
 zTY5N+tuaP7HAhEi5hwmqTErnsADtW+jzxDneKe57+xyPzWk7F3np56R4O/wqxwMv04V
 4srwujfWm5/WGfbaZfpKIx7ho2pOO+2ItjfdVuGZGtOCsNLR3K1DISldQ+4T4jvXyp9s
 KwdmhJxnNQf8twbISt7rNF488pxobsk8QsESqJVFP2vF3QXwDwphshNsPrSXvwkqtO2f
 0PB98W+qfXt04zLtRtVTtozq4ANkBqbsSnEx5TvV5O6mBSiXX6RCQeA89gIqfhoRuNiP
 JAgA==
X-Gm-Message-State: AOJu0YyVokMzmDC6t7uO7Nrmb6yaeEI/JoThnDr5lH1e11XiKu8Risws
 uk6JXCLyYXFu2ENeBQVIqPj+ulwxQTyzn5EDJONK6qUrzMXXzEQZD+G9vUjOr0B1eYuK+AkLe2C
 uXvHWMKg=
X-Gm-Gg: ASbGncvVtbvVrjs5N3cHd3um91U3l1ombXu3IYfL7CrRpax9bVj21FoyjqJVVENfF03
 j7LvIBPgN2ojl9HhfSDVVZTxgVJuf/zxYzBfvOkfvd9LzWnfCIjjtQKxQms67CFyQlWywMliXPC
 Q1Os9WexjDaEnhKgW2zNQY5yvYGeZS/iboYi30OMhYWKTEQPDQF8JhKaAUnD2t//GTcZUOFX09E
 tem97sipNjYJbAXMB+7y6qCrdY2sO4t/pPxCjKRS3Flzctofbd+H+nKX9KP6SZsYvrkYz7Hgx5G
 JgiF2f35ItN/axss8NXS1Ztd+nN8FXCwnio56hoCh1Vlvz0KC0C0Tt4xCYC/Zgz54PufOBuDMqH
 HqEAsdS5rq1jdsyXw9zAyjyZvgQ==
X-Google-Smtp-Source: AGHT+IG+xfEXm+/m5VgIoEr+F6qbK3596rAGSy3FmxKJ/acs66UFTpRNgocN3dNKSu8TtsJZaNDzZA==
X-Received: by 2002:a05:6402:274c:b0:60c:43d9:d075 with SMTP id
 4fb4d7f45d1cf-60c4dbb8b45mr2579055a12.13.1750858977426; 
 Wed, 25 Jun 2025 06:42:57 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-60c2f4682e0sm2595047a12.46.2025.06.25.06.42.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Jun 2025 06:42:57 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v4 0/6] Adjustments for EFI "linux" command and
Date: Wed, 25 Jun 2025 14:42:37 +0100
Message-ID: <20250625134245.36800-1-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::530;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ed1-x530.google.com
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIHNlcmllcyBzdGFydGVkIGZyb20gdGhlIGlzc3VlIHRoYXQgTG9hZE9wdGlvbnMsIGlmIHBy
b3ZpZGluZyBqdXN0CmNvbW1hbmQgbGluZSBhcmd1bWVudHMgc2hvdWxkIGJlIE5VTC10ZXJtaW5h
dGVkLgpCdXQgdGhpcyBjYXJyaWVkIHNvbWUgdXBkYXRlcyB0byBhZGp1c3QgdGhlIGNvZGUgcHJv
cGVybHkuCgpDaGFuZ2VzIHNpbmNlIHYzOgotIHVzZSBwcm9wZXIgbGVuZ3RoIGNvbnZlcnRpbmcg
YXJncyBzdHJpbmc7Ci0gYWRkZWQgUmV2aWV3ZWQtYnkgY29tbWVudHMuCgpGcmVkaWFubyBaaWds
aW8gKDYpOgogIGxvYWRlci9lZmkvbGludXg6IFJlbW92ZSB1c2VsZXNzIGFzc2lnbm1lbnQKICBp
bmNsdWRlL2dydWIvY2hhcnNldC5oOiBVcGRhdGUgZG9jdW1lbnRhdGlvbgogIGxvYWRlci9lZmkv
bGludXg6IERvIG5vdCBwYXNzIGV4Y2Vzc2l2ZSBzaXplIGZvciBzb3VyY2Ugc3RyaW5nCiAgbG9h
ZGVyL2VmaS9saW51eDogVXNlIHByb3BlciB0eXBlIGZvciAibGVuIiB2YXJpYWJsZQogIGxvYWRl
ci9lZmkvbGludXg6IFVzZSBzaXplb2YgaW5zdGVhZCBvZiBjb25zdGFudAogIGxvYWRlci9lZmkv
bGludXg6IENvcnJlY3RseSB0ZXJtaW5hdGUgTG9hZE9wdGlvbnMgZmllbGQKCiBncnViLWNvcmUv
bG9hZGVyL2VmaS9saW51eC5jIHwgMTUgKysrKysrKysrLS0tLS0tCiBpbmNsdWRlL2dydWIvY2hh
cnNldC5oICAgICAgIHwgIDMgKystCiAyIGZpbGVzIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKyks
IDcgZGVsZXRpb25zKC0pCgotLSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
