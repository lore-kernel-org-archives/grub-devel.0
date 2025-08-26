Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A1F55CA0EFA
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 03:18:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqkCf-0006K6-S6; Mon, 25 Aug 2025 23:18:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqkCW-0006Hu-Se
 for grub-devel@gnu.org; Mon, 25 Aug 2025 23:18:26 -0400
Received: from mail-il1-x136.google.com ([2607:f8b0:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqkC6-0004PV-TL
 for grub-devel@gnu.org; Mon, 25 Aug 2025 23:18:05 -0400
Received: by mail-il1-x136.google.com with SMTP id
 e9e14a558f8ab-3ea779929b0so18170885ab.1
 for <grub-devel@gnu.org>; Mon, 25 Aug 2025 20:17:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756178271; x=1756783071; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=tN2pSrk4aY84EE4gSGtWuTow+OdIGpcaYtK+SnFoUQk=;
 b=TCHUKt4m88yWhPbT9J55ux7XCW/hYLAPUW4i3VjQiSfpQ4j43+e4C7CNkIuTxFLmfx
 kPDvQTGDLfI5lTeuwQV3EY688VOOKwN7RiZrwp5BEnEAr70EdaVQi78WjYAK1xUmjGI0
 n5xTcsuGG+V4rRDBOoDjwcI0i6OGNkk1hazMKGRq9PbruL15Ua+Y8vSM8tIoEnW3i6sg
 9TLQGPPiLyhgC18EVe01tZocMO76YfJFjA8zwxp9lkn4lWLv6sNlloaZHwpSJMT1s+qo
 gRlr1awktKoafGtyqeNfvCp3ssDK3lFyLM8PqRffv1UHHPrMIgqD9WRIcLkMjkETGU/m
 S+ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756178271; x=1756783071;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=tN2pSrk4aY84EE4gSGtWuTow+OdIGpcaYtK+SnFoUQk=;
 b=IpMFEt5+cazHiPBEb830oVE+l+AwNawEDMUDunas0pnVUm5jiLYXAm7gsPJ6GgXFRa
 N8krhHjdko7gzvW/N4/ZPIJ4KBazF/Nb1399pwrf1k54h2bk9obsr4WI0y05rzbYN2If
 nufrR7vCTIqCJC2vx2mDa0fNCVd80wOMT+pMEkTZ5xOWJpNSuLUpiK8QHmrIhUmTTZLZ
 AqlNa0ufdXEvkzOfCAOzAaQ4M/XxAqVW/81H61dXN0N7efTiHLiTx7inZYiCaPAaqGT4
 /VuPK8YecrJCsCqpUEA6LQ0+9bCyf0pxnXjiKpnuHL+0on9jzJCDKZNY+9Huze4pHGG2
 hBpg==
X-Gm-Message-State: AOJu0Yy5wQsXF0whD5c2axqkx1m1mf2gxE1UwdGNYYAwSLjOMPIQumF8
 u4m/O/7vki++6WhMV1qv5Vs71a/pxrUAdErrMALaJE+tcTqBWREKtJZ1/FxufxGE
X-Gm-Gg: ASbGncu3FYsascaz6Y9hxlbGwayZEEMenmETC/Gz9qvg/fTjPnzk5nCnraHqpJFpjyE
 Apg/za6CvN9mgLFLBGKPymdLrIlRJS3Pmpa+pkcJ3VuxMaC4enM4tITs3TQIB09jsjL2Twy0If5
 8x7H5SqeJY9SAVZus94a5Wgc3QgWy3WJN5te0gaZTMwYJNKmoB+PqhlO9Ql+XhpjPBcq3tP4P7M
 WuA/QCAjkZgAWO9eCFyY87f7AtLJFfazYKZQX6s3BuHjYVsLo8XeSf5zClWG8faNRej3FLWRy9s
 8eEUJR+ldBWilxVNPBKd0tuyBliB8dgEQftpQcsGRVuNXMunO4Tkudng05+sPFyqpYR+rs8V3Kk
 6K/9uvt5OAJq63paJp4GUGWKBHGy/fRT2m+uut+IPtfGA5bALBvg+5fSju0j3YmrSdEHUHl/NmG
 Twllv1nEdHzQ==
X-Google-Smtp-Source: AGHT+IFyBIylQJGPe55P2NKazRwVv0S1Op0EvNf0jlqnILmmYZ6MC/uh/EjQLMQ1rYoVkYBTkw1IYw==
X-Received: by 2002:a05:6e02:2284:b0:3e9:e4ca:8f0a with SMTP id
 e9e14a558f8ab-3e9e4ca9b34mr181836205ab.25.1756178270687; 
 Mon, 25 Aug 2025 20:17:50 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3ecbc25c924sm29199235ab.10.2025.08.25.20.17.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 25 Aug 2025 20:17:50 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, masayuki.moriyama@miraclelinux.com,
 andrea.biardi@viavisolutions.com, phcoder@gmail.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v4 0/2] Support dates outside of 1901..2038 range
Date: Mon, 25 Aug 2025 22:17:36 -0500
Message-Id: <20250826031738.86977-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::136;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x136.google.com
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

U3VwcG9ydCBkYXRlcyBvdXRzaWRlIG9mIDE5MDEuLjIwMzguCkFkZCB0ZXN0cyBmb3IgZGF0ZXMg
b3V0c2lkZSB0aGlzIHJhbmdlLgpWYXN0IG1ham9yaXR5IG9mIHRoZSB3b3JrIHdhcyBkb25lIGJ5
IFZsYWRpbWlyIFNlcmJpbmVua28KCkZpeGVzOiBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVn
cy8/NjM4OTQKRml4ZXM6IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82NjMwMQoKVjMg
LT4gVjQ6IEFkZCBhZGRpdGlvbmFsIGNvbW1lbnRhcnkgZm9yIGEgZmV3IG1hZ2ljIG51bWJlcnMK
IGFuZCBmaXggc29tZSBjb2Rpbmcgc3RhbmRhcmQgaXNzdWVzLgoKVjIgLT4gVjM6IEFkZGVkIGFk
ZGl0aW9uYWwgY29tbWVudGFyeSB0byBkYXRldGltZS5jIHRvIGRlc2NyaWJlCiB0aGUgb3JpZ2lu
IG9mIHNvbWUgb2YgdGhlIG51bWJlcnMgdXNlZCBpbiBjYWxjdWxhdGlvbnMuCgpBbmRyZXcgSGFt
aWx0b24gKDIpOgogIGRhdGV0aW1lOiBTdXBwb3J0IGRhdGVzIG91dHNpZGUgb2YgMTkwMS4uMjAz
OCByYW5nZQogIGRhdGVfdW5pdF90ZXN0OiB0ZXN0IGRhdGVzIG91dHNpZGUgb2YgMzItYml0IHVu
aXggcmFuZ2UKCiBncnViLWNvcmUvbGliL2RhdGV0aW1lLmMgfCA2NCArKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKy0tLS0tLS0tCiBpbmNsdWRlL2dydWIvZGF0ZXRpbWUuaCAgfCAyNyAr
KysrKysrKysrKystLS0tLQogdGVzdHMvZGF0ZV91bml0X3Rlc3QuYyAgIHwgNDQgKysrKysrKysr
KysrKysrKysrKysrLS0tLS0tCiAzIGZpbGVzIGNoYW5nZWQsIDEwNiBpbnNlcnRpb25zKCspLCAy
OSBkZWxldGlvbnMoLSkKCi0tIAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
