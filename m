Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mIPlp-000161-O0
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2021 02:18:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47364)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <3QY8kYQcKCgIocumtc0iqqing.eqoitwd-fgxgnipw.qti@flex--maskray.bounces.google.com>)
 id 1mIPln-00015k-Rt
 for grub-devel@gnu.org; Tue, 24 Aug 2021 02:18:47 -0400
Received: from mail-yb1-xb49.google.com ([2607:f8b0:4864:20::b49]:40682)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from
 <3QY8kYQcKCgIocumtc0iqqing.eqoitwd-fgxgnipw.qti@flex--maskray.bounces.google.com>)
 id 1mIPlk-00034A-5W
 for grub-devel@gnu.org; Tue, 24 Aug 2021 02:18:47 -0400
Received: by mail-yb1-xb49.google.com with SMTP id
 83-20020a251956000000b0059948f541cbso6073298ybz.7
 for <grub-devel@gnu.org>; Mon, 23 Aug 2021 23:18:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
 h=date:message-id:mime-version:subject:from:to:cc;
 bh=DSV5nnpDDnEIPOp/BfO6o39ND+viIVTknp4cI6wRgw4=;
 b=QbCLjpvx74gGPC7ShC3hftr5OcTU+327W2ZnyYZkuZt0wiM0WQD2L14EkQuFYqnfiY
 VLbrxJrSNSWc+4MSD8QEl84ySpt1FCJn7bGFz3Y+4DKX4hJ74QkiQu8YaPcVSmCFDTvy
 tceslF3Iry0iq1S89fYUAgVOcytTRs+fsujbXd6z+ef+IZHsm4jhXobpiySWm7Hldwzt
 fTGVMJb6ClScWzVT3nhPKIIn3DHM9s5GDfh+wEUzN+rAgjlxbprU94+zqCNaiP4QNJhi
 Oyls8OvIprzXSw9RKvCNi28QMoGDMasfbhm9BB1ksZojg2Byob7l1CdRYxHHDrL2/4o6
 6KFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:message-id:mime-version:subject:from:to:cc;
 bh=DSV5nnpDDnEIPOp/BfO6o39ND+viIVTknp4cI6wRgw4=;
 b=RRmswzgRAXMi/+DRgGCUhcnOaR6Wj1nT/YXG45zMDelxBcWwdvbqEK4xBdyCfMUsWw
 j9hlGKc8a4/bFlT2RGkuMmXvxiCtvCk82PcHetG4r+8BV0FPyYXm5BR8ZL28XzyONZQL
 C0nVT7IbtWlYWg8rNEuV5zSfv+BO+839xJKsnK3eISz3LSKlS2Ede4FaV09E+X1vDeQQ
 q/EceC5DtHdk4NVFSi9kYMi4X9UeHq7VyzJgxkpYit4jthgVJkHjrTNKqwScy4nXki2f
 fOyt1t51LTltZfIslfGwyShR6ZatpvV5qIVyNpkz8aKcr9k3FkgC94qPJBfMkSvlGhEF
 XdAQ==
X-Gm-Message-State: AOAM533xPeFI5T1/fsZTCCufBLaRWl16WvyJlahoRoRzVLFzf6KYhOAi
 U7JBhI8iNvi/L5M69XyOSu5IaSCNU/dlSghyPw2+xFaBey4+K0hMPAkSXL9fjJx6agzZakaR4PK
 pJanyz3gR/JCD+ZuLxhoKJJrkc3MRK8sBOp8z41yS1+YKX8DI4zeZVBsqiS4=
X-Google-Smtp-Source: ABdhPJzxjYMRUOxXvoBqr4cWRvnnhZ7ZotzWxky5wXia5dg7MjSf/mjv305FrlqBhPLkLH57IhKnxcxG3nng
X-Received: from maskray1.svl.corp.google.com
 ([2620:15c:2ce:200:196f:5297:b0e8:1313])
 (user=maskray job=sendgmr) by 2002:a25:d989:: with SMTP id
 q131mr7828579ybg.500.1629785921841; Mon, 23 Aug 2021 23:18:41 -0700 (PDT)
Date: Mon, 23 Aug 2021 23:18:36 -0700
Message-Id: <20210824061838.3569412-1-maskray@google.com>
Mime-Version: 1.0
Subject: [PATCH 0/2] configure: Remove -malign-* and fix Clang 14 breakage
From: Fangrui Song <maskray@google.com>
To: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>, 
 Alex Burmashev <alexander.burmashev@oracle.com>, 
 "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: Fangrui Song <maskray@google.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b49;
 envelope-from=3QY8kYQcKCgIocumtc0iqqing.eqoitwd-fgxgnipw.qti@flex--maskray.bounces.google.com;
 helo=mail-yb1-xb49.google.com
X-Spam_score_int: -95
X-Spam_score: -9.6
X-Spam_bar: ---------
X-Spam_report: (-9.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 USER_IN_DEF_DKIM_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 24 Aug 2021 06:18:48 -0000

This replaces
https://lists.gnu.org/archive/html/grub-devel/2021-08/threads.html
("[PATCH v2] configure: Check -falign-jumps=1 -falign-functions=1 beside -")

Fangrui Song (2):
  configure: Remove obsoleted -malign-{jumps,loops,functions}
  configure: Check -falign-jumps=1 -falign-functions=1 beside
    -falign-loops=1

 configure.ac | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

-- 
2.33.0.rc2.250.ged5fa647cd-goog


