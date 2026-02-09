Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7AFEAE7C706
	for <grub-devel@archiver.kernel.org>; Mon,  9 Feb 2026 08:02:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vpMEA-0002Wm-Uy; Mon, 09 Feb 2026 03:02:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1vpME7-0002W7-Iv
 for grub-devel@gnu.org; Mon, 09 Feb 2026 03:02:35 -0500
Received: from mail-wm1-x344.google.com ([2a00:1450:4864:20::344])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1vpME5-0000Tb-Ha
 for grub-devel@gnu.org; Mon, 09 Feb 2026 03:02:34 -0500
Received: by mail-wm1-x344.google.com with SMTP id
 5b1f17b1804b1-47ee0291921so24440705e9.3
 for <grub-devel@gnu.org>; Mon, 09 Feb 2026 00:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1770624151; x=1771228951; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=XddDpr5eTqRVCVlcYxpLDXUWA9SZKyDx/pRJa4QTk14=;
 b=j2+xkelyN/b9JwcX1Vtwi+fKjYcO64yXCNhivrWLNzVORMjPjd+C4hlAsSMk+AMLuw
 dXsfIG2Nd1ghK02FLWzOMy+gqObHxV6erJGwde50oYPAl7C38EuhExutzyAbxMxOA326
 y4T1UiH/5bxHYqIx/+LBvlrCLsubImNRjYrmB9kBQOkm/NMNsoLJHlQP5ZaNMxnvvMBw
 bIMqbNZC89TACW20ttjaRAKUz1jzFjjdE82KWmTnW7xKN7W30JkaLOS7iwHW6cWx2ZrN
 Ibh3TApXNoL1oa2DU6NouKZZ/cKv+Me8HalB29PQOHYXLi3Rkavxs0qIyAnZ0S3nM4+t
 rLKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1770624151; x=1771228951;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=XddDpr5eTqRVCVlcYxpLDXUWA9SZKyDx/pRJa4QTk14=;
 b=usFzZiKxBV7Bh5JJPvzPEZMWHq0GGCXP9Ma+DGjJXkfrh9ZqoFtcO42bPTd667g8sz
 bwi8kwScn2qAFcLtyxNgAOjfBwUmqK91GpZBV8cXL7dQZhVz7YjYfEXYGsv8pgseqTfb
 PYo0qh8XpUF8mroLJVrhvV8FkXwJiCQAm/lR96k+wauKa8Ob8i8ixTbP+RxEmsEgqlL+
 QNQX33o7cA/KGxZ5SzRiAgL+uRC7KG9K3eqnb075VdvvUKkPXnLJN7krvtdv9ora3/yj
 T9Pn4ZAVr0TKooq3Wjv1WvHAfmVwlzSdOAEJaQFAneiSNcqbFL2YTnYWh6qOAOuRRD5n
 lWmQ==
X-Gm-Message-State: AOJu0YwerMO9YMiioXx2tkhLsbFCVaPaDqGROjn3TCiT0imBy2cB0RNZ
 PWZLsmtGaXy8oMA2aVr04CckrBwdOQMwv2mUz131XvaMt8ANgxEfeMQCjR1ywiNl7+uHp0VN
X-Gm-Gg: AZuq6aLVHLgQJeAy8sPqfJirBkIyc0B23rhlUS+igguASBCPcbWwxkW6ykUA9jEQYOU
 3SN+Z/XpE4OxeOnRji1MMWSZPoxAlQ115Y0C2Ef/iHVUdiwepqaSr8cJTiUY6GoIXfUZGtRph2I
 k7G2XDUT8OmTFb2XXbvE8J6hIdT9ed4NuCUA2dYDxFKkWaTvEhLF8NfiI9sHjcv0nJXcR6UCA/c
 Rx8RC0ZULnF5fs0DObo7iNwToswyElrJuPxCEHM0T7UvH1yo/RQTFmNugTYR7ikFLW6IFtWij9w
 wCWpgoH2+ZB+kf3OicMVT+EkhLwpcrUB32XzgTKgG0bQ4eC0SqD0equBivQEfx9Wlp5akLlF422
 5QdDxocEuxRSTYOu+7GhplFv97SPsREq6UJctA+J6yDlTHcQsckgv+LAampvVOFIO2TaxEvYoE5
 BqGqDRFuu/yQ==
X-Received: by 2002:a05:600c:6612:b0:480:69ae:f0e9 with SMTP id
 5b1f17b1804b1-483201ecbc3mr166490865e9.16.1770624150884; 
 Mon, 09 Feb 2026 00:02:30 -0800 (PST)
Received: from archlinux ([41.79.198.20]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-483179dbdcfsm391036235e9.0.2026.02.09.00.02.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 09 Feb 2026 00:02:30 -0800 (PST)
From: Khalid Ali <khaliidcaliy@gmail.com>
X-Google-Original-From: Khalid Ali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: Khalid Ali <khaliidcaliy@gmail.com>
Subject: [PATCH 1/2] efi: Add wrappers to close device path and loaded image
Date: Mon,  9 Feb 2026 07:59:47 +0000
Message-ID: <20260209075948.1887-2-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20260209075948.1887-1-khaliidcaliy@gmail.com>
References: <20260209075948.1887-1-khaliidcaliy@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::344;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wm1-x344.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

RnJvbTogS2hhbGlkIEFsaSA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KCkFkZCB0d28gd3JhcHBl
cnMgdG8gY2xvc2UgZGV2aWNlIHBhdGggYW5kIGxvYWRlZCBpbWFnZSBwcm90b2NvbHMgYWZ0ZXIK
dGhleSBoYXZlIGJlZW4gdXNlZC4KCkNhbGxlcnMgd2hvIHdpc2ggdG8gY2xvc2UgZGV2aWNlIHBh
dGggb3IgbG9hZGVkIGltYWdlIHByb3RvY29sIHNob3VsZApjYWxsIHRoZXNlIHdyYXBwZXJzLgoK
U2lnbmVkLW9mZi1ieTogS2hhbGlkIEFsaSA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KLS0tCiBn
cnViLWNvcmUva2Vybi9lZmkvZWZpLmMgfCAxMyArKysrKysrKysrKysrCiBpbmNsdWRlL2dydWIv
ZWZpL2VmaS5oICAgfCAgMiArKwogMiBmaWxlcyBjaGFuZ2VkLCAxNSBpbnNlcnRpb25zKCspCgpk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL2VmaS5jIGIvZ3J1Yi1jb3JlL2tlcm4vZWZp
L2VmaS5jCmluZGV4IDc3NDU2ODM1ZS4uYmVmYjRiM2Y0IDEwMDY0NAotLS0gYS9ncnViLWNvcmUv
a2Vybi9lZmkvZWZpLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL2VmaS5jCkBAIC0xNjMsNiAr
MTYzLDEyIEBAIGdydWJfZWZpX2dldF9sb2FkZWRfaW1hZ2UgKGdydWJfZWZpX2hhbmRsZV90IGlt
YWdlX2hhbmRsZSkKIAkJCQkgR1JVQl9FRklfT1BFTl9QUk9UT0NPTF9HRVRfUFJPVE9DT0wpOwog
fQogCitncnViX2VmaV9zdGF0dXNfdAorZ3J1Yl9lZmlfY2xvc2VfbG9hZGVkX2ltYWdlIChncnVi
X2VmaV9oYW5kbGVfdCBpbWFnZV9oYW5kbGUpCit7CisJcmV0dXJuIGdydWJfZWZpX2Nsb3NlX3By
b3RvY29sIChpbWFnZV9oYW5kbGUsICZsb2FkZWRfaW1hZ2VfZ3VpZCk7Cit9CisKIHZvaWQKIGdy
dWJfcmVib290ICh2b2lkKQogewpAQCAtMzcxLDYgKzM3Nyw3IEBAIGdydWJfZWZpX3NlY3Rpb25f
YWRkciAoY29uc3QgY2hhciAqc2VjdGlvbl9uYW1lKQogCiAgIGdydWJfZHByaW50Zigic2VjdGlv
bnMiLCAicmV0dXJuaW5nIHNlY3Rpb24gaW5mbyBmb3Igc2VjdGlvbiAlZDogXCIlc1wiXG4iLAog
CSAgICAgICBpLCBzZWN0aW9uLT5uYW1lKTsKKwlncnViX2VmaV9jbG9zZV9sb2FkZWRfaW1hZ2Ug
KGdydWJfZWZpX2ltYWdlX2hhbmRsZSk7CiAgIHJldHVybiAoZ3J1Yl9hZGRyX3QpIGluZm87CiB9
CiAKQEAgLTQ5NCw2ICs1MDEsMTIgQEAgZ3J1Yl9lZmlfZ2V0X2RldmljZV9wYXRoIChncnViX2Vm
aV9oYW5kbGVfdCBoYW5kbGUpCiAJCQkJIEdSVUJfRUZJX09QRU5fUFJPVE9DT0xfR0VUX1BST1RP
Q09MKTsKIH0KIAorZ3J1Yl9lZmlfc3RhdHVzX3QgCitncnViX2VmaV9jbG9zZV9kZXZpY2VfcGF0
aCAoZ3J1Yl9lZmlfaGFuZGxlX3QgaGFuZGxlKQoreworCXJldHVybiBncnViX2VmaV9jbG9zZV9w
cm90b2NvbCAoaGFuZGxlLCAmZGV2aWNlX3BhdGhfZ3VpZCk7Cit9CisKIC8qIFJldHVybiB0aGUg
ZGV2aWNlIHBhdGggbm9kZSByaWdodCBiZWZvcmUgdGhlIGVuZCBub2RlLiAgKi8KIGdydWJfZWZp
X2RldmljZV9wYXRoX3QgKgogZ3J1Yl9lZmlfZmluZF9sYXN0X2RldmljZV9wYXRoIChjb25zdCBn
cnViX2VmaV9kZXZpY2VfcGF0aF90ICpkcCkKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lZmkv
ZWZpLmggYi9pbmNsdWRlL2dydWIvZWZpL2VmaS5oCmluZGV4IGI0ZDJmMmQ0Ni4uNWE2ZTQ3MWJh
IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZWZpL2VmaS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9l
ZmkvZWZpLmgKQEAgLTcyLDEwICs3MiwxMiBAQCBFWFBPUlRfRlVOQyhncnViX2VmaV9nZXRfbWVt
b3J5X21hcCkgKGdydWJfZWZpX3VpbnRuX3QgKm1lbW9yeV9tYXBfc2l6ZSwKIAkJCQkgICAgICBn
cnViX2VmaV91aW50MzJfdCAqZGVzY3JpcHRvcl92ZXJzaW9uKTsKIHZvaWQgZ3J1Yl9lZmlfbWVt
b3J5X2ZpbmkgKHZvaWQpOwogZ3J1Yl9lZmlfbG9hZGVkX2ltYWdlX3QgKkVYUE9SVF9GVU5DKGdy
dWJfZWZpX2dldF9sb2FkZWRfaW1hZ2UpIChncnViX2VmaV9oYW5kbGVfdCBpbWFnZV9oYW5kbGUp
OworZ3J1Yl9lZmlfc3RhdHVzX3QgRVhQT1JUX0ZVTkMoZ3J1Yl9lZmlfY2xvc2VfbG9hZGVkX2lt
YWdlKSAoZ3J1Yl9lZmlfaGFuZGxlX3QgaW1hZ2VfaGFuZGxlKTsKIHZvaWQgRVhQT1JUX0ZVTkMo
Z3J1Yl9lZmlfcHJpbnRfZGV2aWNlX3BhdGgpIChncnViX2VmaV9kZXZpY2VfcGF0aF90ICpkcCk7
CiBjaGFyICpFWFBPUlRfRlVOQyhncnViX2VmaV9nZXRfZmlsZW5hbWUpIChncnViX2VmaV9kZXZp
Y2VfcGF0aF90ICpkcCk7CiBncnViX2VmaV9kZXZpY2VfcGF0aF90ICoKIEVYUE9SVF9GVU5DKGdy
dWJfZWZpX2dldF9kZXZpY2VfcGF0aCkgKGdydWJfZWZpX2hhbmRsZV90IGhhbmRsZSk7CitncnVi
X2VmaV9zdGF0dXNfdCBFWFBPUlRfRlVOQyhncnViX2VmaV9jbG9zZV9kZXZpY2VfcGF0aCkgKGdy
dWJfZWZpX2hhbmRsZV90IGhhbmRsZSk7CiBncnViX2VmaV9kZXZpY2VfcGF0aF90ICoKIEVYUE9S
VF9GVU5DKGdydWJfZWZpX2ZpbmRfbGFzdF9kZXZpY2VfcGF0aCkgKGNvbnN0IGdydWJfZWZpX2Rl
dmljZV9wYXRoX3QgKmRwKTsKIGdydWJfZWZpX2RldmljZV9wYXRoX3QgKgotLSAKMi41Mi4wCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
