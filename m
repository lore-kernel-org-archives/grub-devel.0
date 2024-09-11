Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 37346EE4982
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 09:35:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soJkM-00013B-Sl; Wed, 11 Sep 2024 05:34:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJkF-00010X-Bc
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:34:40 -0400
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJkD-0005Ty-Bt
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:34:39 -0400
Received: by mail-lf1-x12b.google.com with SMTP id
 2adb3069b0e04-53661a131b4so4983812e87.1
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 02:34:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726047273; x=1726652073; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=AgLb+Q6YX17dmrX2V5E4B8QSZOg/kcnOK3CFG+bQXPo=;
 b=V6WxtyLgtZHDZ0Q9O1jeJbRTHGCyQpTxTqJYpwQQJ/QL+sUepiCe+dReFb9d2Fstl4
 OQK4rpwEt1U2Lauf8MjG7j3xe5KhBtDtfbgSIa56UiyrRKEqeilZpc3rFj0CoR6x9jXo
 pOKTdrkbR0B75c3J4jaKk/x7SryLatKsmKb+2bxr+NNNyvVDHNr4j6fQp8nhMxSMi1pP
 AYKCKyflGLH/gWK5FVPqX5zB5ayGkqOr84eKcG/d079b7/PEeQbCKTuAulDVKzSPCOIl
 /sNnAJqgtFoHtW1MGOetBRdpmTTfDBzzPIKAqsoVDYgPMZF/8R2rnC02lFG5iq+YAWm8
 nebw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726047273; x=1726652073;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=AgLb+Q6YX17dmrX2V5E4B8QSZOg/kcnOK3CFG+bQXPo=;
 b=fWt6StT8Y5IGMTPyWvtn3P27rLmU/CBH2WP5dJSEdQcXuuRFNk9ZLzSTtfbaxedVd+
 UO+BwSeC0V95n2WcUPteV8oRci8BqZvhwlw8YtVKQjQJvwS78e9l3qsPJo+zVe+/GFx1
 YzPyYbu2HjeXvIac3T5dSbRQk3IJtrDPTpjCrZIacV4G+KnFzIUxzfI1VNo/uGNXP6zx
 b0AVNLbRXKw8+nP8aDrfax+OdFyt1btJNeglIlJ1+LJQ5kPfD/yIU91iJS80aSLRQ6eb
 da/XADD84cRfb/FmpJ6ks4FuyMBRPPHiSxl25U5KDD5teRsYxiA4SvNmtoCdqPGbHfiN
 a0vA==
X-Gm-Message-State: AOJu0Yx4LKkbwTXLMmfJ+rfp8fxrJwjKzp0xJrfa5PEwdSPRKobQ/r20
 Pc6Jaai/0eP6arzn/nsytyKwCs7tAjCFWbBcSCYBNORs6Ey5nIQs91ynKA==
X-Google-Smtp-Source: AGHT+IGY3mPQK63oolE5mnrpRluQyDoYPXzkvk8p82W0vycQ3oZ19qE0tSIG9R419jyJBv4MB7rvQA==
X-Received: by 2002:a05:6512:318d:b0:533:d28:b9d9 with SMTP id
 2adb3069b0e04-5365881a387mr10771779e87.58.1726047273107; 
 Wed, 11 Sep 2024 02:34:33 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5365f90c330sm1493668e87.244.2024.09.11.02.34.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Sep 2024 02:34:32 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v6 5/6] keccak: Disable acceleration with SSE asm
Date: Wed, 11 Sep 2024 12:34:20 +0300
Message-Id: <20240911093421.1600-5-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240911093421.1600-1-phcoder@gmail.com>
References: <20240911093421.1600-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12b;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12b.google.com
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
X2tlY2Nha19zc2UucGF0Y2ggfCAyMyArKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdl
ZCwgMjMgaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIvbGli
Z2NyeXB0LXBhdGNoZXMvMDJfa2VjY2FrX3NzZS5wYXRjaAoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDJfa2VjY2FrX3NzZS5wYXRjaCBiL2dydWItY29yZS9s
aWIvbGliZ2NyeXB0LXBhdGNoZXMvMDJfa2VjY2FrX3NzZS5wYXRjaApuZXcgZmlsZSBtb2RlIDEw
MDY0NAppbmRleCAwMDAwMDAwMDAuLjk2MDViZGE0OAotLS0gL2Rldi9udWxsCisrKyBiL2dydWIt
Y29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDJfa2VjY2FrX3NzZS5wYXRjaApAQCAtMCwwICsx
LDIzIEBACitjb21taXQgYjBjZjA2MjcxZGE1ZmUyMDM2MDk1M2E1M2E0N2M2OWRhODk2NjljZAor
QXV0aG9yOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KK0RhdGU6ICAg
U3VuIEFwciA3IDA2OjMzOjExIDIwMjQgKzAzMDAKKworICAgIGtlY2NhazogRGlzYWJsZSBhY2Nl
bGVyYXRpb24gd2l0aCBTU0UgYXNtCisKKyAgICBMaWJnY3J5cHQgY29kZSBhc3N1bWVzIHRoYXQg
b24geDY0IGFsbCBTU0UgcmVnaXN0ZXJzIGFyZSBmYWlyIGdhbWUuCisgICAgV2hpbGUgaXQncyB0
cnVlIHRoYXQgQ1BVcyBpbiBxdWVzdGlvbiBzdXBwb3J0IGl0LCB3ZSBkaXNhYmxlIGl0IGluCisg
ICAgb3VyIGNvbXBpbGF0aW9uIG9wdGlvbnMuIERpc2FibGUgdGhlIG9mZmVuZGluZyBvcHRpbWl6
YXRpb24uCisKK2RpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC9jaXBoZXIva2Vj
Y2FrLmMgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC9jaXBoZXIva2VjY2FrLmMKK2luZGV4IDEx
ZTY0YjNlNy4uOGI1NzAyNjNiIDEwMDY0NAorLS0tIGEvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQt
Z3J1Yi9jaXBoZXIva2VjY2FrLmMKKysrKyBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIv
Y2lwaGVyL2tlY2Nhay5jCitAQCAtMjc1LDcgKzI3NSw3IEBAIGtlY2Nha19hYnNvcmJfbGFuZTMy
YmkodTMyICpsYW5lLCB1MzIgeDAsIHUzMiB4MSkKKyAvKiBDb25zdHJ1Y3QgZ2VuZXJpYyA2NC1i
aXQgaW1wbGVtZW50YXRpb24uICovCisgI2lmZGVmIFVTRV82NEJJVAorIAorLSNpZiBfX0dOVUNf
XyA+PSA0ICYmIGRlZmluZWQoX194ODZfNjRfXykKKysjaWYgX19HTlVDX18gPj0gNCAmJiBkZWZp
bmVkKF9feDg2XzY0X18pICYmIDAKKyAKKyBzdGF0aWMgaW5saW5lIHZvaWQgYWJzb3JiX2xhbmVz
NjRfOCh1NjQgKmRzdCwgY29uc3QgYnl0ZSAqaW4pCisgewotLSAKMi4zOS4yCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
