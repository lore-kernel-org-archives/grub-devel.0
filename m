Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B418BEE4982
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 09:39:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soJoS-0005Tw-Pg; Wed, 11 Sep 2024 05:39:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJoR-0005Od-J0
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:38:59 -0400
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJoQ-00062p-0q
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:38:59 -0400
Received: by mail-lf1-x131.google.com with SMTP id
 2adb3069b0e04-53654dbde59so690934e87.1
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 02:38:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726047536; x=1726652336; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=XL8GaRMc3Zyh0Dw66a1wwzpoCgN1g9qgKuQw8m9JqRk=;
 b=Mpt6LggFLkl7hWUAPzVofPtiTCTbzBIEigKWqA0XJQI6DLx5pMz0VKfkLtxMwGu5oY
 aCfxoHYWBM4iFDXHHTdEtL4GLDdD7mhd4mBSwTH6Q4R6GvLG/S6Kc/eujl+iwb0Vry2v
 ZWN3kXUijVsqVH6EPHgU0ZGp4LX0LM146tPWZZQotn93IRyWJu/ABPWmjiCucZL71Tgd
 QeOys+Rz1XthritzNL7KxvvPvzoBgqmd44D2+dS1cXSBhvitwZBGfp2w7BxlGlw+/8mF
 55hWJqAay+lpK2dWJBQpc1njdtZp1CiJbmXKpCxztnZfN2XYYciCqM8NOPPNsxtcz//K
 nvJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726047536; x=1726652336;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=XL8GaRMc3Zyh0Dw66a1wwzpoCgN1g9qgKuQw8m9JqRk=;
 b=vZ0qNyMsLxYWz99g6f0IV18pXi/a1i7Vj81PKQL6HrXntZCWIACmykArkc8Rrnhmtm
 ETWmTz2r7GpMSzNJ1f3knRnzDSuT0FDSt/yJffsnEPOEfngoA0BLGTaEoqGSkLk6xhx1
 nX/DuzTOlF2RQG8AbhrSiKfmtD8TORNQ6NOSmReClRT9zgnQlSgnFWbONBRWe/OnJ1Ou
 5yK9S6yI24Glq5oVHo0OXn6/ICP3diRVP+0d1sxSpRbOwfyJWWqM+b8zXGGBuQL3hhkN
 NwhCFd8V8t5L967V+lc/8HDT5lbKn5Ejsyvf2aXLDx3HLtVGpELgQJ4WgD/eKS5Hx98g
 7G+A==
X-Gm-Message-State: AOJu0YzeGOMr68fh12JbGLtXoTvAq2ZQmlCkXps6NfvLDVTCbQ0gN4vG
 cbl5ivKjBYziaFINnoC/nkdIX9ahbyjnJzssyOqLdxEHl4q7kzFKR254MQ==
X-Google-Smtp-Source: AGHT+IHHOCl/U9+Yqkbo2JfHZMGwKa6xYnnbiiN0+Bkjtw7y7HtgJDSVK1W9FGI16OtZ6gsqGu6PUw==
X-Received: by 2002:a05:6512:4002:b0:533:4191:fa4a with SMTP id
 2adb3069b0e04-5366b93364cmr2068323e87.15.1726047535596; 
 Wed, 11 Sep 2024 02:38:55 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5365f8cb5d3sm1519014e87.153.2024.09.11.02.38.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Sep 2024 02:38:54 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 7/9] partmap_test: Accept hd1 on arm-efi
Date: Wed, 11 Sep 2024 12:37:33 +0300
Message-Id: <20240911093735.1701-7-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240911093735.1701-1-phcoder@gmail.com>
References: <20240911093735.1701-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::131;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x131.google.com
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

V2hldGhlciBpdCdzIGhkMSBvciBoZDIgZGVwZW5kcyBvbiBmaXJtd2FyZS4gSnVzdCBhY2NlcHQg
Ym90aCB2YXJpYW50cy4KClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29k
ZXJAZ21haWwuY29tPgotLS0KIHRlc3RzL3BhcnRtYXBfdGVzdC5pbiB8IDIgKy0KIDEgZmlsZSBj
aGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL3Rlc3Rz
L3BhcnRtYXBfdGVzdC5pbiBiL3Rlc3RzL3BhcnRtYXBfdGVzdC5pbgppbmRleCA0MTM4ZTg4ZmUu
LmQ2N2FkMTAwZiAxMDA2NDQKLS0tIGEvdGVzdHMvcGFydG1hcF90ZXN0LmluCisrKyBiL3Rlc3Rz
L3BhcnRtYXBfdGVzdC5pbgpAQCAtOTEsNyArOTEsNyBAQCBjYXNlICIke2dydWJfbW9kaW5mb190
YXJnZXRfY3B1fS0ke2dydWJfbW9kaW5mb19wbGF0Zm9ybX0iIGluCiAJZGlzaz1hcmMvc2NzaTAv
ZGlzazAvcmRpc2swCiAJOzsKICAgICBhcm0qLWVmaSkKLQlkaXNrPWhkMgorCWRpc2s9aGRbMTJd
CiAJOzsKICAgICAqKQogCWRpc2s9aGQwCi0tIAoyLjM5LjIKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
