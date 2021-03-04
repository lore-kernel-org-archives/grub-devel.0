Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHcoe-0006YT-7C
	for mharc-grub-devel@gnu.org; Wed, 03 Mar 2021 20:30:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35898)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHcoX-0006Uk-E3
 for grub-devel@gnu.org; Wed, 03 Mar 2021 20:30:06 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b]:42723)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHcoV-0001kv-5a
 for grub-devel@gnu.org; Wed, 03 Mar 2021 20:30:05 -0500
Received: by mail-pl1-x62b.google.com with SMTP id s16so15133176plr.9
 for <grub-devel@gnu.org>; Wed, 03 Mar 2021 17:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=rsmP2NJb7BRyyIeH4e7fFh6+fSiXmMvATtL26kkMzms=;
 b=djOscBXgLvwQOTINPtd/V+VIzjeD0ds8+ugLOqfjwM1H6MROEU05C0cMZJbfpX/95l
 dW1wr6uDMS5vJGOzdKrF2nPf2tvLA3Y77ssfP9BHYJSQEdJSWdr8EO7d47vTDBa9KUCM
 UrD997BaLo1Rp6rIRxacIhXsWzxaquHot6VwiX1dC1lft8ot3t6ABvL5P0P0zAODMfS8
 B9z6rju55fFJBEgw8qdLGF5ICxSyAHmQyuBsIcINlVR+Q4OdaPPu8/vWN0SdJiXKbOh5
 eklY2Oy0vj970T82+KEWVKiglF/PPVDLq8oVCRmz+47YnopPvoXRhZVqlSd8GWFiUP/c
 3rug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=rsmP2NJb7BRyyIeH4e7fFh6+fSiXmMvATtL26kkMzms=;
 b=QaV02y5EVUctAYz0UwrT1p5EjSiCbkRG5IQElC7M8PFq9v0oD1kECHHBPoe49Z81Q0
 A6v4F++8QhnvDtzvDHbtbXnhwjneXHaKzi73Xp4S2VUf2ywcj7nfE1VZpiIUnT92l/BC
 YWX5HT6vE7ucc27IybVwnjvA6SY1DqafIhXIoB7L+rWbPDaBhrUEYRY5T/mCG+T6kDbN
 3UknsbFew02KolvFSn6FevFyW1Vm6QEI14BR9Uf3ma+R5lvEcU/17WR/ymG1/gAm3ztu
 uRerKRaWzClnDkHmNp3MEUtSwSijnZlJ+QJHJMiM0s2Sy9DgPkCJHqVpHuIWRyhDMvzC
 clZg==
X-Gm-Message-State: AOAM53363HOPZdDGKh7iZ6gc5uGxpVPQR5fJB5WyeDK04ICOtumkvymM
 sMJt8aezjkD+6nm6bFtdyTZ0IcYDeUrLuw==
X-Google-Smtp-Source: ABdhPJwOfNlYxAQqa5ZOVK+b4cCjbBbylkJyNR2NS4UELGvuEg3lEi0Vs//55QPl3IQWpPBkt6Hcpw==
X-Received: by 2002:a17:90a:df85:: with SMTP id
 p5mr1832805pjv.204.1614821401320; 
 Wed, 03 Mar 2021 17:30:01 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:a76b:9596:1e1a:28ee])
 by smtp.gmail.com with ESMTPSA id c193sm318190pfc.180.2021.03.03.17.29.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 03 Mar 2021 17:30:00 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v5 07/13] efi: Format string error in grub_error
Date: Wed,  3 Mar 2021 19:29:12 -0600
Message-Id: <8289ff5805f1c97e7979b4b43279dc8f696f972e.1614820843.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1614820843.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614820843.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=development@efficientek.com; helo=mail-pl1-x62b.google.com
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
X-List-Received-Date: Thu, 04 Mar 2021 01:30:06 -0000

The second format string argument, GRUB_EFI_MAX_USABLE_ADDRESS, is a macro
to a number literal. However depending on what the target architecture, the
type can be 32 or 64 bits. Cast to a 64-bit integer.  Also, change the
format string literals %llx to use PRIxGRUB_UINT64_T.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/kern/efi/mm.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 457772d57..9d3d279fd 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -127,8 +127,9 @@ grub_efi_allocate_pages_real (grub_efi_physical_address_t address,
   if (address > GRUB_EFI_MAX_USABLE_ADDRESS)
     {
       grub_error (GRUB_ERR_BAD_ARGUMENT,
-		  N_("invalid memory address (0x%llx > 0x%llx)"),
-		  address, GRUB_EFI_MAX_USABLE_ADDRESS);
+		  N_("invalid memory address (0x%"PRIxGRUB_UINT64_T
+                     " > 0x%"PRIxGRUB_UINT64_T")"),
+		  address, (grub_efi_uint64_t) GRUB_EFI_MAX_USABLE_ADDRESS);
       return NULL;
     }
 
-- 
2.27.0


