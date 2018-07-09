Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fca2H-0000LM-BN
	for mharc-grub-devel@gnu.org; Mon, 09 Jul 2018 13:33:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44240)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fca2D-0000H6-QW
	for grub-devel@gnu.org; Mon, 09 Jul 2018 13:33:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fca2B-0002fl-Pu
	for grub-devel@gnu.org; Mon, 09 Jul 2018 13:33:13 -0400
Received: from mail-wr1-x441.google.com ([2a00:1450:4864:20::441]:45227)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fca2B-0002fW-JW
	for grub-devel@gnu.org; Mon, 09 Jul 2018 13:33:11 -0400
Received: by mail-wr1-x441.google.com with SMTP id u7-v6so11824195wrn.12
	for <grub-devel@gnu.org>; Mon, 09 Jul 2018 10:33:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=KVajlpE5s632frBnorjrIL41ZuT3aGtJVGETvBOrfBk=;
	b=hh0pKU/uWK9V/F5npy24IMIBIOpxk1ya/DWMuUjYZ9fMoh952yIVwZwlPm3sJbttG4
	+dH029R+RGUHnsUJ3lHbpQ8+wYvU9kg7B9sTOEJiO626kJ1altNQTQ9LyTFHtvi0WHCH
	0Z0jnJ1b3ki7CPYcvWlpObKHqCnKv2m/mM2Jk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=KVajlpE5s632frBnorjrIL41ZuT3aGtJVGETvBOrfBk=;
	b=GPfmqqCcpdz3quTORdB4UgmLVhngiirfH+FiNljVgcTBjmmAXLwoa/S4OksCqM9+Tp
	tlW5sCKVynVB9Ap1rj88TrbkUfC1DXtw4VLIyXnHZXAT2+NoB62dtPnH59FwegqXPz0q
	nRe9VwkiOiJ7R8cTRLJYWIeLUirzfvfdjeL1znhI1fLoKppwafj4ikkPpPOMBt52F/vl
	xkobBri4Wy/2yuVf0wMcwqm9CiFoCWuucYwzJayf+rCkD+mqXOfI6jiZYSAutF2PBEeY
	rXFqxX6Hbj3RvRhnBX54lOupVj/YpT4iDDZbeqp4cZ0XhJIrhNLm6ClpOxUGh601iKzO
	CUGw==
X-Gm-Message-State: APt69E1HFbgrv8Mc3z4bYhrKtbgu6r4BtgLE11qYeHupQ0CnjVFOnuv/
	+Yxc8OLJx5G50rOqU8SEpSKSdxLf2j4=
X-Google-Smtp-Source: AAOMgpcvUD9PClNiUIQv24X7BfFsccTMHluq39a7pawCCwhXCXCGne4lUGW12SSye+ZwXBRkeNtRSQ==
X-Received: by 2002:a5d:4e49:: with SMTP id
	r9-v6mr14272545wrt.27.1531157590323; 
	Mon, 09 Jul 2018 10:33:10 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id
	p3-v6sm27742988wrg.47.2018.07.09.10.33.08
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 09 Jul 2018 10:33:09 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v4 2/6] efi: add grub_efi_get_ram_base() function for arm64
Date: Mon,  9 Jul 2018 18:33:01 +0100
Message-Id: <20180709173305.17588-3-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20180709173305.17588-1-leif.lindholm@linaro.org>
References: <20180709173305.17588-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::441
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
X-List-Received-Date: Mon, 09 Jul 2018 17:33:14 -0000

Since ARM platforms do not have a common memory map, add a helper
function that finds the lowest address region with the EFI_MEMORY_WB
attribute set in the UEFI memory map.

Required for the arm64 efi linux loader to restrict the initrd
location to where it will be accessible by the kernel at runtime.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/kern/efi/mm.c | 31 +++++++++++++++++++++++++++++++
 include/grub/efi/efi.h  |  3 +++
 2 files changed, 34 insertions(+)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index fd39d23b4..b7cf144e5 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -629,3 +629,34 @@ grub_efi_mm_init (void)
   grub_efi_free_pages ((grub_addr_t) memory_map,
 		       2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
 }
+
+#if defined (__aarch64__)
+grub_err_t
+grub_efi_get_ram_base(grub_addr_t *base_addr)
+{
+  grub_efi_memory_descriptor_t *memory_map, *desc;
+  grub_efi_uintn_t memory_map_size, desc_size;
+  int ret;
+
+  memory_map_size = grub_efi_find_mmap_size();
+
+  memory_map = grub_malloc (memory_map_size);
+  if (! memory_map)
+    return GRUB_ERR_OUT_OF_MEMORY;
+  ret = grub_efi_get_memory_map (&memory_map_size, memory_map, NULL,
+				 &desc_size, NULL);
+
+  if (ret < 1)
+    return GRUB_ERR_BUG;
+
+  for (desc = memory_map, *base_addr = GRUB_UINT_MAX;
+       (grub_addr_t) desc < ((grub_addr_t) memory_map + memory_map_size);
+       desc = NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
+    if (desc->attribute & GRUB_EFI_MEMORY_WB)
+      *base_addr = grub_min (*base_addr, desc->physical_start);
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


