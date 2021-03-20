Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lNPH8-0003ze-49
	for mharc-grub-devel@gnu.org; Fri, 19 Mar 2021 20:15:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33834)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNPH5-0003y3-Vl
 for grub-devel@gnu.org; Fri, 19 Mar 2021 20:15:28 -0400
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531]:43943)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNPH4-0002iz-2S
 for grub-devel@gnu.org; Fri, 19 Mar 2021 20:15:27 -0400
Received: by mail-pg1-x531.google.com with SMTP id u19so4762575pgh.10
 for <grub-devel@gnu.org>; Fri, 19 Mar 2021 17:15:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=122fKd4ABpNbksNuUsYCUtdlWZ59Pi5vcRFYmyseotE=;
 b=ODsQajTk3TmWgV10VshDV4rQTis+YQc3nOOh0No+NEFt1UlUQ6WlgmWOlrThXcQAFJ
 4HsSJgKPj5/B5s1BzSH6Ux4Yuu3nzRMarv9OdEIBKjprqLojzG9ZSmMxroqT3A3Cu/B2
 57PLFcsmuQlJiW9JjzaHVZoGKYo1/CTbvFAF1PlL53ExQj0EL8MGOcHMCHZvzMiPCZOA
 /gjmLbbE5CGPI/YJGLpraolQGpEZedEyv6hXcX2wFB4dARqDqAz4bPRlw5g2mPURdTsl
 Qpv4VoKHilG4jCHy0FwQRUHoOKXGRvYezA3UKxOwwEFtBY2X3f+gd1MIuIwiFS/BPiLO
 E8Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=122fKd4ABpNbksNuUsYCUtdlWZ59Pi5vcRFYmyseotE=;
 b=GrfPMSe9XnO0z4cn2qEzZ00QiPZuy1AXUsrvIabW+TJ+Xg6a6oDCoECpJhuMTifie6
 kU20O2sa+658tuAEmMsBREc8dUqddZrHEliSCcIO/nZAEwOxlLCgS4vSa58jrNy+bRPA
 0jgGry9RweZv7EovryrK0GjEbxL3JqIeOvxL9PmVT7fHN+uoo2rpZ8P9BMlah0aDZNSD
 Ro4HOdfIIHGEnp5zIBstG4/KKV8vzw2Pz7vd0RSOi2cKyI9t0x5ViL4+2y5xenKi1PtE
 9GJIr1tQ7TJCvAjBBK5YcyTDp3bBpeX5LAzVNBAkNFl8CX7BzvvCsatJdOSTFYwY7SNc
 xHFg==
X-Gm-Message-State: AOAM530IacveWLN7sOcM9tcYoro212adUYfyn05b6LaRgrCU/8FlosRb
 o1o2EyieiD3QfljiEgYau0uYXGWRg8ooKg==
X-Google-Smtp-Source: ABdhPJxfl4+VtefNnvbsVq9yCR/9ys+Hn79V5oB5iK1eHuI8K1HpKCccQw6cljMsr7AVh0ptWJPtCQ==
X-Received: by 2002:a65:4c0b:: with SMTP id u11mr4691997pgq.332.1616199323000; 
 Fri, 19 Mar 2021 17:15:23 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:ab16:db00:2328:d973:f35b:5c6b])
 by smtp.gmail.com with ESMTPSA id 2sm6400218pfi.116.2021.03.19.17.15.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Mar 2021 17:15:22 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 3/4] luks2: Add error message strings to errors in
 luks2_read_header
Date: Fri, 19 Mar 2021 19:14:50 -0500
Message-Id: <7a620e54750db45461853d7a563d58adedad5afc.1616198999.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1616198999.git.development@efficientek.com>
References: <cover.1616198999.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::531;
 envelope-from=development@efficientek.com; helo=mail-pg1-x531.google.com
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
X-List-Received-Date: Sat, 20 Mar 2021 00:15:28 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/luks2.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 4b259cbdb..2ed9e5a80 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -328,7 +328,7 @@ luks2_read_header (grub_disk_t disk, grub_luks2_header_t *outhdr)
   /* Look for LUKS magic sequence.  */
   if (grub_memcmp (primary.magic, LUKS_MAGIC_1ST, sizeof (primary.magic)) ||
       grub_be_to_cpu16 (primary.version) != 2)
-    return GRUB_ERR_BAD_SIGNATURE;
+    return grub_error (GRUB_ERR_BAD_SIGNATURE, "Bad primary signature");
 
   /* Read the secondary header. */
   ret = grub_disk_read (disk, 0, grub_be_to_cpu64 (primary.hdr_size), sizeof (secondary), &secondary);
@@ -338,7 +338,7 @@ luks2_read_header (grub_disk_t disk, grub_luks2_header_t *outhdr)
   /* Look for LUKS magic sequence.  */
   if (grub_memcmp (secondary.magic, LUKS_MAGIC_2ND, sizeof (secondary.magic)) ||
       grub_be_to_cpu16 (secondary.version) != 2)
-    return GRUB_ERR_BAD_SIGNATURE;
+    return grub_error (GRUB_ERR_BAD_SIGNATURE, "Bad secondary signature");
 
   if (grub_be_to_cpu64 (primary.seqid) < grub_be_to_cpu64 (secondary.seqid))
       header = &secondary;
-- 
2.27.0


