Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 999E4E94625
	for <grub-devel@archiver.kernel.org>; Tue, 10 Feb 2026 00:46:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vpbs2-0000ws-TI; Mon, 09 Feb 2026 19:44:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vpbrs-0000vB-F3
 for grub-devel@gnu.org; Mon, 09 Feb 2026 19:44:41 -0500
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vpbrd-00015R-Ac
 for grub-devel@gnu.org; Mon, 09 Feb 2026 19:44:39 -0500
Received: by mail-qk1-x732.google.com with SMTP id
 af79cd13be357-8c70daf9c94so351655685a.0
 for <grub-devel@gnu.org>; Mon, 09 Feb 2026 16:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1770684260; x=1771289060; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=+5jIm5uijvGt7OWyNSZEi2KQp1LHBGa9b12kTPD9mUc=;
 b=Qfo6QJh/BijsxE2/gOFa5gxzbESl00ZpYyKsBs4wSN68OcZWqQMcjoCO4RLR+Jk4hJ
 d4baNYWIgIf8X6KyAlMa1SUbd5nrF9jQQBod1ye7eVpXJ14UNUjhJM6nXBo6iEBLF6oV
 rICYxiE0OAVfY4lJgRxhGTqk6nj/cACIVBO6cE43APVLGQRmf3kiMLxK6smeVZ8q/uZy
 PDeQ1Qr1CmvhfPF5qKJHJG+aU4RCvRENWn1Y85V4z6pBMN0qiE2JDHG51OhfGUrgPB7k
 F8KRFXossA7q2PJs3T7oxxZG8/tlHF1hMiyEvt8P7g+kVgY/d421HhGzpXBHnA4TkZyA
 vjnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1770684260; x=1771289060;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=+5jIm5uijvGt7OWyNSZEi2KQp1LHBGa9b12kTPD9mUc=;
 b=kd0LoNnYxgKQgbOyxZFUxrZYWHsg1mqo69K5+5VQlFRDvfp18CY0kc8kglUgQYtKSd
 Y2I6h0R4hpS95PhaQA7DeqJ2dyPzMS2N54b5ew9j43SyF1GGWzod7KayyB0V3AJyrl+W
 0g46JjeCUT0Yrqpg84pTlPOfPgrv/5zIc8YiA4aeB1DNZkvy54VcoAshoSbKnsmIhNgU
 drtBOz45syfds+oelELdc6SugWsU80BWEOPqfL3ALu7KYuduHrFIAdop6VglGI4dxmPw
 dXJpfVpZ34kdyKTdnjfKbNGBVDr0+zILJDkSccrHQ8GSGCqDyfxnOLSdzff/yAf+9tYU
 e1XA==
X-Gm-Message-State: AOJu0YzsHBdl7dGbdXzlEJyCGHPnEVHerlvVMfswfRqcfjC8BbC20E80
 kTx7V0tFMV+wZv9ou77MKwXtBg8S+Nfga00hde4NKKR1gznvHmOC5FBEpfu7HQ==
X-Gm-Gg: AZuq6aL+XgBB35t9De41lm5gQoM4mNEM6SMHKb9YImppTIfrOuIoEiOO7kzCZnNj/P9
 1BxzQNIfg4sdq8pDzUv9LxtIOUWXrgIpw721vqJQCym5Pwo0rB9bE3Bsof2+OilVFEiB/YYPBh/
 pHk7ZX0aUJI1kLoTn8jyTMmwOp2Exl1qH612HvNPP92GzciRaf8Y22ueQm+adfpI+cXZkTWCh5n
 Z7mwjjDkmHf2Pu+IdWhAjWGSKjht8iVdZooY/TcgECVfSx0N/G+PGvueqABulq7TLxRHw9dhv6B
 LMKNC1cFL6Igi0UIcrorQOJ6EhJVIiWHPD/oZvZdq5CVaF1cCeOuckq9eWcD+iCFNBhrgUURZKV
 gLBtwE62HcbWOhUUSf72PQEEsXAeiJ6yPoGqksdo7CnWfOWQASMvyyWkJHBLkB13Mmlq3GhXFF3
 vyPZtem/uKJdcDjMw175oQM6Id7IrFVqSBM8I=
X-Received: by 2002:a05:620a:28c5:b0:8ca:3854:8110 with SMTP id
 af79cd13be357-8caf130789cmr1767030785a.72.1770684260255; 
 Mon, 09 Feb 2026 16:44:20 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 af79cd13be357-8caf9a15b25sm905519385a.26.2026.02.09.16.44.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 09 Feb 2026 16:44:19 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, floppym@gentoo.org,
 dkiper@net-space.pl
Subject: [PATCH v2 1/8] i386/pc/int.h: conditionally apply regparm attr.
Date: Mon,  9 Feb 2026 19:43:29 -0500
Message-ID: <5679537638ad6a2fe3418b98d57028033543e831.1770683931.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1770683931.git.nvinson234@gmail.com>
References: <cover.1770683931.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=nvinson234@gmail.com; helo=mail-qk1-x732.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

TW9kZXJuIGNvbXBpbGVycyBhcmUgYmVjb21pbmcgbW9yZSBzdHJpY3QgYW5kIGFyZSBzdGFydGlu
ZyB0byB3YXJuIHdoZW4KY2VydGFpbiBhdHRyaWJ1dHMgYXJlIGlnbm9yZWQuIFRoZSByZWdwYXJh
bSBhdHRyaWJ1dGUgaXMgc3VjaCBhbgphdHRyaWJ1dGUuCgpVcGRhdGUgdGhlIGNvZGUgc28gdGhl
IHJlZ3BhcmFtIGF0dHJpYnV0ZSBpcyBvbmx5IGFwcGxlZCB3aGVuIGJ1aWxkaW5nCmFnYWluc3Qg
aTM4NiB0YXJnZXRzIGFzIHRoYXQgaXMgdGhlIG9ubHkgc2NlbmFyaW8gd2hlbiBpdCBpcyBub3QK
aWdub3JlZC4KClNpZ25lZC1vZmYtYnk6IE5pY2hvbGFzIFZpbnNvbiA8bnZpbnNvbjIzNEBnbWFp
bC5jb20+Ci0tLQogaW5jbHVkZS9ncnViL2kzODYvcGMvaW50LmggfCA1ICsrKystCiAxIGZpbGUg
Y2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvaW5j
bHVkZS9ncnViL2kzODYvcGMvaW50LmggYi9pbmNsdWRlL2dydWIvaTM4Ni9wYy9pbnQuaAppbmRl
eCBhNjAxMDQwMDEuLjRiNTY5Y2EyNSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2kzODYvcGMv
aW50LmgKKysrIGIvaW5jbHVkZS9ncnViL2kzODYvcGMvaW50LmgKQEAgLTI0LDcgKzI0LDEwIEBA
CiAKIHZvaWQgRVhQT1JUX0ZVTkMgKGdydWJfYmlvc19pbnRlcnJ1cHQpIChncnViX3VpbnQ4X3Qg
aW50bm8sCiAJCQkJCXN0cnVjdCBncnViX2Jpb3NfaW50X3JlZ2lzdGVycyAqcmVncykKLSAgICAg
X19hdHRyaWJ1dGVfXyAoKHJlZ3Bhcm0oMykpKTsKKyNpZiBkZWZpbmVkKF9faTM4Nl9fKSAmJiAh
ZGVmaW5lZChfX3g4Nl82NF9fKQorICAgICBfX2F0dHJpYnV0ZV9fICgocmVncGFybSgzKSkpCisj
ZW5kaWYKKzsKIAogI2lmZGVmIEdSVUJfTUFDSElORV9QQ0JJT1MKIGV4dGVybiBzdHJ1Y3QgZ3J1
Yl9pMzg2X2lkdCAqRVhQT1JUX1ZBUihncnViX3JlYWxpZHQpOwotLSAKMi41My4wCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
