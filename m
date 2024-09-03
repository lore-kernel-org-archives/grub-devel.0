Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 14327CD342A
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 15:16:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slVGT-00086J-3x; Tue, 03 Sep 2024 11:16:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1slVGJ-000808-Hk
 for grub-devel@gnu.org; Tue, 03 Sep 2024 11:16:08 -0400
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1slVGE-0002F5-0f
 for grub-devel@gnu.org; Tue, 03 Sep 2024 11:16:06 -0400
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-a86b64ebd8aso328951066b.1
 for <grub-devel@gnu.org>; Tue, 03 Sep 2024 08:16:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1725376560; x=1725981360; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=w5tr8ssnWWzUOdynAk1rr106CCJpCQERLG/8YrZUrjA=;
 b=flQm9iM1repGf/nJqUdKn2Os7wVFK8+11AKTP8MIfIb8rRw4+EM/9a8mbsN79J6Y0h
 OFEecSQd4yPSu8qBpeZdeE/85io+8ZMJG1RWUyZNI1tew9X4IQqtZIBwxbZK8X8M9vay
 M4FeMbI11Lyr+49Qpv1Uhs0JDY24lcHQqfTNk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725376560; x=1725981360;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=w5tr8ssnWWzUOdynAk1rr106CCJpCQERLG/8YrZUrjA=;
 b=Vh/x8FRZDjJnHP5uhQSMT3szutrUAmr3A6ehNERSIqmJ4v6G/5oosaD3SqwlSKw1ml
 sLZkZO2iM9Cc8mt0CijJ90zD4051PfijvsY53ZHrwdNorChQZGoW8OEiEcJ3Wwcsu4iZ
 VcFwWtlcIwsBvWUIlBlVyBSyBVfeGoW2ZvWxKNlKTDdbqhW6BcK3xggaIIAkadYCN5BI
 3SoIfyb4q5oGo6RHyleyMXwdoeemqtZOSVDfrg1QcwmSogahkX7CaaajIS+Pj5sd0w+B
 UsqHImTJm1sZO4BwSuVAARtI+aXszaLLxuXNLxzwsF37mk1SnXZeFVvnOq7iQqTy32AE
 gbwA==
X-Gm-Message-State: AOJu0Yya7q1jhYGpg5tfBhZ1HZwfmCo0hZ24q76y81YIzQx0rKOfubfJ
 3Lyh80MH9GR3sYGSW/j6gDkmT1UVunRxw71Dl4RxNSbvS57go7DepYUPfJBuHcnvOdMOoKc5xsN
 Dp3k=
X-Google-Smtp-Source: AGHT+IEbDYuvkB8KytKVwsPbrtYPoWwKqTc/L4WUpdMXQ10kF1WWotbpxCe87ZXs/R3lR5phIfEWMQ==
X-Received: by 2002:a05:6402:520e:b0:5c2:5f43:3e8 with SMTP id
 4fb4d7f45d1cf-5c25f430707mr6136772a12.9.1725376560149; 
 Tue, 03 Sep 2024 08:16:00 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-5c226c7c076sm6620065a12.46.2024.09.03.08.15.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Sep 2024 08:15:59 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v2 2/2] loader/efi: Reset freed pointer
Date: Tue,  3 Sep 2024 16:15:47 +0100
Message-ID: <20240903151548.2142257-2-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20240903151548.2142257-1-frediano.ziglio@cloud.com>
References: <20240903151548.2142257-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ej1-x629.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QXZvaWQgZGFuZ2xpbmcgcG9pbnRlci4KQ29kZSBzaG91bGQgbm90IGJlIHJlYWNoZWQgYnV0IGJl
dHRlciBzYWZlIHRoYW4gc29ycnkuCgpTaWduZWQtb2ZmLWJ5OiBGcmVkaWFubyBaaWdsaW8gPGZy
ZWRpYW5vLnppZ2xpb0BjbG91ZC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXgu
YyB8IDEgKwogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspCgpkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMK
aW5kZXggY2JiNDgwYjM0Li4xZmZiY2Y5Y2UgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIv
ZWZpL2xpbnV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYwpAQCAtMjQxLDYg
KzI0MSw3IEBAIGdydWJfYXJjaF9lZmlfbGludXhfYm9vdF9pbWFnZSAoZ3J1Yl9hZGRyX3QgYWRk
ciwgZ3J1Yl9zaXplX3Qgc2l6ZSwgY2hhciAqYXJncykKICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJf
QkFEX09TLCAic3RhcnRfaW1hZ2UoKSByZXR1cm5lZCAweCUiIFBSSXhHUlVCX0VGSV9VSU5UTl9U
LCBzdGF0dXMpOwogICBncnViX2VmaV9mcmVlX3BhZ2VzICgoZ3J1Yl9hZGRyX3QpIGxvYWRlZF9p
bWFnZS0+bG9hZF9vcHRpb25zLAogCQkgICAgICAgR1JVQl9FRklfQllURVNfVE9fUEFHRVMgKGxl
bikpOworICBsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9ucyA9IE5VTEw7CiB1bmxvYWQ6CiAgIGIt
PnVubG9hZF9pbWFnZSAoaW1hZ2VfaGFuZGxlKTsKIAotLSAKMi40Ni4wCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
