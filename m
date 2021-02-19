Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lCw1d-0006LW-Ch
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2021 22:00:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38252)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCw1b-0006IE-PX
 for grub-devel@gnu.org; Thu, 18 Feb 2021 22:00:11 -0500
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32]:37496)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCw1Z-0005ZE-4T
 for grub-devel@gnu.org; Thu, 18 Feb 2021 22:00:11 -0500
Received: by mail-qv1-xf32.google.com with SMTP id s12so1372092qvq.4
 for <grub-devel@gnu.org>; Thu, 18 Feb 2021 19:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=Xinodvgs09Gct8IqZ7zS3lgyo7997O3J8iTySMHhY1A=;
 b=bDazsB29OJeHRMQFuaqaJSFxTeZRb0s8sOvR0NzRLo+iTWuKJ07LLOol+PNn0hqZdA
 6MFuM+E0uxyhv/jSk9H1tYjwFmotWDnCdeiFw8pn5BiJCdqf7hf5C4gcB+Z4VwhJzAyM
 wE0YIgNSsD7igzVApPA63cRrYYLKZ9kRz5NP8AF6cTOhaa1BIDFd75z71n1jLKrpMyhM
 JVOItYpu2/Dg+bXMwtEmDh9PHaB09P1WHgyHi7da9bPDjoh8MDYUcJRMH3I28WINm/jl
 GXypaBpOKM0ei5tPK7SQGcFkm+Zx2vVgFs4X/+mCrtEgqvH1bMBO+yOwV8NLIgMEq17G
 g8zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=Xinodvgs09Gct8IqZ7zS3lgyo7997O3J8iTySMHhY1A=;
 b=VJ3//y90tqum3g6QV12rUc3ErpKTS65u8FNnDPtYMWiksg7NFKJLt1FutWl0J0YyZY
 wSZ5L9IrsvzykJsujCWGXvS5IX89GX8bdMaPQvG6US1rrFjOow7+ty28edPt6Uuupl9Q
 0DNYUj4JUEtGHN1XAc9Uryrxh8XGzOiXwO0mf/snVt1rPBGOgu3qTha2pyvV6Hcmvg82
 0fNbADodeAc+zHpyr37ZGT4X/ADVGxsxNlwRubtz1oFBPnjf3BMrMkgVWBgO/cVGjRht
 1DuA/MFKDRb3oNxvgpB6rnDqtGQFshc1J9AnqUsjLDdpdiV4mBwonXX9oyeOeZ7b4jPs
 Z9Lg==
X-Gm-Message-State: AOAM5332+PoUHWvwPAAR2IxgJi3ioYnK0MHI7JHuy3yRDhvur4+v9/DW
 tVaDKIoKogU9Fgr/ezLHb2S/Ku8hzSuKTA==
X-Google-Smtp-Source: ABdhPJwbQ5fIYTF013sjccszJ6NBYzd7CHuH5YOSQzrSPRwf9h2tWv96mI/gtp2NPqesWmVBmIZ91g==
X-Received: by 2002:a0c:ebcf:: with SMTP id k15mr7559274qvq.2.1613703607889;
 Thu, 18 Feb 2021 19:00:07 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:c323:c101:d96b:34f1])
 by smtp.gmail.com with ESMTPSA id b17sm2468294qtq.56.2021.02.18.19.00.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 18 Feb 2021 19:00:07 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [CI 13/17] grub-shell: Add --verbose to mkrescue when $debug is
 greater than 2
Date: Thu, 18 Feb 2021 20:59:32 -0600
Message-Id: <f89f40ad8a459edaa28a362297dc6123ef48da57.1613698435.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1613698435.git.development@efficientek.com>
References: <cover.1613698435.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf32.google.com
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
X-List-Received-Date: Fri, 19 Feb 2021 03:00:12 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-shell.in | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
index 3b6bce4c2..211bfdb95 100644
--- a/tests/util/grub-shell.in
+++ b/tests/util/grub-shell.in
@@ -404,7 +404,9 @@ fi
 
 if [ x$boot != xnet ] && [ x$boot != xemu ]; then
     pkgdatadir="@builddir@" \
-    exec_show_error "@builddir@/grub-mkrescue" "--output=${isofile}" \
+    exec_show_error "@builddir@/grub-mkrescue" \
+	${debug:+$([ "$debug" -gt 2 ] && echo -n "--verbose")} \
+	"--output=${isofile}" \
 	"--override-directory=${builddir}/grub-core" \
 	--rom-directory="${rom_directory}" \
 	--locale-directory="@srcdir@/po" \
-- 
2.27.0


