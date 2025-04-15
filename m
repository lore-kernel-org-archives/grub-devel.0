Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 61AACC369AB
	for <grub-devel@archiver.kernel.org>; Tue, 15 Apr 2025 10:38:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4dfw-0008M7-LN; Tue, 15 Apr 2025 06:37:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4dfe-0008E1-T7
 for grub-devel@gnu.org; Tue, 15 Apr 2025 06:37:40 -0400
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4dfb-0002Xz-HC
 for grub-devel@gnu.org; Tue, 15 Apr 2025 06:37:38 -0400
Received: by mail-lf1-x131.google.com with SMTP id
 2adb3069b0e04-549963b5551so6340445e87.2
 for <grub-devel@gnu.org>; Tue, 15 Apr 2025 03:37:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744713453; x=1745318253; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=6jEVGltxZMmS1ipkaVg1wiqfaW+jR9QdgRYu8slvZdY=;
 b=YdsGhIdXhxpg/iz5G/jVeXCsWLq+U0D57yulgp+IMn0q5VuhtNg2UMyIzj3SttKXAl
 QvjsVfLm4cPK8Lxo53l84pTJcPEJ9hrpCfchubCOYCt2X/F0NTTSgavQNHse3u7IgZfu
 nRQnbnlxHWj8EPhaXmc4N1eh4eQOQtV9J23lqoW/magA/kpCZBVmJYwqdcXrzO7GEOpN
 GvA6L/NO2QJVyJEU4o3Z4SYst5Ls8DDOz8+jfhB/lHIEiZlqwzaaOOhzZVfaH6HClOt+
 REOIUKsTpt3dqCEmdywE8dtu5dySf4gxEK3TdUjRmY3P0naIqbdQZXtDXaZZZWA4ETvX
 W9VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744713453; x=1745318253;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=6jEVGltxZMmS1ipkaVg1wiqfaW+jR9QdgRYu8slvZdY=;
 b=P3nNUfWXw9bHtrKY1+CiPlwMf0hSOYim4WBDMP5j4Cb28qUgJx9rpsY7tB3U2aeOY6
 7uUMzHX3MUiwV9k7Snt5VZ0daLDquBZB7gBTasEDIyXxVFWMQ5+4CkrDEutdZ/GWxmYs
 j2RH7R9rfwpdBFaYVzyJNkhXOnxleHz4uGnRoPoPChuEbffWIHEuAr05dJ2DLtF+uJJx
 a6BLZJym7i0ITEBw3vr1zVxkGateIW3lCOV+AX9GoRcj1J3dbbABsctGxCpmUQWl0Vt1
 +PpbiSauyMP9Ts9iN+DKHKBodC/5Qil/qmSSBJQNx71CmozMKkC4wIz2rqhN4kf/UEow
 u+FQ==
X-Gm-Message-State: AOJu0YxTwR9A5l8N6wOGOu6tJjT+jzBLsI24RgOjvI+/gL1QUlnD7KEJ
 5iQGeOKjqauWHNBgz3X49nQ/qJzaloxPllMd7a63dX5P5qL87S0VkbnRV5SE
X-Gm-Gg: ASbGncuMxZuOSqFpt+c6XbnSORYrM/gHyrSkkZFE83LX4vxF0W5lcajfx/cChqM2Av/
 oHacfdhkrmdYdaKDRPyGYFF12IXL3D6OOY5OwKagFTWq/CC8Y0hwpG/W6dlWGEqspC9XbYoFDvW
 wk7s1hy1wljY2f2hK3RBxKX8a8/3cDDA+f4jD4TivFr6rrIUoQi30NwDvVxt8X4zq6IUFm1AQoN
 1+jM2AH3bMvqF98tZypc3RrTvliTf2jHdd6VEfVUSHC8woK7dWIvOhbotqrmkpruNwXuynAkcVp
 5cS4DBxGRkBo9fTWtz80sOhquRMHz0SijCHcNDrPcCUZahtc1KrbHUI=
X-Google-Smtp-Source: AGHT+IHb0sD42P3ve0IMO/QwJ7rdqu9oVXHbF1aJ3F4rTIbFpTRtZ43Jkibk84P9nx8Cv1248XAthw==
X-Received: by 2002:a05:6512:304e:b0:549:7d6d:3db5 with SMTP id
 2adb3069b0e04-54d4529e997mr3311680e87.25.1744713453049; 
 Tue, 15 Apr 2025 03:37:33 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54d3d51052asm1379415e87.189.2025.04.15.03.37.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Apr 2025 03:37:32 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v11 06/14] keccak: Disable acceleration with SSE asm
Date: Tue, 15 Apr 2025 10:35:40 +0000
Message-ID: <20250415103710.116109-7-phcoder@gmail.com>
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

TGliZ2NyeXB0IGNvZGUgYXNzdW1lcyB0aGF0IG9uIHg2NCBhbGwgU1NFIHJlZ2lzdGVycyBhcmUg
ZmFpciBnYW1lLgpXaGlsZSBpdCdzIHRydWUgdGhhdCBDUFVzIGluIHF1ZXN0aW9uIHN1cHBvcnQg
aXQsIHdlIGRpc2FibGUgaXQgaW4Kb3VyIGNvbXBpbGF0aW9uIG9wdGlvbnMuIERpc2FibGUgdGhl
IG9mZmVuZGluZyBvcHRpbWl6YXRpb24uCgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5l
bmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KLS0tCiAuLi4vbGliL2xpYmdjcnlwdC1wYXRjaGVzLzAy
X2tlY2Nha19zc2UucGF0Y2ggfCAyNSArKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdl
ZCwgMjUgaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIvbGli
Z2NyeXB0LXBhdGNoZXMvMDJfa2VjY2FrX3NzZS5wYXRjaAoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDJfa2VjY2FrX3NzZS5wYXRjaCBiL2dydWItY29yZS9s
aWIvbGliZ2NyeXB0LXBhdGNoZXMvMDJfa2VjY2FrX3NzZS5wYXRjaApuZXcgZmlsZSBtb2RlIDEw
MDY0NAppbmRleCAwMDAwMDAwMDAuLjRkZWRhMTI2ZAotLS0gL2Rldi9udWxsCisrKyBiL2dydWIt
Y29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDJfa2VjY2FrX3NzZS5wYXRjaApAQCAtMCwwICsx
LDI1IEBACitjb21taXQgYjBjZjA2MjcxZGE1ZmUyMDM2MDk1M2E1M2E0N2M2OWRhODk2NjljZAor
QXV0aG9yOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KK0RhdGU6ICAg
U3VuIEFwciA3IDAzOjMzOjExIDIwMjQgKzAwMDAKKworICAgIGtlY2NhazogRGlzYWJsZSBhY2Nl
bGVyYXRpb24gd2l0aCBTU0UgYXNtCisKKyAgICBMaWJnY3J5cHQgY29kZSBhc3N1bWVzIHRoYXQg
b24geDY0IGFsbCBTU0UgcmVnaXN0ZXJzIGFyZSBmYWlyIGdhbWUuCisgICAgV2hpbGUgaXQncyB0
cnVlIHRoYXQgQ1BVcyBpbiBxdWVzdGlvbiBzdXBwb3J0IGl0LCB3ZSBkaXNhYmxlIGl0IGluCisg
ICAgb3VyIGNvbXBpbGF0aW9uIG9wdGlvbnMuIERpc2FibGUgdGhlIG9mZmVuZGluZyBvcHRpbWl6
YXRpb24uCisKKyAgICBTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVy
QGdtYWlsLmNvbT4KKworZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0L2NpcGhl
ci9rZWNjYWsuYyBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0L2NpcGhlci9rZWNjYWsuYworaW5k
ZXggMTFlNjRiM2U3Li44YjU3MDI2M2IgMTAwNjQ0CistLS0gYS9ncnViLWNvcmUvbGliL2xpYmdj
cnlwdC1ncnViL2NpcGhlci9rZWNjYWsuYworKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQt
Z3J1Yi9jaXBoZXIva2VjY2FrLmMKK0BAIC0yNzUsNyArMjc1LDcgQEAga2VjY2FrX2Fic29yYl9s
YW5lMzJiaSh1MzIgKmxhbmUsIHUzMiB4MCwgdTMyIHgxKQorIC8qIENvbnN0cnVjdCBnZW5lcmlj
IDY0LWJpdCBpbXBsZW1lbnRhdGlvbi4gKi8KKyAjaWZkZWYgVVNFXzY0QklUCisgCistI2lmIF9f
R05VQ19fID49IDQgJiYgZGVmaW5lZChfX3g4Nl82NF9fKQorKyNpZiBfX0dOVUNfXyA+PSA0ICYm
IGRlZmluZWQoX194ODZfNjRfXykgJiYgMAorIAorIHN0YXRpYyBpbmxpbmUgdm9pZCBhYnNvcmJf
bGFuZXM2NF84KHU2NCAqZHN0LCBjb25zdCBieXRlICppbikKKyB7Ci0tIAoyLjQ5LjAKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
