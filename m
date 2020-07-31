Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1Tka-0007Zy-Ti
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2020 08:03:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45462)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1TkZ-0007Vy-3b
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:59 -0400
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e]:38863)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1TkX-0005YW-At
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:58 -0400
Received: by mail-pl1-x62e.google.com with SMTP id m16so17179415pls.5
 for <grub-devel@gnu.org>; Fri, 31 Jul 2020 05:02:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=gKInpBVsz2ooyvDmX6X4DXqI4AcDVqpadhek8s8eqE0=;
 b=cDCwUA+an/qhJNeV03vPcv6wtgKtJhI0vnLjHJoye7GfDhIEM7AqUBH5mJWhFACoW8
 LapJEVX8CHIRO3CeiFt+QhWyy1n4l5CJFWbFite7oG1Ms1s7EIv5xJPlo7nIb18VfHyW
 P/aKK1G30Q7aVCIcMdYjy3a7AUPpvTrKQZ7ZEDXiQqThby/ynx5XACmSFVVF8N/mh8qM
 D0HyG14pvWH1mk+miNCElJ5ShXgHahxGGISTlHgXyBSVisIgoxua/qibB1p6kKpt/eSD
 EzpcQ6AI638mKJTScp5IL0uf9JUuHOKfSbuml9B3UUNxdjwXigkPudkGAZzlRtkR1agi
 NpVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=gKInpBVsz2ooyvDmX6X4DXqI4AcDVqpadhek8s8eqE0=;
 b=S2LvbeWkEyTgOsJZto55eS8fBWCObTSsLBEwCL//qgbxrljx1yg3nHBqQodguQWozD
 7DsZCol3V8cHhRRvrcbOjPKbjEqAuH6qLJUHrO0vAau/gDJVGbKAkNjLyJBjQlmUQPvv
 QjP5rpFzkbCABsmKc5cwiV0wpsXzGlOSsWy4YRlSwYDat/NJp6htJug9yg+ZrvBP+GO6
 RXa3B2Oi2Q0eYE+5KvJR2dGWXkxv2o84t4xN7ObxHLqUgzcQ176SB6P5jl+xgl/844j/
 G/MbhrEjguGRdXQgP+/pKG2BS2qZjjUjM5wawtWXdlg08QON6UKx2QWQVhdJeSwruLCH
 nFOw==
X-Gm-Message-State: AOAM5330a5FlDEwI/Sj6b9to1BdfxSk35HUlTlIocP4vQ10autBA2I+S
 Qa6xYyOqz4JjMGrJg9T34uYqgGU0MrY=
X-Google-Smtp-Source: ABdhPJzq0PiMhod5J8F7wR3p+dwlJIoOB9J3F9pXBW6+F4qlff6IP5ePU65NyguCYhoNEFbENlAi5w==
X-Received: by 2002:a17:902:b685:: with SMTP id
 c5mr3348609pls.115.1596196975751; 
 Fri, 31 Jul 2020 05:02:55 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id o4sm9781590pfd.25.2020.07.31.05.02.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 31 Jul 2020 05:02:55 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [CRYPTO-LUKS v1 17/19] luks2: Ensure that bit fields of
 grub_luks2_digest_t in luks2_parse_digest are initialized before returning.
Date: Fri, 31 Jul 2020 07:01:58 -0500
Message-Id: <37457f27da169a8ae5545608fe08a2340d9792ff.1596196383.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596196383.git.development@efficientek.com>
References: <cover.1596196383.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=development@efficientek.com; helo=mail-pl1-x62e.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Fri, 31 Jul 2020 12:02:59 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/luks2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 28d9fe0e0..58bb4b9ef 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -230,6 +230,7 @@ luks2_parse_digest (grub_luks2_digest_t *out, const grub_json_t *digest)
     return grub_error (GRUB_ERR_BAD_ARGUMENT,
 		       "Digest references no segments", type);
 
+  out->segments = 0;
   for (i = 0; i < size; i++)
     {
       if (grub_json_getchild (&o, &segments, i) ||
@@ -242,6 +243,7 @@ luks2_parse_digest (grub_luks2_digest_t *out, const grub_json_t *digest)
     return grub_error (GRUB_ERR_BAD_ARGUMENT,
 		       "Digest references no keyslots", type);
 
+  out->keyslots = 0;
   for (i = 0; i < size; i++)
     {
       if (grub_json_getchild (&o, &keyslots, i) ||
-- 
2.25.1


