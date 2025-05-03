Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5D798C3ABB2
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 08:06:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uB7si-0003dG-0k; Sat, 03 May 2025 04:05:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7sc-0003ce-NP
 for grub-devel@gnu.org; Sat, 03 May 2025 04:05:51 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7sb-000828-3J
 for grub-devel@gnu.org; Sat, 03 May 2025 04:05:50 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-30c461a45f8so23728401fa.1
 for <grub-devel@gnu.org>; Sat, 03 May 2025 01:05:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746259546; x=1746864346; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=gfQmyihP91ehjXKpQUu4K9/+j/XUWBJ/IMtDteM8CTc=;
 b=Q+i7fq2xoQ4WiTkegHM+sDRbL6M99L146OHWTKwTRjuUW9CeuHAEAiARaYV0t3Rhd0
 9rGgqOi9fNz5GN+vCo5Rixn73qCec8T28/eVDEphFR4C3XvMa68xTF9P8eDJgTzDE7iF
 FZKF0qSxB4awyZOVLemBpKn5nqhjBKP1BK3L1GqIVnEJdeEffKlkFx1JXxN5lYbzA6/2
 NCYRE0feYWu4wM89y/8u5qZMJC0lqZkbDP6ZN1jeOaQkxFRcz24jkIrwdJVT8a4xeRdw
 2l96yKv95xYdvdZhDNUtGAJd0hrAK7AeWz0LEOcXXrVP5x+Skc1PMjjtwts/KzD7+niU
 qnAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746259546; x=1746864346;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=gfQmyihP91ehjXKpQUu4K9/+j/XUWBJ/IMtDteM8CTc=;
 b=Y7Rp1DmwyIrVHJYGEsW+Lx+nQMJdtmq/dXdEIPDjiTTLmLJDKy+XW69OD28KrqPNDb
 f9iQmXrN7MbLYBFrVpwApH5WS0F0hErRaRWnytiJHU9le4zbzw9smjDpBVXG+anmIqCT
 Xq86uzjSMvt4qfp3RyfL/vraWa4qCkdCDped8RGBIKerWcE88+ajDmh/nExp+Ejw3tli
 jBqz2gq1m8XC1qM2r5OBfaiaNkztgdyxgIR1kwWWQMO6PHYMJlwFLQrSRJf0PVvQZXg3
 13DFfpjQ48D61Lso1jIP00skJ900GsbGnKREUJyWic0nokmuZGGc151Tdt8/XUd1YbFy
 IPZw==
X-Gm-Message-State: AOJu0Yw1BBQxAHHd3+xe5cEL6IyT1Gxr5NpM904TQZNbU5LRYhas1Cw9
 FFCLxjNeEN8fnoU5ZildxFLyvVzD+qTHoQ7ZMZ2dGFg7FWfrGTxWKBoclw==
X-Gm-Gg: ASbGncsRTE6psyRMWbqt2SjT3CEqSEICnG390g/xULisc7TA/HcixvelTRzYDsNLpTP
 NfFkMlgIUCd2bq9DTdBmto+koYoQ8S4e2ca/FZG3A3WtFs1Y4CIlCtVRHzjq5a96KQEjtraBNvV
 myghhOGs6jBLOH423wDGdX/P2PAjtJUKGlvjIAZqp1WDKtk745HmCiD7ysQs8obQbddF2kKL6Uf
 mzHCeK74Gq4cCXRRm4eRq+hEx90229Mqq1Vwxq48Extuh48SVUiMFi/g2iy8xn+L3EOrP/GUGox
 wPcu7HzncgKbiEqkFYLVfSmDaeWGA+FkzA==
X-Google-Smtp-Source: AGHT+IGO2THoU6xh8ALG07fTapF26KBX28nshmLfoLk8PohJygl9oE1lqzyVP60Z7OS9cZA7niL7AQ==
X-Received: by 2002:a05:651c:509:b0:31f:8659:dc0c with SMTP id
 38308e7fff4ca-3235260357bmr1053921fa.37.1746259545908; 
 Sat, 03 May 2025 01:05:45 -0700 (PDT)
Received: from localhost ([178.178.93.161]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3202930699asm6654101fa.55.2025.05.03.01.05.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 May 2025 01:05:45 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 2/5] loongarch64: Use got-based retrieval instead of la.
Date: Sat,  3 May 2025 08:04:23 +0000
Message-ID: <20250503080528.13240-3-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250503080528.13240-1-phcoder@gmail.com>
References: <20250503080528.13240-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x229.google.com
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

VW5saWtlIGxhLCB0aGlzIGFwcHJvYWNoIHNob3VsZCB3b3JrIGV2ZW4gYWJvdmUgNEdpQiBtYXJr
LgoKU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+
Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vbG9vbmdhcmNoNjQvZWZpL3N0YXJ0dXAuUyB8IDE3ICsrKysr
KysrKysrKystLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlv
bnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9sb29uZ2FyY2g2NC9lZmkvc3RhcnR1
cC5TIGIvZ3J1Yi1jb3JlL2tlcm4vbG9vbmdhcmNoNjQvZWZpL3N0YXJ0dXAuUwppbmRleCA4N2Nm
YjIzZWEuLmI2MmNhMzhhYiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vbG9vbmdhcmNoNjQv
ZWZpL3N0YXJ0dXAuUworKysgYi9ncnViLWNvcmUva2Vybi9sb29uZ2FyY2g2NC9lZmkvc3RhcnR1
cC5TCkBAIC0yNiw5ICsyNiwxOCBAQCBGVU5DVElPTihfc3RhcnQpCiAJICogRUZJX1NZU1RFTV9U
QUJMRSBhbmQgRUZJX0hBTkRMRSBhcmUgcGFzc2VkIGluICRhMS8kYTAuCiAJICovCiAKLQlsYSAJ
CSRhMiwgRVhUX0MoZ3J1Yl9lZmlfaW1hZ2VfaGFuZGxlKQotCXN0LmQJCSRhMCwgJGEyLCAwCi0J
bGEJCSRhMiwgRVhUX0MoZ3J1Yl9lZmlfc3lzdGVtX3RhYmxlKQotCXN0LmQJCSRhMSwgJGEyLCAw
CisJcGNhbGF1MTJpICAgICAgICRyMTMsJWdvdF9wY19oaTIwKEVYVF9DKGdydWJfZWZpX2ltYWdl
X2hhbmRsZSkpCisJYWRkaS5kICAJJHIxMiwkcjAsJWdvdF9wY19sbzEyKEVYVF9DKGdydWJfZWZp
X2ltYWdlX2hhbmRsZSkpCisJbHUzMmkuZCAJJHIxMiwlZ290NjRfcGNfbG8yMChFWFRfQyhncnVi
X2VmaV9pbWFnZV9oYW5kbGUpKQorCWx1NTJpLmQgCSRyMTIsJHIxMiwlZ290NjRfcGNfaGkxMihF
WFRfQyhncnViX2VmaV9pbWFnZV9oYW5kbGUpKQorCWxkeC5kICAgCSRyMTIsJHIxMywkcjEyCisJ
c3QuZAkJJGEwLCAkcjEyLCAwCisKKwlwY2FsYXUxMmkgICAgICAgJHIxMywlZ290X3BjX2hpMjAo
RVhUX0MoZ3J1Yl9lZmlfc3lzdGVtX3RhYmxlKSkKKwlhZGRpLmQgIAkkcjEyLCRyMCwlZ290X3Bj
X2xvMTIoRVhUX0MoZ3J1Yl9lZmlfc3lzdGVtX3RhYmxlKSkKKwlsdTMyaS5kIAkkcjEyLCVnb3Q2
NF9wY19sbzIwKEVYVF9DKGdydWJfZWZpX3N5c3RlbV90YWJsZSkpCisJbHU1MmkuZCAJJHIxMiwk
cjEyLCVnb3Q2NF9wY19oaTEyKEVYVF9DKGdydWJfZWZpX3N5c3RlbV90YWJsZSkpCisJbGR4LmQg
ICAJJHIxMiwkcjEzLCRyMTIKKwlzdC5kCQkkYTEsICRyMTIsIDAKIAogCWIJCUVYVF9DKGdydWJf
bWFpbikKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
