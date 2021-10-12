Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1maCG3-0007gE-DH
	for mharc-grub-devel@gnu.org; Tue, 12 Oct 2021 03:31:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42734)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1maCG0-0007ZL-HI
 for grub-devel@gnu.org; Tue, 12 Oct 2021 03:31:28 -0400
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e]:41941)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1maCFy-0007MZ-1F
 for grub-devel@gnu.org; Tue, 12 Oct 2021 03:31:27 -0400
Received: by mail-pl1-x62e.google.com with SMTP id x8so12940496plv.8
 for <grub-devel@gnu.org>; Tue, 12 Oct 2021 00:31:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=mBQ4dd5P3gNPcbSrYb9u1qxOYBP2HX8Ql9QXQNhZzQA=;
 b=j06zdirzcslJ/LOf+Dyb/4Qy96vDAukCK1HRPgEAgcl8MYCzLATvqlvzR+3cuWPRy8
 5aV+qNh+p3EvDRP5QgxsF0osRpYQx+xVOFUnzCDL3MCi0tllpxOQVgRl3GlollCPRA21
 vrTxf6O9u7VyWCetffjUSBHVaKCW87Az/ZWQI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=mBQ4dd5P3gNPcbSrYb9u1qxOYBP2HX8Ql9QXQNhZzQA=;
 b=LiOFPYA8ggHk09zsCDbuO1bVt0nHJOW0hrJoNSxhXJxd+7A4RCmVTRbUj2Cy6tA3Pi
 DdZizhD7enwrdLS7kj4MZozzhZ+WhMo1vs1lTb0nkWwOIWrD5mUwwaCYQxvfOMqnPTiE
 koTCF2iB97ewlH4R4nMcka9H3olk2vKMtXKnV1YCmxY9eI2nA0yI9wT4Rt5yk6UoJyXL
 W1T5D0XRrwuIVrM0xtfb4A6kilF89e1a0GhMYCsD/OdSalZ/ekOhR4CGeeyfWAXpmSWm
 rRJ4Gg7u6pHWn03BtdLozH+G50NyEqBwBseDXsSBpN83+V+z067V81ZubDRClkgU+sfF
 rz6w==
X-Gm-Message-State: AOAM532+KsrB52+5Tqp9zfRZyUp3TtobmGr8XgpdqH+HPvx8Jva7mWSa
 3s6NROyQPtCpN5Vo3veb8x0nt67unLbsQA==
X-Google-Smtp-Source: ABdhPJxWkUPi+T1+zNGbyw1CABdF9rY4sKJG/hNxq2DwTgQgicYUeNpMB4/GmJqQ0u/xptpb4Hrxhg==
X-Received: by 2002:a17:90a:3b49:: with SMTP id
 t9mr4118674pjf.218.1634023884288; 
 Tue, 12 Oct 2021 00:31:24 -0700 (PDT)
Received: from localhost ([2001:4479:e300:600:41fe:d15:934f:4029])
 by smtp.gmail.com with ESMTPSA id o29sm9997995pgd.16.2021.10.12.00.31.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 12 Oct 2021 00:31:24 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: leif@nuviainc.com, stefanb@linux.ibm.com, ps@pks.im, dkiper@net-space.pl,
 Daniel Axtens <dja@axtens.net>
Subject: [PATCH 18/19] [not for merge] ieee1275 debugging info
Date: Tue, 12 Oct 2021 18:30:07 +1100
Message-Id: <20211012073008.4059133-19-dja@axtens.net>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20211012073008.4059133-1-dja@axtens.net>
References: <20211012073008.4059133-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=dja@axtens.net; helo=mail-pl1-x62e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 12 Oct 2021 07:31:29 -0000

This is also handy for debugging.

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 grub-core/kern/ieee1275/init.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/grub-core/kern/ieee1275/init.c b/grub-core/kern/ieee1275/init.c
index 0fb7bae280df..f70cb134178b 100644
--- a/grub-core/kern/ieee1275/init.c
+++ b/grub-core/kern/ieee1275/init.c
@@ -243,6 +243,7 @@ regions_claim (grub_uint64_t addr, grub_uint64_t len, grub_memory_type_t type,
    */
   if (rmo_top > RUNTIME_MIN_SPACE)
     {
+      grub_printf ("was %llx - %llx, ", addr, addr + len);
       linux_rmo_save = grub_min (0x30000000, rmo_top) - RUNTIME_MIN_SPACE;
       if ((addr < linux_rmo_save) && ((addr + len) > linux_rmo_save))
 	len = linux_rmo_save - addr;
@@ -253,6 +254,7 @@ regions_claim (grub_uint64_t addr, grub_uint64_t len, grub_memory_type_t type,
 	  addr = 0x30000000;
 	  len -= RUNTIME_MIN_SPACE;
         }
+      grub_printf ("now %llx - %llx (vs %x)\n", addr, addr + len, linux_rmo_save);
     }
 
   if (flags & GRUB_MM_ADD_REGION_CONSECUTIVE)
@@ -315,7 +317,12 @@ static grub_err_t grub_ieee1275_mm_add_region (grub_size_t size, unsigned int fl
       /* Ensure we leave enough space to boot
 	 (be careful of underflow here) */
       if (free_memory <= RUNTIME_MIN_SPACE)
-	return GRUB_ERR_OUT_OF_MEMORY;
+	{
+	  grub_printf ("Giving up, already at/over limit\n");
+	  return GRUB_ERR_OUT_OF_MEMORY;
+	}
+
+      grub_printf ("ieee1275: free = 0x%x, allocated = 0x%x\n", free_memory, allocated_memory);
 
       if (size > free_memory - RUNTIME_MIN_SPACE)
        return GRUB_ERR_OUT_OF_MEMORY;
@@ -324,8 +331,10 @@ static grub_err_t grub_ieee1275_mm_add_region (grub_size_t size, unsigned int fl
 	  total = grub_max(ALIGN_UP(size, 1024 * 1024) + 1024 * 1024, 32 * 1024 * 1024);
 	  total = grub_min(free_memory - RUNTIME_MIN_SPACE, total);
 	}
+      grub_printf ("ieee1275: looking for %x bytes of memory (%x requested)\n", total, size);
 
       grub_machine_mmap_iterate (region_claim, &total);
+      grub_printf ("ieee1275: get memory from fw %s\n", total == 0 ? "succeeded" : "failed");
     }
   else
     grub_machine_mmap_iterate (heap_init, &total);
-- 
2.30.2


