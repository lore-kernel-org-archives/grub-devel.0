Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 738EFC2BA15
	for <grub-devel@archiver.kernel.org>; Mon, 17 Jun 2024 12:57:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJBui-0005ZH-GH; Mon, 17 Jun 2024 08:56:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sJBue-0005Y1-9d
 for grub-devel@gnu.org; Mon, 17 Jun 2024 08:56:45 -0400
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sJBuc-00036l-Jw
 for grub-devel@gnu.org; Mon, 17 Jun 2024 08:56:44 -0400
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-2ec1620a956so38935721fa.1
 for <grub-devel@gnu.org>; Mon, 17 Jun 2024 05:56:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1718629000; x=1719233800; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=16ix0JzOdpCAFi7Dbo4Ka36mi7tIzuP/zRc33qq6bw8=;
 b=dPTj/HnrtyTanYp/tbdM0b78PFBdF2GRKOv0BG4FPuNkCrQrs+O4pAkHrkGY7Yzm4c
 R7X2JlPp1TujIULtByUoTOUnEQcxhU8T63Tr2y2Q+nlqlE978py+sykia7cems3mKZ9+
 J/orvzn5Qpal9PNvn7xw+HRRX3NRxE1aRBTw957VJO91oP8wrZf6E6ukUhXdI/AKIEU/
 M0XIC/vB0ZTFJJnOM9Jw6EVvnryvKqQP5tiBaZWzyF6EiiQybRRVRH7bpmfaNi00QTSz
 64x1+O1JShblOPN0ZDqUaxjE6zy6/IKuI/1J5/GsTnonGJEqVl2pdpk8AGszt5+FrBSl
 UFyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718629000; x=1719233800;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=16ix0JzOdpCAFi7Dbo4Ka36mi7tIzuP/zRc33qq6bw8=;
 b=cGgc10L47KnCoKahoyvP/MtklmAci1M+r/C9czrg5PRIZccJRsg5q2Rzu3vaJXzqUY
 /dR9YFD3chu5GiEryU9/dDTuVs1u6AWGuwVe58E+V7jtwk0eU1xkz0a/wZA31Z4p5egm
 h2mwjnfltxXLoCblPRopgCv1DiBGnsRVbndBDNIC4RGNairufn9PaaYRlu2OeK/JvhDi
 D4vkDg5W2+bUj0rcPaNJMu82PB1BBazFOOCivJ3KqYae6oUoGhzcOz1fDt2PTpOxcPrb
 gmLu7SuuMUZq94qmEz698du3YXhac+cvS/9BM0ubo94s7HU+0K6vcA7gJKAda7F+g/Xq
 Xnmw==
X-Gm-Message-State: AOJu0YxboJKLinI2VzxVeWMMeeoReh3af9clzQMgkJcyF9uUurpJHFje
 XgSI8WZf9dBP5JmtCOF0hRZdzx8R+QegH6Xvz6ADRefI9UjYKA8aJv8lpgQfajP2jA==
X-Google-Smtp-Source: AGHT+IHyNh5TEUxDSKQbRqkRWVkfq2h9WskK2WEdKK4AmeJHG9haZJxPC/fBIxBjKJ7NdgjOG2cyvA==
X-Received: by 2002:a2e:8012:0:b0:2ea:e773:c56 with SMTP id
 38308e7fff4ca-2ec0e600497mr60974991fa.35.1718628999649; 
 Mon, 17 Jun 2024 05:56:39 -0700 (PDT)
Received: from localhost ([37.252.83.172]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-57cb743b01bsm6302063a12.94.2024.06.17.05.56.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Jun 2024 05:56:39 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 2/2] emu/linux: Fix determination of program name
Date: Mon, 17 Jun 2024 15:56:31 +0300
Message-Id: <20240617125631.10861-2-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240617125631.10861-1-phcoder@gmail.com>
References: <20240617125631.10861-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22e;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q3VycmVudCBjb2RlIHdvcmtzIG9ubHkgaWYgcGFja2FnZSBtYXRjaGVzIGJpbmFyeSBuYW1lIHRy
YW5zZm9ybWF0aW9uIHJ1bGVzLgpJdCdzIG9mdGVuIHRydWUgYnV0IGlzIG5vIHdheiBndWFyYW50
ZWVkCgpGaXhlcyBidWcgIzY0NDEwCgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtv
IDxwaGNvZGVyQGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvbG9hZGVyL2VtdS9saW51eC5jIHwg
MyArKy0KIGluY2x1ZGUvZ3J1Yi9lbXUvbWlzYy5oICAgICAgfCAyICstCiAyIGZpbGVzIGNoYW5n
ZWQsIDMgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUvbG9hZGVyL2VtdS9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9lbXUvbGludXguYwppbmRl
eCA3ZGUzZjdmODYuLjJhNTViODM4NyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9lbXUv
bGludXguYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2VtdS9saW51eC5jCkBAIC02OCw3ICs2OCw4
IEBAIGdydWJfbGludXhfYm9vdCAodm9pZCkKICAgICB9CiAKICAgaWYgKGtleGVjdXRlIDwgMSkK
LSAgICBncnViX2ZhdGFsIChOXygidXNlICciUEFDS0FHRSItZW11IC0ta2V4ZWMnIHRvIGZvcmNl
IGEgc3lzdGVtIHJlc3RhcnQiKSk7CisgICAgZ3J1Yl9mYXRhbCAoTl8oInVzZSAnJXMgJXMnIHRv
IGZvcmNlIGEgc3lzdGVtIHJlc3RhcnQiKSwKKwkJcHJvZ3JhbV9uYW1lLCAiLS1rZXhlYyIpOwog
CiAgIGdydWJfZHByaW50ZiAoImxpbnV4IiwgIlBlcmZvcm1pbmcgJ3N5c3RlbWN0bCBrZXhlYycg
KCVzKSAiLAogCQkoa2V4ZWN1dGU9PTEpID8gImRvLW9yLWRpZSIgOiAianVzdC1pbi1jYXNlIik7
CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZW11L21pc2MuaCBiL2luY2x1ZGUvZ3J1Yi9lbXUv
bWlzYy5oCmluZGV4IDAxMDU2OTU0Yi4uZmE5NTllYmU3IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dy
dWIvZW11L21pc2MuaAorKysgYi9pbmNsdWRlL2dydWIvZW11L21pc2MuaApAQCAtMzEsNyArMzEs
NyBAQAogI2luY2x1ZGUgPGdydWIvdXRpbC9taXNjLmg+CiAKIGV4dGVybiBpbnQgdmVyYm9zaXR5
OwotZXh0ZXJuIGNvbnN0IGNoYXIgKnByb2dyYW1fbmFtZTsKK2V4dGVybiBjb25zdCBjaGFyICpF
WFBPUlRfVkFSKHByb2dyYW1fbmFtZSk7CiAKIHZvaWQgZ3J1Yl9pbml0X2FsbCAodm9pZCk7CiB2
b2lkIGdydWJfZmluaV9hbGwgKHZvaWQpOwotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
