Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1Tk6-0006QE-0H
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45106)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1Tk4-0006OA-5w
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:28 -0400
Received: from mail-pj1-x1044.google.com ([2607:f8b0:4864:20::1044]:54744)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1Tk1-0005TQ-Rr
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:27 -0400
Received: by mail-pj1-x1044.google.com with SMTP id mt12so7168374pjb.4
 for <grub-devel@gnu.org>; Fri, 31 Jul 2020 05:02:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=OtXbIK5YltvKr3e/Of9IbfYv6UvVjT3InzyvW/Av4zY=;
 b=ep4JXLsF9QPvwhWr1LYUSDnZcl+jb8but6plHYXImHivztSDkpV2PS5Ds24V70jwV+
 /VrtCxXLeFnf67bJ6hpM8jxMcbWMTg5WjdjU5b1mpjhgXSXYxQLP9Xfo16FYQaLeMOzp
 tYXWkHooguBS26Q1plpTrEUbvNPfQWwqDAkV2JBHZ3biY/7jYgUn7sAKaygoIpsnEkWw
 YYNQOqoaLK2AaOo10MZayLpUTqohnFZxOdhIXXdBB+ZMD0Jh/xgdv9tdkektNKRUtMgo
 T9EktoOoRE778Qeb85AH4lbMvldUIVIFsIV7G2D26QzT7jmY0xDAzcZU99ccimyTKveM
 EKlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=OtXbIK5YltvKr3e/Of9IbfYv6UvVjT3InzyvW/Av4zY=;
 b=ZY/f2k55+YhzwywOspEyrBGBXjvkp6sBJen+WeMbtJEgTI8ImJZtnxpKYI8L2+st7c
 01+vtXojPT1a9YZY/uXrcKCQM5P/lBZGOS4c5+z2obAGlUlMc6DNvkOW+niVIYYlPxBZ
 Lnt4CVblEZNMFwCez+mIdQ+krep8Eevg3JAKRDr2wW83XgOHxCarwWzZzEzot0pflQQt
 Jrpi9I5mihxg/JBfRUzd3ipwiyNKESKWT9c7vT0Vl0fpZA4d2/QLy3P9D75E425Ud7D8
 0Q0Qb1yIBAkni+DAqbminLsJJlzPvj3BedN/l8tWs96GFCoxSbyPDi+8AK2j5M/wXhUY
 MCqg==
X-Gm-Message-State: AOAM530mbcbtEr13h3rS9QYtye1MrGbsEBRrP+A6RwUZZs403Bdd3Qle
 mpFAIF74AQZHJwdWCp86NDbL18x8OCw=
X-Google-Smtp-Source: ABdhPJxQ9vIxV4GXWDmq4CfznCDCOvLDm56sHcR1bIcQPvs90hNZ8CPd9cXU9WPczlmhq0c+TGNmKg==
X-Received: by 2002:a17:902:9f85:: with SMTP id
 g5mr3248549plq.13.1596196943805; 
 Fri, 31 Jul 2020 05:02:23 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id o4sm9781590pfd.25.2020.07.31.05.02.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 31 Jul 2020 05:02:23 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [CRYPTO-LUKS v1 01/19] configure: Add Ubuntu dejavu font path.
Date: Fri, 31 Jul 2020 07:01:42 -0500
Message-Id: <f38d3f6d3d8f0f826296898f50bb1533a7f397b2.1596196383.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596196383.git.development@efficientek.com>
References: <cover.1596196383.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1044;
 envelope-from=development@efficientek.com; helo=mail-pj1-x1044.google.com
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
X-List-Received-Date: Fri, 31 Jul 2020 12:02:28 -0000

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


