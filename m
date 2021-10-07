Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mYacQ-00051q-G7
	for mharc-grub-devel@gnu.org; Thu, 07 Oct 2021 17:08:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43920)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mYacJ-0004wu-Gq
 for grub-devel@gnu.org; Thu, 07 Oct 2021 17:07:51 -0400
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b]:43964)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mYacG-0002oO-Rf
 for grub-devel@gnu.org; Thu, 07 Oct 2021 17:07:51 -0400
Received: by mail-qk1-x72b.google.com with SMTP id 138so7390428qko.10
 for <grub-devel@gnu.org>; Thu, 07 Oct 2021 14:07:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=3Tpx+8jqVrwf8y7mljPOL5nZ/IFliOY0JYT/Ugk79V8=;
 b=zpUxZ0bvIQbmCgtrTN843N95Qmx4J+8y4Llmxfr/P5f072nRCuagOF7fBgIaxCq16E
 aYrdpTdJshHwNW7I6F3Qa1lxxH42M+771DWdJMVYM13Qo4Jq0Za9J8UCvk+1Hi5CXA07
 EEw1PG7gBWZZ5zQ2E9YPOgUchOwiYihB1ZvEqp0UIn6CKLpb9iUBUb+VV6c1ZUs9O/cF
 KQEkldC7WXLblGmDvPilF6l3DtcMBHu8DGO1eSWECRws5tUIWBz5yKLODHj+acoLitVo
 I+RkJiw6lYNNtIhC5W8h0q8GCBKcAfaMsHSZIDQ5JQuP0bslNwLCp1g6XrkJsPVUS4q2
 5X/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=3Tpx+8jqVrwf8y7mljPOL5nZ/IFliOY0JYT/Ugk79V8=;
 b=R5w0ntexnvthzEXG6NOI1rsi7LeQYt35JJgv8mREW0XfsTUSi6w+8IjdrxSijL7TAQ
 AYo74z8viaK3Yf66DSEwbHaFPHYpvVEXzjOqD7+/Ar04qRU99QHAyYNf5Rx7HCd5Xza+
 kDA/VG6SMl65zSX4Ou1vH7ey/2evgyM9F9aV/66wgpUGP3VutPoVb0gGebfYbmPBftL4
 9MsNdDxodRqv6OhQKYkXl+nejYbrJobtNLRD3rLTnPtwPBrJparJthQb7ErPHtBTdPpJ
 irhjxx/81IuzRe5uusAZy6YMKQwmghJmWzSGMG5MVCzTOUvFRaFDpC26AvqRs1TFpA23
 1oZA==
X-Gm-Message-State: AOAM533UiwT43vbKGT4qv8pDzf37NQbgIZcJENikD0vVCfSl/k4xhnW2
 XR2fv8pVdx/HEyuZdrSSqQo7IJd5RB4hbg==
X-Google-Smtp-Source: ABdhPJwfPb4MzlUzfTTgbvwIYe+0Q0WOFFBrWYesmj70BxjTtynXv1BwoDZA6di6cfZBbh60PpErUQ==
X-Received: by 2002:a37:9f8f:: with SMTP id i137mr5362980qke.116.1633640867761; 
 Thu, 07 Oct 2021 14:07:47 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id h27sm450467qtu.11.2021.10.07.14.07.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 07 Oct 2021 14:07:47 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/2] tests: In partmap_test,
 use ${parted} variable when checking for binary
Date: Thu,  7 Oct 2021 16:07:32 -0500
Message-Id: <20211007210732.160226-3-development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <20211007210732.160226-1-development@efficientek.com>
References: <20211007210732.160226-1-development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72b;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72b.google.com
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
X-List-Received-Date: Thu, 07 Oct 2021 21:07:52 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/partmap_test.in | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tests/partmap_test.in b/tests/partmap_test.in
index 0dee5d4c3..43912a608 100644
--- a/tests/partmap_test.in
+++ b/tests/partmap_test.in
@@ -96,8 +96,8 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
 	;;
 esac
 
-if ! which parted >/dev/null 2>&1; then
-   echo "parted not installed; cannot test partmap"
+if ! which ${parted} >/dev/null 2>&1; then
+   echo "${parted} not installed; cannot test partmap"
    exit 99
 fi
 
-- 
2.27.0


