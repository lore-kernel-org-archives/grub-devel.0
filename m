Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lCvpU-0006Xy-7s
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35766)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCvpN-0006Ni-DJ
 for grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:33 -0500
Received: from mail-qv1-xf34.google.com ([2607:f8b0:4864:20::f34]:38432)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCvpI-00009Q-Kl
 for grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:33 -0500
Received: by mail-qv1-xf34.google.com with SMTP id p12so2001825qvv.5
 for <grub-devel@gnu.org>; Thu, 18 Feb 2021 18:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=WGvd8DNmxLLyBVUhjRNudy+35DXe2x7dv/FgnZoQfyY=;
 b=REy3aSG5UJIxg4cL8bYVLfWB4VnPS8IvYfqZBHs0ukA5qfswacs6y8BrwSXM+PeLft
 bDIetrTsnh5W9vGzSgd9lRRNvMAe7e+2DqWQomKtIHr8nCbjCQ5z+e7yY2m7JonMooL1
 Uotaajknnb53iyvzyn1OuyDe46VVx5MBoRGB22kYUG74irBLyAmGDpPP+KFONWauxTq0
 h/vTy91Y9oecPkQY797lZFE82slUKiNpwqadQkQsx/KjLt59shLDN/NfLGUrzQa0oaQ/
 lfG/W3lq/i0Pu3w6sNYPmtjskd2Mwb7+C/9RkSG55Kf+pBw0HAlqXjIej/wL0t6A9VS7
 FL1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=WGvd8DNmxLLyBVUhjRNudy+35DXe2x7dv/FgnZoQfyY=;
 b=p52ayuS5SzgA7An6Xrd/O4/wM6740+RYScPDa4ZIhXBrNipfiUeflXLc6QVHQ8M551
 5n4ee1GPGfAqIV2uU1eendtjuS03I+IJAtH0olvEcIEozP5mS/BTOyG/XguFGgmNBI6c
 c7yMLjoH/TohcBz3UsofYVCsn+sh9A2h5qDwbjzg5gNtz6fxtHkAixgK9sCI4RWDrCdM
 LfCTmA7YFYgLgeEbbAOf8MkHkL35fh7m3he3HQh3oXbHxFDDe55KZJ7MsvUt381R0u6s
 8hz1pctuO5wVjubGrW8emTtUIEUOu6E/FHBmmu2y72uw+oLyCLDAo3JfhN9+FyFfiQ2z
 6Kbw==
X-Gm-Message-State: AOAM5322ZgkI/OmfilY+kuYhmB19G9SzH/Xjf8xFCsqc6fbU3TC/DJI8
 x2wLlCq1XVwVH8W0akoL7eIcHDIauAAIDg==
X-Google-Smtp-Source: ABdhPJwoIvFisRTPbhbmCDBUr13Ti6Iy2+ReRzPw3MgNBswanTEKzOnIb3Xodt5C/UO5DhEq3w89aA==
X-Received: by 2002:a0c:c509:: with SMTP id x9mr7492538qvi.59.1613702847361;
 Thu, 18 Feb 2021 18:47:27 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:c323:c101:d96b:34f1])
 by smtp.gmail.com with ESMTPSA id y2sm5341515qkj.56.2021.02.18.18.47.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 18 Feb 2021 18:47:27 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 09/13] error: Use format code PRIxGRUB_UINT64_T for 64-bit
 uint argument in grub_error
Date: Thu, 18 Feb 2021 20:47:10 -0600
Message-Id: <bc943416a1f5b7941b03d5d95bf622af6aa9cf71.1613700218.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1613700218.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f34;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf34.google.com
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
X-List-Received-Date: Fri, 19 Feb 2021 02:47:33 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/ata.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/disk/ata.c b/grub-core/disk/ata.c
index 685f33a19..c8f350ed3 100644
--- a/grub-core/disk/ata.c
+++ b/grub-core/disk/ata.c
@@ -219,7 +219,7 @@ grub_ata_setaddress (struct grub_ata *dev,
 	if (dev->sectors_per_track == 0
 	    || dev->heads == 0)
 	  return grub_error (GRUB_ERR_OUT_OF_RANGE,
-			     "sector %d cannot be addressed "
+			     "sector %"PRIxGRUB_UINT64_T" cannot be addressed "
 			     "using CHS addressing", sector);
 
 	/* Calculate the sector, cylinder and head to use.  */
@@ -232,7 +232,7 @@ grub_ata_setaddress (struct grub_ata *dev,
 	    || cylinder > dev->cylinders
 	    || head > dev->heads)
 	  return grub_error (GRUB_ERR_OUT_OF_RANGE,
-			     "sector %d cannot be addressed "
+			     "sector %"PRIxGRUB_UINT64_T" cannot be addressed "
 			     "using CHS addressing", sector);
 	
 	parms->taskfile.disk = 0xE0 | head;
-- 
2.27.0


