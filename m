Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n3sA2-0008As-ML
	for mharc-grub-devel@gnu.org; Sat, 01 Jan 2022 23:08:00 -0500
Received: from eggs.gnu.org ([209.51.188.92]:41680)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n3s9x-00082R-8q
 for grub-devel@gnu.org; Sat, 01 Jan 2022 23:07:53 -0500
Received: from [2607:f8b0:4864:20::f30] (port=45031
 helo=mail-qv1-xf30.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n3s9v-0002Dq-Pk
 for grub-devel@gnu.org; Sat, 01 Jan 2022 23:07:52 -0500
Received: by mail-qv1-xf30.google.com with SMTP id kd9so27974607qvb.11
 for <grub-devel@gnu.org>; Sat, 01 Jan 2022 20:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=C6umAtiRcxVyB4kbAIJzEN1sqb/MwnGnAYMzZR8FcX4=;
 b=4QvbxH/jRiJCrk8qrmum1MiSa8ACgL4Z5vNKIY9AanSkmPw/uca3xslgOV/C0Ki5hv
 2Bnlv3WODIZ5HfJG0mAjWRRi7kcKKL1F6Jkj84y98fEtrCZLX0wwVVVW1zLWgrx3WC3c
 zPaWFuOKl/Qs7I6hyFoTcvSL2SQQP0krrokffOgoUZynrdnSMuHmi7nC/ZSZkDJiKUvW
 J1ll3tS6YVvdrjDmlcAYMb13Z/cird3DITVbm/vKdwXcpzYXm5tOnjj+Q/IASv9tdKe9
 u58J1GBQBLFXBKe/xGou8JtyhSGWTNgShHIRRxxQL2Wdx5bbqKheiL2YzvBTVGbkzZ61
 iH9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=C6umAtiRcxVyB4kbAIJzEN1sqb/MwnGnAYMzZR8FcX4=;
 b=jFKj7oZ7M7/jmLxdxn8WJEiki9BaIn0NAO4RkJBg+lGDEv3/dvywCj8dHOVv0eglRx
 EN4iLoj6oMSbPSHDDAAyG+sV74PYg/LqsxJvwY8zP8G7Z6zb8KGTeq6NrblAq/UOcOcw
 RoNJPsGGHyFqxLa0glwQ8XbuEXlneh4mbdi1Q0zc+w2ReETkB1Y6oCR8hzO5q0vcheJf
 AsMoUSR7hKsQCi4Z4N5Mt/FzysY+iImBqiMPf8iaUVyYMeZQvjQceekbV7fbPD+yDAfv
 /JHzHc8z5efYO32eNY/yY0NDfNVLOvnXO3cy8YeM3Tg4uEBePe3/7Il0ZEuURO+2+zmW
 ZiOA==
X-Gm-Message-State: AOAM531uImTbaA+67xeK5oQ1Npq2LKqrg1ko4/yvIV+zZbN351sohi+m
 qJdrlM7GcAjdv6EmImQ/qUyEtA==
X-Google-Smtp-Source: ABdhPJznr62XIP92kw1FNPgMzSRf7AzalPrzO/rR4t8txm8n1DHcuY5WZdvL9FtKj4EurTgpT9W5YA==
X-Received: by 2002:ad4:5d66:: with SMTP id fn6mr38000994qvb.104.1641096470925; 
 Sat, 01 Jan 2022 20:07:50 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id 137sm22660725qkm.69.2022.01.01.20.07.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 01 Jan 2022 20:07:50 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 09/12] grub-shell: Add --verbose to mkrescue when $debug is
 greater than 2
Date: Sat,  1 Jan 2022 22:07:19 -0600
Message-Id: <16e95b1aa09a934dba81b27cad154258e13b6558.1641095841.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1641095841.git.development@efficientek.com>
References: <cover.1641095841.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f30
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f30;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf30.google.com
X-Spam_score_int: 8
X-Spam_score: 0.8
X-Spam_bar: /
X-Spam_report: (0.8 / 5.0 requ) DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Sun, 02 Jan 2022 04:07:53 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-shell.in | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
index 78f27339f..eb8f43ff2 100644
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


