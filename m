Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B3417E77188
	for <grub-devel@archiver.kernel.org>; Fri, 10 Jan 2025 20:20:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tWLUG-0006MX-Kp; Fri, 10 Jan 2025 15:20:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tWLUA-0006La-Hb
 for grub-devel@gnu.org; Fri, 10 Jan 2025 15:20:02 -0500
Received: from mail-vs1-xe2a.google.com ([2607:f8b0:4864:20::e2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tWLU8-0004Ai-3P
 for grub-devel@gnu.org; Fri, 10 Jan 2025 15:20:02 -0500
Received: by mail-vs1-xe2a.google.com with SMTP id
 ada2fe7eead31-4b1279ca1d2so807546137.3
 for <grub-devel@gnu.org>; Fri, 10 Jan 2025 12:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1736540397;
 x=1737145197; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=S4rKvlzMLLqEvd5wiOB413o2TblH5zHs3aQ6/2lk/WI=;
 b=EozQHLKqHZ/xL06Rd1TCwHn7ubA0xKzkzxCXLbGeblmi5UW1hjzy5iy0mq3C4Gh9fN
 kmyfQuBBfh2x2ncQ/5KL+wewAIaJvlcvT6U7YX1CBhsLJDgqSINRgjNc7aj1Zg11oS34
 AfI8Fj6Ln+XVD6JD3/+LLui7ZpDo9laZds1w0D5JhebbieeBRGCrkBEouKx4vGqYp4om
 WFmbUgcwbGQmWRhy79qVnlSrPi9aErnexvjSyaBQ6A+PSJ0ec4cvd/mMyh3XYA+G6KE6
 AAb2/GllPhDBPmcCKTeBYYrQ+lBYBzKwf6GHY2VQ5O1/uOMR+ATYSUr29tuPO7aWDnsI
 Q4KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736540397; x=1737145197;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=S4rKvlzMLLqEvd5wiOB413o2TblH5zHs3aQ6/2lk/WI=;
 b=iIclInPuFHLHuLVKBeY9COKoH5Sins5t3dlEazFHms1Z3Ms1F15ysHMnMM7STRFPAR
 Sei/99W+wFva7fooQonxHwB9IDFQF3HzqDbkUJftdofAzOFQngGO+092DFbPi5OYlLml
 RuWqeBH5trrilHqwvyDHAKtqLZ5YO86a+CCkjQdi8TurRDPHiKwHQJbuFtPttbdsLWKh
 p7wezE5QeBXuLszhOv+wyd9NujqV97hMbXLqToRQPtCepOG6xrn1phONp2kxoREoRzbx
 Lnpl47//ojReBuGPTfHzJb3ORR5oFSRCaLnVgWcK2X8zVUXfGb5IpRtkwMP3ZEdzJ3PX
 Px7g==
X-Gm-Message-State: AOJu0Yy3hSu1xsbAxBE+Q0Ou1NReyynTH1nMeQGyaThkrb9q7uRbfkSL
 AKZvNiEqrJcaQwYg7lmSISuQhJEftdV6oRhmIkSviiUjtWLmi6Oz0He9VrMmvvhlgh/6/CBF9++
 2Xg==
X-Gm-Gg: ASbGncvKq1yUUTbvVPB7SNq3WOVLfcjs+Eb7i8ODO7T/JSLBBlUbm8mMTC9rRxVM/P7
 gwlQIWjv+OjNhonCBB65kMrvgeLBesS1gTRNCXaSZvjXCgdxjFmBoHcD+U/NOOZEVQtPaNRGpa0
 928vTfL5JipUzCfcXSQDuBmZ8vxf6/42dNIOZV8s7/FAJRSlSYRnIpKuoi42z0VCdiwoBOis3g5
 wkrFPuvOu1TPyZ/9PC1Oi0+x23KsLIGczt061mTBFS1TWaa/1cDUKnZsfDzIxHEk4Yqc2Wk/b8b
 aw==
X-Google-Smtp-Source: AGHT+IHTS2ivY0hlub3Y1zr4o/cRUBDgwmYljBJHE4mh4IB9GvtECSKudpqs/TqYI4R8CWKiUNXVRw==
X-Received: by 2002:a05:6102:2b81:b0:4b2:48ef:3cf2 with SMTP id
 ada2fe7eead31-4b3d0fe7048mr12704626137.25.1736540396908; 
 Fri, 10 Jan 2025 12:19:56 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 ada2fe7eead31-4b6091da783sm2962672137.29.2025.01.10.12.19.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 10 Jan 2025 12:19:56 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Daniel Axtens <dja@axtens.net>, Gary Lin <glin@suse.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH] gitignore: Ignore generated files from libtasn
Date: Fri, 10 Jan 2025 14:19:41 -0600
Message-Id: <20250110201941.464756-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2a;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

VGhlIGNvbW1pdCA1MDQwNThlOCAoImxpYnRhc24xOiBDb21waWxlIGludG8gYXNuMSBtb2R1bGUi
KSBnZW5lcmF0ZXMgZmlsZXMKaW50byB0aGUgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViIGRp
cmVjdG9yeSBhbmQgY29tbWl0IDk5Y2RhNjc4CigiYXNuMV90ZXN0OiBUZXN0IG1vZHVsZSBmb3Ig
bGlidGFzbjEiKSBnZW5lcmF0ZXMgZmlsZXMgaW50byB0aGUKZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEv
dGVzdHMgZGlyZWN0b3J5LiBJZ25vcmUgdGhlc2UgZGlyZWN0b3JpZXMgYXMgdGhleQphcmUgbm90
IHVuZGVyIHJldmlzaW9uIGNvbnRyb2wuCgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8
ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIC5naXRpZ25vcmUgfCAyICsrCiAxIGZp
bGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvLmdpdGlnbm9yZSBiLy5n
aXRpZ25vcmUKaW5kZXggMjEwNWQ4N2M4YTljLi41MjRmMmU2ZDAwNzAgMTAwNjQ0Ci0tLSBhLy5n
aXRpZ25vcmUKKysrIGIvLmdpdGlnbm9yZQpAQCAtMTQxLDEwICsxNDEsMTIgQEAgd2lkdGhzcGVj
LmJpbgogL2dydWItY29yZS9rZXJuZWwuaW1nLmJpbgogL2dydWItY29yZS9saWIvZ251bGliCiAv
Z3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1YgorL2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1
YgogL2dydWItY29yZS9tb2RpbmZvLnNoCiAvZ3J1Yi1jb3JlL3JzX2RlY29kZXIuaAogL2dydWIt
Y29yZS9zeW1saXN0LmMKIC9ncnViLWNvcmUvc3ltbGlzdC5oCisvZ3J1Yi1jb3JlL3Rlc3RzL2Fz
bjEvdGVzdHMKIC9ncnViLWNvcmUvdHJpZ3RhYmxlcy5jCiAvZ3J1Yi1jb3JlL3VuaWRhdGEuYwog
L2dydWItZWRpdGVudgotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
