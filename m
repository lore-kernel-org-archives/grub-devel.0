Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A6AA4EE4986
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 09:42:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soJr4-0002jU-FS; Wed, 11 Sep 2024 05:41:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJr2-0002X0-Mj
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:41:40 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJr1-0006S9-6C
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:41:40 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2f759688444so44345501fa.1
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 02:41:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726047697; x=1726652497; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=1X2sVNqjRM150P1J1rKHAawgfUxyovCEMgm9fBjmjXw=;
 b=QowReQ0R6d2yIh1+oltmxPB+pW6KahQRGsETjE/abCogsguOBpqaVCHWXx2snPjdPx
 4zyxbxdZUp6MnIChzph0fOqQ/ylvjk0f2k4db3zCU8aKNn+V0AYBaUkQ+DxhWRlXR2MK
 n+Du0qqLwi/IHL6iAzZy+UJQp/mkRmpCBpY1+IW0xV3UhyTmJaKMtpVBPoj12L7iThA1
 wfIvcXAXUJZiLhv+HUz3CzvT+0ltD64fUUBDxhbt30R1xKbUl6zGOR/7iMb+Nwrl2U4J
 pJSYpx9LxPYlPExSxvNKgJdYe9xNoZkbDvJSFXyADKQ5fgXm1czlnin4ghps4Xig5f1B
 Euvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726047697; x=1726652497;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=1X2sVNqjRM150P1J1rKHAawgfUxyovCEMgm9fBjmjXw=;
 b=mN8Lh3ABDIMUspcx94zYb7c4uuNJ/cTfGS+yWwIDq9vhmBtBMHrA4v3FqyWyg1tAsP
 hPLsApokOSk0BlnVPopOMwKxJnDGkYpaioLPOZil+EghGY6Fs+73EyOnuDp89Wbt6c8u
 3K+aI12dYd2BDvYpiyWpVCTO45v2Z4Lt9styiwcDqSeoj94u0JhhX6jqZ8JGchG1UQKZ
 q1LhGaohEbfHCnf6unUvd5gGx1LGQykicHdpqH0FFoTcyIwNAdcrOzDyI8m1BaDGMb36
 rZ2MSVHVtjv4Oc6xA9Hcbkg67ZUCPOB5WWN39lCTrorWGbn32DG48yVf+yDNmKfPEGUI
 3peg==
X-Gm-Message-State: AOJu0YybiwORT9JYBry5NY1zHnAXKZc0O6MJ809CvmGfjdUkCHeScqJX
 l8knvFb9tWBSvGhtqZFymRW9324gabuBW8R/aoafLFwvQAvB7Y3bPZwUHA==
X-Google-Smtp-Source: AGHT+IHa12XnYSkezWcgCNxXMBemLzhPw16Ed5lcKMFGSIuq1xyiEMLcil1twuymPwx/xdRGZx8UfQ==
X-Received: by 2002:a05:651c:502:b0:2f5:2e2:eaf9 with SMTP id
 38308e7fff4ca-2f751eb246fmr121968301fa.4.1726047696699; 
 Wed, 11 Sep 2024 02:41:36 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-2f75bffc929sm15063731fa.43.2024.09.11.02.41.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Sep 2024 02:41:35 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 8/8] configure: Try -msoft-float -mfloat-abi=soft on arm
Date: Wed, 11 Sep 2024 12:41:25 +0300
Message-Id: <20240911094125.1813-8-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240911094125.1813-1-phcoder@gmail.com>
References: <20240911094125.1813-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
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

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogY29uZmlndXJlLmFjIHwgNSArKysrKwogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygr
KQoKZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwppbmRleCBkNGExNGJm
OTMuLjJiY2E4ODE0YiAxMDA2NDQKLS0tIGEvY29uZmlndXJlLmFjCisrKyBiL2NvbmZpZ3VyZS5h
YwpAQCAtOTQxLDYgKzk0MSwxMSBAQCBpZiB0ZXN0IHgiJHBsYXRmb3JtIiAhPSB4ZW11IDsgdGhl
bgogICAgICAgIEFDX0NPTVBJTEVfSUZFTFNFKFtBQ19MQU5HX1BST0dSQU0oW1tdXSwgW1tdXSld
LAogCQkgICAgICAgICBbZ3J1Yl9jdl90YXJnZXRfY2Nfc29mdF9mbG9hdD0iLW00LW5vZnB1Il0s
IFtdKQogICAgIGZpCisgICAgaWYgdGVzdCAieCR0YXJnZXRfY3B1IiA9IHhhcm07IHRoZW4KKyAg
ICAgICBDRkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIC1tc29mdC1mbG9hdCAtbWZsb2F0LWFiaT1zb2Z0
IC1XZXJyb3IiCisgICAgICAgQUNfQ09NUElMRV9JRkVMU0UoW0FDX0xBTkdfUFJPR1JBTShbW11d
LCBbW11dKV0sCisJCSAgICAgICAgIFtncnViX2N2X3RhcmdldF9jY19zb2Z0X2Zsb2F0PSItbXNv
ZnQtZmxvYXQgLW1mbG9hdC1hYmk9c29mdCJdLCBbXSkKKyAgICBmaQogICAgIGZvciBjYW5kIGlu
ICItbXNvZnQtZmxvYXQgLVhjbGFuZyAtbXNvZnQtZmxvYXQgLVhjbGFuZyAtbm8taW1wbGljaXQt
ZmxvYXQiIFwKIAkJIi1YY2xhbmcgLW1zb2Z0LWZsb2F0IC1YY2xhbmcgLW5vLWltcGxpY2l0LWZs
b2F0IiBcCiAJCSItWGNsYW5nIC1tc29mdC1mbG9hdCIgIi1tc29mdC1mbG9hdCI7IGRvCi0tIAoy
LjM5LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
