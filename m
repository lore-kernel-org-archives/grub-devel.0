Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHyFc-0004MS-9q
	for mharc-grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51684)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHyFW-0004KJ-Cs
 for grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:23 -0500
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a]:39357)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHyFO-0006QP-7c
 for grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:22 -0500
Received: by mail-qt1-x82a.google.com with SMTP id w6so445378qti.6
 for <grub-devel@gnu.org>; Thu, 04 Mar 2021 16:23:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=5WtYmjWGk5Sz2lig+DpSEQ4GpXOxyKgp68Q9yipYgMo=;
 b=kI5z09UC4jT9MDLxDyL/UM1Ng86bR+r0AS1yke/QVPQLL982A12e0FZ6E4DNdPMpnP
 Ys02dDIAKcLLmsZm7MuE11l1eDDhCc/GnDkl6sMh3T++hRtlLg+hGDf04xgnf/roNz1b
 EFZNfFut57+pQxMZvCPA6eYmWRIgldNWWNfUrum0kPbUi3X1KVZwzwqQUit6RZ16fxOe
 W7D/z/6e1JkuEXiI71lb+lCzzgT/mH1PpmXCywuUFoBVLKbxyjW/IlPZZUBLCu1MceVi
 W+8fW6mLGfj0xxJrF+Dn2kDmHsDI8ukBKqAvjMKZTm5G0dib/B3ji/7XMrI+fA49CLUt
 uW7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=5WtYmjWGk5Sz2lig+DpSEQ4GpXOxyKgp68Q9yipYgMo=;
 b=Xr4fOKGk1WV1ezfU3/XnQ8zpvTgu/Ig8xmm036de18HLjPIR7LzZ/nIe214e6fpsEF
 azeOMzuy7kVgeE7BcQEcvxuWWGe9AukOKjvP/JHDTmepDaJJ5OUydRlBWRUYhvGlfdNc
 iubCzKYUJ6xae+dOw/H2R/RIQdfJMUhc6fpWGBri9pJjA+E1vscYo7vddTvzy2FTQs8V
 XQSOPsRyTB2H/J59o3I2MGx06NSt6P7P4FzjuMPEbGVnZSgLCcrSQkGYXnsyiUeV5HpL
 LvKu1ErvizhjZFJM/JAJAVScW90LrTJJhucC3L2AUMJJhWuUB22CsQmuXaU1/c195arC
 cYdw==
X-Gm-Message-State: AOAM531PgeFjwAO8EzudI6pfrhjlRf2+73xGklBaalfBT6WHXLh7Xzfs
 MgkWJPNy4jd/99SEpJaIyncMVDflKORiFg==
X-Google-Smtp-Source: ABdhPJz8eVky/TJcXAXA5/y3iMfrt1FZivFQsZTnVxKZdjBIO6VeKH6p+A2I9/kD3ZNPh0ntG4s4KA==
X-Received: by 2002:ac8:4b52:: with SMTP id e18mr4649612qts.45.1614903793085; 
 Thu, 04 Mar 2021 16:23:13 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:9763:81c2:19e4:8a8f])
 by smtp.gmail.com with ESMTPSA id 75sm674558qkd.114.2021.03.04.16.23.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 04 Mar 2021 16:23:12 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v6 07/14] efi: Format string error in grub_error
Date: Thu,  4 Mar 2021 18:22:38 -0600
Message-Id: <df4e82eac74a64151a04b4056254f2e5eb17d920.1614903653.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1614903653.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614903653.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82a;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82a.google.com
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
X-List-Received-Date: Fri, 05 Mar 2021 00:23:24 -0000

The second format string argument, GRUB_EFI_MAX_USABLE_ADDRESS, is a macro
to a number literal. However depending on what the target architecture, the
type can be 32 or 64 bits. Cast to a 64-bit integer.  Also, change the
format string literals %llx to use PRIxGRUB_UINT64_T.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/kern/efi/mm.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 8d380c054..0cdb063bb 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -127,8 +127,9 @@ grub_efi_allocate_pages_real (grub_efi_physical_address_t address,
   if (address > GRUB_EFI_MAX_USABLE_ADDRESS)
     {
       grub_error (GRUB_ERR_BAD_ARGUMENT,
-		  N_("invalid memory address (0x%llx > 0x%llx)"),
-		  address, GRUB_EFI_MAX_USABLE_ADDRESS);
+		  N_("invalid memory address (0x%" PRIxGRUB_UINT64_T
+                     " > 0x%" PRIxGRUB_UINT64_T ")"),
+		  address, (grub_efi_uint64_t) GRUB_EFI_MAX_USABLE_ADDRESS);
       return NULL;
     }
 
-- 
2.27.0


