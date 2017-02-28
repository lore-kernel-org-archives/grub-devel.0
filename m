Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ciqMz-0004sy-Tm
	for mharc-grub-devel@gnu.org; Tue, 28 Feb 2017 17:35:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36682)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ciqMx-0004qo-KY
	for grub-devel@gnu.org; Tue, 28 Feb 2017 17:35:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ciqMw-0004YC-K1
	for grub-devel@gnu.org; Tue, 28 Feb 2017 17:35:43 -0500
Received: from mail-wr0-x22d.google.com ([2a00:1450:400c:c0c::22d]:36450)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ciqMw-0004XH-Du
	for grub-devel@gnu.org; Tue, 28 Feb 2017 17:35:42 -0500
Received: by mail-wr0-x22d.google.com with SMTP id u108so18391597wrb.3
	for <grub-devel@gnu.org>; Tue, 28 Feb 2017 14:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=XSOLKBaUhtn9O/vplOz1mskzWnFdB3dMvLkXx3NCJNw=;
	b=EwCs0oUFAGApdssGFcNyvh+ILhmDUCfn3ya96a2x7kSIRrXIWKsX+4gaRFmQol7tZm
	7VhmjR8+npdgprg//GOXPdsCo2SwV7q+sm70I6qjdG263UBlon+k2EvE6vLc1Cr54vT3
	SM61CYuiZPUVqADs8ZSgVyfDX3oI0pF+lQSuw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=XSOLKBaUhtn9O/vplOz1mskzWnFdB3dMvLkXx3NCJNw=;
	b=BE3tdJV+/9Dkp0vMCi0FRou5sfreGSJaKZSPzbDswijxghpkeXEXAdppTd/PqFNtzV
	TeeA1U/8fWDp+QHGxtyKTfw0z/3xnViEwszwtVqRDFUoL7/mWrw/LxCOd58PGBk807jK
	ulX1v7tHO4bu0UX+rgE1EAQ9EpUVmneRGbeoXuHLbpW32Qd+Syzk7bKMiNtgO4TNLpic
	gogdQi21/pye4OoNPJHf3CwBNJO9yendCKx+MqOrEZTDQLeKQY0R3zD/jjznkShYUuwC
	cFRnfHbH1HVvyqtqZKKmeFr8N6HPwoXwY6yZ8upPkX/FdsqI6crRbaTeR94g19y7iVz1
	kGSg==
X-Gm-Message-State: AMke39lHCV7vdTQu+gFKVzXz8mLD2s0V0TFMY8Op23Jq4lEnQaXU2pnPLPFDsxTjbc8Is96y
X-Received: by 10.223.168.43 with SMTP id l40mr4271396wrc.150.1488321339862;
	Tue, 28 Feb 2017 14:35:39 -0800 (PST)
Received: from mohikan.hemma.eciton.net ([2a01:348:6:8735:e23f:49ff:fe6d:9d26])
	by smtp.gmail.com with ESMTPSA id 40sm4043391wry.22.2017.02.28.14.35.38
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 28 Feb 2017 14:35:39 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Alexander Graf <agraf@suse.de>, ard.biesheuvel@linaro.org,
	Gerd Hoffmann <kraxel@redhat.com>, Laszlo Ersek <lersek@redhat.com>
Subject: [PATCH 1/7] efi: add grub_efi_get_dram_base() function for arm*
Date: Tue, 28 Feb 2017 22:35:31 +0000
Message-Id: <20170228223537.9685-2-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20170228223537.9685-1-leif.lindholm@linaro.org>
References: <20170228223537.9685-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::22d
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
X-List-Received-Date: Tue, 28 Feb 2017 22:35:44 -0000

Since ARM platforms do not have a common memory map, add a helper
function that finds the lowest address region with the EFI_MEMORY_WB
attribute set in the UEFI memory map.

Required for the (32-bit) arm linux loader to restrict the initrd
location to where it will be accessible by the kernel at runtime.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/kern/efi/mm.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 include/grub/efi/efi.h  |  1 +
 2 files changed, 43 insertions(+)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 20a47aaf5..460a4b763 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -525,3 +525,45 @@ grub_efi_mm_init (void)
   grub_efi_free_pages ((grub_addr_t) memory_map,
 		       2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
 }
+
+#if defined (__arm__) || defined (__aarch64__)
+grub_err_t
+grub_efi_get_dram_base(grub_addr_t *base_addr)
+{
+  grub_efi_memory_descriptor_t *memory_map;
+  grub_efi_memory_descriptor_t *desc;
+  grub_efi_uintn_t mmap_size;
+  grub_efi_uintn_t desc_size;
+
+  mmap_size = (1 << GRUB_EFI_PAGE_SHIFT);
+  while (1)
+    {
+      int ret;
+
+      memory_map = grub_malloc (mmap_size);
+      if (! memory_map)
+        return GRUB_ERR_OUT_OF_MEMORY;
+      ret = grub_efi_get_memory_map (&mmap_size, memory_map, NULL,
+				     &desc_size, NULL);
+      if (ret > 0)
+	break;
+
+      grub_free (memory_map);
+      if (ret == 0)
+	return GRUB_ERR_BUG;
+
+      mmap_size += (1 << GRUB_EFI_PAGE_SHIFT);
+    }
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
+  return GRUB_ERR_NONE;
+}
+#endif
diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
index e9c601f34..845fc2438 100644
--- a/include/grub/efi/efi.h
+++ b/include/grub/efi/efi.h
@@ -83,6 +83,7 @@ extern void (*EXPORT_VAR(grub_efi_net_config)) (grub_efi_handle_t hnd,
 
 #if defined(__arm__) || defined(__aarch64__)
 void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);
+grub_err_t EXPORT_FUNC(grub_efi_get_dram_base)(grub_addr_t *);
 #endif
 
 grub_addr_t grub_efi_modules_addr (void);
-- 
2.11.0


