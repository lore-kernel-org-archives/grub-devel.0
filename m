Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qJ3dV-0001db-Rz
	for mharc-grub-devel@gnu.org; Mon, 10 Jul 2023 23:01:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qJ3dR-0001cO-M1
 for grub-devel@gnu.org; Mon, 10 Jul 2023 23:01:55 -0400
Received: from mail-ua1-x934.google.com ([2607:f8b0:4864:20::934])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qJ3dO-0006QB-66
 for grub-devel@gnu.org; Mon, 10 Jul 2023 23:01:52 -0400
Received: by mail-ua1-x934.google.com with SMTP id
 a1e0cc1a2514c-794af22ed66so1763043241.1
 for <grub-devel@gnu.org>; Mon, 10 Jul 2023 20:01:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1689044508;
 x=1691636508; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=LBT4SkFAUz+vFFfMwdM7952B/YIGfq6UaxlOGWnQ1Uw=;
 b=c4ccHYwfMnohOkHPC3V9LumEOOHwuIIpoJr2KxfRp+XFQZrtLrupQWZc307KnK2eIX
 rLaVPhXV0GCqI8bXcWWho51ng983nLM2Q0x+3j/WkOb7wgtCD6WU99ChYnVSypn4oZTy
 trnJa9AqqSIeCy3bopE02AYbmU90myhBUIq5V0wJXOZeV3lmVUX/0kv9P8xyu7LXhc8o
 rZlmMFixfl85sdkwQYj3Alp0+1S/kbE7DmvO2kX9llOlkNKXiae3qGd417FQs8+BKMtl
 94defGhPkDJFr5wAsqPxW4cBpU1cksPSiXogQd110Lc9eU59aPNGvK3C43+U+RuMqfvX
 s5yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689044508; x=1691636508;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=LBT4SkFAUz+vFFfMwdM7952B/YIGfq6UaxlOGWnQ1Uw=;
 b=SYNKHT2lvAP3XirpWkpqkfFdN6BOdPaBz339fuV0I6p6Npru9WYMyMgeP6630cwFgr
 jKPKgL7yjxy0YkchugT8Vrmdn6XtBItyBtcNqAAOeNzrFHV4YRTnKhZWrAzG29alC5/Q
 Q0nXBZVayMeIuft4v8+c8ncZjLa7p1fbjt+BIHyPq+I8FX0EfJI6Glq3TlwyGEcRPq8Z
 /rnLJBwXENmMTHujMS10u5YevEvbwpaaVS7ua77N93mDFd+/2VTWA6y8PmRT97eeYBNb
 HhMFXLSPey5dgkiRqMqbtJTWFXGOnYe+E84Zcweq42jEbS4BouSU9/3O+6uZbfb8jYlk
 UypA==
X-Gm-Message-State: ABy/qLZnQWg4Kxl4OiwpSjRv9hTfkStPerfTsGvP4I2pk1hMuj2MclQw
 0QAXcuPmAR8oAJiP8+r7nZFwyPL4jsE3M0x3KO8=
X-Google-Smtp-Source: APBJJlGwzbu3ps2g9mIoSsszqSHzf0HXUQTBO80WoF9lKstvJZ9z+eTz4j7TTrjeDnPsXt+bizM54A==
X-Received: by 2002:a67:fb0f:0:b0:440:a760:dc9d with SMTP id
 d15-20020a67fb0f000000b00440a760dc9dmr7448683vsr.16.1689044508329; 
 Mon, 10 Jul 2023 20:01:48 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 w21-20020ab055d5000000b00789a6c15851sm114480uaa.13.2023.07.10.20.01.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Jul 2023 20:01:47 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/4] More grub shell debugging
Date: Mon, 10 Jul 2023 22:01:15 -0500
Message-Id: <cover.1689044372.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::934;
 envelope-from=development@efficientek.com; helo=mail-ua1-x934.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 11 Jul 2023 03:01:56 -0000

These are fairly trivial patches making it easier to turn on debugging
when running tests.

Glenn

Glenn Washburn (4):
  grub-shell: Add --verbose to mkrescue when $debug is greater than 2
  grub-shell: Allow setting default timeout via
    GRUB_SHELL_DEFAULT_TIMEOUT envvar
  grub-shell: Allow setting the value of debug regardless of its
    previous state
  tests/util/grub-shell-luks-tester: Allow GRUB_SHELL_LUKS_DEFAULT_DEBUG
    and GRUB_TEST_DEFAULT_DEBUG to specify the debug level to grub-shell

 tests/util/grub-shell-luks-tester.in | 4 +++-
 tests/util/grub-shell.in             | 8 ++++++--
 2 files changed, 9 insertions(+), 3 deletions(-)

-- 
2.34.1


