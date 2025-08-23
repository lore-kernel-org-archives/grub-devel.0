Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5FD33CA0EE4
	for <grub-devel@archiver.kernel.org>; Sat, 23 Aug 2025 23:10:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upxMZ-0001ZW-Uq; Sat, 23 Aug 2025 19:09:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upxMX-0001Yu-He
 for grub-devel@gnu.org; Sat, 23 Aug 2025 19:09:29 -0400
Received: from mail-il1-x133.google.com ([2607:f8b0:4864:20::133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upxMV-0000KN-TC
 for grub-devel@gnu.org; Sat, 23 Aug 2025 19:09:29 -0400
Received: by mail-il1-x133.google.com with SMTP id
 e9e14a558f8ab-3e66937e452so14758565ab.0
 for <grub-devel@gnu.org>; Sat, 23 Aug 2025 16:09:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755990566; x=1756595366; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=Wpb5MdelA8TWVqdg2yf4j0P6FoIH7FAcEaV9z6eI6ME=;
 b=fvWMKHlyhrFOJO7h7sNC2d/t/+bd0/Tv6VhFMIHRWEthGA/HWR8ZhoBKpCdCdvy/ZE
 tppZbXxrMas3tQeswmqhkHGRj8jlQ0goGBWG5vkMpxPFMrF2Def1lWEL8ntOdRpVz/ul
 dz1bev4e2p5fOSXEbhs4XibJH2HJWbj/UAX+o7flSiYO9rYLx6E97wWbOg6wnVtoMogy
 VPNaJp6u/aQJrxpsTrzPHtn6xe4WRmr184fvkLW1efKoMR6YLW2poczozNrEmxD7yYGG
 KQtR03cfRYigCeExcimeyMQCXawXPr9O7lkohF8opIuz0aaox2dOWLooIW+HiVYLtiWA
 /qEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755990566; x=1756595366;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Wpb5MdelA8TWVqdg2yf4j0P6FoIH7FAcEaV9z6eI6ME=;
 b=Cq9mWdol0fFZeIJ/iTuus7884xWxLeWqGHtZ/SDucbrH1uxuFeIxMc+hVf6byELHds
 zCAea7hlEEcjPRUxs/DrbB1dW5sZvi1ZC8Cw3Pu+sKLSEIfNwZGBs7BEFwhVpTQyvC4h
 VyO5fGP0u31IPcR40hhhUckJwagM/xq9EPNX8U57vvS4grHLqtJoJX5Q/vOwuGyzE7Es
 M6QhCRnRcy5+jPzge2cBzD3c+h94SSZNStCgxDsuRy+Qw2S9ace1zGAUAA0ck7z2TaGQ
 kKQz5Oaxakdh8TczaP6amPMT9VSgK4ZqoLugYEEfuAsvIg2Ss2B7C2TBRAgIYqlpIFHL
 8ulQ==
X-Gm-Message-State: AOJu0Yy5BJkRx45WWjQkg7TkiyzR4Er4bZsSj17VkNsjkFrMbrl143iA
 uYMpC7bV7bMWey15aEg7MxUBoqjoixfVbEeGo5cN45FXzvMg3YZ43hVqe1LmnEOk
X-Gm-Gg: ASbGncu6XP85Q7lV4npIU3oaYzBdMBSE8oDbK2Tbnqd7XbiYWTAb51jZsfj0GrzoL/b
 rr+eJel2/7vww/C8SXss5i0exr9CEHpjVo0qT1Rp0tH1uhwIySI8UL+LSxnj/EpHvG8whAh25wh
 MmelwJ2ICkDF8SBBVLdWigmZym4RPtyfVygl+MOQde3+vTtxDh6ufFIYId0gA3elcexSCgl7bkK
 StgKpMKt3DaZU4drsDvYzTO0cU5rkzfzm+NKu6p+TcDHVRiH9Ji2OsqLE+Mg40QLyPkojB/ebCd
 0pl88zezfBgAqa2JotXpaUM3dZUFKp0G0bG7AnLSdGWvB0igKTlBfmT3FmQ8vQu/KKkk1XZLwO5
 qV2tHcUXtrEuFTVVfpF+IjNak0HZ1802WApbxpZE7F45yMV7ZW9/jNKOhC/vuaNdnr/wiby0l79
 QjyL+sDXVKTGKmH8uI55q3Vw4rBA==
X-Google-Smtp-Source: AGHT+IGWIzaqCXfGbWdMtw3125647h75fcJWev84Ylhonm4LRP4m8NXBvGkTaXGbQnPav9I5ywLD6A==
X-Received: by 2002:a05:6e02:17cc:b0:3e5:57f3:abfe with SMTP id
 e9e14a558f8ab-3e921770983mr120662095ab.12.1755990565991; 
 Sat, 23 Aug 2025 16:09:25 -0700 (PDT)
Received: from e039302dk.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3ea4ea35fe0sm23790945ab.37.2025.08.23.16.09.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 23 Aug 2025 16:09:24 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/2] Document grub-protect Dependency and Cleanup
Date: Sat, 23 Aug 2025 18:09:16 -0500
Message-ID: <20250823230918.157344-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.47.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::133;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x133.google.com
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

VXBkYXRlIHRoZSBJTlNUQUxMIGZpbGUgdG8gbm90ZSB0aGF0IExpYnRhc24xIChhbmQgcHJvdmlk
ZSBuYW1lIG9mCnRoZSBuZWVkZWQgcGFja2FnZSBvbiBEZWJpYW4pIHRvIGJ1aWxkIGdydWItcHJv
dGVjdC4gQWxzbyBjbGVhbnVwCnRoZSBCVUdTIGZpbGUgdG8ganVzdCBwb2ludCB0byB0aGUgYnVn
IHRyYWNraW5nIHN5c3RlbS4KCkFuZHJldyBIYW1pbHRvbiAoMik6CiAgSU5TVEFMTDogRG9jdW1l
bnQgTGlidGFzbjEgTmVlZGVkIGZvciBncnViLXByb3RlY3QKICBCVUdTOiBVcGRhdGUgdG8gUG9p
bnQgdG8gQnVnIFRyYWNraW5nIFN5c3RlbQoKIEJVR1MgICAgfCA4ICsrLS0tLS0tCiBJTlNUQUxM
IHwgNCArKysrCiAyIGZpbGVzIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMo
LSkKCi0tIAoyLjQ3LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
