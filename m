Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHcoj-0006cP-Uu
	for mharc-grub-devel@gnu.org; Wed, 03 Mar 2021 20:30:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35944)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHcoc-0006XV-98
 for grub-devel@gnu.org; Wed, 03 Mar 2021 20:30:10 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529]:38114)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHcoa-0001oz-It
 for grub-devel@gnu.org; Wed, 03 Mar 2021 20:30:09 -0500
Received: by mail-pg1-x529.google.com with SMTP id e6so17731967pgk.5
 for <grub-devel@gnu.org>; Wed, 03 Mar 2021 17:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=WGvd8DNmxLLyBVUhjRNudy+35DXe2x7dv/FgnZoQfyY=;
 b=U5zV2yQnLbp5y2dvOFsRzenn9+1fDwJKur7Zt6IT4vixeZIQ6nv005TX75m85zjQh4
 EsmOgec9VYUYcAlkxhK25JKcF75YBLbM14Zm4gKoV2W4mD3Qy7nOnSSZBAfSQmfv737N
 aDcRckHb9uQb9UQV3Ayk2YvwJpJSnHtlmCt1ep4wt9dfI2iakXHy6K4UxtSqtD9tNgRs
 l2I+5yXbUYAIg4uZWhcj7ODTnMPevbMo+NQh0dKOSCayd7siwo2bjdxV4UxKbPTEDs2I
 PY1IPTbh1rEMSTOcTD2lUDp425ZQZWfeOLKwvaDA1p2TfLDIdbXypmUUHcNwZB01j8i2
 ObMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=WGvd8DNmxLLyBVUhjRNudy+35DXe2x7dv/FgnZoQfyY=;
 b=OkJpdcLjWwzOPJ4YOFt+lyaz5PzVD+IHGZ1G8Wnquf1u70fG730AQrkTRdMgPZaiET
 7FNOgfgjMuJAvK+jlqxdpyxhlmk95Tl3pTu2H1HGfxfs+1570TBJ9EZbQix9DVRnk+ek
 ygjPVYCgF6G3HC3nZLQ+mfNeBbRWE3NXqoGpHCCA85U1b0h8HKfdqRbPDflzfKwYkgSO
 ydLG+YDxJ2+LZsD3NNFq5Jdg2gtB1VRh28KNM6ovw5d8tIt76mlKLk+GO3HeT8tIBMDJ
 3dfDJwk8OAchDKFzO60nVqS3qze7iRPj9K+/98H+97OrgDUgumE8Zx9rS+Qh47C+CBx4
 W15g==
X-Gm-Message-State: AOAM530485muRSUFHbcmyCeeigONV9GrWWkWC/5zKdjikDOaZCfleNU4
 KwTx16ogBAlO9SbfUCkMAJHrRwl7RzCPTg==
X-Google-Smtp-Source: ABdhPJz6f5RlHsps1TXkfubnhSlJDc9OdDZ9ce4/8V4RZyqN+0edQPwA1Xn5+dfqBYWgCHksoS6pGg==
X-Received: by 2002:aa7:888b:0:b029:1ec:df4a:4da2 with SMTP id
 z11-20020aa7888b0000b02901ecdf4a4da2mr1573877pfe.66.1614821407010; 
 Wed, 03 Mar 2021 17:30:07 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:a76b:9596:1e1a:28ee])
 by smtp.gmail.com with ESMTPSA id c193sm318190pfc.180.2021.03.03.17.30.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 03 Mar 2021 17:30:06 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v5 09/13] error: Use format code PRIxGRUB_UINT64_T for 64-bit
 uint argument in grub_error
Date: Wed,  3 Mar 2021 19:29:14 -0600
Message-Id: <12212848e49b10fccc9ca240f757ff5a6b290991.1614820843.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1614820843.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614820843.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=development@efficientek.com; helo=mail-pg1-x529.google.com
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
X-List-Received-Date: Thu, 04 Mar 2021 01:30:10 -0000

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


