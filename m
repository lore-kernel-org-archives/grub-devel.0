Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHyFk-0004Rq-UE
	for mharc-grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51800)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHyFh-0004O3-Hl
 for grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:33 -0500
Received: from mail-qk1-x72c.google.com ([2607:f8b0:4864:20::72c]:36324)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHyFP-0006Qs-M2
 for grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:32 -0500
Received: by mail-qk1-x72c.google.com with SMTP id n79so365553qke.3
 for <grub-devel@gnu.org>; Thu, 04 Mar 2021 16:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=9J4CRXx+kZ1WKiXR7Tb3xxkTnjb0z/htfbRB6+sax5g=;
 b=d7ko2ZE6+9wEpLZqAkK8eoT9td3gzlzYVzh2HZZtIOmfmcm9OC/bu4PBSLSULtd72J
 aYjG43ojAIP3CClnjCwro7UhkA5DbpwyqnJBF/ZA9GJFHbhAzuJC5fUxQR+EeLOOrOCO
 u9476TUehpujJAFghQXB6k6cGwyL7Hj3pucIZ4lod/xU8f7Jb78JWTVl9kqLKtTI9IRS
 L41fN4MUdQPyfv0i0GV8wa5psgPmHNoXUsA93RCIlgNqvflV2asj3Q4BvLCEz2tAx9xi
 tpOPhe0fyuMNlkNlxlQepvaf6DSQWYMT0ncu6W1p19vRi0p0yXJWEOCcgTDJHqAOwS5q
 mh9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=9J4CRXx+kZ1WKiXR7Tb3xxkTnjb0z/htfbRB6+sax5g=;
 b=fVlz+e15+F2kaLVNoFnYYHsHOrXdm4LcyY7sOtxfoLrT/y+9jCfDfzR1IL52FD7dS8
 uUDpcMIf9+vdPHzyGzAZN9NRTiTIS6h4I8rSI03rTbYZv39F+Gv9VaCoKSoNS3zdB8wi
 oW61IJn1pgQG2xvvh072VcMjeqQwNfQ9aGBBOu8dacUfWxr8q8L4w1AAR5Zj9GNjGrXy
 DGQ5K2RxvLNTeg88wI4UoSmecppdpyTiFDR5FohG7+kqcHusDD/uIJhwJbJwMOclJLxr
 rj+z68f/2LIBl9zIjwPUsb8viMe1t3+A8JuHPqeWAjipMrAf3coxyv8f8ICgDSWI+lMt
 Gyeg==
X-Gm-Message-State: AOAM531aH+Yuxmt5Mkzk428FoHxexeqmyqPn4n7pr43xpmlJdbsIUJb0
 5oevGBCpiqNrQU5owC0oD97EgDR9n+aXZg==
X-Google-Smtp-Source: ABdhPJww7mrKsIuTe20ZC5B75HRVydS3byHfhfq0aZdrqwfS2PbsY0UD4QOMG7wqWwy8UIrsrQKBhA==
X-Received: by 2002:a37:a702:: with SMTP id q2mr6638894qke.129.1614903794118; 
 Thu, 04 Mar 2021 16:23:14 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:9763:81c2:19e4:8a8f])
 by smtp.gmail.com with ESMTPSA id 75sm674558qkd.114.2021.03.04.16.23.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 04 Mar 2021 16:23:13 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v6 08/14] error: Use PRI* macros to get correct format string
 code across architectures
Date: Thu,  4 Mar 2021 18:22:39 -0600
Message-Id: <6846574fb07e8378e9a1532fe7255ba76159a251.1614903653.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1614903653.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614903653.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72c;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-List-Received-Date: Fri, 05 Mar 2021 00:23:34 -0000

Also remove casting of format string args so that the architecture dependent
type is preserved.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/loader/i386/pc/linux.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/grub-core/loader/i386/pc/linux.c b/grub-core/loader/i386/pc/linux.c
index 814988ab9..2a2995201 100644
--- a/grub-core/loader/i386/pc/linux.c
+++ b/grub-core/loader/i386/pc/linux.c
@@ -230,9 +230,10 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
       && GRUB_LINUX_ZIMAGE_ADDR + grub_linux16_prot_size
       > grub_linux_real_target)
     {
-      grub_error (GRUB_ERR_BAD_OS, "too big zImage (0x%x > 0x%x), use bzImage instead",
-		  (char *) GRUB_LINUX_ZIMAGE_ADDR + grub_linux16_prot_size,
-		  (grub_size_t) grub_linux_real_target);
+      grub_error (GRUB_ERR_BAD_OS, "too big zImage (0x%" PRIxGRUB_SIZE
+		  " > 0x%" PRIxGRUB_ADDR "), use bzImage instead",
+		  GRUB_LINUX_ZIMAGE_ADDR + grub_linux16_prot_size,
+		  grub_linux_real_target);
       goto fail;
     }
 
-- 
2.27.0


