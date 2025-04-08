Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1A9C6C369A1
	for <grub-devel@archiver.kernel.org>; Tue,  8 Apr 2025 18:49:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2E0A-0007LF-Fz; Tue, 08 Apr 2025 14:48:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2E00-0007H0-Go
 for grub-devel@gnu.org; Tue, 08 Apr 2025 14:48:43 -0400
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2Dzu-0003G8-Fv
 for grub-devel@gnu.org; Tue, 08 Apr 2025 14:48:38 -0400
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-43cf0d787eeso64558365e9.3
 for <grub-devel@gnu.org>; Tue, 08 Apr 2025 11:48:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744138110; x=1744742910; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=0KzQbLxgM2YSbtPFwajKQFqDEV+JIO/qg3jF0JYiHUk=;
 b=CYtU/4uj/880mdIQf4UxfBOovmencicwlGo23Goa9QKHMrNGyvIkA230tjAdLVG9iW
 bwbVvQ+7dGduntr1W6ciXC0/krDXanV2hsPjWS008jsDA8NC5L3Tw62gpdvsWrnDEV3C
 Rq2OEeZuah4bZWAWeEQvVxUfXyKMwk7JG/aGVO7YvIxvDynUaIjPcwUE3/dsg5lyAjTc
 L6BN0Edc9p627w8YnSkkzl9Y0Tu3r6jo6GlsseJMC+4X9FHW0vOgDR8KoAj0CDL5UMpW
 fuUt/xTy1i+oqUr3A/Up1WCVevvuanK9VAs+gjoAOI4gYRnRpZ45+t+yuG/sqFY8wbtO
 fECQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744138110; x=1744742910;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=0KzQbLxgM2YSbtPFwajKQFqDEV+JIO/qg3jF0JYiHUk=;
 b=Wk8mVqa0rB6HFr08kLBRpC4RfwR3DYvenDSOdZCXJlO6mxb/D1gERendFtQ8f7fv7w
 7YrNE/WCB9w5qs67NK9A45H7V/lWBptvgLuU4LICaZVjiHseiLOa18QK1T3fmGyOyWXb
 BVNLDHArsgWN4sGcYsMq7TlfFzAVxiVzgJWbQUu34vfJIZwj9BvcsU9vzHIz6WjLLj+z
 4D5LGrJeGCEYZfPrA37HbCUwM3LVXFn+tCBFPpkBRz4Xf1Y91TclJR3wdj/F4hgwzzYB
 IjV4u29/An9LQ0yOmS8VMoNUaptrhHB8mR8Z3vyrDoXqyqNAtmV3auxWddNcObxQ4jt+
 9P2g==
X-Gm-Message-State: AOJu0YxElLQhv8JwI7mFrYJZLJcHrAFfe8k6f6GCiilYYkC0y4YSP4qW
 g69sV+biPnsIdNivDtCezMAmDz/ddRdTZn8pUXp3neok1Q0HOpyLrFG0YvND
X-Gm-Gg: ASbGncvb9U0xOTas0EfWx6m4XiBQC8IeyScLwlzTBTssCSrxP1hhNYJqqDyE1eWg6BR
 5nok0TOSUH/of4oG3/VBSrU/yQ0JwKS7Fr5KbrTb7ATkzevRr3O7wSgz5+6zWif/CYiHrrWsoct
 5te+2tSVBYGkPE5FqtS/tmtakXKHdC9G6aHFkWVES4Z2uYg2hOO8v5AxarN6marVgQ5VlEqSeg2
 L9HSRoc1U/0T1m4Vp3b6akmf8YXkbsGBdKy3/NcfZR/aCCJxDrxN3EvQcF+wLTrMuK+C0leGsSC
 c6sTjJ9yyXBY3q+UNZSjSq6mC/1OFDnglPP0btWa89caXg==
X-Google-Smtp-Source: AGHT+IFafRZFGaAPgs4rvxyVUwnkGR2PSx/1ZOSmYGBsffQ6FwuTm8nFwQAgxGZ2tVVQ3nv0Iqt3cw==
X-Received: by 2002:a05:600c:34c1:b0:43d:22d9:4b8e with SMTP id
 5b1f17b1804b1-43f1ec8cf14mr2733305e9.10.1744138110205; 
 Tue, 08 Apr 2025 11:48:30 -0700 (PDT)
Received: from localhost ([5.166.19.28]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43ec1f27a55sm172921135e9.2.2025.04.08.11.48.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Apr 2025 11:48:29 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v10 10/12] Enable udivdi3 and umoddi3 for mips
Date: Tue,  8 Apr 2025 18:46:27 +0000
Message-ID: <20250408184800.3517114-11-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250408184800.3517114-1-phcoder@gmail.com>
References: <20250408184800.3517114-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x330.google.com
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

U29tZSBtaXBzIGNvbXBpbGVycyBpbnNlcnQgNjQtYml0IGRpdmlzaW9uIGludG8gdGhlCmNvZGUg
Y29tcGlsZWQgZnJvbSBsaWJnY3J5cHQgc291cmNlIGFuZCBwb3NzaWJseSBvdGhlcnMuClJldGhl
ciB0aGFuIGZpZ2h0aW5nIGl0LCBzaW1wbHkgcHJvdmlkZSB0aGUgZnVuY3Rpb24gaW4KcXVlc3Rp
b24uCgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KLS0tCiBncnViLWNvcmUva2Vybi9jb21waWxlci1ydC5jIHwgMzIgKysrKysrKysrKysrKysr
KysrLS0tLS0tLS0tLS0tLS0KIGluY2x1ZGUvZ3J1Yi9jb21waWxlci1ydC5oICAgfCAgNCArKysr
CiAyIGZpbGVzIGNoYW5nZWQsIDIyIGluc2VydGlvbnMoKyksIDE0IGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2NvbXBpbGVyLXJ0LmMgYi9ncnViLWNvcmUva2Vybi9j
b21waWxlci1ydC5jCmluZGV4IGVkYTY4OWEwYy4uYzgzY2YzZDJkIDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUva2Vybi9jb21waWxlci1ydC5jCisrKyBiL2dydWItY29yZS9rZXJuL2NvbXBpbGVyLXJ0
LmMKQEAgLTgyLDIwICs4Miw2IEBAIF9fbW9kc2kzIChncnViX2ludDMyX3QgYSwgZ3J1Yl9pbnQz
Ml90IGIpCiAgIHJldHVybiByZXQ7CiB9CiAKLWdydWJfdWludDY0X3QKLV9fdWRpdmRpMyAoZ3J1
Yl91aW50NjRfdCBhLCBncnViX3VpbnQ2NF90IGIpCi17Ci0gIHJldHVybiBncnViX2Rpdm1vZDY0
IChhLCBiLCAwKTsKLX0KLQotZ3J1Yl91aW50NjRfdAotX191bW9kZGkzIChncnViX3VpbnQ2NF90
IGEsIGdydWJfdWludDY0X3QgYikKLXsKLSAgZ3J1Yl91aW50NjRfdCByZXQ7Ci0gIGdydWJfZGl2
bW9kNjQgKGEsIGIsICZyZXQpOwotICByZXR1cm4gcmV0OwotfQotCiBncnViX2ludDY0X3QKIF9f
ZGl2ZGkzIChncnViX2ludDY0X3QgYSwgZ3J1Yl9pbnQ2NF90IGIpCiB7CkBAIC0xMTIsNiArOTgs
MjQgQEAgX19tb2RkaTMgKGdydWJfaW50NjRfdCBhLCBncnViX2ludDY0X3QgYikKIAogI2VuZGlm
CiAKKyNpZiBHUlVCX0RJVklTSU9OX0lOX1NPRlRXQVJFIHx8IGRlZmluZWQoX19taXBzX18pCisK
K2dydWJfdWludDY0X3QKK19fdWRpdmRpMyAoZ3J1Yl91aW50NjRfdCBhLCBncnViX3VpbnQ2NF90
IGIpCit7CisgIHJldHVybiBncnViX2Rpdm1vZDY0IChhLCBiLCAwKTsKK30KKworZ3J1Yl91aW50
NjRfdAorX191bW9kZGkzIChncnViX3VpbnQ2NF90IGEsIGdydWJfdWludDY0X3QgYikKK3sKKyAg
Z3J1Yl91aW50NjRfdCByZXQ7CisgIGdydWJfZGl2bW9kNjQgKGEsIGIsICZyZXQpOworICByZXR1
cm4gcmV0OworfQorCisjZW5kaWYKKwogI2VuZGlmCiAKICNpZmRlZiBORUVEX0NUWkRJMgpkaWZm
IC0tZ2l0IGEvaW5jbHVkZS9ncnViL2NvbXBpbGVyLXJ0LmggYi9pbmNsdWRlL2dydWIvY29tcGls
ZXItcnQuaAppbmRleCA0M2ZkOGY0ZDcuLjk3OWMzZGIxNiAxMDA2NDQKLS0tIGEvaW5jbHVkZS9n
cnViL2NvbXBpbGVyLXJ0LmgKKysrIGIvaW5jbHVkZS9ncnViL2NvbXBpbGVyLXJ0LmgKQEAgLTQ1
LDYgKzQ1LDEwIEBAIEVYUE9SVF9GVU5DIChfX2RpdmRpMykgKGdydWJfaW50NjRfdCBhLCBncnVi
X2ludDY0X3QgYik7CiBncnViX2ludDY0X3QKIEVYUE9SVF9GVU5DIChfX21vZGRpMykgKGdydWJf
aW50NjRfdCBhLCBncnViX2ludDY0X3QgYik7CiAKKyNlbmRpZgorCisjaWYgKGRlZmluZWQoR1JV
Ql9ESVZJU0lPTl9JTl9TT0ZUV0FSRSkgJiYgR1JVQl9ESVZJU0lPTl9JTl9TT0ZUV0FSRSkgfHwg
ZGVmaW5lZChfX21pcHNfXykKKwogZ3J1Yl91aW50NjRfdAogRVhQT1JUX0ZVTkMgKF9fdWRpdmRp
MykgKGdydWJfdWludDY0X3QgYSwgZ3J1Yl91aW50NjRfdCBiKTsKIAotLSAKMi40OS4wCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
