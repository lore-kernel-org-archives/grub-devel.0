Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mRMuM-0005dh-Kl
	for mharc-grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59256)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mRMuL-0005a7-2m
 for grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:37 -0400
Received: from mail-io1-xd2e.google.com ([2607:f8b0:4864:20::d2e]:41974)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mRMuJ-0005qt-H2
 for grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:36 -0400
Received: by mail-io1-xd2e.google.com with SMTP id j18so14051682ioj.8
 for <grub-devel@gnu.org>; Fri, 17 Sep 2021 16:04:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=GpwmvK475uaocbrVLCdrSPaDOyleWVC2JGwqkwOkhjA=;
 b=xGmaybasJDYVd35q2YCGX0F9fGhNdePuOrklFoZ5oqQQ7zfb6wgH3L0cG30uoswxTi
 kEgH/gRdU5bxgKr9QluhFi6QUNQ2SbnY5b4o/axcj85JE2jZ2GKgi2dbAa5z1x85vgCs
 6UYRa3zJdAdofWT/z2FCwqdTYLqL6xuTeOkSEuOMRXMdzMNub40eWTlRf+ZCa1WzJiHp
 RwdN0+YIEKi2IBGMoApu3isMPviGubRAXGJPxPT/oGz0TzwawH0h95TqNrhrkG1p/o1U
 ALYXni6gCOy0MJJR9ggw+i6PntbFFp6MvdMhUY21b8yc7OTRPSnAqznF+nZq85F9snj6
 EE/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=GpwmvK475uaocbrVLCdrSPaDOyleWVC2JGwqkwOkhjA=;
 b=qbViz6Qyq1Ev+dm+xOVujvGbRohiJZLuLDMRGhWHDzcNI2tpyem534lsM3+Lq0enRN
 e1iWevmNekhNsa+FqF93COeU80cTPM8oTobpCTN08UtmxTNF9a6QS43Yu3ZNhIr6F5J4
 10Ud5UMiWwqzrl2CliT2jzQLQYrsWUzduBSj+TbLAsXvoO8kxQF2uflbwWVL+3VybYVo
 C66vx2JH30lJEaVX1B+GIvpWU3eii+q0fkLKnj7mz/Glf3W2eTzkIsrhWOgSwh5YZm2b
 VpQplHHchAfcFiv7nT+YsdkYtzGpfHvFG4hay/icg09Jb+QGA8N2N6AwQdmX/ZZlZhmw
 Lvow==
X-Gm-Message-State: AOAM533Fw+jpoyd2vIRUe+BabmpfFm/FIZHuR8qLNzG0sXNjJbhO/ewq
 0iZND/zDBL/W5NkvnonAbLCYqCQNJee6o/Uv
X-Google-Smtp-Source: ABdhPJz1FU/nJQ7j62iEaDaTKvI6eUelAHtwJIANU757fyVQQIXixtdSQ/yJ4CgmuTTmkj19FEFfSA==
X-Received: by 2002:a05:6638:2257:: with SMTP id
 m23mr10838044jas.137.1631919874422; 
 Fri, 17 Sep 2021 16:04:34 -0700 (PDT)
Received: from localhost.localdomain ([2806:103e:1d:2421:9e05:7c55:51:e84b])
 by smtp.gmail.com with ESMTPSA id s7sm4218127ioc.42.2021.09.17.16.04.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Sep 2021 16:04:34 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 04/10] tests: mkfs.btrfs now supports only 4k sector sizes and
 above
Date: Fri, 17 Sep 2021 23:03:58 +0000
Message-Id: <20210917230404.1587915-5-development@efficientek.com>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20210917230404.1587915-1-development@efficientek.com>
References: <20210917230404.1587915-1-development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2e;
 envelope-from=development@efficientek.com; helo=mail-io1-xd2e.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 17 Sep 2021 23:04:37 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-fs-tester.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
index ab58a96c8..f4d9f161b 100644
--- a/tests/util/grub-fs-tester.in
+++ b/tests/util/grub-fs-tester.in
@@ -59,7 +59,7 @@ case x"$fs" in
 	MINLOGSECSIZE=8
 	MAXLOGSECSIZE=12;;
     xbtrfs*)
-	MINLOGSECSIZE=8
+	MINLOGSECSIZE=12
 	    #  OS LIMITATION: It could go up to 32768 but Linux rejects sector sizes > 4096
 	MAXLOGSECSIZE=12;;
     xxfs)
-- 
2.32.0


