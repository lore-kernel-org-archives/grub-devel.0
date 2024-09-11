Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EDA13EE4983
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 09:39:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soJoO-0005DH-Ux; Wed, 11 Sep 2024 05:38:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJoM-00054g-Sj
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:38:54 -0400
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJoL-00062B-96
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:38:54 -0400
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-536584f6c84so6785187e87.0
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 02:38:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726047531; x=1726652331; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=nHKANCXZGFtyoT2pW/qFXlA2TWIYQTc7uFYkkbGjTqc=;
 b=isAnagixZDK5SmOvnumUg26JTUovFEFbaj8nNY2zDqYIk3Lo3lDnEqgsiJjpJVn+m1
 g1/2HfGKr9kag/4sqgkG9qWEYPWqy0xfxXHdflP9e3vEyMPqowCuoBSGFqeF9mTWAHgJ
 5yCyU7YWStUPsWpGfPlxAPqxmJ3k+1reVUAazCoLT2UFteFAE7dytFs46h0v5JLJn7iB
 DBrOhGePOl9lyaiRH9LUk6+dR/SKJSTWveezIL5AkkMzU/c0ATFJMq9UQwv+4JDMGq6p
 +bXn/OTjykZhOMAO+MsfYbQn1vTbe4qakmghImlCZNz/zO5sA/Uld2LKXYyhW1pL7FVz
 lzkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726047531; x=1726652331;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=nHKANCXZGFtyoT2pW/qFXlA2TWIYQTc7uFYkkbGjTqc=;
 b=hKZQFugn7NlBEvepJ58JpgUfZUyfYX/Ejlm1SWROBsKFJ3RQf6B5P+8LNpwQuaO60Q
 Xb111thg0D4+IXW5riuvQCML1Abm4fOz6i9XfoCcNvNwJmfDqCqQRWx/Wo9/qaiQENdp
 +V0Xis5RpHMNuA3QPhZmLDGR0bMtGHHdwIv+oCNLUskadXWTcitomKbrwXx3QTfnJteg
 AzYVUY7cqp7n9M4fGOpyYao1/SHvxslQxmVK1bOI9F93gjR4ptEfOyl8QeWDUlgxfXfm
 YSQSBnyJ+HVUmicBeOl22pj2KimwQg8FkPNIR+VzK6nIG7blOQBw0LodGG+vuT71OJTH
 vq+w==
X-Gm-Message-State: AOJu0YwFXBFIizSzOEqDKxnIusZGoHH1lDld20E0Sy0HVTUdHhruSdzz
 v+Ylveubn4ExZ5lJuBQQZnS8IHRseYR3ybhYi+UMWt8e6tpbR16xmqeHdw==
X-Google-Smtp-Source: AGHT+IGP3VAfii8fQxK17FBJoi7JKb5TzIQeGO9M25/hvg8zHqdGNs6v0r5fbX354lvxsJkzdVANSg==
X-Received: by 2002:a05:6512:b03:b0:52e:f907:1023 with SMTP id
 2adb3069b0e04-53658806573mr11643660e87.49.1726047530779; 
 Wed, 11 Sep 2024 02:38:50 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5365f86fd9csm1500905e87.68.2024.09.11.02.38.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Sep 2024 02:38:49 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 4/9] grub-shell: Temporarily use reboot on fuloong2e
Date: Wed, 11 Sep 2024 12:37:30 +0300
Message-Id: <20240911093735.1701-4-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240911093735.1701-1-phcoder@gmail.com>
References: <20240911093735.1701-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::129;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x129.google.com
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

VW50aWwgd2UgZmlndXJlIG91dCB3aHkgbm9ybWFsIHNodXRkb3duIGRvZXNuJ3Qgd29yaywgdXNl
IHJlYm9vdCBpbnN0ZWFkCgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNv
ZGVyQGdtYWlsLmNvbT4KLS0tCiB0ZXN0cy91dGlsL2dydWItc2hlbGwuaW4gfCAzICsrLQogMSBm
aWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBh
L3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbiBiL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbgppbmRl
eCA4NGZiNjY4MmYuLjM1ZWNjMjhkYyAxMDA2NDQKLS0tIGEvdGVzdHMvdXRpbC9ncnViLXNoZWxs
LmluCisrKyBiL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbgpAQCAtMTQ0LDkgKzE0NCwxMCBAQCBj
YXNlICIke2dydWJfbW9kaW5mb190YXJnZXRfY3B1fS0ke2dydWJfbW9kaW5mb19wbGF0Zm9ybX0i
IGluCiAgICAgbWlwc2VsLWxvb25nc29uKQogCWJvb3Q9bWlwc2VsX2Z1bG9uZzJlCiAJcWVtdT1x
ZW11LXN5c3RlbS1taXBzNjRlbAotCXFlbXVvcHRzPSItTSBmdWxvb25nMmUgJHFlbXVvcHRzIgor
CXFlbXVvcHRzPSItTSBmdWxvb25nMmUgJHFlbXVvcHRzIC1uby1yZWJvb3QiCiAJY29uc29sZT0K
IAl0cmltPTEKKwloYWx0X2NtZD1yZWJvb3QKIAk7OwogICAgIGkzODYtY29yZWJvb3QpCiAJYm9v
dD1jb3JlYm9vdAotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
