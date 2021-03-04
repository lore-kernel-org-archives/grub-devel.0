Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHcoW-0006UP-5s
	for mharc-grub-devel@gnu.org; Wed, 03 Mar 2021 20:30:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35850)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHcoR-0006Rb-PA
 for grub-devel@gnu.org; Wed, 03 Mar 2021 20:30:00 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d]:33256)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHcoN-0001hZ-IK
 for grub-devel@gnu.org; Wed, 03 Mar 2021 20:29:58 -0500
Received: by mail-pl1-x62d.google.com with SMTP id c16so5667409ply.0
 for <grub-devel@gnu.org>; Wed, 03 Mar 2021 17:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=hCDWWwirCBY7iFrzo2z6HQUSHfn/UhwQs5oBhO1RbNQ=;
 b=CaisIikop4oiNT/XoeI5DJFPg3sOcBxaAqE8at+k/Mx1vvpu4GaIfBvDInxVV72S21
 7Opwij8FDhmvcMN2+z9ghSB4Um7r9zMZXt0uE5zZTu8rypq8v4Shp5GqGWsNogexmXI9
 5hEtO6Z3INeC3riFb+FUV3NTosglPQAUYXSr0FAQkd9AbCT1C1m0vL5iaJREoKYdcn2y
 rp/qztyRXiStMoP05Rz29NRtfoZxvcx1moenUyPNVNh9OCqfVg5xGUZvazZaI5AD0+TK
 +LgofBsCEUerJ53To0ew+h2DOibKjsM8uJYSCqEFU6DV5u6X79Ky6JmU5XuYLF/fqupT
 b58w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=hCDWWwirCBY7iFrzo2z6HQUSHfn/UhwQs5oBhO1RbNQ=;
 b=nPrgUwsVY1HLv1IliofHSDh908e9Yepr0yiSrSRoRHgN/gTnesQYwIJJNbqEpo6sJB
 UJdOWPC6mvK848X54a+crNTW4jVXPdODmadwaT/ao03YzNWxZOWlU2kfIBdWZSPJVhEA
 feWieFUF8r3j+VGaLgFRn74UQ4abAJ5ZUKg8vCb2nVvIg2FNGS+NVFWmt10Lo0GLsD4O
 rS8lodTMFXMazhLRRRBc/Jl1GQsgKQCULSe5ZHyBF+JlF0lvkdtqO2U2IVIz5/dzj0/Z
 7EIRon+PSxVElheWKMK9zJoyfu/GEEeGijK64vv0oQbAHK1KhqAyqUGGxQHF6Toyr9Ho
 4fzA==
X-Gm-Message-State: AOAM5330JN60ncCrvNeSUHA9RrsIg6QOLJ8Kl7WLExVE2HEJT8nqLAF0
 mZie9YGY0f8q9GIkIq5VJMqfxp3SsnQmPA==
X-Google-Smtp-Source: ABdhPJxGYImRcg9bOB2avfdlsl5tLbydn4oU0gpuHa2GVLHON2GP7VPs9ay97ENihcG+8SnloGVjCQ==
X-Received: by 2002:a17:90b:941:: with SMTP id
 dw1mr1949149pjb.35.1614821393351; 
 Wed, 03 Mar 2021 17:29:53 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:a76b:9596:1e1a:28ee])
 by smtp.gmail.com with ESMTPSA id c193sm318190pfc.180.2021.03.03.17.29.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 03 Mar 2021 17:29:52 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v5 04/13] dmraid_nvidia: Format string error in grub_error
Date: Wed,  3 Mar 2021 19:29:09 -0600
Message-Id: <f5d49127bbfc02ee4eb3fcba40d1da28cb6b7576.1614820843.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1614820843.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614820843.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=development@efficientek.com; helo=mail-pl1-x62d.google.com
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
X-List-Received-Date: Thu, 04 Mar 2021 01:30:00 -0000

The grub_error has a format string expecting two arguments, but only one
provided. According to the comments in the struct grub_nv_super definition,
the version field looks like a version number where major.minor is encoded
as each a byte in the two-byte short.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/dmraid_nvidia.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/disk/dmraid_nvidia.c b/grub-core/disk/dmraid_nvidia.c
index 4d2fb04d1..6372663e6 100644
--- a/grub-core/disk/dmraid_nvidia.c
+++ b/grub-core/disk/dmraid_nvidia.c
@@ -122,7 +122,7 @@ grub_dmraid_nv_detect (grub_disk_t disk,
   if (sb.version != NV_VERSION)
     {
       grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
-		  "unknown version: %d.%d", sb.version);
+		  "unknown version: %d.%d", sb.version >> 8, sb.version & 0xFF);
       return NULL;
     }
 
-- 
2.27.0


