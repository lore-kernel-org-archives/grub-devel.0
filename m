Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHyFl-0004Ug-Ph
	for mharc-grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51748)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHyFb-0004Ll-O5
 for grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:27 -0500
Received: from mail-qk1-x735.google.com ([2607:f8b0:4864:20::735]:43799)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHyFQ-0006S1-4u
 for grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:25 -0500
Received: by mail-qk1-x735.google.com with SMTP id b130so322229qkc.10
 for <grub-devel@gnu.org>; Thu, 04 Mar 2021 16:23:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=Gdabi1Qli199eD/TXL2iI3Hlk/zv1aIYCx4+7aPYCkg=;
 b=s0K1gJnO6PZVtCQTPieenn8duAo4FgZH7x1KvIJO6YrX/nr2LBhxckTLj5ax39RTjF
 KeGTZP73DY4Av5jFhEKpHDQ72gSErdD+SswVMB38hOOI+SndcJjiWenOIxDq3eIgayD6
 /Sh/TQ0yj9njnQz9QoulBj87I0Au3QN1LXXzdphesjC+gzitEO5M2MP2meLIAvClJ3Pw
 Pj9lc7t+HNabgFibuSEmy/71UYEFNwR/59fU/AF8PLWJPvbrlhAcgcMdN9YPuegFomym
 E742Q9kMOQEpy+/XfZ6PYEnj44/8GbnrWriNQnMMytCVa60YIGD/JLyJ6q8ErVgKgbj2
 kP3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=Gdabi1Qli199eD/TXL2iI3Hlk/zv1aIYCx4+7aPYCkg=;
 b=TTgeHQVTRQldtrOYZITyohzGvMqZQSlNqNtvL8umm+OCljiu8sPh8zSZqXMrCEWpnF
 L/t7DwgsR/tZ1YnmRebjXhr2fUeCIqLzAYK9Zw1431ReAhjfkHR7j1fTNYvOcmUchVq4
 AQVhn5ocysWri6rgPehKuUpNonc0pIvknloI7yD2RkZ6UyJ2JyfE+w2MMZccn8K24o1K
 yMEVJimiSTdcUvuJ8Sin6QPjuOk+z2tjMKaz8ANa1WoD4bZbJISVI9upSRlujcUdpjZd
 Bj1JJDeWHSRIRM4R9ZzoczYguuo2qCkF5uX808DQS5o7aatc2Xo6w5o8T59kCAsdxgLs
 14YA==
X-Gm-Message-State: AOAM533fbAk16KMnwcG7m04E2xbI/VQ1AVTHBzmF6g4c7vdLJxrIUo9r
 U+9BRR7TVM8RpmIBo3gbabTRUJk4jS0KoA==
X-Google-Smtp-Source: ABdhPJxS8C1GZhvrBv1nNMP/GzCIer+rix2zMwipRDR3jKUEQmEWAVaiojPU4v6B9AY4zHcYBompnA==
X-Received: by 2002:a05:620a:22f5:: with SMTP id
 p21mr6586328qki.225.1614903794976; 
 Thu, 04 Mar 2021 16:23:14 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:9763:81c2:19e4:8a8f])
 by smtp.gmail.com with ESMTPSA id 75sm674558qkd.114.2021.03.04.16.23.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 04 Mar 2021 16:23:14 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v6 09/14] error: Use format code PRIxGRUB_UINT64_T for 64-bit
 uint argument in grub_error
Date: Thu,  4 Mar 2021 18:22:40 -0600
Message-Id: <d059639a1d87e4cca9472341ea11625ece9cdf4d.1614903653.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1614903653.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614903653.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::735;
 envelope-from=development@efficientek.com; helo=mail-qk1-x735.google.com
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
X-List-Received-Date: Fri, 05 Mar 2021 00:23:28 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/ata.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/grub-core/disk/ata.c b/grub-core/disk/ata.c
index 685f33a19..3620a282e 100644
--- a/grub-core/disk/ata.c
+++ b/grub-core/disk/ata.c
@@ -219,8 +219,9 @@ grub_ata_setaddress (struct grub_ata *dev,
 	if (dev->sectors_per_track == 0
 	    || dev->heads == 0)
 	  return grub_error (GRUB_ERR_OUT_OF_RANGE,
-			     "sector %d cannot be addressed "
-			     "using CHS addressing", sector);
+			     "sector %" PRIxGRUB_UINT64_T " cannot be "
+			     "addressed using CHS addressing",
+			     sector);
 
 	/* Calculate the sector, cylinder and head to use.  */
 	sect = ((grub_uint32_t) sector % dev->sectors_per_track) + 1;
@@ -232,8 +233,9 @@ grub_ata_setaddress (struct grub_ata *dev,
 	    || cylinder > dev->cylinders
 	    || head > dev->heads)
 	  return grub_error (GRUB_ERR_OUT_OF_RANGE,
-			     "sector %d cannot be addressed "
-			     "using CHS addressing", sector);
+			     "sector %" PRIxGRUB_UINT64_T " cannot be "
+			     "addressed using CHS addressing",
+			     sector);
 	
 	parms->taskfile.disk = 0xE0 | head;
 	parms->taskfile.sectnum = sect;
-- 
2.27.0


