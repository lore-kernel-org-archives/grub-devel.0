Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lRmbM-0006yd-Qi
	for mharc-grub-devel@gnu.org; Wed, 31 Mar 2021 21:58:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51178)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lRmbH-0006l1-KS
 for grub-devel@gnu.org; Wed, 31 Mar 2021 21:58:23 -0400
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f]:33287)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lRmb5-0007KF-Q1
 for grub-devel@gnu.org; Wed, 31 Mar 2021 21:58:23 -0400
Received: by mail-ot1-x32f.google.com with SMTP id
 s11-20020a056830124bb029021bb3524ebeso816895otp.0
 for <grub-devel@gnu.org>; Wed, 31 Mar 2021 18:58:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=5KWZtJnExBivsd4l7weck3gjYozbdc4g8eak+e2MaiE=;
 b=aihOJHJIbpZboMp3h7kpFsna3AbrP1MM+zi2IqY4UNf1VikZ9PnJEKgBh6BV3XBfwv
 AIKIjeJLOPEORqmrqf6gq29EXF3MTK9Czl3BKUWCmc/mPZPh+IKRW67UXhGNptARDVoV
 AXX7yEu/0Nw/IsLLo2oAg+bNMsi6kStrVZIGMX8zMHYNF9/7goCTfEW0GqnBx+pFGNcC
 8Y9Z5iatasNkLEGNVEnqdbjQHRGgP54Xt2UBwTC43TCx1H7TqxVg/ij5N52W1eYxN6Lh
 xD5fRtWzJfkrMB8Hvv9CB8e/Cgsvk7IKQp0eBmIYtJ76K0IToFoiLyysY3d/CX23VFj9
 826w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=5KWZtJnExBivsd4l7weck3gjYozbdc4g8eak+e2MaiE=;
 b=ULw6TpgF2wphQml3dY4fEUmx3qZPFbqVY4QDHpyARhS9a4HJDt+DeyOchuT0IDdwGk
 tQ/IZ0MaDvLjTTEiqHdwe2kv23xsy4aNO4JdgqkX9wMzDZQ4iDtGL+VgK5vD5oN8Bb2R
 p2ZoW+VqNLiQ/JKGpW41qspd/bNKLkbZw0BmuheCG0PqNKYFM8OoioC2T3v4ra83NGSJ
 CvPrdyzyPCDx5Cw/5yarEtCFZEBwC3+L5MKKMDEtBknY40oHcLLbgxJNJ1QCML/A61P0
 0HYAGZDnJBNc5zfuAc8BXGkTV0/NxIXWiGVrYiG7YxNxrrLH0eYp3IakfwWW8hZGfgTV
 cZPA==
X-Gm-Message-State: AOAM532329VphYpkaPadGzfZQsneGYFyAeUOwyF1rVP7vSEyPUjq6NJT
 UEdLH06y4DKtbdaJ+RaDlT4HlAYK/Iqd5w==
X-Google-Smtp-Source: ABdhPJyBSB7yMu7M9UwkmwwFfukDxlpzfGxN/OTNGb/nGP5/R+YXSt1XUbdMZ+biUb53y2cq4dLz2A==
X-Received: by 2002:a9d:5c9:: with SMTP id 67mr4875896otd.28.1617242289814;
 Wed, 31 Mar 2021 18:58:09 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:ab16:db00:1cb0:2038:b70a:65b5])
 by smtp.gmail.com with ESMTPSA id z25sm902960otj.68.2021.03.31.18.58.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 31 Mar 2021 18:58:09 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 09/12] grub-shell: Add --verbose to mkrescue when $debug is
 greater than 2
Date: Wed, 31 Mar 2021 20:57:48 -0500
Message-Id: <856877947b632ea2f219fd31ca65dbe49e2035c4.1617240986.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1617240986.git.development@efficientek.com>
References: <cover.1617240986.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::32f;
 envelope-from=development@efficientek.com; helo=mail-ot1-x32f.google.com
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
X-List-Received-Date: Thu, 01 Apr 2021 01:58:23 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-shell.in | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
index 198b03057..854508750 100644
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


