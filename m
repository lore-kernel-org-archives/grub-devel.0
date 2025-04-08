Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 12EE7C369A1
	for <grub-devel@archiver.kernel.org>; Tue,  8 Apr 2025 18:49:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2E09-0007Ku-Nl; Tue, 08 Apr 2025 14:48:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2E00-0007Gz-Gn
 for grub-devel@gnu.org; Tue, 08 Apr 2025 14:48:43 -0400
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2Dzr-0003FF-Ti
 for grub-devel@gnu.org; Tue, 08 Apr 2025 14:48:37 -0400
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-43edb40f357so33392235e9.0
 for <grub-devel@gnu.org>; Tue, 08 Apr 2025 11:48:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744138104; x=1744742904; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=6jEVGltxZMmS1ipkaVg1wiqfaW+jR9QdgRYu8slvZdY=;
 b=Gh4hMXHL3ee+ahfqf+bbaXHXgkgUScnJ2CJERswaTt/25fBmcSW9ybmoPlt6Z+KI8w
 DyXenFjQ/xR28y70xGO/RUKYkczSjbpNYhdqDfzl2yEKEmvBR69L+cKYw89IfIG0iGIj
 5CMdmszcUJZj/1Zc0ewMLWcmASRFpdUIZ0od90rbvTHV3PMDM2CM3p9w2lWhMwj2imdC
 B5eZORx+2S1ZEU0wpTANjyxivBvKapAhW6IYINs+hNHGmJB2sJ9G3iMD21FOM0WUwn3s
 ecLMWd3FVHkB+XmKH81Z9r+3jdhwiiQczbpoqoLAyyQHpFA+6AHwyhim3CuNdZzClfq6
 pNRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744138104; x=1744742904;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=6jEVGltxZMmS1ipkaVg1wiqfaW+jR9QdgRYu8slvZdY=;
 b=VN6X/tNuQ+C7sPKPwcYHb3YjHeGhJU2ne0gB+0Nln+mJkFSuupkZB11Kko2BRudJT+
 2IBdFvOrIE79pYEnTS8ad0ODmFvjRn1zgS+WodygPF+Pp8oKd7rCUcr/riMNF7xjuZxK
 ckA6p9hvH7c9PBNB2vqYji3fFf2A3GhfL68qRZMNtFeB0szY75Gvxz3RPnr67JYwOI4S
 /523hbvk37vXDYoArAUY46ckYGjX2upz2ItJ/0gDL8Ws9T94ZhsmPtSLYGSDGfJZtlx8
 K7uYm9OLDVRR6M0kvlPdLlLgkvHXg7RU52mJRK5jXMx83Axf14jLEDrsZGLWDEC9Y8z4
 TKKw==
X-Gm-Message-State: AOJu0YzE9Sbc00dDPGluzb74S0ntBiDRw0l/UuQBwpG3aE9KMZXrJ94M
 Y/INvQpPsT5ey7aWVKqL7+HGP8HxqO39tHl59U03fkKhXzLlnKQ8pXF3QWrO
X-Gm-Gg: ASbGnctxCW/sm2Tl23jaeiQRLdZSGcreHQ94zNqMmnL3CFSwDADFRDCP02BN8hxNx25
 jdnsdpuvNVIkAeA8CqkSJ8hJzkG05a/HhtoPomG7lzpU1QjX8bdofb3Xh2+/Li184WqvK5HvRc6
 cLYUwzqK1KgwLNbbBBMh+DCmtBtS2sT/n/oFr9AgoEhjZPu9ZL4v6KmTcmIgaT69QWJCqpVJm6Y
 ITDVhEEdNyzexgTXcUKKvkZYnHp1W4enYrybfQrKhOB8sY7HrwN3kMei4qTU0xdkcwBAfCzWPUP
 VQnbGrQUitapxJKW5zdEAC7dJwX0A9M5Q0uJ8J2cz30PhA==
X-Google-Smtp-Source: AGHT+IFan1/NzJ+U9hNIhGbs2jqdGZl+sz1cUuUpzk+QRHTVhWb5WR1T9caxKEZC1qE3SV+7X36LpQ==
X-Received: by 2002:a05:600c:3d9b:b0:43d:5ec:b2f4 with SMTP id
 5b1f17b1804b1-43f1eca7d70mr2100315e9.10.1744138104351; 
 Tue, 08 Apr 2025 11:48:24 -0700 (PDT)
Received: from localhost ([5.166.19.28]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-39c301a67b7sm15371322f8f.25.2025.04.08.11.48.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Apr 2025 11:48:23 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v10 06/12] keccak: Disable acceleration with SSE asm
Date: Tue,  8 Apr 2025 18:46:23 +0000
Message-ID: <20250408184800.3517114-7-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250408184800.3517114-1-phcoder@gmail.com>
References: <20250408184800.3517114-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x32b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
