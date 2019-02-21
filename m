Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwlNu-0000qV-Cy
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2019 05:15:18 -0500
Received: from eggs.gnu.org ([209.51.188.92]:51717)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gwlNs-0000qK-Du
	for grub-devel@gnu.org; Thu, 21 Feb 2019 05:15:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gwlNq-0000Qn-PV
	for grub-devel@gnu.org; Thu, 21 Feb 2019 05:15:16 -0500
Received: from mail-wm1-x342.google.com ([2a00:1450:4864:20::342]:51672)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gwlNq-0000NW-CC
	for grub-devel@gnu.org; Thu, 21 Feb 2019 05:15:14 -0500
Received: by mail-wm1-x342.google.com with SMTP id n19so9609886wmi.1
	for <grub-devel@gnu.org>; Thu, 21 Feb 2019 02:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id;
	bh=2RCwj9BFu88xo18B/6myQDAr5p4KHcr3/6bkbgYRaqE=;
	b=OM00QfRL49eZlAmH9ogNp4g0gazZVw93ELf68mBQvAxO9oEf2SdrCFpQld7scBPpdv
	xOtbNcT9exO2RtdRYbPAJVgw24o3AnlbdQc3ppQaSdGt5mROCQoMGlw9tffwD+kpmHwO
	E1amR16XmaeeJpHCu2g5LUjgVKNxfMRBr0r2yUyzwoiYe0egTLsKYOl2076qyi9U0vVU
	wpGrj4IVxoyl20JSHcucPAGsMW6JDu8truj5JlrUXUZKkwzZySRcFrDntFWQTfDLdFeA
	emW7d0iWkr6KqDIVBF9PMyegVMrU9w+mZ5pr/NE2hoMEdrTzhS7tsxXkKLoPEfnPlBrh
	vJzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id;
	bh=2RCwj9BFu88xo18B/6myQDAr5p4KHcr3/6bkbgYRaqE=;
	b=rVMEknZqr/hFGXkDIt4sYRnJunxb9xFTu75r64qbWmo7aEa/jG9qW1OuoSBP4MBVa0
	p+N4eKijtkQLciQslJC2qkYN2Od1mAuQjuaXUyenfcJs+Y2FHSCNE7il9ADh/r5b2ldp
	t8ihlJcwAn/DSZVSudSBjfUrQZLFp9FEEsGTsnqyi2NZNM04SfaTentUWgE5VDYkTLPH
	CK5qbWDqtasZSXLy9tpI7gG+WJbsfCidhImazR5e3n6hgKHV5dzwndL61zD2TotN7zMS
	cbfYQUL076mTAywg5sVXkB08sKHy7fRWdDKOMd96T6XZpZ3zvxHnFkHZdDeH7sMd+DeE
	L8Vg==
X-Gm-Message-State: AHQUAuZYHLuf9zBPa+ex9Dk4vp/zjOaFiHil9hMNbXYMcnBknGqXr7eM
	j4UW/KraqzPmZrVzkoAOiOHPpvhpmVY=
X-Google-Smtp-Source: AHgI3IbGkbK95+HHctnupBvlRUTK4fJn9Yi/zTbEmGCoiGTWmjqsIcDM9wJ5iI0GCdh1qb/Ks4VNpA==
X-Received: by 2002:a1c:d049:: with SMTP id h70mr9759792wmg.81.1550744109784; 
	Thu, 21 Feb 2019 02:15:09 -0800 (PST)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id
	c18sm27199577wre.32.2019.02.21.02.15.08
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 21 Feb 2019 02:15:09 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Steve McIntyre <93sam@debian.org>
Subject: [PATCH] arm64/efi: fix grub_efi_get_ram_base()
Date: Thu, 21 Feb 2019 10:15:08 +0000
Message-Id: <20190221101508.17399-1-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::342
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 21 Feb 2019 10:15:17 -0000

grub_efi_get_ram_base() looks for the lowest available RAM address by
traversing the memory map, comparing lowest address found so far.
Due to a brain glitch, that "so far" was initialized to GRUB_UINT_MAX -
completely preventing boot on systems without RAM below 4GB.

Change the initial value to GRUB_EFI_MAX_USABLE_ADDRESS, as originally
intended.

Reported-by: Steve McIntyre <93sam@debian.org>
Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/kern/efi/mm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 42ad7c570..cfe9764b7 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -653,7 +653,7 @@ grub_efi_get_ram_base(grub_addr_t *base_addr)
   if (ret < 1)
     return GRUB_ERR_BUG;
 
-  for (desc = memory_map, *base_addr = GRUB_UINT_MAX;
+  for (desc = memory_map, *base_addr = GRUB_EFI_MAX_USABLE_ADDRESS;
        (grub_addr_t) desc < ((grub_addr_t) memory_map + memory_map_size);
        desc = NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
     if (desc->attribute & GRUB_EFI_MEMORY_WB)
-- 
2.11.0


