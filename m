Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kmlkj-0004pj-7s
	for mharc-grub-devel@gnu.org; Tue, 08 Dec 2020 17:46:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:36770)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kmlke-0004gd-HS
 for grub-devel@gnu.org; Tue, 08 Dec 2020 17:46:32 -0500
Received: from mail-ot1-x343.google.com ([2607:f8b0:4864:20::343]:44129)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kmlkT-0000jQ-Bd
 for grub-devel@gnu.org; Tue, 08 Dec 2020 17:46:32 -0500
Received: by mail-ot1-x343.google.com with SMTP id f16so318553otl.11
 for <grub-devel@gnu.org>; Tue, 08 Dec 2020 14:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=AJnoAVPdll91VbXXDhwmrrpXbiqJy1TCunhdPzxA4KE=;
 b=GW/JvD3ms7IPYIiWRjmLbEBatCeYIk7OEzxGWm9rndpit/yawE/X6PD2FLcr8fH6PY
 6I1u25JvxcGzFKQVDDeTuYFtW8m6dL0/jIQB1d2Vw18q4I6aPGcqbCGB3a5nvzMYC4q+
 0sx+m6DuN2ZdqbAU/ObbZmYHL9wcI1Wpadk/iJJEHEITvEY4EnWSdZpFAUK87ibwq4Cv
 zmFSA48LQImzdxpasX27ophjD2YsIwetoE5YBedYM4IcI+S7SMiqQ7pkLoxL+FkSKMOY
 EX45nBv7GlQ7N0hrkbYYcdk7X+QrzfEjK9OPJZQJRComtDZHsmEZLD29nmoqSZ4eyn5/
 S5iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=AJnoAVPdll91VbXXDhwmrrpXbiqJy1TCunhdPzxA4KE=;
 b=RF7hbD7N10Dx3yKznFxG3UwVPFFIOWTI4tp4KtoDWKuXU0vjmujMktVZop6rB2t4sr
 0C7rKvuzZy+spsd6MF0sjZIRuFaeOlGfF7RQGD+VqJ4eVZqHf70+MkrlWhQz0TT+XHfc
 Me8Erz1rvlkxpddTylhgA2q8HLknwaq4ia99uw9Zi0sHCL3y4jbx4kPHHIQtt3r/EdIQ
 NENYwhF/at5YvIuM6ivD7kMtc5rTBDzO+KUwQ/6DVj056Oy1MpiWBy718eJzEYkfbWNU
 AcY9s2MDhs9c/o4LQem/12jgdPHgacv8RoIJFY8jLpC7aEuiq7+IOInXyxdqzy/DSMT6
 Ws2g==
X-Gm-Message-State: AOAM531xJ5XahVHi+gr9FbspcCobjOb7ez5mqYzYWbXGFsgJVGcd8B1P
 IRHcC+6+HnHKHkvmexa8+M/QZTDB0aYJJg==
X-Google-Smtp-Source: ABdhPJwwDpr1XzmJwHTf20c8+Iwv8uYvq4dqHD8QQ8gYRb/U/vW6kW5kXR5NlnlS5qwtmI7OiVH04w==
X-Received: by 2002:a05:6830:1f52:: with SMTP id
 u18mr299480oth.200.1607467575268; 
 Tue, 08 Dec 2020 14:46:15 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.attlocal.net ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id v8sm45538otp.10.2020.12.08.14.46.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2020 14:46:14 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v8 04/18] luks2: Remove unused argument in grub_error
Date: Tue,  8 Dec 2020 16:45:35 -0600
Message-Id: <0f28628e2a66c9d1e2f94b3e7ada3b7a3361aec1.1607466704.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1607466704.git.development@efficientek.com>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1607466704.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::343;
 envelope-from=development@efficientek.com; helo=mail-ot1-x343.google.com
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
X-List-Received-Date: Tue, 08 Dec 2020 22:46:32 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
Reviewed-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/disk/luks2.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 66e3b8798..402926680 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -200,7 +200,7 @@ luks2_parse_segment (grub_luks2_segment_t *out, const grub_json_t *segment)
       grub_json_getstring (&out->size, segment, "size") ||
       grub_json_getstring (&out->encryption, segment, "encryption") ||
       grub_json_getint64 (&out->sector_size, segment, "sector_size"))
-    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Missing segment parameters", type);
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Missing segment parameters");
 
   return GRUB_ERR_NONE;
 }
@@ -228,7 +228,7 @@ luks2_parse_digest (grub_luks2_digest_t *out, const grub_json_t *digest)
 
   if (grub_json_getsize (&size, &segments))
     return grub_error (GRUB_ERR_BAD_ARGUMENT,
-		       "Digest references no segments", type);
+		       "Digest references no segments");
 
   for (i = 0; i < size; i++)
     {
@@ -240,7 +240,7 @@ luks2_parse_digest (grub_luks2_digest_t *out, const grub_json_t *digest)
 
   if (grub_json_getsize (&size, &keyslots))
     return grub_error (GRUB_ERR_BAD_ARGUMENT,
-		       "Digest references no keyslots", type);
+		       "Digest references no keyslots");
 
   for (i = 0; i < size; i++)
     {
-- 
2.27.0


