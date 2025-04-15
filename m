Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 29955C369AB
	for <grub-devel@archiver.kernel.org>; Tue, 15 Apr 2025 23:00:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4pGk-0005zD-UP; Tue, 15 Apr 2025 19:00:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4pFk-0005Nl-Sm
 for grub-devel@gnu.org; Tue, 15 Apr 2025 18:59:44 -0400
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4pFi-0007sw-P5
 for grub-devel@gnu.org; Tue, 15 Apr 2025 18:59:40 -0400
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-31062172698so32436211fa.0
 for <grub-devel@gnu.org>; Tue, 15 Apr 2025 15:59:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744757976; x=1745362776; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=6jEVGltxZMmS1ipkaVg1wiqfaW+jR9QdgRYu8slvZdY=;
 b=a4+r7Z0TzYvLUxszxNBUaABGmFJogjonrRmw0huHZTw4X2qTdHMX4zPcVpkuZ4ltCY
 AlxFlbobRlSGdKPrLivbJHAuB4TOHLNxtaseo8eSUU2K1CoSPmioUwxZ6sIltFYdnV2U
 FPMJP3qkS6evTMtkilUxDDOcqof5dEe6Irr+pcRnhd76j/Yo5P36ASYGRav5+eVMMLlR
 oC/wJjU0IOfXi2WZ0KfClK3i2PT64X0Y53PrHGq7ilEwcPAmB8rFIv2SQrSRRg7W2UEj
 oHSK+tTv3Xf/JRLNBFbKWZOnKHu02CalsM4tRIvRqLiriqFhxBHPDc1bllfw70hok1zz
 jHqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744757976; x=1745362776;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=6jEVGltxZMmS1ipkaVg1wiqfaW+jR9QdgRYu8slvZdY=;
 b=KqdRUV0XD91aVhFnxOQHdJWJQnDXXNijWhMGVieOGqgrAYtu0m2m12Ol91yAzeiNRW
 JxcIet0kRX4OMcaQYb/AeBiYdoRXuwvoFHzCsHyz3U7XWjDw+eLYp7iue1yoyQ2s3LQ4
 mP90somRJvXsxWzTb1CUg9ch1IpgN0v2H+X8n/8kpy5ySvtKpw5GiPVZITNiw9fMerdt
 c93eFGAhTKzCPivtAZaGKFCFSnzO8L3VoHlcJeK1cAnU9F5mTATAzqxTgh/3FIqGQZX+
 m1D4x1xIGaaGiGw65YupB7Ch/hMr1EwIzNuHPx5YxwrBej6oJUNtlnymjiwyl94RmgOn
 UlUA==
X-Gm-Message-State: AOJu0YzM3Ee62SmYWj4YKwNzLd7XgwFxsD6op7KLsrfF9BoAMi5Dcn5C
 ys9yQmW6ojYP2fqaaAfLk5osqVHDSxhljgq5zDDexvXLJjyfaGj9XExeqktf
X-Gm-Gg: ASbGnct+FoLiTHo90md1oT1Ph9zkWr53i5FN1TMxh556sec0zLEpYDJHb5kjrS8s+8j
 FPmhUXpWEdz9cS2zh+H3/+iFKli1zRzWOhYRAYQS2y3/WkQIdgDpKgcNEETvBP7Y6eU8irRC/eF
 6fp5tFS8409QqUmbuJtTMjQtF2MTSayqeRieutaClXJopKeJusiCKLA3ou+/wJSViJmewZGegCv
 hzucQlEdOrpmRNijmwY9YtmMVYMDkflovhXoz8rAL4lT/QCif+4YVkGOtWopkPZXFvupiPUHq/Z
 a5H+mZvZ2Ld8hav2f4eTqZ44KMUB9x3kRy4nSZeatrd4MSejHQEfaHA=
X-Google-Smtp-Source: AGHT+IECI8DRIv157aAM7jCE0Wy85SYGwFxKkoGK4mQX1YGAeCS6A9yZ8kDZUsTfQlK9dL6K5zADJA==
X-Received: by 2002:a05:651c:222c:b0:30c:460f:f56 with SMTP id
 38308e7fff4ca-3107c2c3788mr2070401fa.20.1744757975771; 
 Tue, 15 Apr 2025 15:59:35 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-30f464ea3a0sm22413161fa.57.2025.04.15.15.59.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Apr 2025 15:59:34 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v12 06/13] keccak: Disable acceleration with SSE asm
Date: Tue, 15 Apr 2025 22:57:01 +0000
Message-ID: <20250415225914.361036-7-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250415225914.361036-1-phcoder@gmail.com>
References: <20250415225914.361036-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22b.google.com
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
