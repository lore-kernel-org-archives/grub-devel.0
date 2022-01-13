Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n7pj7-0003Tb-Q0
	for mharc-grub-devel@gnu.org; Wed, 12 Jan 2022 21:20:34 -0500
Received: from eggs.gnu.org ([209.51.188.92]:52566)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n7pii-0003QV-Fp
 for grub-devel@gnu.org; Wed, 12 Jan 2022 21:20:08 -0500
Received: from [2607:f8b0:4864:20::829] (port=39613
 helo=mail-qt1-x829.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n7piO-0004XU-5H
 for grub-devel@gnu.org; Wed, 12 Jan 2022 21:19:49 -0500
Received: by mail-qt1-x829.google.com with SMTP id bp39so5361737qtb.6
 for <grub-devel@gnu.org>; Wed, 12 Jan 2022 18:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=aDdThUsK0zERz/OjT0SN75mcCsymAQ61g97OmHd1ZFY=;
 b=00r7hGzXK7+HM5u8uqN5eILp4g5YeB4qyAjxDYjTZO5MMuWuUBS5xotQzRJ4hvpSx2
 Erht4tZui7UYs7EwE1Jmolgvp2MPfyHRZLSFAwLdFwYLu5LhzM1GqLj+Ba9MINxGbs1N
 pN9HCo1IoK7zpLhPAfXSZSLw88H9C3GXcCdbPwQtg8A08cuEjz481bz88nhrUi+THXV9
 NTgAAb+bS5gYeloPtH3ugBObFZ1E8fr+K3QHEeAh21WIJMUZonXCXJ/pMxCSXfhrxpxX
 JdYuEN8achGce6ZZ6zV61qmLu2XLSVjU49BFCjFCmL0/jShFd9JcrL4KJv0e5YLf4gQB
 +BAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=aDdThUsK0zERz/OjT0SN75mcCsymAQ61g97OmHd1ZFY=;
 b=O+igRqcV6G9x0oIKLuoNAj3ooe0suC2m5ZIwt/eTZf/MpUjbK9PpkLpGfZABRQyqFO
 /AcIcylVsnX7GZNDJsvZ1wSMCF5nenXb9swWFW03obABjX/1ED9ZjRHr6KOvF/ky8XVP
 DABMRwHOBNqmn8J2Ykz946RAtg4lGjZgWpmOyW2P7+7M51/snT1RGJGTstSccs9jhtj2
 ThWAe2nxwA+yFui2+hWokJHvVnYFVJGtKPKInzdbheibDn3F8pocYSdlItLVoNAP3pGL
 KsyWWoZ5ip5Bkrq1pK16XjEz8H5A4rL53C9gNgkiYDzlRirZ1CrqoWkG9QaxfsRfo0FU
 yhxQ==
X-Gm-Message-State: AOAM533hm6CsJ6WZhYnvB1O2BEb/L7bGLWL9CSsqDShVWUleTwxWIb2Z
 PC/Jd+vphInplsu47al83odRZQ==
X-Google-Smtp-Source: ABdhPJyntM0Oh5wo0Lo04GIdTupZLbpMTH85PQCCIeImIrNyZ0gwRcH0OtceP3AzUouS8XAGr/yOWg==
X-Received: by 2002:ac8:7f56:: with SMTP id g22mr2095864qtk.234.1642040386696; 
 Wed, 12 Jan 2022 18:19:46 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id o10sm182294qki.61.2022.01.12.18.19.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Jan 2022 18:19:46 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
 Vladimir Serbinenko <phcoder@gmail.com>, grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/2] conf/Makefile.common: Order alphabetically variables
Date: Wed, 12 Jan 2022 20:19:03 -0600
Message-Id: <2f88907783647c18e0d3e34f9c5a3343be87c8cc.1642038982.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1642038982.git.development@efficientek.com>
References: <cover.1642038982.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::829
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::829;
 envelope-from=development@efficientek.com; helo=mail-qt1-x829.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 13 Jan 2022 02:20:08 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 conf/Makefile.common | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/conf/Makefile.common b/conf/Makefile.common
index 2a1a886f6..f0bb6e160 100644
--- a/conf/Makefile.common
+++ b/conf/Makefile.common
@@ -102,24 +102,24 @@ MODULE_FILES =
 MARKER_FILES =
 KERNEL_HEADER_FILES =
 
-man_MANS =
-noinst_DATA =
-pkgdata_DATA =
 bin_SCRIPTS =
-sbin_SCRIPTS =
 bin_PROGRAMS =
-platform_DATA =
-sbin_PROGRAMS =
 check_SCRIPTS =
-dist_grubconf_DATA =
 check_PROGRAMS =
+dist_grubconf_DATA =
+dist_noinst_DATA =
+grubconf_SCRIPTS =
+man_MANS =
+noinst_DATA =
 noinst_SCRIPTS =
 noinst_PROGRAMS =
-grubconf_SCRIPTS =
 noinst_LIBRARIES =
-dist_noinst_DATA =
+pkgdata_DATA =
+platform_DATA =
 platform_SCRIPTS =
 platform_PROGRAMS =
+sbin_SCRIPTS =
+sbin_PROGRAMS =
 
 TESTS =
 EXTRA_DIST =
-- 
2.27.0


