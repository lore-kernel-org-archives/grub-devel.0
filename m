Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pUXNw-0001uf-PX
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2023 13:29:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pUXNv-0001u1-3b
 for grub-devel@gnu.org; Tue, 21 Feb 2023 13:29:03 -0500
Received: from mail-qt1-x82e.google.com ([2607:f8b0:4864:20::82e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pUXNt-00049o-Ai
 for grub-devel@gnu.org; Tue, 21 Feb 2023 13:29:02 -0500
Received: by mail-qt1-x82e.google.com with SMTP id h16so5088787qta.8
 for <grub-devel@gnu.org>; Tue, 21 Feb 2023 10:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=r4FX4P4sxAYdrC4RU6n9gP6EoNaIowQF0aD3yH29C78=;
 b=iqAJM5bJyJaU4EOdI5oKVfeUQtJAqdJ5shKS/3yvSnpStDtbzlCtlTfmsaAkwSBoAh
 6Kh2DR3xZ4Cjp/nKccAZKETQluDdPfJ6QramClig+s7pmOKIlyavmzp81nrC7z42ncB9
 12LLh5RUghd/bc+qIAG7V0PXtzGtnFIEqA60vFsJLfS7C2SQi1bMe2D1OG4WVznmMiSW
 cK3HqA6XqcqogEjDf3K1+6d4+Bjxpg4yjI0u8wdWKZ2AvFpbWk4VFqizh6D+/oJVwUE/
 WGRfo5lsjTboyVsVWHGLSTcRRpAB0UdMGqBEdwxW/zRddJW7iZoZbu/bmQ/LtB4VOXne
 Od5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=r4FX4P4sxAYdrC4RU6n9gP6EoNaIowQF0aD3yH29C78=;
 b=x+tUzD5GCPSaG1a/3/NwA7BvDXLx2MAywrjLodt1+pznQ+XC7Sa8mkL7+y7hNmeS6s
 g9cFfgvFbquBorL9KT9ytUcSyb401P29Xf4jeibg+4oSSd0wz9qlRGeET4v+GIYL/Rg6
 VArr0iBIBd+VgI+JElL4LmXJw78XGHPMoh+0aTHwRRjXOjfC11C42+5Ijs3q2yueLqAk
 d+ejxwS35Nkxv66DC+fg2hp8Xk3BEvyDE+C5tdCk5dVvHB8gKmaJiqa1Mv+ptplSA1l9
 hvknRkIOjkZupbkEH0wRWbGVG1C/DPBeHFSBHdebTsbYd9JyvtOia/KjqHEtHGsTfZ44
 x36Q==
X-Gm-Message-State: AO0yUKU1JhVgYu6bZ4KMCeQolNaG+iGl5pitgPT+JNSRRZV2EX5e3NHX
 ioYUp06fANfR8e6wd6O4FADGHTO6p82uT4l1
X-Google-Smtp-Source: AK7set9mlyXqHLsrF5YccdRg4P9xKnW4Jr3HhtoBJrOQ8NNu+r8DYvwYOdBXr+CCm7G8HMIlKVOtJw==
X-Received: by 2002:ac8:5f93:0:b0:3b9:2b0:5e7e with SMTP id
 j19-20020ac85f93000000b003b902b05e7emr22880848qta.27.1677004139725; 
 Tue, 21 Feb 2023 10:28:59 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 h5-20020ac85045000000b003bd1a464346sm9339118qtm.9.2023.02.21.10.28.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 21 Feb 2023 10:28:58 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/3] GDB script fixes
Date: Tue, 21 Feb 2023 12:28:45 -0600
Message-Id: <cover.1677003806.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82e;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82e.google.com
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
X-List-Received-Date: Tue, 21 Feb 2023 18:29:03 -0000

This series is the first 3 patches of the previous series "GDB script fixes
and improvements", which I think it better to break into separate logical
series. These are (most of) the fixes from that that series that stand alone.

Glenn

Glenn Washburn (3):
  gdb: Fix redirection issue in dump_module_sections
  gdb: Prevent wrapping when writing to .segments.tmp
  gdb: If no modules have been loaded, do not try to load module symbols

 grub-core/gdb_grub.in | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

-- 
2.34.1


