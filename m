Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 13464C3ABC9
	for <grub-devel@archiver.kernel.org>; Sun, 18 May 2025 08:00:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uGYwh-0008Fk-Gn; Sun, 18 May 2025 04:00:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uGYwS-000864-8v
 for grub-devel@gnu.org; Sun, 18 May 2025 04:00:18 -0400
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uGYwP-00077Z-RZ
 for grub-devel@gnu.org; Sun, 18 May 2025 04:00:15 -0400
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-30e57a37294so3029362a91.2
 for <grub-devel@gnu.org>; Sun, 18 May 2025 01:00:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747555211; x=1748160011; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=MlMlStf4o7Y5MsM8L2xp24UWHqz1RnIFo5SXgMYKvV8=;
 b=GumLNhfT3Vk6Ajdo+xZmQrpr6tTf/4i5us8P//4VV+DVvG1l5kYuFpOdaxkHNlJM2u
 7/k24hbK8DpNBcFS5IT3jM9DBH+0yjpinSJqlEPqNY5Vf5GbDnciU7cLJdTKBxpzCVEO
 x7sCTptQIqZY2z8+59vycHY8qv2jxVNLYLh9RbTSovca6glrAl2pexbDLgD6e55HI2Mk
 V1wVoILC/F/UCCUrOAg/8vznrB+1UMboV4v1V1usU4MtNDti9XcUzKqcWAhnERETqBAV
 YZnEIo5sGkM3LOYlTxdl9m8lDY9sbmjBA6w2GmxxPFXgM5ybznlePvrf6AX58TlvWrhX
 7tBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747555211; x=1748160011;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=MlMlStf4o7Y5MsM8L2xp24UWHqz1RnIFo5SXgMYKvV8=;
 b=BSxWpchE3dtM544zDQ6EWqOd4Vnt1rpw24hHHYNTv/AGeSF6nhTXmnOdI6RARKWqa6
 xXFlm0mSm9paTzA8Ei4KXQJeJIhEg6f9QaNG6yxu6RZHyL2PqkLKTayF6IGJZ4XkMkDC
 KiPIxHffSzFQxSYg4VR0Dg1XKvi3UN7lltarba0YguwpZ3fwFatUaBY/wH6gRlCFUQui
 iROTbXvSogVYCSFcJ8f9r/sSylOv/++glYfKiYjY717hf8sJ7aRJjczmwcTmEPg7g406
 6NKIN77P+gYXC5HQifYEfT9fuDDM7xbb2KgCRJqXAQQNwhDsdi+5ebU14hvL9+WEILA3
 LzcQ==
X-Gm-Message-State: AOJu0YxRb2KbNYS8XJA6QhuFM01ZUB9U+cO35/BO0sv0gmNlcsf0Xbm1
 joQJ+kMa0BKHdn5iVLCaQbgf1mqty4Tp2utKhiA4rKL18e9tSDJFeh1b1f0vQw==
X-Gm-Gg: ASbGncsRRwJFWS0NgRH1IKHyWJy8f9Yjwy5tXnQgk6hSTItNO9BdVdb+BSFnBp2bQKO
 BOSy4JgEGFQpUY95OG4Xzue0/R4T5zkNp9oyyAtGTv67vcTr15cPvuvITfkHBn9QFW4KPUZq6k9
 jvmCv588PZu/lUIyYMN997NJ9icNBHweqG7ie+RwLadU9Txg1TkhldA7/WSaC31wHx3YNjgqULW
 Br2uakPUJzBSPQbehMN/ZoeC00kBbDhIuX2argbIC7n3OhV0SofGykY6mj4B1dN02C3J7o5pQkC
 PX/843YYMm38F77BNnKMqnUKgfXk11LPBZV41d0DNT0uF63A6lHuh01xug3jLyFQpwMtvD5eHaM
 Wtrvvgx9L
X-Google-Smtp-Source: AGHT+IGzT7/awSlhSccT8UFxDFWTKOMXvHvP6LYLIQgfR1eBysTL0F+MfFxEBhkAHg/1tTmT9Q2Gow==
X-Received: by 2002:a17:902:ec89:b0:224:93e:b5d7 with SMTP id
 d9443c01a7336-231de370eb9mr117230185ad.34.1747555211028; 
 Sun, 18 May 2025 01:00:11 -0700 (PDT)
Received: from f42.lvn.broadcom.net ([192.19.161.250])
 by smtp.googlemail.com with ESMTPSA id
 d9443c01a7336-231d4eba4bcsm40158865ad.182.2025.05.18.01.00.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 18 May 2025 01:00:10 -0700 (PDT)
From: Shreenidhi Shedi <yesshedi@gmail.com>
To: grub-devel@gnu.org
Cc: yesshedi@gmail.com, alexey.makhalov@broadcom.com, daniel.kiper@oracle.com
Subject: [PATCH v1 0/2] Fix cfg file parsing and command line parsing
Date: Sun, 18 May 2025 13:21:19 +0530
Message-ID: <20250518075121.76584-1-yesshedi@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=yesshedi@gmail.com; helo=mail-pj1-x102c.google.com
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

SGkgR1JVQiBEZXZlbG9wZXJzLAoKVGhpcyBwYXRjaCBzZXJpZXMgY29udGFpbnMgdHdvIGZpeGVz
IHRvIGltcHJvdmUgaG93IEdSVUIgaGFuZGxlcwplbnZpcm9ubWVudCBmaWxlcyBhbmQgY29uc3Ry
dWN0cyB0aGUga2VybmVsIGNvbW1hbmQgbGluZSwgdGhlc2UgaXNzdWVzCndlcmUgcmVwb3J0ZWQg
YnkgUGhvdG9uT1MgY3VzdG9tZXJzLgoKVGhlIGZpcnN0IHBhdGNoIGVuc3VyZXMgdGhhdCBlbXB0
eSBsaW5lcyBpbiBlbnZpcm9ubWVudCBmaWxlcyBhcmUKc2tpcHBlZCBkdXJpbmcgcGFyc2luZy4K
ClRoZSBzZWNvbmQgcGF0Y2ggcmVtb3ZlcyB1bm5lY2Vzc2FyeSBlc2NhcGluZyBvZiBxdW90ZXMg
aW4gdGhlCmNvbnN0cnVjdGVkIGNvbW1hbmQgbGluZSwgYXMgdGhlIExpbnV4IGtlcm5lbCBkb2Vz
IG5vdCBzdXBwb3J0IGVzY2FwZWQKcXVvdGVzLgoKVGhhbmtzIGZvciB5b3VyIHRpbWUgYW5kIGNv
bnNpZGVyYXRpb24uCgp2MCBjaGFuZ2VzOgotIEluaXRpYWwgcmV2aXNpb24uCi0gaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjUtMDUvbXNnMDAwODUuaHRt
bAoKdjEgY2hhbmdlczoKLSBBZGRlZCBjb3ZlciBsZXRlcgotIEltcHJvdmVkIGNvbW1pdCBtZXNz
YWdlIGFzIHN1Z2dlc3RlZCBieSBEYW5pZWwgS2lwZXIKCi0tClNocmVlbmlkaGkgU2hlZGkKCi0t
CjIuNDkuMAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
