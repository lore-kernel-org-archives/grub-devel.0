Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BE596C4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 19:28:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rClx6-0003Dl-K2; Mon, 11 Dec 2023 14:28:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rClx4-0003CB-Nz
 for grub-devel@gnu.org; Mon, 11 Dec 2023 14:28:26 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rClx1-0000GW-UI
 for grub-devel@gnu.org; Mon, 11 Dec 2023 14:28:25 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-1d069b1d127so28674985ad.0
 for <grub-devel@gnu.org>; Mon, 11 Dec 2023 11:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1702322901;
 x=1702927701; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=C7ndO4VNcfQSJguA1u3RSRpgbYTS3Gk54KoS2AfBhcE=;
 b=CJhUn45ykmwCyDZZTtsbbsTClQsGGiuOtN+Xve5K+7eozpUj7YQFIhHAoazRllE5Vf
 lnijLemDWVI7+2LJX0cSqXiOy6hom7Er9d4QivxZtLHPSRz/NUNzCY1RX6YSwbKyuq9K
 +jzJDzcO8O8uRiR9sAHqz4V20dYXZyNvARH1SmTOTo1T4AMDgvyfOAPciDdcK1ADo1Ox
 mAjIdLOrRi8C/xGus/ITNOXs3wwkhsr7V1XaHLpAiXdVvBnFPs9A+lVu2ghD8ePO52Cd
 gxxaOt9M4dujuHrl3MsUk/Mr75KdzM0ROAq48HB1Hnzoij7Knr3EstfHTJL9kRj8wPOD
 Lm5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702322901; x=1702927701;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=C7ndO4VNcfQSJguA1u3RSRpgbYTS3Gk54KoS2AfBhcE=;
 b=L4N1NjWy0F54x2qsJzHygZY7VTo3CJ0Cn/5ysf0GIltCniEDm7YBvSDeUdCYnXA4sV
 591F7lRvdhji0Bc3y6e3daG+BbtMazxeTy6wpj+ykrRkAYkhi5Iyw/nYkAph7k/AEddY
 c7Iafm8DHu69lnKkMkNFRaJ3/En1ffwLN5N3MYz3rn/PxKgLhdx0n0DNiT0mNIouucul
 mKlleCklYsvc03u9BSRFFDM9h7MEl8hNi9tSvaUrHd72bmRGHqV2DweArP20q49wdmqh
 AB6ImaN2oHL16G7xNsIhd59YU9azIicMIBNrScPthSxLa6OxaBZPNEUHjudtpBfsXFFR
 JmNA==
X-Gm-Message-State: AOJu0YywIy1Q7k5+y2CVBC2eBWOKdbGc+A6DOs3xi9ko039QK/HkGlW2
 TubvbtKsp3hY//qgXjCJ50ppzy+V3hvegpnib74=
X-Google-Smtp-Source: AGHT+IEfO8cUspQUe0aiEa/jeilCII6HzCxnNBCgz/cpMMMVpOoOFCZ+iOKlNOLcF/lb/NmBmFzCNw==
X-Received: by 2002:a17:90a:c692:b0:28a:2946:9487 with SMTP id
 n18-20020a17090ac69200b0028a29469487mr2366836pjt.42.1702322901237; 
 Mon, 11 Dec 2023 11:28:21 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 v5-20020a17090a778500b0028098225450sm8773679pjk.1.2023.12.11.11.28.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 11 Dec 2023 11:28:20 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Dimitri John Ledkov <dimitri.ledkov@canonical.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 1/3] efi: Initialize canary to non-zero value
Date: Mon, 11 Dec 2023 13:27:48 -0600
Message-Id: <a993f050ce895f761dd1cb5a2a89ffbe5cdd1911.1702321396.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1702321396.git.development@efficientek.com>
References: <cover.1702321396.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=development@efficientek.com; helo=mail-pl1-x635.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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

VGhlIGNhbmFyeSwgX19zdGFja19jaGtfZ3VhcmQsIGlzIGluIHRoZSBCU1MgYW5kIHNvIHdpbGwg
Z2V0IGluaXRpYWxpemVkIHRvCnplcm8gaWYgaXQgaXMgbm90IGV4cGxpY2l0bHkgaW5pdGlhbGl6
ZWQuIElmIHRoZSBVRUZJIGZpcm13YXJlIGRvZXMgbm90CnN1cHBvcnQgdGhlIFJORyBwcm90b2Nv
bCwgdGhlbiB0aGUgY2FuYXJ5IHdpbGwgbm90IGJlIHJhbmRvbWl6ZWQgYW5kIHdpbGwKYmUgemVy
by4gVGhpcyBzZWVtcyBsaWtlIGEgcG9zc2libHkgZWFzaWVyIHZhbHVlIHRvIHdyaXRlIGJ5IGFu
IGF0dGFja2VyLgpJbml0aWFsaXplIGNhbmFyeSB0byBzdGF0aWMgcmFuZG9tIGJ5dGVzLCBzbyB0
aGF0IGl0IGlzIHN0aWxsIHJhbmRvbSB3aGVuCnRoZXJlIGlzIG5vIFJORyBwcm90b2NvbC4gU2V0
IGF0IGxlYXN0IG9uZSBieXRlIHRvIE5VTEwgdG8gcHJvdGVjdCBhZ2FpbnN0CnN0cmluZyBidWZm
ZXIgb3ZlcmZsb3cgYXR0YWNrcy4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZl
bG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYyB8
IDMgKystCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYyBiL2dydWItY29yZS9rZXJuL2Vm
aS9pbml0LmMKaW5kZXggZTc1OWNjMzE1Yjg1Li4wOGUyNGQ0NmZhZDkgMTAwNjQ0Ci0tLSBhL2dy
dWItY29yZS9rZXJuL2VmaS9pbml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYwpA
QCAtNDUsNyArNDUsOCBAQCBzdGF0aWMgZ3J1Yl9ndWlkX3Qgcm5nX3Byb3RvY29sX2d1aWQgPSBH
UlVCX0VGSV9STkdfUFJPVE9DT0xfR1VJRDsKICAqLwogc3RhdGljIGdydWJfZWZpX3VpbnQ4X3Qg
c3RhY2tfY2hrX2d1YXJkX2J1ZlszMl07CiAKLWdydWJfYWRkcl90IF9fc3RhY2tfY2hrX2d1YXJk
OworLyogSW5pdGlhbGl6ZSBjYW5hcnkgaW4gY2FzZSB0aGVyZSBpcyBubyBSTkcgcHJvdG9jb2wu
ICovCitncnViX2FkZHJfdCBfX3N0YWNrX2Noa19ndWFyZCA9IChncnViX2FkZHJfdCkgMHgwMGYy
YjdlMmYxOTNiMjVjOwogCiB2b2lkIF9fYXR0cmlidXRlX18gKChub3JldHVybikpCiBfX3N0YWNr
X2Noa19mYWlsICh2b2lkKQotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
