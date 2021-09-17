Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mRMuV-00063K-TA
	for mharc-grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59358)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mRMuT-0005y3-Tz
 for grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:45 -0400
Received: from mail-il1-x12a.google.com ([2607:f8b0:4864:20::12a]:47073)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mRMuS-0005y1-7J
 for grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:45 -0400
Received: by mail-il1-x12a.google.com with SMTP id h20so11893063ilj.13
 for <grub-devel@gnu.org>; Fri, 17 Sep 2021 16:04:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=8wbTYnvEt6J693asVN1/ieistG3SMUynvGScmyM6YlU=;
 b=DbfKLrWZzen9fpbMBkZEZyhcWFcCSCO6S+a/P+TKvoysrzYZQypAStYOQ16Atwxe3T
 fBjy7rpE/jGVk/HV6HNlFb41ahTf3kAsvI2TmLb6hF1gCRxChfOrzoz38OqRLwrkLj1+
 BVDjSTtxjWaJldU0rta0RcQUsfan2HnmXsOJY1zZDpb6Mouvbwk4pE9okMpz2SX8Dv0v
 lhiRCsSvrSB8xP3+vS2LmRzAepml0sp8eZcWP+sxf8p1QnQ1aAr/z3I+lPk5MEX8ZKbk
 7Y0N7XkgU1nZUlqexc7vcPK33nX3HnUYk8XIxNTGsH68c39mdhPIRuIn6B/kovYDVXWC
 NZbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=8wbTYnvEt6J693asVN1/ieistG3SMUynvGScmyM6YlU=;
 b=fX0ecteSTNiYUszLZ3uj4W6yWWgbcL6G2ccPPy7gXgRjOQfR+WY395n7dai4beJt/+
 X7FrdO/2UDo6Mdu4gwf2EnwtrEO2C2n96TAX9wz6LFfeTV7OXPcrUokvhN0fLpIJJrT2
 Jwy1mqK1X4eueBsCluLyP2DTTSGN91FtNVgdgBQ7HhKMUIFdQDARILNBWUD3k6gxVf5O
 WFGzE3XYZtAOzjmhLoVeO7J7/xPqHoM3Wj75W/UmSeKuo8xRXJXXBrKr3l95uupHUmEm
 6fZn/iUEluICt+M391q/Ltu5nnkgdzsbfuieg4ly87dqE5f/ARHBhEWWcBYa/+7c6x7m
 fRmw==
X-Gm-Message-State: AOAM531+AmX39uTMSVq9PQ2Gin56Gxy3MSKwdFZ4J/kLTqx0ywQaefCg
 zaaZGe7dcIlHshQTkTQSG++duy+NAbuFmOj6
X-Google-Smtp-Source: ABdhPJzPAe6Z1468jOS6LCeIVMoAAqViI9fiAaDdjYG6uK7faDH1CwL8JVTvIk1a7sTzTN+UBw23Lg==
X-Received: by 2002:a92:cd8d:: with SMTP id r13mr9664218ilb.244.1631919882509; 
 Fri, 17 Sep 2021 16:04:42 -0700 (PDT)
Received: from localhost.localdomain ([2806:103e:1d:2421:9e05:7c55:51:e84b])
 by smtp.gmail.com with ESMTPSA id s7sm4218127ioc.42.2021.09.17.16.04.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Sep 2021 16:04:42 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 10/10] tests: Do not delete filesystem images on error
Date: Fri, 17 Sep 2021 23:04:04 +0000
Message-Id: <20210917230404.1587915-11-development@efficientek.com>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20210917230404.1587915-1-development@efficientek.com>
References: <20210917230404.1587915-1-development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::12a;
 envelope-from=development@efficientek.com; helo=mail-il1-x12a.google.com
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
X-List-Received-Date: Fri, 17 Sep 2021 23:04:46 -0000

The filesystem images created for the filesystem test can be useful when
debugging why a filesystem test failed. So keep them around and let the user
clean them up.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-fs-tester.in | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
index 537cdd48b..62f814dc4 100644
--- a/tests/util/grub-fs-tester.in
+++ b/tests/util/grub-fs-tester.in
@@ -932,9 +932,6 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSECSIZE" 1); do
 				sleep 1
 			    done
 			done
-			for i in $(range 0 $((NDEVICES-1)) 1); do
-			    rm "$FSIMAGEP${i}.img"
-			done
 			exit 99;
 		    fi
 		    ;;
-- 
2.32.0


