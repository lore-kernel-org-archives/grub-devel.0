Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1npYfH-0001YK-HW
	for mharc-grub-devel@gnu.org; Fri, 13 May 2022 13:01:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39756)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npYfF-0001WL-AY
 for grub-devel@gnu.org; Fri, 13 May 2022 13:01:17 -0400
Received: from mail-vs1-xe2f.google.com ([2607:f8b0:4864:20::e2f]:36452)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npYfD-0004ve-OZ
 for grub-devel@gnu.org; Fri, 13 May 2022 13:01:17 -0400
Received: by mail-vs1-xe2f.google.com with SMTP id a127so9029470vsa.3
 for <grub-devel@gnu.org>; Fri, 13 May 2022 10:01:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=IjyaNbl/hpeAwQVJeN1KZsQPvpjqr2mljKKePB4FzX8=;
 b=xaoYM+MlKSKtrJWrpYOjgVsj1HF8Zrt+oabL1L/WQqXvqJMYkHOKeU8YYdfm+F2UYQ
 dn3puPvV7Z77iHL5rECPtHWOHH8b3nzFDCU/FIvpL4ATcE1sqffcpWMhZpVqHCSvZsrq
 D62ZtwL6fSNjdiEWnexxb8qiQqVn6OP+wNqn5sHm39Bx5ysQP5qiTtcpioLJ9uFMv+9v
 3Z2i6g+CXhrczLBKVfYZdgHlLO8gDkup1IbdnRvC6Gpz8befbgbEOspGSbqigbDMBZLs
 z9x9Zb0BwtcjTmIBmGkV8RNqM0YY2Mq3389oJVBezVT3etB0uuAY+Ag/Z1siU8Q2x13A
 EKMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=IjyaNbl/hpeAwQVJeN1KZsQPvpjqr2mljKKePB4FzX8=;
 b=P8SHjEcTrTZ6roRYRGIdjdJSslvWguioT6wOX5Zna7QG5Z/htOHVoWM6IB5sAr7Ylb
 TmihgXjl8eFRTSk56RjD+gGFPZtseBNdsMeSI5SrDXuPBOWx3mnDK42R2gk4zUctgpUA
 j3VNjZrOntjpT9Ke4aKdDZnC7NDyPuLXy9G5dm8MAxeK5ClL0hxa8POvOcFmuR0724+J
 Czv1gxMzNdPLi4d6kVNLUH1sqa0C12kch+emLYc8DcW+DduSh3R/lhdoKue8CxAP1VY1
 4Ys78mBC2JgeOZLAMHOfMWnlAb2b/NW+cRmHqDPCfoR/KoYfcDi7DisESDP9pGmnKNjv
 Hr3A==
X-Gm-Message-State: AOAM5336OCH1X02M97hz9ntJzwznlPq9ECS5JYhU882dI976lMYfjft6
 /zuzE2/QP73cvYsBeFxWyNXvRZuI2iMGBrcU
X-Google-Smtp-Source: ABdhPJw93461D5Q/TkM12Kvk0EPkWoSahXXsk2qJa+t2AmlI/Bee4/fzOU1pFVuDmAQo4U+h7RlXng==
X-Received: by 2002:a67:c095:0:b0:31b:988a:af3d with SMTP id
 x21-20020a67c095000000b0031b988aaf3dmr2801775vsi.12.1652461274642; 
 Fri, 13 May 2022 10:01:14 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 g4-20020a1fe904000000b0034e6f1fd03esm346323vkh.8.2022.05.13.10.01.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 May 2022 10:01:14 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 1/5] cryptodisk: luks: Unify grub_cryptodisk_dev function
 names
Date: Fri, 13 May 2022 12:00:47 -0500
Message-Id: <b19b567a6825219354c4caf8703d98c7004b35b2.1652461132.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1652461132.git.development@efficientek.com>
References: <cover.1652461132.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2f;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2f.google.com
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
X-List-Received-Date: Fri, 13 May 2022 17:01:17 -0000

From: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>

Signed-off-by: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
Reviewed-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/luks.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/disk/luks.c b/grub-core/disk/luks.c
index 46ae734ef..7f837d52c 100644
--- a/grub-core/disk/luks.c
+++ b/grub-core/disk/luks.c
@@ -63,7 +63,7 @@ gcry_err_code_t AF_merge (const gcry_md_spec_t * hash, grub_uint8_t * src,
 			  grub_size_t blocknumbers);
 
 static grub_cryptodisk_t
-configure_ciphers (grub_disk_t disk, grub_cryptomount_args_t cargs)
+luks_scan (grub_disk_t disk, grub_cryptomount_args_t cargs)
 {
   grub_cryptodisk_t newdev;
   const char *iptr;
@@ -297,7 +297,7 @@ luks_recover_key (grub_disk_t source,
 }
 
 struct grub_cryptodisk_dev luks_crypto = {
-  .scan = configure_ciphers,
+  .scan = luks_scan,
   .recover_key = luks_recover_key
 };
 
-- 
2.34.1


