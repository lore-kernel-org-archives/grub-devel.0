Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1C436C3ABC3
	for <grub-devel@archiver.kernel.org>; Tue, 13 May 2025 11:03:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uEnPX-0007k3-Rb; Tue, 13 May 2025 07:02:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uEnPO-0007fT-NZ
 for grub-devel@gnu.org; Tue, 13 May 2025 07:02:52 -0400
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uEnPK-0004nO-0D
 for grub-devel@gnu.org; Tue, 13 May 2025 07:02:47 -0400
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-3a1f5d2d91eso3060772f8f.1
 for <grub-devel@gnu.org>; Tue, 13 May 2025 04:02:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747134164; x=1747738964; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=ySxUd3t8GmKPM806pcYCoKzhqZPKwiZe+7jyvNv6j34=;
 b=IUIT9GMXi2pVhHX1byKv4vXRAZDptWs2pahvAJQRC0eh2XGJMgL9O9rX38hGBm0zOq
 GPbdEoxHw2MepPLm2d8O09cmzhLTrmK0LpCO/hGdsCIvX0Mm9Skche1RGOpqZI1LG9N6
 xugWiP9M7uxnpOAW+SBRIdzNZljcNWc/JodDZTmAyyK6nxOJN8KwaAo66gJtHDf1TqPu
 Y2b/ZKbmYNUu0WrDFxfap1I6lktoxOgYqYWuHyNeXRcZBxtDEa/iy2iRGo4vZ5+pWMoU
 01zajcEzrilIK0r6ZFeCrFb2URA6qg/63cD9Zbm0xaZTgDKdnm8Ts3qmwrdSs13OXdUx
 xlYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747134164; x=1747738964;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ySxUd3t8GmKPM806pcYCoKzhqZPKwiZe+7jyvNv6j34=;
 b=BAY0UOmd/nGO4tl2iSV44sYQQEhtbGcB2ikyI2jF89Sde6mFtKGm5PHbqA/2BK7c4Y
 dFh7uN3ndf3XO10xdxBQ7qBmXstQkdcbuXI+x7UPhj+xT7KyZR7lM5ACjyvm1A0YSy8z
 MPoM/SwS7JoQStJIUF5pKhSsjjncMfes5aq8izaJmZUu7F6RlYWH67zLfjsdOpzFbDQo
 Fmub191L22iX4yY4T0Z9vjFH4x0QJBcyvVbYbXQSiCcfx9+KizIJtwW+ID6EO1KIPGKn
 iL4rTc52rsAumS4q/HpfX7XztVPy8Cucu7K9FQv/ci/AzELHP7XxB1oXS5hX2YHTSBJ2
 5OTA==
X-Gm-Message-State: AOJu0YwE4/dg/UnA9cCsmIR6ndhVemXD2DYTs9vC0g5YVnkRFkX3dimv
 s/gJsno2OYtXSOKhY+9Dv6firZwXmdNya30NoDZnIsH/rpDZZ4xg4IhImRrB
X-Gm-Gg: ASbGncuujHnZiQq5+sriWLBnxDVTJhffYWyjZOWD9Uuar9hmPW1bDHW7RjhhKR0w930
 gLqMkTqbI1w8FeOt1x/TuAujHvB2vwXx/0oiZfZUzTlJw7iCIaoRJ60u0L37syPWQkELNI4ld1f
 yAfwvIa/d3TvFl2XnfiOY3w7fkSmgFcUqKWnazvgyqOIDAxaRdVEF1osRbuFLApkU80LmICDMxG
 I79tAl+UD4Hv0yhA1wtvb4tumfURetZ3BhhGnQEFoco2EE9I3dv4d2a47z/GzuywOEjlF50GLZM
 OJQOWbePx3P9tj3LxWR4OCh3yM/dg3x5LP7p1oxfDLD5vu6s3hJ7a8Mr88esU1LoEA==
X-Google-Smtp-Source: AGHT+IGAtcqFLR8mMJqGxAJj9fqJb8BsEXSDPucfx9PGfMSucd2i4mdEam55k/UyJetBZgVtJzixVw==
X-Received: by 2002:a05:6000:2506:b0:3a0:ba67:8379 with SMTP id
 ffacd0b85a97d-3a1f64391bfmr13152308f8f.20.1747134163644; 
 Tue, 13 May 2025 04:02:43 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.22])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3a1f57dde0esm16034902f8f.18.2025.05.13.04.02.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 13 May 2025 04:02:43 -0700 (PDT)
From: khaalid cali <khaliidcaliy@gmail.com>
X-Google-Original-From: khaalid cali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: khaalid <khaliidcaliy@gmail.com>
Subject: [PATCH 0/2] commands/efi/lsefi: Fix memory leak
Date: Tue, 13 May 2025 11:01:36 +0000
Message-ID: <20250513110136.1568-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wr1-x42d.google.com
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

RnJvbToga2hhYWxpZCA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KCkl0IHdhcyBmb3Jnb3R0ZW4g
dG8gZnJlZSBgaGFuZGxlc2AgYXJyYXkgb2YgaGFuZGxlcyByZXR1cm5lZCBieQpgZ3J1Yl9lZmlf
bG9jYXRlX2hhbmRsZWAuIFRoaXMgaXMgcXVpdGUgYSBsYXJnZSBhbW91bnQgb2YgbWVtb3J5LCBp
dCBkZXBlbmRzIGhvdyBtYW55IGhhbmRsZXMgYmVpbmcgcmV0dXJuZWQgd2hpY2ggY2FuIGJlIGh1
bmRyZW5kcy4KClNpZ25lZC1vZmYtYnk6IEtoYWxpZCBBbGkgPGtoYWxpaWRjYWxpeUBnbWFpbC5j
b20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jIHwgMiArLQogMSBmaWxlIGNo
YW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5j
CmluZGV4IDdiODMxNmQ0MS4uMDE2ZjNlYWZlIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFu
ZHMvZWZpL2xzZWZpLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCkBAIC0x
MjgsNyArMTI4LDcgQEAgZ3J1Yl9jbWRfbHNlZmkgKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJp
YnV0ZV9fICgodW51c2VkKSksCiAJfQogCiAgICAgfQotCisgICAgZ3J1Yl9mcmVlKGhhbmRsZXMp
OwogICByZXR1cm4gMDsKIH0KIAotLSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
