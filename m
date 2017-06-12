Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dKQl0-0000wa-To
	for mharc-grub-devel@gnu.org; Mon, 12 Jun 2017 10:55:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58223)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dKQky-0000tz-9G
	for grub-devel@gnu.org; Mon, 12 Jun 2017 10:55:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dKQkw-0000uW-RS
	for grub-devel@gnu.org; Mon, 12 Jun 2017 10:55:52 -0400
Received: from mail-wr0-x230.google.com ([2a00:1450:400c:c0c::230]:34081)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dKQkw-0000uF-JS
	for grub-devel@gnu.org; Mon, 12 Jun 2017 10:55:50 -0400
Received: by mail-wr0-x230.google.com with SMTP id g76so98958289wrd.1
	for <grub-devel@gnu.org>; Mon, 12 Jun 2017 07:55:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=FmPKJ6T6RMiB7ad1iiASLo3pTNH6PHIoIgPwTf6I7iI=;
	b=hiF6eJ6m1VxDBbCQytP88I/FIB7CJyHRQEcUYxhViQZvDkwhRtrlZiZKdko6NMQVEa
	TNIpU9VGFqNyXpuYMZei1aYnJ72QuWgzEnAChLxALy4QkHAF9i1oXKI/FoFYWpVTIBU+
	qF6XgOKiDufrl5i8UsHUPwkrqmhb1+OeJoZHw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=FmPKJ6T6RMiB7ad1iiASLo3pTNH6PHIoIgPwTf6I7iI=;
	b=SvmvuIxKO8B8pyGxUMuELAd0kI3BrHwbqpfwv5mtW3AEJoV6LqNyzeZ2WwFJUa8B+z
	89jlLsGLfYIy0+G1bOeiqdEx4DcW7cd+/xZiF7WiS9ZMicTeBW/wO8bdP3TO0sJv+WQr
	SS7K+gU1C/DX6JmnHGVl6wNm6Mne1KOm/a6G6opAmD6WZC8WC3PK9miL+oURZhwFgF3I
	dDvbRYCi6febEBjQC/+fuUHTJ6t1khNlPAggJDhw7OvFK8KuxN52JKKsPUYWBA/o4CwB
	1YacG8FdTz/m56S8D0174/cC99g2mJsx5U3Qqb8bBFvogglTnE9M7LO/6am6w7Y8Wbjy
	bi5Q==
X-Gm-Message-State: AKS2vOxcES5olbTOsYX95AMR9PjwBaBQ/ILI8d2h8cenUwbuZTarpG5l
	ccmabRiA4RsHMfxvX32ADw==
X-Received: by 10.223.169.203 with SMTP id b69mr8521361wrd.1.1497279344453;
	Mon, 12 Jun 2017 07:55:44 -0700 (PDT)
Received: from mohikan.hemma.eciton.net
	(cpc92316-cmbg19-2-0-cust118.5-4.cable.virginm.net. [82.12.0.119])
	by smtp.gmail.com with ESMTPSA id s140sm7722wmd.1.2017.06.12.07.55.43
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 12 Jun 2017 07:55:43 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: agraf@suse.de, kraxel@redhat.com, lersek@redhat.com,
	ard.biesheuvel@linaro.org
Subject: [PATCH 1/7] efi: add grub_efi_get_dram_base() function for arm*
Date: Mon, 12 Jun 2017 15:53:35 +0100
Message-Id: <20170612145341.3351-2-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20170612145341.3351-1-leif.lindholm@linaro.org>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::230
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
X-List-Received-Date: Mon, 12 Jun 2017 14:55:53 -0000

Since ARM platforms do not have a common memory map, add a helper
function that finds the lowest address region with the EFI_MEMORY_WB
attribute set in the UEFI memory map.

Required for the arm/arm64 linux loader to restrict the initrd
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


