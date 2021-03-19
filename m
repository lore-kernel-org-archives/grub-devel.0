Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lNONx-0001Ca-M0
	for mharc-grub-devel@gnu.org; Fri, 19 Mar 2021 19:18:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52850)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNONw-00019s-1H
 for grub-devel@gnu.org; Fri, 19 Mar 2021 19:18:28 -0400
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531]:42771)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNONs-0003ex-CQ
 for grub-devel@gnu.org; Fri, 19 Mar 2021 19:18:27 -0400
Received: by mail-pg1-x531.google.com with SMTP id f8so1265360pgi.9
 for <grub-devel@gnu.org>; Fri, 19 Mar 2021 16:18:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=OzC81zWkOkDE1E/JKso8baVww6AdIOB0tCwgO9CdKtA=;
 b=e8FkztkUwnTQoeCzuKdZmPkHgCO47PCjYkp+AMHt3gqb0IqSuoms1WbnZmeYeZuPjP
 /N4+9Norp+pz77PzdRqB6OvyscdxBSOOijMltYD5otmCmZAJSK5AbquXotgOYbGAYISW
 YG4NlUgjNbctbIW+niDX5No+XpjEIIzVESx9tPxw6/Hn5TsBYYrelldhoMjESiqQJsYf
 Kp1btV7Cy53MPtMuKIpFtBs0hrOPtUOStR98ezTaCU/7dbAKH8VslKoHCT/IN+9IbriU
 TOqL9rr0qoEPIP+Xjq6dkwTgXdXHoAc/LGRRTGX6+zSa63iALUKRiwZGPET/DLMt3B01
 d5+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=OzC81zWkOkDE1E/JKso8baVww6AdIOB0tCwgO9CdKtA=;
 b=djVVrCDUmoGkbMFpEMt9EH8DNbhzbuuTiNSvFqje3jnbxDqpyzQLRUng1ld90dYqPQ
 AgneadArt94EeiMew6EXgAiavBmws7q6KklRGokXlSJNCfAWTd0IxZMilvLtegffd108
 G9ENJxZo7wuL6ksxP/RuCKpaP+Yf098iVidcAn7Duf8aRSUsHzYcDDO0HfFTaWb7SHxP
 hhM4XkInzOsV1RO9Vh/kJlfdiHx/ZsViFpvkKwMAggVkp7IwoCo4BGuYwEBfFZzEPt0D
 8yk9QoOabujocVUPRC5WNdXHEppR04dmjVd35XTyebHfL12B13nm8SSzQc8x+n93NMB6
 xByQ==
X-Gm-Message-State: AOAM533Gvus+cZelMlkEZkemnB7m3Y80xN0lYuLIWTtef2oz5x7xtOE8
 CZyd7aAwmbY6A1M6k69dAjHJE+2GEchOGQ==
X-Google-Smtp-Source: ABdhPJzgglPVEpKXkbmwbXC3Z1C4Yb+/TEvTaytSK348mVnL+QM4XY/JWpWgCisiAPaMwDCRFtw0oA==
X-Received: by 2002:a63:a10a:: with SMTP id b10mr13141706pgf.121.1616195902762; 
 Fri, 19 Mar 2021 16:18:22 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:ab16:db00:2328:d973:f35b:5c6b])
 by smtp.gmail.com with ESMTPSA id f27sm6477690pgm.81.2021.03.19.16.18.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Mar 2021 16:18:22 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PROCFS 4/5] cryptodisk: Add header line of field names to
 (procfs)/luks_script
Date: Fri, 19 Mar 2021 18:17:45 -0500
Message-Id: <923a2d7d6f41fd51dd87bb008c71fb6ea127826d.1616194850.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1616194850.git.development@efficientek.com>
References: <cover.1616194850.git.development@efficientek.com>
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
X-List-Received-Date: Fri, 19 Mar 2021 23:18:28 -0000

Its not obvious from the grub shell, nor is it documented anywhere, what
the fields in each line of (procfs)/luks_script represent. This makes it
easier for the user to comprehend the meaning of fields directly from the
shell.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index be97dfab9..6b1d73fd3 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1219,6 +1219,8 @@ luks_script_get (grub_size_t *sz)
   grub_cryptodisk_t i;
   grub_size_t size = 0;
   char *ptr, *ret;
+  const char header[] = N_("<type> <devname> <source disk> <uuid> <sector "
+			   "offset> <sector size> <cipher> <key> <options>\n");
   static char errmsg[] = N_("Can not list more than " STR(MAX_ID_PRINT)
 			    " crypto devices.\n");
 
@@ -1246,11 +1248,11 @@ luks_script_get (grub_size_t *sz)
 	size += i->keysize * 2;
       }
 
-  ret = grub_malloc (size + 1);
+  ret = grub_malloc (sizeof (header) + size + 1);
   if (!ret)
     return 0;
 
-  ptr = ret;
+  ptr = grub_stpcpy (ret, header);
 
   for (i = cryptodisk_list; i != NULL; i = i->next)
     if (grub_strcmp (i->modname, "luks") == 0 ||
-- 
2.27.0


