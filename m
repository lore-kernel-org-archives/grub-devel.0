Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mRMuP-0005ke-99
	for mharc-grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59280)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mRMuN-0005g8-Vo
 for grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:39 -0400
Received: from mail-io1-xd32.google.com ([2607:f8b0:4864:20::d32]:40497)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mRMuM-0005ss-Cr
 for grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:39 -0400
Received: by mail-io1-xd32.google.com with SMTP id z1so14156688ioh.7
 for <grub-devel@gnu.org>; Fri, 17 Sep 2021 16:04:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=wU5d7Nsk0jM9UtK0fhtSizuQS2uB0py5PMH4OdJAnqI=;
 b=Xou4xRG7IIRlAFbi5ewYz6QCoJZ+GlfUVUW4tX6GJ9Ix4TOvwyIp5pDRHCzyzUNdy1
 AqDUI/lzPKrftCFFsZyIsCBS4kS8HJrJtDwEMHH8J+mmJIUizHBWRGhpVpWQ9C5Dk0E6
 WFsLpmYT2jhFQdCJ7j3u/+0mwP7Av/WfwNb24zCFc4SheGqVaZB6HtqiK7X6d+1XifgZ
 dbyunw9ABkHlLlh3OQWPv18YPpbnBurtBH4LgGySaJ62sMsDh6MXrf5ZumRzO6pmMC4E
 d4c1D+ajipSxGfgfdmq2AMVn8P6qRyIs9EouIyil2ruPFU52apN57xx2UWUONnhqbi35
 ltJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=wU5d7Nsk0jM9UtK0fhtSizuQS2uB0py5PMH4OdJAnqI=;
 b=iyovSsOLM2ojkq29PXzTGbzXseXVkE+GeTSz8PPv0CT2MA8l0OT/l73+C8/iWEy8kg
 2nOtEgHPPSI1iE5XECuN1nY+CRXv/U4cG3Z+nGeeaLuDwYBkV/nswT0FPffjWKyEBLkd
 Xsc4fJkGKXrq3YntCFP+KVxLnkCwa4AcE2jedPAFuLk+Qh9ZUZtFqqffLNk2G8qDh8cv
 wsmqzjL4LJ2HQUGM23sahiCVwDK482gc1/IXcWJjStI9ol0GZScnMXXHGN6P3beGnROw
 lnb49/MvUiGsUVH0hpxlKTPHpoIQEnem3Vy17ZtxEYUSXoV1+fg/IeoGhoIhCONqun2F
 oDaQ==
X-Gm-Message-State: AOAM533DRArzRL5dtA59tukLCOJ4ulzWCzqQcKpfWymZeXEpzoavUXiB
 NgOgDMMnr0X2kYlxhO+v3bBHf1dIEbCsXH61
X-Google-Smtp-Source: ABdhPJwsUUjMu62ldsVNakZzI7ydLWnVUeyKDkPo4m+BYl53aeqlfoe2rXuVRLiLj0FLLxzlAPuh5w==
X-Received: by 2002:a5d:9ad2:: with SMTP id x18mr10511908ion.182.1631919877229; 
 Fri, 17 Sep 2021 16:04:37 -0700 (PDT)
Received: from localhost.localdomain ([2806:103e:1d:2421:9e05:7c55:51:e84b])
 by smtp.gmail.com with ESMTPSA id s7sm4218127ioc.42.2021.09.17.16.04.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Sep 2021 16:04:36 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 06/10] tests: Change FAT volume label to be with in the valid
 character range
Date: Fri, 17 Sep 2021 23:04:00 +0000
Message-Id: <20210917230404.1587915-7-development@efficientek.com>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20210917230404.1587915-1-development@efficientek.com>
References: <20210917230404.1587915-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::d32;
 envelope-from=development@efficientek.com; helo=mail-io1-xd32.google.com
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
X-List-Received-Date: Fri, 17 Sep 2021 23:04:40 -0000

The ';', semi-colon, character is not a valid character for a FAT filesystem
label. This test used to succeed because prior to v4.2 of dosfstools
mkfs.vfat did not enforce the character restrictions for volume labels. So
change the volume label string to be valid but contain symbol characters to
test odd volume labels.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-fs-tester.in | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
index 96b204590..537cdd48b 100644
--- a/tests/util/grub-fs-tester.in
+++ b/tests/util/grub-fs-tester.in
@@ -343,9 +343,10 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSECSIZE" 1); do
 	    # FS LIMITATION: XFS label is at most 12 UTF-8 characters
 		x"xfs"|x"xfs_crc")
 		    FSLABEL="géт 😁к";;
-            # FS LIMITATION: FAT labels limited to 11 characters, no  international characters or lowercase
+            # FS LIMITATION: FAT labels limited to 11 characters, no international characters or lowercase
+	    # and excluding the restricted characters in "*?.,;:/\|+=<>[]"
 		x"vfat"* | xmsdos*)
-		    FSLABEL="GRUBTEST ;_";;
+		    FSLABEL="G~!@#\$%^&(_";;
 	    # FS LIMITATION: AFFS is latin1. At most 29 characters
 		x"affs" | xaffs_intl)
 		    FSLABEL="grub_tt? #*w;/e£@¡¤½¾{[]}<>.,";;
-- 
2.32.0


