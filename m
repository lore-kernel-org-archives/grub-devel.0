Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 43AFAC83F0F
	for <grub-devel@archiver.kernel.org>; Mon,  7 Jul 2025 15:26:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uYnil-0002tU-WF; Mon, 07 Jul 2025 11:25:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnFd-0008Ru-5u
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:55:25 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnFZ-0007bc-T1
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:55:24 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-3a54700a46eso1664228f8f.1
 for <grub-devel@gnu.org>; Mon, 07 Jul 2025 07:55:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1751900120; x=1752504920; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=6jEVGltxZMmS1ipkaVg1wiqfaW+jR9QdgRYu8slvZdY=;
 b=Bna+PK5rPYWaskVbSN+xQfAgIQtD3g/65h+K4+CAYXTRMwvrX1fGcFK55vQp2QJCW5
 BvQxObTgpHAzHdJ3EnoXNZcbF6AzMp0Imumapwv0RBK8cHB/HL5If5/lhAUvpWj0N3iR
 bfZ7jjT7VcMGClTOnWzF0njb2Ueb/BsGM+LCvoFhNs/64/hr3eQY4qmSh9zXrssEaZHT
 PQbtznbFWu9S1FEeSmLgrvEOg2hnO1+xb9E1qfzQ+xsgn+f2ivqEC5YKRhyIHtTFsDat
 l9Zt54MggRdb867wAzuTMW158CyvMR6a/rVtXQVNuBw6IUIM25ohyDs0pdCu8o/97yZK
 PtkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751900120; x=1752504920;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=6jEVGltxZMmS1ipkaVg1wiqfaW+jR9QdgRYu8slvZdY=;
 b=lF8N59SQLy9AVHdaZrOEc0SoOVdsk9aOck94+K6/jGIXsbfC6KZxkIrbrQ833S9wRT
 bTW0YbKeaIfdZAEOJVJ14de1P7MVzai4gKLnuXEOyUe+7aGQXEG8BZcK+6VAxtckfy8v
 LSlLLba1YNqbopovUKkqyK4n1UzBGtF8CI/UA61+3XS6te+d3d6zuCzyRhpki9i8tzwg
 EHfonqz+DF+O6mgQg9xvbHl6V4OMb0TMq+8giofygCCmUO7/h8IBiZp+MvEXBLNbN1WD
 rkgCixg0+SsAgL74RuKmX9ucW2Syt/vIoW2KBirjsl0wxvHfmZT6QeosmFrfD29jQtuA
 CBPw==
X-Gm-Message-State: AOJu0Yx1pazyvSpaGKZd1QRJ/H2bM4DRIMLcd3B8RDkmK9mwFYAp7MAo
 7ZuOOKJcVvLH8xzMifhdKfv3yXPlc4BcjYJdWlv1s2X9VSIvC8izdZatLem/pFIa
X-Gm-Gg: ASbGncvaIWIXwVJgeJJJRbEOUkj08PMl3rxdSCT9VQjwWPyKyS2v2jAiCpEnT6FUa07
 rD+9K6Y94CfsIOplDhgtljxHq9k3hEpm4RBuEAJdlL45jY5D6DmM5Cj61WWS6NVsTDqeDUvtyKs
 hxxS8AIgKsEG+fm0FnG5bIzqRD9uBtMHM6NChGNFrMZhl4hWKME2F5+Kp4JuQ/v68F7/UfjNHOE
 9Lswbc1DYxPbxApu56PsY7gFqvMgCEFBJM5GlTtykxuJ9D9rwg6G8/ynvaP6u/aOYNPEWTiFCZF
 RKrRmMZh5AAu5KfhOWo5fIhYGAXn3gcyFB98oYU/8YcLH+CODaRmFUnsjT7en+WJV2hnhNoYCT8
 ERuOc/6aewvDeHGLo6mkRwuCCUw==
X-Google-Smtp-Source: AGHT+IGzPFa0XRLxUR6UOEVtXeoSvDnCsEEeyj697PUn4cAnW/VbG2Xc/S5omATborvWvYknqOpStw==
X-Received: by 2002:a05:6000:1788:b0:3a3:7593:818b with SMTP id
 ffacd0b85a97d-3b49aa6fc06mr6493509f8f.21.1751900119612; 
 Mon, 07 Jul 2025 07:55:19 -0700 (PDT)
Received: from localhost (92-184-98-90.mobile.fr.orangecustomers.net.
 [92.184.98.90]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3b47030b9desm10556978f8f.19.2025.07.07.07.55.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Jul 2025 07:55:19 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v14 06/15] keccak: Disable acceleration with SSE asm
Date: Mon,  7 Jul 2025 14:52:12 +0000
Message-ID: <20250707145318.97596-7-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250707145318.97596-1-phcoder@gmail.com>
References: <20250707145318.97596-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=phcoder@gmail.com; helo=mail-wr1-x432.google.com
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
