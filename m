Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mRMuI-0005Vp-R4
	for mharc-grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59220)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mRMuH-0005UE-S9
 for grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:33 -0400
Received: from mail-io1-xd30.google.com ([2607:f8b0:4864:20::d30]:44874)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mRMuF-0005nL-RJ
 for grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:33 -0400
Received: by mail-io1-xd30.google.com with SMTP id y197so488547iof.11
 for <grub-devel@gnu.org>; Fri, 17 Sep 2021 16:04:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=ZP5FYN0LJD3hMTfWnMEUPEkX9w7xvp9xq+S/p+kAvwg=;
 b=g6co97CRNXgobbx4Kvm7JyHWdktt2MExEex82t0z8XgRvgrYvKAAGVcOBcjnHrEP37
 JcHxkhtLRHitu5GoLTZKpCx7eatWTAZhR7W8NiMVceGx8Zgm3qNgOwc4PH03CyKBlT1u
 C5Yy6JBllk8k2fwkizmifWK7yfycwuefASffhKMOQZ8mbV3bu/XFpUVWXG+EyPPtIeX6
 CSYpriXEcgOe9ingZVPZHQ6gLyD5LB5H11khsdjnPZEjN4WWGL/OR3amwdbr8VcQpW3O
 LXYgZHqVAoizJAj40ygtZF0SJ6D51MSZJmMScfJZ9UQ6koG9cLZ9xXc+AfL5Jq8ow2VF
 R9Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=ZP5FYN0LJD3hMTfWnMEUPEkX9w7xvp9xq+S/p+kAvwg=;
 b=LAphToQ7C0Hvh8h6L1T7M+huzuC3QPOptrpWJqM81/FMiVmOKDMprOpympysqbBRFW
 1KXrO8GqnTINAqRj4GJ2RbzZiFLqLKr2F/HMIJ3MAYmNpsHmRKwqur+dzhFZ4Uu8R7Ch
 GeoQcjWhOam3Z4LIdf1faavpO/dEiRu+hYJF+tXwaJWw3c8nZB2LDAFiQyvDcbuKiVzG
 bJ4j/Jijo0zTjptVDHN3xwUEFRRyPymp8xruMbyL/4cAH3wnCQBs0wzK5+z3foY/cPx6
 BzkLbgY5ulazxvTNyk4/3itD7lw9fCXTnukFWffVzruULuor7Nwhli5M/7zL4BpwwYCE
 BPcA==
X-Gm-Message-State: AOAM530KGMBs2DQ9T+M3Trj1h4jFvEx27ZZ/QLLXRoorg1IOI3peJurj
 CToaxpHx3HWHwTru0GHeVUIpTt+0cUhyS8Ek
X-Google-Smtp-Source: ABdhPJw8o2rdtycmZvgv7XybqP7tgv4ydn1k8YQiyqyfKiDpQW2bO6BZHKD1GAp72NjZzHuoVCZ+8w==
X-Received: by 2002:a02:a46:: with SMTP id 67mr10619636jaw.142.1631919870346; 
 Fri, 17 Sep 2021 16:04:30 -0700 (PDT)
Received: from localhost.localdomain ([2806:103e:1d:2421:9e05:7c55:51:e84b])
 by smtp.gmail.com with ESMTPSA id s7sm4218127ioc.42.2021.09.17.16.04.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Sep 2021 16:04:29 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 01/10] tests: Rename variable filtime -> filetime as its meant
 to be
Date: Fri, 17 Sep 2021 23:03:55 +0000
Message-Id: <20210917230404.1587915-2-development@efficientek.com>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20210917230404.1587915-1-development@efficientek.com>
References: <20210917230404.1587915-1-development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::d30;
 envelope-from=development@efficientek.com; helo=mail-io1-xd30.google.com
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
X-List-Received-Date: Fri, 17 Sep 2021 23:04:34 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-fs-tester.in | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
index 7c22cf882..9f6f26f26 100644
--- a/tests/util/grub-fs-tester.in
+++ b/tests/util/grub-fs-tester.in
@@ -1170,8 +1170,8 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSECSIZE" 1); do
 	    fi
 
 	    if [ x$NOFILETIME != xy ]; then
-		filtime=$(TZ=UTC ls --time-style=+%Y%m%d%H%M%S -l -d "$MNTPOINTRO/$OSDIR/$BASEFILE"|awk '{print $6; }')
-		if echo "$LSROUT" | grep -F "$filtime $BASEFILE" > /dev/null; then
+		filetime=$(TZ=UTC ls --time-style=+%Y%m%d%H%M%S -l -d "$MNTPOINTRO/$OSDIR/$BASEFILE"|awk '{print $6; }')
+		if echo "$LSROUT" | grep -F "$filetime $BASEFILE" > /dev/null; then
 		    :
 		else
 		    echo TIME FAIL
@@ -1180,8 +1180,8 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSECSIZE" 1); do
 		    exit 1
 		fi
 
-		filtime=$(TZ=UTC ls --time-style=+%Y%m%d%H%M%S -l -d "$MNTPOINTRO/$OSDIR/$LONGNAME"|awk '{print $6; }')
-		if echo "$LSROUT" | grep -F "$filtime $LONGNAME" > /dev/null; then
+		filetime=$(TZ=UTC ls --time-style=+%Y%m%d%H%M%S -l -d "$MNTPOINTRO/$OSDIR/$LONGNAME"|awk '{print $6; }')
+		if echo "$LSROUT" | grep -F "$filetime $LONGNAME" > /dev/null; then
 		    :
 		else
 		    echo LONG TIME FAIL
-- 
2.32.0


