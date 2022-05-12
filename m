Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nozNG-0004ed-5I
	for mharc-grub-devel@gnu.org; Wed, 11 May 2022 23:20:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39456)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nozN7-0004TE-Iy
 for grub-devel@gnu.org; Wed, 11 May 2022 23:20:13 -0400
Received: from mail-vs1-xe35.google.com ([2607:f8b0:4864:20::e35]:46689)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nozN3-000382-Cl
 for grub-devel@gnu.org; Wed, 11 May 2022 23:20:13 -0400
Received: by mail-vs1-xe35.google.com with SMTP id z144so3855851vsz.13
 for <grub-devel@gnu.org>; Wed, 11 May 2022 20:20:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=86VY/Xp/jEMPlDFdbOmrIbjQ4vNGKYslUHk7oTl3mfM=;
 b=mwqKeRbhdG9fccpb4DV2LYQdpz6kMfx6eIiMkN/N3KleUqlevg5ABGrX54EIB+bGGI
 DRgrf0Gb92KLbLJrs/H/haec7fyK0h5Q22np0J680ogm4XvGXc1yZDzT2klVuaOBTb1m
 feoWTNM0DF3eAShbSPMW1AZeOH/RTNkdnCjUv75GgDlaKARsUsk1Do1HNUpLn3+wn/F8
 SJ04IkzrctwpGH9s2R2g+muuL15arbKpkAnqci9wUaGQHSvP3PDKve7wXIVssvdORz0d
 CAOTY5PQ/hX6+RTjNHGqLFnbpzyDY42wMKecUsuRlj4+nuIqxY0GhbKGcU4lUiuXDTaK
 XuWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=86VY/Xp/jEMPlDFdbOmrIbjQ4vNGKYslUHk7oTl3mfM=;
 b=kU9vrCtqV1Ujs1WFcAHykMgepAeawhOq+YVON2AZyX3FBKNg0dpeJD4OFAMYk2kLXS
 ogYV35SqIqewWBdUofAfeFKhSxUtLYk1PAWlW1lsw8nN5TvspWNmBdZCdgWd2R8HRC0J
 nc13RjcJbjWwV5pOaHykTZEYm9AkyOYgtWYDPZy6T62kLdJ5mmg6DQ2yYE26j+S4EOWv
 raEzn3sGAhnCA4KYp9bALY/jaCDi38nX5WdZz/FWDkTfSHitKUW63dkc44D2myTNofwJ
 snJC1n4sK1JrTwsRAN2oF8dh7pFDbWJBEYr84QyFgDB2roe90I9ziEo2x8W9y5vN4mnX
 dOYA==
X-Gm-Message-State: AOAM530AoMNimwpVK0SqpnDP2U4DIyB6KKSzQdVe0Aa7OuDD0P9bRxhx
 a8Mh0C82a6mzBJEcIcJABBb1Ozp9udGC3fRZ
X-Google-Smtp-Source: ABdhPJyJUwOQg8GhGv+uSLy7mtE6+PWwrK613BPqt/dmJqfdM53U+8cI/VxBsiMN6steKnmgmNqIjA==
X-Received: by 2002:a05:6102:c54:b0:32d:5f1b:5b20 with SMTP id
 y20-20020a0561020c5400b0032d5f1b5b20mr14699824vss.22.1652325606941; 
 Wed, 11 May 2022 20:20:06 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 j3-20020ab06ca3000000b00362c5d5a021sm609804uaa.32.2022.05.11.20.20.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 May 2022 20:20:05 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/4] tests: Add /sbin and /usr/sbin to path in partmap test
Date: Wed, 11 May 2022 22:19:45 -0500
Message-Id: <6631fb11845c2726739272e0883df83b5ad195af.1652325160.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1652325160.git.development@efficientek.com>
References: <cover.1652325160.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e35;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe35.google.com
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
X-List-Received-Date: Thu, 12 May 2022 03:20:19 -0000

The partmap test requires no elevated privileges. However, it uses parted
which can be used as a normal user, but is usually located in /sbin or
/usr/bin (eg. on Debian systems). Whereas the normal user does not usually
have /sbin or /usr/sbin added to their path, thus parted will not be found
causing the test to abort. Add /sbin and /usr/sbin to the path for the
partmap test so that the test can run successfully as an unprivileged user.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/partmap_test.in | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tests/partmap_test.in b/tests/partmap_test.in
index a73c473b0..4138e88fe 100644
--- a/tests/partmap_test.in
+++ b/tests/partmap_test.in
@@ -19,6 +19,8 @@ set -e
 parted=parted
 grubshell=@builddir@/grub-shell
 
+PATH="$PATH:/sbin:/usr/sbin"
+
 . "@builddir@/grub-core/modinfo.sh"
 
 create_disk_image () {
-- 
2.34.1


