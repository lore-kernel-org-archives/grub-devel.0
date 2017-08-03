Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddD1g-0000GY-1O
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 06:06:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45639)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ddD1d-0000FF-2i
	for grub-devel@gnu.org; Thu, 03 Aug 2017 06:06:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ddD1b-00047S-QC
	for grub-devel@gnu.org; Thu, 03 Aug 2017 06:06:40 -0400
Received: from mail-wr0-x233.google.com ([2a00:1450:400c:c0c::233]:33438)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ddD1b-00046j-KG
	for grub-devel@gnu.org; Thu, 03 Aug 2017 06:06:39 -0400
Received: by mail-wr0-x233.google.com with SMTP id v105so3748750wrb.0
	for <grub-devel@gnu.org>; Thu, 03 Aug 2017 03:06:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=gHrAVhoJcXWnrRg4XXG++v9gSFD3iK9RZ/niy8QpZDA=;
	b=ZozJPsYB1NpYalgtzIuJJXMrEnlZGTPG4nli5iPNGaNoMABQaLL8/clGZzc+Qhk0k6
	xajifSmPkfKJMGwBs9hIcCNBj4Gkfj9hgRNEPEQ7hvoQIz380wS+CqO6u/AEYc1ZAITH
	e136j4qHk/bRHQLkN5zBiNuF2rVidjCt33Qqs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=gHrAVhoJcXWnrRg4XXG++v9gSFD3iK9RZ/niy8QpZDA=;
	b=mKNAUmKvSsC1fy+JD6Hg2OkaJWWos6HQd+KDsNm1ghaSTR9yeZLcFkpASvgIShprfX
	wP99p+u7MUpauw3wFzdWhq3IPBsotZXiVGMTgHSduT+8P7JUwvbuyihqjCxH44Rf+yOa
	A2n3rFv+XrL8CUqjZdIdFNQjLEJTyhBsQpgaMpLZJttOnreyPHaG+L4fmUhXMTuYcFia
	D0GGYN21QAnM4tMR8X/NzocG9sOu6D7IZpsNYEQ/aBp2m8cqPZYrxAUAI7I8ITgNS9BX
	Ct84w4X0b9u/f30kR+vN5tVJolT/UUNDktgZVlwYZfcGkfz04GjRK18tHSR65n9cF6oE
	RlwQ==
X-Gm-Message-State: AIVw1131bqrD1EP2rLOwI3XGy+8shfwoKr43os634yHPptKN59AO8kM5
	0RMHVhDtasN5K8ZMemgS0A==
X-Received: by 10.223.153.179 with SMTP id y48mr906591wrb.168.1501754798489;
	Thu, 03 Aug 2017 03:06:38 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92316-cmbg19-2-0-cust118.5-4.cable.virginm.net. [82.12.0.119])
	by smtp.gmail.com with ESMTPSA id e5sm2274543wre.24.2017.08.03.03.06.37
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 03 Aug 2017 03:06:37 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH v2 04/14] efi: add grub_efi_get_ram_base() function for arm*
Date: Thu,  3 Aug 2017 11:04:22 +0100
Message-Id: <20170803100432.29913-5-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20170803100432.29913-1-leif.lindholm@linaro.org>
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::233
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
X-List-Received-Date: Thu, 03 Aug 2017 10:06:42 -0000

Since ARM platforms do not have a common memory map, add a helper
function that finds the lowest address region with the EFI_MEMORY_WB
attribute set in the UEFI memory map.

Required for the arm/arm64 linux loader to restrict the initrd
location to where it will be accessible by the kernel at runtime.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/kern/efi/mm.c | 36 ++++++++++++++++++++++++++++++++++++
 include/grub/efi/efi.h  |  3 +++
 2 files changed, 39 insertions(+)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 31ca703ec..8413c19e5 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -569,3 +569,39 @@ grub_efi_mm_init (void)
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
index 3984de083..80ab56795 100644
--- a/include/grub/efi/efi.h
+++ b/include/grub/efi/efi.h
@@ -85,6 +85,9 @@ extern void (*EXPORT_VAR(grub_efi_net_config)) (grub_efi_handle_t hnd,
 #if defined(__arm__) || defined(__aarch64__)
 void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);
 #endif
+#if defined(__aarch64__)
+grub_err_t EXPORT_FUNC(grub_efi_get_ram_base)(grub_addr_t *);
+#endif
 
 grub_addr_t grub_efi_modules_addr (void);
 
-- 
2.11.0


