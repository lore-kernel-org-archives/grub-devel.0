Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 143B5E7717F
	for <grub-devel@archiver.kernel.org>; Mon, 16 Dec 2024 08:05:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tN65S-0002np-Hx; Mon, 16 Dec 2024 03:04:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tN65Q-0002nD-Hl
 for grub-devel@gnu.org; Mon, 16 Dec 2024 03:04:16 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tN65H-0000Gb-CV
 for grub-devel@gnu.org; Mon, 16 Dec 2024 03:04:15 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4361dc6322fso23938615e9.3
 for <grub-devel@gnu.org>; Mon, 16 Dec 2024 00:04:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1734336245; x=1734941045; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to; bh=60Jmv3PNyysp6DKOUjOg7ceqG/mcaHXlcwo38vZcNko=;
 b=L/2Y5KQIl4Ts4s14vpMZ9YUSEsA8L3B9QEYQaBlqRNJTH1XpKtFjgkgkSUJy54d23V
 PNZihRdwknucMb2989q3JwJM+vQKr163PSrkt67UgQOrZfFTITD6XR95LcCEcQYlGeVT
 Y/PRgQqLjAGtfrrUZV8eWkfsBoPweS3N3HzQZofaB2s2IR+RVdlFxog4i9XYmnxhDOYG
 wnk4TjttmcRCXZ71YTrxaS/fSTUpWTzhdXToiFaj/0eGhoXKOZ23pBRDNWC0DK/tsrYv
 OIHHuueCFxx3BBIv23ucU8HxDqCVxQPAjABm06+Jbtw6W7BuWHSOEM27TFJC+XYocXSv
 VWcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734336245; x=1734941045;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=60Jmv3PNyysp6DKOUjOg7ceqG/mcaHXlcwo38vZcNko=;
 b=MAYGrajzef6Kbpbk8ImuHhBc1DkKom4Z+2hxgCJgUUHRcPPCOi97Rde0xkJigZdPDm
 dhNbi/w/+IFLcP8L1oTgt1zBUSOYV05DFs5sVkg1DU2dgjgLeftopq8YSkNuyph5DLT2
 zKcZjFSkQjQW5Q5xfqXG5NWfe9UTNC5Nb7tVemAVWkWnaKYSIHezN4JKrFHvDLePW/dh
 iaJskk85wSDVJT5iCTYE23T4pryv3u8kyFazSdUHpiNoXlAW8Zh2Z3jJsFqMmxtAeOdB
 aEdNt7iCJpUIKS8+uW/oD86EKUagkhN3AuZGgB9rfbXncyB1Hoz+qwL9gsoSiLPpWU4b
 4Q3A==
X-Gm-Message-State: AOJu0YzeUfzticpMD3WrOfhcRP3UAJz6/WGD4wgrVwFZnxdGPvFhdVNF
 FdK0YZsyTX6Zd/HDKpSXfWw4tBUjujaKLTxbLiiQL07S7sEbzEwox8WQO3IxOF9Zf8mHqlWJ/hZ
 uS4w=
X-Gm-Gg: ASbGncsf3/ykWY168dL44O8RurZ55Neec0Y0rtAMzaawAvCxvFhzxx11E3oi+oXtY5/
 J+jpN9xSGcA5Sb7hQoBA4J1u9L/Q9LkfiosYF5BeN4tDZAr83/Zj2wNbvLf+EJ/FYeYZnI0f/Ct
 eqkNd+VoWwWU8wW6kjmktnInTB6jwsrcZd8eFqhCah5K2m9Equs6or49gI8Z2T9NdQg2Pit71aQ
 aDanQQ39/jzZLjQ66vehewh4YUfDFggk847Cqfi4uMb2cgwQ33OAMb4obq1INMNWQ+EgU+vJ3md
 ZUS5crEDr2CmSYvczGFGGrU/PKj/TU/ibeCEx8smAA7aNEiy
X-Google-Smtp-Source: AGHT+IGIzzSUoe5R/8IY/xb70YNIe60zcVf9F9NjwS9ELXMeneCTkd3SsG++GRFWIVi+P82gQT4zmg==
X-Received: by 2002:a05:6000:4024:b0:385:e38f:8cc with SMTP id
 ffacd0b85a97d-3888e0b8718mr9479478f8f.38.1734336245309; 
 Mon, 16 Dec 2024 00:04:05 -0800 (PST)
Received: from localhost
 (2001-b011-300c-1872-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1872:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-72918ac52e4sm4309160b3a.28.2024.12.16.00.04.04
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 16 Dec 2024 00:04:04 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 08/10] kern/efi/efi: Print URI and DNS device path info
Date: Mon, 16 Dec 2024 16:03:37 +0800
Message-ID: <20241216080339.444308-9-mchang@suse.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20241216080339.444308-1-mchang@suse.com>
References: <20241216080339.444308-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=mchang@suse.com; helo=mail-wm1-x333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgotLS0KIGdydWIt
Y29yZS9rZXJuL2VmaS9lZmkuYyB8IDM3ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysKIDEgZmlsZSBjaGFuZ2VkLCAzNyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2tlcm4vZWZpL2VmaS5jIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL2VmaS5jCmluZGV4IGI5
M2FlM2FiYS4uMjk5N2FiNzIxIDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9lZmkvZWZpLmMK
KysrIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL2VmaS5jCkBAIC04NTYsNiArODU2LDQzIEBAIGdydWJf
ZWZpX3ByaW50X2RldmljZV9wYXRoIChncnViX2VmaV9kZXZpY2VfcGF0aF90ICpkcCkKIAkgICAg
ICBkdW1wX3ZlbmRvcl9wYXRoICgiTWVzc2FnaW5nIiwKIAkJCQkoZ3J1Yl9lZmlfdmVuZG9yX2Rl
dmljZV9wYXRoX3QgKikgZHApOwogCSAgICAgIGJyZWFrOworCSAgICBjYXNlIEdSVUJfRUZJX1VS
SV9ERVZJQ0VfUEFUSF9TVUJUWVBFOgorCSAgICAgIHsKKwkJZ3J1Yl9lZmlfdXJpX2RldmljZV9w
YXRoX3QgKnVyaTsKKwkJdXJpID0gKGdydWJfZWZpX3VyaV9kZXZpY2VfcGF0aF90ICopIGRwOwor
CQlncnViX3ByaW50ZiAoIi9VcmkoJXMpIiwgdXJpLT51cmkpOworCSAgICAgIH0KKwkgICAgICBi
cmVhazsKKwkgICAgY2FzZSBHUlVCX0VGSV9ETlNfREVWSUNFX1BBVEhfU1VCVFlQRToKKwkgICAg
ICB7CisJCWdydWJfZWZpX2Ruc19kZXZpY2VfcGF0aF90ICpkbnM7CisJCWRucyA9IChncnViX2Vm
aV9kbnNfZGV2aWNlX3BhdGhfdCAqKSBkcDsKKwkJaWYgKGRucy0+aXNfaXB2NikKKwkJICBncnVi
X3ByaW50ZiAoIi9EbnMoJTAyeCUwMng6JTAyeCUwMng6JTAyeCUwMng6JTAyeCUwMng6JTAyeCUw
Mng6JTAyeCUwMng6JTAyeCUwMng6JTAyeCUwMngpIiwKKwkJICAgICAgZG5zLT5kbnNfc2VydmVy
X2lwLT52Ni5hZGRyWzBdLAorCQkgICAgICBkbnMtPmRuc19zZXJ2ZXJfaXAtPnY2LmFkZHJbMV0s
CisJCSAgICAgIGRucy0+ZG5zX3NlcnZlcl9pcC0+djYuYWRkclsyXSwKKwkJICAgICAgZG5zLT5k
bnNfc2VydmVyX2lwLT52Ni5hZGRyWzNdLAorCQkgICAgICBkbnMtPmRuc19zZXJ2ZXJfaXAtPnY2
LmFkZHJbNF0sCisJCSAgICAgIGRucy0+ZG5zX3NlcnZlcl9pcC0+djYuYWRkcls1XSwKKwkJICAg
ICAgZG5zLT5kbnNfc2VydmVyX2lwLT52Ni5hZGRyWzZdLAorCQkgICAgICBkbnMtPmRuc19zZXJ2
ZXJfaXAtPnY2LmFkZHJbN10sCisJCSAgICAgIGRucy0+ZG5zX3NlcnZlcl9pcC0+djYuYWRkcls4
XSwKKwkJICAgICAgZG5zLT5kbnNfc2VydmVyX2lwLT52Ni5hZGRyWzldLAorCQkgICAgICBkbnMt
PmRuc19zZXJ2ZXJfaXAtPnY2LmFkZHJbMTBdLAorCQkgICAgICBkbnMtPmRuc19zZXJ2ZXJfaXAt
PnY2LmFkZHJbMTFdLAorCQkgICAgICBkbnMtPmRuc19zZXJ2ZXJfaXAtPnY2LmFkZHJbMTJdLAor
CQkgICAgICBkbnMtPmRuc19zZXJ2ZXJfaXAtPnY2LmFkZHJbMTNdLAorCQkgICAgICBkbnMtPmRu
c19zZXJ2ZXJfaXAtPnY2LmFkZHJbMTRdLAorCQkgICAgICBkbnMtPmRuc19zZXJ2ZXJfaXAtPnY2
LmFkZHJbMTVdKTsKKwkJZWxzZQorCQkgIGdydWJfcHJpbnRmICgiL0RucygldS4ldS4ldS4ldSki
LAorCQkgICAgICBkbnMtPmRuc19zZXJ2ZXJfaXAtPnY0LmFkZHJbMF0sCisJCSAgICAgIGRucy0+
ZG5zX3NlcnZlcl9pcC0+djQuYWRkclsxXSwKKwkJICAgICAgZG5zLT5kbnNfc2VydmVyX2lwLT52
NC5hZGRyWzJdLAorCQkgICAgICBkbnMtPmRuc19zZXJ2ZXJfaXAtPnY0LmFkZHJbM10pOworCSAg
ICAgIH0KKwkgICAgICBicmVhazsKIAkgICAgZGVmYXVsdDoKIAkgICAgICBncnViX3ByaW50ZiAo
Ii9Vbmtub3duTWVzc2FnaW5nKCV4KSIsICh1bnNpZ25lZCkgc3VidHlwZSk7CiAJICAgICAgYnJl
YWs7Ci0tIAoyLjQ3LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
