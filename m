Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fYE4U-0004bn-J2
	for mharc-grub-devel@gnu.org; Wed, 27 Jun 2018 13:17:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57571)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fYE4P-0004aU-94
	for grub-devel@gnu.org; Wed, 27 Jun 2018 13:17:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fYE4O-0006Ly-5b
	for grub-devel@gnu.org; Wed, 27 Jun 2018 13:17:29 -0400
Received: from mail-wr0-x243.google.com ([2a00:1450:400c:c0c::243]:41734)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fYE4N-0006Ks-Tv
	for grub-devel@gnu.org; Wed, 27 Jun 2018 13:17:28 -0400
Received: by mail-wr0-x243.google.com with SMTP id h10-v6so2805815wrq.8
	for <grub-devel@gnu.org>; Wed, 27 Jun 2018 10:17:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=DMF1bDXi1lSNL5Bp6P3Uv32MFLh6O2KrgGtDlZ78xWI=;
	b=YyMO+PZ/dPFxl596t1eI02ni2EL/SG70S03bpKFyJvUtfiCstBTRlyEbrzNEJiH6y8
	4P084XHnYNMrTO4Rg12gF5rmtRwAmxpDvT2T41FSftFXzZfFZhWV7tGGlo02XUdi12R1
	2nyBmkjHaWricF0bTACxFNxMHqXOh007A88Ag=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=DMF1bDXi1lSNL5Bp6P3Uv32MFLh6O2KrgGtDlZ78xWI=;
	b=D1B3XI7r9CNL+1F2SquBPYbGnmTpwf+57QtTSksrxRFgvuTKRpYAhEUK7zM7hkgVjr
	oohB/DnPc/PAeletjiDfTCujq4ddGeRCQapfW8HLKQ9TnjWyYUtOL4txQVyuMrqfTClb
	Il7OdT4ZTnemn8yXFHfwKLhdJx78L4fEp/dVMFG8AfpM4vAMO5sqeLuKw1fOOWsLZP4g
	r3JOGrCx4TGElaqZt5IBWBB+EjYkgLZjCYwwhyBjR+Zd8W+CLfIBfR/AzGrZhDG26pKQ
	UOJNabPnpyEsIay78j3ryUDKhEBOEk5vfBjvyxJFJkzNgJXiI4vls2jlHrscG1CO1gKN
	K4NQ==
X-Gm-Message-State: APt69E1QfUoWjrtIH7tfYeFq+9awwUTfCvkPAnqugBePgA1aer/u35El
	OY3S2dgae9SBvRrdA9pDRD2F+VsOgxo=
X-Google-Smtp-Source: AAOMgpeOm0HtnrjY1K/vaG9+/bMPFJzPitzWQhSMJbziMFg3XxQ0TbaXj+umr7MmEAwaFUPafD0nZg==
X-Received: by 2002:adf:9603:: with SMTP id
	b3-v6mr6008692wra.253.1530119846577; 
	Wed, 27 Jun 2018 10:17:26 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id
	a2-v6sm3406572wmb.6.2018.06.27.10.17.23
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 27 Jun 2018 10:17:24 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 2/6] efi: add grub_efi_get_ram_base() function for arm64
Date: Wed, 27 Jun 2018 18:17:16 +0100
Message-Id: <20180627171720.27028-3-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20180627171720.27028-1-leif.lindholm@linaro.org>
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::243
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
X-List-Received-Date: Wed, 27 Jun 2018 17:17:30 -0000

Since ARM platforms do not have a common memory map, add a helper
function that finds the lowest address region with the EFI_MEMORY_WB
attribute set in the UEFI memory map.

Required for the arm64 efi linux loader to restrict the initrd
location to where it will be accessible by the kernel at runtime.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/kern/efi/mm.c | 36 ++++++++++++++++++++++++++++++++++++
 include/grub/efi/efi.h  |  3 +++
 2 files changed, 39 insertions(+)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index fd39d23b4..10ffa2c9b 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -629,3 +629,39 @@ grub_efi_mm_init (void)
   grub_efi_free_pages ((grub_addr_t) memory_map,
 		       2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
 }
+
+#if defined (__aarch64__)
+grub_err_t
+grub_efi_get_ram_base(grub_addr_t *base_addr)
+{
+  grub_efi_memory_descriptor_t *memory_map;
+  grub_efi_memory_descriptor_t *desc;
+  grub_efi_uintn_t mmap_size;
+  grub_efi_uintn_t desc_size;
+  int ret;
+
+  mmap_size = grub_efi_find_mmap_size();
+
+  memory_map = grub_malloc (mmap_size);
+  if (! memory_map)
+    return GRUB_ERR_OUT_OF_MEMORY;
+  ret = grub_efi_get_memory_map (&mmap_size, memory_map, NULL,
+				 &desc_size, NULL);
+
+  if (ret < 1)
+    return GRUB_ERR_BUG;
+
+  for (desc = memory_map, *base_addr = GRUB_UINT_MAX;
+       (grub_addr_t) desc < ((grub_addr_t) memory_map + mmap_size);
+       desc = NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
+    {
+      if (desc->attribute & GRUB_EFI_MEMORY_WB)
+	if (desc->physical_start < *base_addr)
+	  *base_addr = desc->physical_start;
+    }
+
+  grub_free(memory_map);
+
+  return GRUB_ERR_NONE;
+}
+#endif
diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
index 1021273c1..57db74b57 100644
--- a/include/grub/efi/efi.h
+++ b/include/grub/efi/efi.h
@@ -93,6 +93,9 @@ extern void (*EXPORT_VAR(grub_efi_net_config)) (grub_efi_handle_t hnd,
 #if defined(__arm__) || defined(__aarch64__)
 void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);
 #endif
+#if defined(__aarch64__)
+grub_err_t EXPORT_FUNC(grub_efi_get_ram_base)(grub_addr_t *);
+#endif
 
 grub_addr_t grub_efi_modules_addr (void);
 
-- 
2.11.0


