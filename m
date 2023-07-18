Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qLtVH-0003UJ-3n
	for mharc-grub-devel@gnu.org; Tue, 18 Jul 2023 18:49:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchl.grzlk@gmail.com>)
 id 1qLtVF-0003Ra-H0
 for grub-devel@gnu.org; Tue, 18 Jul 2023 18:49:09 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchl.grzlk@gmail.com>)
 id 1qLtVD-00050p-HA
 for grub-devel@gnu.org; Tue, 18 Jul 2023 18:49:08 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-2b74fa5e7d7so97762591fa.2
 for <grub-devel@gnu.org>; Tue, 18 Jul 2023 15:49:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1689720544; x=1692312544;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=SezwgMQwDxJBcJs9D7G/21bZ4mo9hxjp+jxhv4/JL/4=;
 b=ni0/y3VC3iLwCTUglX7rBtfM9vNOq/BRVefcfYz94Fghnv++nGcuwF5yOrP/tkuiaK
 DP45dF2b9VOOD43qCu/8ZOT/zrFGr5OMbdQoWMTh9MY8ytcFD7uNCPGD0VDkm+QFhREz
 PcpsLW4Ku1bG+B/PInvAkkFZSFBz9O0lefBP6wwGLl2xVDnzxCp7EGL1vPKTiXyPNV+Q
 FIezhSTkWlHgNc0H7SzwTGyfbNrsE2A8fP8wI2kptqHIxb43uY6gB9FxGJpvj9NWO6tN
 f+cneMGDbYqFT3Wyokhg6kttBDRQMJOs4Soj6Vlmi3VSHUFcwjmjJq3T0QqNqLAojJsm
 tzfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689720544; x=1692312544;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=SezwgMQwDxJBcJs9D7G/21bZ4mo9hxjp+jxhv4/JL/4=;
 b=d8EnBs/5/up+WwLc8lBaGAid+lJ1oENyPA+lso5ULhQ6yHb16o6E+Y63aUkfuVWkHl
 tQ59VIeMDvJnu30uST5EeHi21RU797xs5lwOUaj6Ye2ecHojhvwzvklrhw+5qiQZL185
 uZ0N/7SH7sOiNo3xSrc9FlsHi6dMKk7kStfvr7KQudlo8Dq78YHX8WeMPRtXIhDKJlq/
 X+5v5oQuwKtaIIAHNhzxYX0ZPLd0nMqZ7PCXl6SoCMrWlC0QOR5/MesTiq1m/v1Gw0td
 +fm2G+O0EcB4Q6oO89be2SfesJ5qRe82BVn8688o5HBrDTi6Lj06Y42l3bZpwxUyKE6b
 UzsA==
X-Gm-Message-State: ABy/qLZyyuMiHhgzkzHLQNw1bdf2IBcknRRRIWgGP7zx7y0tSHltY72J
 00zbvpgIpMgl4jzQObFAeDoLOhRJmW4=
X-Google-Smtp-Source: APBJJlHE8TmwAIMHKJatnN3DTxOeGKAi57qySRMOmVUnJsB3SjlzcOVWOfYZZCDvMbFdDsG5anPfyQ==
X-Received: by 2002:a2e:84d7:0:b0:2b4:75f0:b9e9 with SMTP id
 q23-20020a2e84d7000000b002b475f0b9e9mr11781022ljh.10.1689720544395; 
 Tue, 18 Jul 2023 15:49:04 -0700 (PDT)
Received: from fedora.36.pl (89-73-114-122.dynamic.chello.pl. [89.73.114.122])
 by smtp.gmail.com with ESMTPSA id
 e1-20020a2e8ec1000000b002b6e7276ab7sm712967ljl.93.2023.07.18.15.49.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 18 Jul 2023 15:49:04 -0700 (PDT)
From: =?UTF-8?q?Micha=C5=82=20Grzelak?= <mchl.grzlk@gmail.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
 =?UTF-8?q?Micha=C5=82=20Grzelak?= <mchl.grzlk@gmail.com>
Subject: [PATCH 0/1] configure.ac: Fix SDL2 typo by referencing value
Date: Wed, 19 Jul 2023 00:48:20 +0200
Message-Id: <20230718224821.9928-1-mchl.grzlk@gmail.com>
X-Mailer: git-send-email 2.37.3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=mchl.grzlk@gmail.com; helo=mail-lj1-x232.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HK_RANDOM_ENVFROM=0.001, HK_RANDOM_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 18 Jul 2023 22:49:09 -0000

Hi all,

Today I have found out that my previous commit b9b9705fb (configure.ac:
Fix typo by adding missing $) was incomplete, and I missed that the same
typo occurs when configuring SDL2 with variable enable_grub_emu_sdl2.
Since previous patch has already been upstreamed and thus those two
patches cannot be squashed, this patch fixes the issue with SDL2.

Best regards,
Michał

Michał Grzelak (1):
  configure.ac: Fix SDL2 typo by referencing value

 configure.ac | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

-- 
2.37.3


