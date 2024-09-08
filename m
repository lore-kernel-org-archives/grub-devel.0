Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7894ECD4F4C
	for <grub-devel@archiver.kernel.org>; Sun,  8 Sep 2024 15:47:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1snK6v-0004AZ-Q0; Sun, 08 Sep 2024 11:45:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1snK6u-0004AB-Nx
 for grub-devel@gnu.org; Sun, 08 Sep 2024 11:45:56 -0400
Received: from mail-lf1-x132.google.com ([2a00:1450:4864:20::132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1snK6t-0005Xo-3o
 for grub-devel@gnu.org; Sun, 08 Sep 2024 11:45:56 -0400
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-53654e2ed93so3715056e87.0
 for <grub-devel@gnu.org>; Sun, 08 Sep 2024 08:45:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725810352; x=1726415152; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=AgLb+Q6YX17dmrX2V5E4B8QSZOg/kcnOK3CFG+bQXPo=;
 b=NsKcFPv9IQnc1oIUrHDSWxJ5BCBHVJKnDHZFgOLJyh5J4it87t42DTLku24bUGSWyf
 uZoa+sy/SiH9ZVhDRXjMark8cUEqnfvik3xdEqEdKiCJLVyRk8+BLEkOJr21jlWJ1nm0
 pdYvJFmLrwoEcFOmjke2+wLQBBgu7+f3pbvOsZzckKpko7Qug7OobvC6qfFvz8bkomFq
 p4MfNkXIYIgC2PvEHsPwngup//gQNaxBdtFaYYX9R65sTioDutFmI2VxoBL6G/LlXotb
 u6p6aPEi16/U4S+aDa/ZjGAWsVzGsykq2Rt8xKjrLMyU7htzvPOMsMHMkVhqomoIUKFP
 Sg/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725810352; x=1726415152;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=AgLb+Q6YX17dmrX2V5E4B8QSZOg/kcnOK3CFG+bQXPo=;
 b=wqWxz75Un20Al5UyHoTaspA5MHEZWZAuhOvhpk7LZBwgQUJHTL0dYEYK1+IgUXVTHM
 5kekk8ztbxoduiYOLB6lysGZ4HU1WURMCK1ZWhISUxzfFUsiA1BfVlEx3s6vXDx3WCeT
 ve3KONf6tVB34W/HFgKLeehkLUfJdpYcLUSEOwDT51AyywPtZw/kGHSoFn1/BHmTdY+n
 pY2Iu1aOi3X4fXyPq0BSMxo0tzE1YGdY6A9nucxE7PC/OtBlBw9Zffpjr7PDmetK8o8q
 bESpOS6qQ/G1PHRPRZ9BJkAlFwYi4qGMBs+JQNOg1lZf5w1ubgONbv9az6yuSWD3Ilmp
 +ngQ==
X-Gm-Message-State: AOJu0YyL5O4Y4FGNxcGtkFUsXCH7fLg0XY/0PX7YaU7X5he9njqrWB0k
 Pd1sJjhvGuPmNhrPt/uIxRtWgJFEtPeTkozOuxJBvpSOLnurtQ8LkVciu9YQ
X-Google-Smtp-Source: AGHT+IG5muvNMvurfQJpTYEQQ8vJMVTnLz5OylXnWaiICKLVSbuHMoqmU4yDn/42bc/sqbANAaWBAQ==
X-Received: by 2002:a05:6512:3a91:b0:52c:d76f:7f61 with SMTP id
 2adb3069b0e04-5365881634dmr3609594e87.56.1725810352523; 
 Sun, 08 Sep 2024 08:45:52 -0700 (PDT)
Received: from localhost ([194.4.164.139]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5365f903e1fsm429561e87.231.2024.09.08.08.45.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 08 Sep 2024 08:45:51 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v5 5/5] keccak: Disable acceleration with SSE asm
Date: Sun,  8 Sep 2024 18:43:15 +0300
Message-Id: <20240908154316.3811-5-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240908154316.3811-1-phcoder@gmail.com>
References: <20240908154316.3811-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::132;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x132.google.com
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
