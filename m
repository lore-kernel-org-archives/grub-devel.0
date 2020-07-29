Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k0tzI-0002ed-OM
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2020 17:51:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50640)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzH-0002cQ-54
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:51:47 -0400
Received: from mail-qt1-x844.google.com ([2607:f8b0:4864:20::844]:45075)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzF-0006IH-F1
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:51:46 -0400
Received: by mail-qt1-x844.google.com with SMTP id s23so18835674qtq.12
 for <grub-devel@gnu.org>; Wed, 29 Jul 2020 14:51:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=HzwaBqvSARYiUTny13U/q2ApI0en0ETtfmQRQtRl5GY=;
 b=C5gUFess7YLk8gCRHird06c/g/AoIBAbcWnBxXuz5VKitBPzcz7ebR6Viv4MvTFv2u
 7lRq6F99/Wf6lK6HROHXtu6r22tcboKqBBY7iLlKaUIqpHKUSwk3rcQPyhDEtmvfeJFY
 pgHDpMyF70TWmHzzzIPyUdfTirZ5jcWGmWqDm6Tzk9plKepvEWF8xFYzOjYiCtnzberU
 wl2l5mf6QXAW2KGB1vBK4nLZVbYCI7jJMiHKKbPc2CenpFqwdpVpUz1Z8Ij+T64Ao+0c
 rWI/rX6VnHzQi7UKjkTYmu8fyCCOBZQ/WmcVENsXSh0fCFMHMTzq97rgJhGYt1z4nqiZ
 9bQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=HzwaBqvSARYiUTny13U/q2ApI0en0ETtfmQRQtRl5GY=;
 b=Zv6Ndwkx98DdIi0m9bhdDamjzSs48PHfFgIFjJVHLlD2gia2XlLyEOz1Dyyj9eDp88
 ucrmN1la4W2FpzDMUIWpCh4bKSto6JBWNf4XJCC8hd8gMgOxGzJ9SDuqjwQL5we3n307
 0WLhDwEhPpq6lFAKVl9RI/EJKduYSBFti16F6E6hZX/yqc41WvBp8/hGJZvCpRcFJxOo
 DTSFGpEi8VEOPdRTlf9UvjLDEMk+Hl2uNi2+HcG/CfrhtXTvCHCpolf3v2dZ/JpaSErU
 mNncaMpCuPReVcGCxoRHd01aYB3EvIXFrV+BwyfD/zBjYv9prWwf96PAP8GvcghvwGyz
 /0ew==
X-Gm-Message-State: AOAM531zhyI2ih5blSlOd0vzu0CQXx2VqrK5zkqTj4Dn04r61f3x1rR8
 iSl4UafNY60YPif89RqiWev58qBhj3qm6Q==
X-Google-Smtp-Source: ABdhPJzgmAgbkb1NhmyF4WbL8fzQDSwI/cpPjVmk2AIMLizXPqXtzbZtG7Ur5bpHEoWPBVK93g6Skg==
X-Received: by 2002:ac8:b01:: with SMTP id e1mr38306qti.98.1596059504179;
 Wed, 29 Jul 2020 14:51:44 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id n127sm2804165qke.29.2020.07.29.14.51.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 29 Jul 2020 14:51:43 -0700 (PDT)
From: development@efficientek.com
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [PATCH 01/17] configure: Add Ubuntu dejavu font path.
Date: Wed, 29 Jul 2020 16:50:06 -0500
Message-Id: <f38d3f6d3d8f0f826296898f50bb1533a7f397b2.1596056714.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596056714.git.development@efficientek.com>
References: <cover.1596056714.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::844;
 envelope-from=development@efficientek.com; helo=mail-qt1-x844.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, URIBL_BLOCKED=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 29 Jul 2020 21:51:47 -0000

From: Glenn Washburn <development@efficientek.com>

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 configure.ac | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configure.ac b/configure.ac
index 7c10a4db7..c6b0ef499 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1678,7 +1678,7 @@ fi
 
 if test x"$starfield_excuse" = x; then
    for ext in pcf pcf.gz bdf bdf.gz ttf ttf.gz; do
-     for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/truetype/ttf-dejavu /usr/share/fonts/dejavu /usr/share/fonts/truetype; do
+     for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/truetype/ttf-dejavu /usr/share/fonts/dejavu /usr/share/fonts/truetype /usr/share/fonts/truetype/dejavu; do
         if test -f "$dir/DejaVuSans.$ext"; then
           DJVU_FONT_SOURCE="$dir/DejaVuSans.$ext"
           break 2
-- 
2.25.1


