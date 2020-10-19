Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kUeKh-0000fx-5m
	for mharc-grub-devel@gnu.org; Mon, 19 Oct 2020 19:12:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40768)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kUeKe-0000ZY-8U
 for grub-devel@gnu.org; Mon, 19 Oct 2020 19:12:48 -0400
Received: from mail-oo1-xc43.google.com ([2607:f8b0:4864:20::c43]:39147)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kUeKV-0007Up-1t
 for grub-devel@gnu.org; Mon, 19 Oct 2020 19:12:47 -0400
Received: by mail-oo1-xc43.google.com with SMTP id c10so396759oon.6
 for <grub-devel@gnu.org>; Mon, 19 Oct 2020 16:12:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=MurjfgJq8Xj5T7uAyFe6s+Zd7OT3EhlvJq6MrL2KYyA=;
 b=mxoAZkBzXlonV2avgFndPzb39iP3Y/wTDPsN2TlqsziBN72+a5loV9bGWzgA7Z/rwG
 nq1uacZ+OvJxlqWCvw0AVuD+OsMmeAZl3ltmfF8cS9Ww10G8jbB8vnTF5g69WxegcEm9
 mlzn/+9YiMeh9/9vV6DWaZsqn8Ecc6mhTjFCWBqeXqbg2hQvwzd/NKtbtlPb7dVllhz8
 gI4B4mfLjj1vtZF6OM3GxbB/bYGHGgNldGrDfmhBYplRtpuVsajgLnI9wYFMLQhLioJv
 hj9Hk3RGUK5TzKUAWxBx7nT4WTJCIhouknQIeKAKenmwHem6fFExZRiR2W3daxIPnb08
 OVmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=MurjfgJq8Xj5T7uAyFe6s+Zd7OT3EhlvJq6MrL2KYyA=;
 b=NVsmy0vsnvfyqZQXN5EzVA37D2DiMW74SiR9Dnd91st6sX+cFbLQV/VJoXAHQgyjF4
 joVhKh5h6zh8JVjsxWktrRiCGodwtpETgXujLAkW2PR8JwmBETDkRfPrGcf7tfsSveWJ
 by4SoGN+l3cBDk/+N7DBc+ByLAZPTXrMiiqBzmJtCBblKz1m5ExNpCrwG2UiEWe+9fNN
 uxIs4GqT/k2vK/ksC55fU0WWZX+49cAoUQEoj2xT+MgG/Krwt6+aufXhJj25evsMb0yl
 tb8kXZiFijxHhOqr8JyWNSN0LEs5nphXe4drvN7Fy2kbnj4jHTDubgetv6kXq/V5Gywf
 ZJjA==
X-Gm-Message-State: AOAM532OgSOIpW+RlD9RZh4/I5YWiNKT8oTSLsTuJ5HLzpN8i0us/aGf
 XbjdFs6AH6gKA7UMBCsakqCtMuKYOd4idw==
X-Google-Smtp-Source: ABdhPJyrYjQxsKQq9XNYVoeXxpoPxZbKgzKTPeOQY9u56E42fGztmu0wisG+5AC8iWmTgfivUQb3Tg==
X-Received: by 2002:a4a:cf09:: with SMTP id l9mr1679539oos.30.1603149156575;
 Mon, 19 Oct 2020 16:12:36 -0700 (PDT)
Received: from localhost.localdomain
 (47-218-232-180.bcstcmtk03.res.dyn.suddenlink.net. [47.218.232.180])
 by smtp.gmail.com with ESMTPSA id d27sm310848otc.6.2020.10.19.16.12.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 19 Oct 2020 16:12:36 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 05/10] cryptodisk: Fix cipher IV mode 'plain64' always
 being set as 'plain'.
Date: Mon, 19 Oct 2020 18:09:53 -0500
Message-Id: <e8e069cae5943cdb41177d8402f0f6978a556886.1603148099.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1603148098.git.development@efficientek.com>
References: <20201009100122.GH2088@tanuki>
 <cover.1603148098.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::c43;
 envelope-from=development@efficientek.com; helo=mail-oo1-xc43.google.com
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
X-List-Received-Date: Mon, 19 Oct 2020 23:12:48 -0000

When setting cipher IV mode, detection is done by prefix matching the
cipher IV mode part of the cipher mode string.  Since "plain" matches
"plain64", we must check for "plain64" first.  Otherwise, "plain64" will
be detected as "plain".

Signed-off-by: Glenn Washburn <development@efficientek.com>
Reviewed-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/disk/cryptodisk.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 13af84dd1..a3d672f68 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -501,10 +501,10 @@ grub_cryptodisk_setcipher (grub_cryptodisk_t crypt, const char *ciphername, cons
 
   if (cipheriv == NULL)
       ;
-  else if (grub_memcmp (cipheriv, "plain", sizeof ("plain") - 1) == 0)
-      mode_iv = GRUB_CRYPTODISK_MODE_IV_PLAIN;
   else if (grub_memcmp (cipheriv, "plain64", sizeof ("plain64") - 1) == 0)
       mode_iv = GRUB_CRYPTODISK_MODE_IV_PLAIN64;
+  else if (grub_memcmp (cipheriv, "plain", sizeof ("plain") - 1) == 0)
+      mode_iv = GRUB_CRYPTODISK_MODE_IV_PLAIN;
   else if (grub_memcmp (cipheriv, "benbi", sizeof ("benbi") - 1) == 0)
     {
       if (cipher->cipher->blocksize & (cipher->cipher->blocksize - 1)
-- 
2.27.0


