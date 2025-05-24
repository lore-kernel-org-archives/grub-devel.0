Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F11FAC54ED1
	for <grub-devel@archiver.kernel.org>; Sat, 24 May 2025 20:26:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uIvQZ-0007V8-Hm; Sat, 24 May 2025 16:25:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uIvQK-00072m-Iy
 for grub-devel@gnu.org; Sat, 24 May 2025 16:24:52 -0400
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uIvQH-0002HI-A5
 for grub-devel@gnu.org; Sat, 24 May 2025 16:24:51 -0400
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-55220699ba8so515139e87.2
 for <grub-devel@gnu.org>; Sat, 24 May 2025 13:24:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748118287; x=1748723087; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=6jEVGltxZMmS1ipkaVg1wiqfaW+jR9QdgRYu8slvZdY=;
 b=nto/SHjgfUja41oBvFpPGay+tHVYgkvQIbUCZB9S4kuebsfu6cLEJPLXoDX3KLQyWa
 umMwryUCveYGctrueNtouGmXu6k/fu2qPqFK48szibxzklhQH2u+WCfKa2ti/6o0XAl5
 G2sW+i2A6HsfduaUyh5Nbuq8ID0fB0E4Qf1UYWvezfPa9jGGCwQlk+W0HKTrVppnDvYn
 KMgeOKZQRL9chjlYih6TBbPDMcF7+WL/SjWunfwXlrpb1Ay8FQQlhXRuIkQQp7XxzXC5
 3upXXjYERDYSdnOHFeeCfpQ2GBLIZeyPKBU9AJwocGFEiJPrllNhiIAveJRrbmHnJzl2
 ScaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748118287; x=1748723087;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=6jEVGltxZMmS1ipkaVg1wiqfaW+jR9QdgRYu8slvZdY=;
 b=vJuY8J2VlKvOhj+NqSNga6hYxW+H7kQnf0fI/YpUu3FS2ia7FZlafNzJDe7LP34t6j
 mm/4G17PjSP/03vRNCC+rpR7GwaKKTNOxQuxyIrwwwzAzhBZ2fRxHJmbFgOfm26GLjqA
 uMZTFTAKUF5u5GE0aUTQBv/2ZdIurq9PL4z2IUKKPUqSCseDh3CEu0YYjZb9dZtOoMFu
 0mw0Y5qQkGPHCs7cI1qkD8EJvd9ofgp1SdJFVdquG/a5oKH1+OkDwRhw1HrJS4uEP0iS
 toX0u0uqVOCt4IXFpBda//3rTVE7a78kj7W8ANy71v2t3jKT2wmZwxs9N3fttgaZRkIC
 SrcA==
X-Gm-Message-State: AOJu0YzXGQBgBVgYergGCcB6Ebf3NYYouYIoF3YXdocFplwQgvY6wQPm
 5/dc/Q2UzUlUVhx1aisfnZRIsacBF5poSz1q8LRCr+r4BfWJho22Vy6seEiPQg==
X-Gm-Gg: ASbGnctbu6Lh7HHdVhLb9njeOsgjRgl/wCBKnSl3vUUVJgCAqzOmr3o5Cj7u994s4ga
 X/GAbTZaPYZ8euN4iTPLr6GJ/dcOn1sVIcjl6ztokSVtuUYdRfKUUXCCXlqQz6moUD245+tyHzR
 Rw2jDH2wg09yqdjOS1frrtQpMkIBgE9BQmufmoxiHxxUzgUiU9wvmJ7iI4TAijFCv84vTln+Z5O
 d86s2iQRmxyUQcuPXB+f7XXTXTq9PxMDMGOQfEXjAJIw9sodfO6tzM2wd5hOwIMs4OYpyU52RKh
 CWTy4BAr+fhTJRb3E+fBphr6SN4sFeD8+IT3uuxmqAKC8JthmWFz3A4cZe5rPHkIYg==
X-Google-Smtp-Source: AGHT+IGS2n9WWa4+Vrd4KxPhHzZdqmJHawOFStD9rkzO3Z9UHvXN+8iGLPno8ItsZfZ9AQ5jgiCdBQ==
X-Received: by 2002:a05:6512:3b20:b0:550:e2ba:c614 with SMTP id
 2adb3069b0e04-5521c9b4933mr871612e87.54.1748118287020; 
 Sat, 24 May 2025 13:24:47 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-550e6f1649fsm4416993e87.4.2025.05.24.13.24.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 24 May 2025 13:24:45 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v13 06/13] keccak: Disable acceleration with SSE asm
Date: Sat, 24 May 2025 20:22:58 +0000
Message-ID: <20250524202424.840406-7-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250524202424.840406-1-phcoder@gmail.com>
References: <20250524202424.840406-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::130;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x130.google.com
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
