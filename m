Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kBnpy-0000d3-Qg
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2020 19:31:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55954)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kBnpw-0000cu-Jv
 for grub-devel@gnu.org; Fri, 28 Aug 2020 19:31:12 -0400
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630]:41151)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kBnpq-0007Qn-R7
 for grub-devel@gnu.org; Fri, 28 Aug 2020 19:31:12 -0400
Received: by mail-pl1-x630.google.com with SMTP id 10so359540plg.8
 for <grub-devel@gnu.org>; Fri, 28 Aug 2020 16:31:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=DD9M/oYzga/knVQXjmDFgnrOEdoLh2JUa469YI3aABI=;
 b=rJrZA0wR5aivbanFVZfNnAUKCuE6MDGi4h6cbumaBhL07F9tQjvjsSNcXgX/zfCdcV
 inyn27SvO6xNM48flkbgpJ2CkKkkY+LYey1TBml6nVcnm388ZL4jNFokh+qZ0bHKebp+
 kZ8GAFbU1H2hHBqADN+pY2efUBcfflk19xUc96Q4MppSHsYu5S+fA0D5zpF0L6UX3lUM
 Api2xTUAMhhPX3+FTQtT07vs4gXoFlY77+zvylIsfLs/ktJu1/OpNIfLcTUZPMnswwfS
 Kv29+mESL8NPn/rNQ3zyg5gFZMccD9uzbbeUt5So2aBj3oR8uKYrbc3ssRoSip4l/Pup
 m0ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=DD9M/oYzga/knVQXjmDFgnrOEdoLh2JUa469YI3aABI=;
 b=iJz+W8wLF28T7hWbZAv0v+r8W5WQ8TM8oPw2Yuq4vSL61TKjt/j0gQEwGbFwCQjGaz
 eNZucOjEXEb84iixpclABrK99XZ5Go2Y2RKm9GPx+ROQmuuyFKNR11pR2BbEslOtZrRL
 Qtn1zpYlAeVcVAEj3f8Bu+/AwyVs6ui7mmcIDnEqJBoosQiWSkaAyDiwq64em2mz5Y5m
 nA9Iw6NNxpecMmf5QMLCYRju7bfW5ri8pj7i8xXfV/xPL0Djz1QIK1S5oKxQuSIc2fwN
 gVC7Sylzt7eI7Oadm7q5yukFBu40DFQ3TevwLyF5rfvVgOclS8g4VVEakqd6V2+qSp3/
 gQLg==
X-Gm-Message-State: AOAM5326DhDycotw8i0xQCSMQuAcFIgcaVw7jq6UntlqkJibWQMF3wWU
 /qfbDHXouw+qAgETaBkeljnFOFFLumQG7g==
X-Google-Smtp-Source: ABdhPJyfj/nR4sZu/JEYlZq/kGaYlpKdEhUeZkgQQZsgX5CysrT2gPT+cPxpZ05krmx2zZPB+u3sOQ==
X-Received: by 2002:a17:90a:db96:: with SMTP id
 h22mr1097928pjv.28.1598657464941; 
 Fri, 28 Aug 2020 16:31:04 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:aaec:9b00:cc5d:e9c4:7406:4aa6])
 by smtp.gmail.com with ESMTPSA id z1sm505386pff.178.2020.08.28.16.31.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Aug 2020 16:31:04 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] tests: F2FS test should use MOUNTDEVICE like other tests.
Date: Fri, 28 Aug 2020 18:30:25 -0500
Message-Id: <20200828233025.2269002-1-development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <8e758731-64db-ebe7-eb2b-94376ddf11a8@molgen.mpg.de>
References: <8e758731-64db-ebe7-eb2b-94376ddf11a8@molgen.mpg.de>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=development@efficientek.com; helo=mail-pl1-x630.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Fri, 28 Aug 2020 23:31:13 -0000

LODEVICES is not an array variable and should not be accessed as such. This
allows the f2fs test to pass as it was failing because a device name had a
space prepended to the path.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-fs-tester.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
index bc14a05ca..bfc425e1f 100644
--- a/tests/util/grub-fs-tester.in
+++ b/tests/util/grub-fs-tester.in
@@ -796,7 +796,7 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSECSIZE" 1); do
 		    MOUNTFS=ext2
 		    "mkfs.ext2" -L "$FSLABEL" -q "${MOUNTDEVICE}"  ;;
 		xf2fs)
-		    "mkfs.f2fs" -l "$FSLABEL" -q "${LODEVICES[0]}" ;;
+		    "mkfs.f2fs" -l "$FSLABEL" -q "${MOUNTDEVICE}" ;;
 		xnilfs2)
 		    "mkfs.nilfs2" -L "$FSLABEL" -b $BLKSIZE  -q "${MOUNTDEVICE}" ;;
 		xext2_old)
-- 
2.27.0


