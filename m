Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lCw1W-00067V-8R
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2021 22:00:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38120)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCw1U-00064S-NC
 for grub-devel@gnu.org; Thu, 18 Feb 2021 22:00:04 -0500
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b]:44168)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCw1R-0005T5-Jx
 for grub-devel@gnu.org; Thu, 18 Feb 2021 22:00:04 -0500
Received: by mail-qt1-x82b.google.com with SMTP id h16so3011698qth.11
 for <grub-devel@gnu.org>; Thu, 18 Feb 2021 19:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=aMQcbSLzLBmrwuyZs6S2O7MHq07TvJwO699r9IQPIh4=;
 b=n2KVhCyZad8Jczal6Dj2N43598Cme2421OH1V+ab5AAQYDiAck+w1fxONLU3Uu2/xK
 QN9W4lxjyucyqV4YxacTsuxhZaECdzaT8lIOMlBl2WNAni0+cZ18cFtwctsVd4Ea7jwf
 vMou58UDJ5cRiO0XJrFJ0wxkOhHYKJmHyUxhadgxOcDZB02M0Qw/it64SiXEf4Vr2gLs
 mVy6lr/770jkEcURM3WnbFFJhHJ002vlLXs/le+OBnxUdIOs8eLeXobP1W9kwZSmrw0J
 VCc97YenxOmzN542x0Wik8MAXIL0yoxyFHHuM5uu5lSWGyzgjlEprTf6Y0hGbw/p2so7
 jvMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=aMQcbSLzLBmrwuyZs6S2O7MHq07TvJwO699r9IQPIh4=;
 b=Kh7Zi46UcTvCV0DmMs8jOI3WfhGMgzyjpQNHHMzVXparHo/8JaiWjINKn6dC0WEmCF
 x1zat+dcrXQv6XWthZgB2hlBpI4sTPLBXoFuKaNpqQR9YiSmR5INeo1SrYC4oOz9no7E
 LxavL0hOa1RJMh+0XtXPW5MJAwa0/BLKD/PiK4G92AYX2JEY60BQQTO9TsAj8TlvhxWQ
 BQgll6wlf1wL9u80DVNWb1YMoETYgQtPKQiAM0gIpPDK26Fr8iE+s6B1M1LhhwxpTTOQ
 67tmhKPEaLUilA39wzXaEVdBKdCX92VvIefdKsGmhc5zTyG0Ndg72sDpHJBcEOmafmym
 JFzg==
X-Gm-Message-State: AOAM530r2vXb2ueb6gcK5IlTSNDBXgxQ9JyostzN3X3Bdt3AUuheoi6M
 0w9dkGZVrBJP91QutSJ76nQUX3Sdz6zQCw==
X-Google-Smtp-Source: ABdhPJzBfLI/b/X/zAtB0DRZi0cmA9gyuZI4msuvynWx0IBcPFkYf+Nihc9fwRpx3Xmtwxl/vmzrng==
X-Received: by 2002:ac8:7686:: with SMTP id g6mr1531843qtr.54.1613703600476;
 Thu, 18 Feb 2021 19:00:00 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:c323:c101:d96b:34f1])
 by smtp.gmail.com with ESMTPSA id b17sm2468294qtq.56.2021.02.18.18.59.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 18 Feb 2021 19:00:00 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [CI 05/17] grub-shell: Allow specifying non-default trim line contents
Date: Thu, 18 Feb 2021 20:59:24 -0600
Message-Id: <d8746f219ac2e53431a9f6a2312bf06c1866b5d9.1613698435.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1613698435.git.development@efficientek.com>
References: <cover.1613698435.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82b.google.com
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
X-List-Received-Date: Fri, 19 Feb 2021 03:00:05 -0000

This will be useful for tests that have unwanted output from setup. This is
not documented because its only intended to be internal at the moment. Also,
--no-trim is allowed to explicitly turn off trim.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-shell.in | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
index 93e9f5148..b409962f1 100644
--- a/tests/util/grub-shell.in
+++ b/tests/util/grub-shell.in
@@ -32,6 +32,7 @@ PATH="${builddir}:$PATH"
 export PATH
 
 trim=0
+trim_head=664cbea8-132f-4770-8aa4-1696d59ac35c
 
 # Usage: usage
 # Print the usage.
@@ -212,8 +213,13 @@ for option in "$@"; do
 	echo "$0 (GNU GRUB ${PACKAGE_VERSION})"
 	exit 0 ;;
     --trim)
-	trim=1
+	trim=1 ;;
+    --trim=*)
+	trim=2
+	trim_head=`echo "$option" | sed -e 's/--trim=//' -e 's/,/ /g'`
 	;;
+    --no-trim)
+	trim=0 ;;
     --debug)
         debug=1 ;;
     --modules=*)
@@ -336,8 +342,6 @@ terminal_input ${term}
 terminal_output ${term}
 EOF
 
-trim_head=664cbea8-132f-4770-8aa4-1696d59ac35c
-
 if [ $trim = 1 ]; then
     echo "echo $trim_head" >>${cfgfile}
 fi
@@ -452,8 +456,8 @@ fi
 
 do_trim ()
 {
-    if [ $trim = 1 ]; then
-	awk '{ if (have_head == 1) print $0; } /664cbea8-132f-4770-8aa4-1696d59ac35c/ { have_head=1; }'
+    if [ $trim = 1 ] || [ $trim = 2 ]; then
+	awk '{ if (have_head == 1) print $0; } /'"$trim_head"'/ { have_head=1; }'
     else
 	cat
     fi
-- 
2.27.0


