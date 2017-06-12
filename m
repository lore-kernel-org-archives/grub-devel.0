Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dKQl6-000121-72
	for mharc-grub-devel@gnu.org; Mon, 12 Jun 2017 10:56:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58280)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dKQl2-0000yP-GP
	for grub-devel@gnu.org; Mon, 12 Jun 2017 10:55:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dKQl1-0000wK-Br
	for grub-devel@gnu.org; Mon, 12 Jun 2017 10:55:56 -0400
Received: from mail-wr0-x236.google.com ([2a00:1450:400c:c0c::236]:32900)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dKQl0-0000vv-Vr
	for grub-devel@gnu.org; Mon, 12 Jun 2017 10:55:55 -0400
Received: by mail-wr0-x236.google.com with SMTP id v104so99062529wrb.0
	for <grub-devel@gnu.org>; Mon, 12 Jun 2017 07:55:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=uUMXXzs9lDnMkuvXX0lJdSXJVTvkG20S6kNTA3DIhYE=;
	b=ShUmsDdbffXoVkK4w2XArH/GZqozgAOKapwxVgKrIPvDfBFqEw9l6DKxI1lIstBCmw
	UK6Jpmax3FnIY40TEBTjzbFl/e183O8JmQCNzN5jZuCVdKQi2vsLwNckTtTTRzWg8r/Y
	Fctbujbgj+YpI9sUMHHaT+E2Bwcme8XNmglfI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=uUMXXzs9lDnMkuvXX0lJdSXJVTvkG20S6kNTA3DIhYE=;
	b=M1K5HiIdX8rQA4YPwmc7I06kMT1Kx2lc6w5zv3XqyRoC9Nj5X82W4WAWL0NMZbxk44
	e/6BfgaTPa+0ggU+QBWcfg33mn+rm73rX8oxT+VGOzIJz/4EI1XaG7pgpT1waAMGujC4
	hHedQhXyl3zluBmHOuA8A8VPSlfV6kBVRf7uBBP9tctEpxy+uHE0MqivVJYI5zXYAkne
	67ifm7jdrP/9V1wPz1QbqJCAXygnzQVPelzg7kPm31+pfi31zwHoCztdN4GO0nJNHXrN
	tJ4hQcxqMZMbSNhyAAaaJJF/+wJp+hgLqti0O2XbCCosWZuk13v5U0GM0lRWFZeH+3yx
	hNTw==
X-Gm-Message-State: AKS2vOw26Ar77TTtcmgJfQUL5OeWyW/DybGvT+bAWu37n+emNCFdWm7y
	bYiDOVjhYL04INPXJzHXhw==
X-Received: by 10.28.13.1 with SMTP id 1mr8401446wmn.12.1497279349268;
	Mon, 12 Jun 2017 07:55:49 -0700 (PDT)
Received: from mohikan.hemma.eciton.net
	(cpc92316-cmbg19-2-0-cust118.5-4.cable.virginm.net. [82.12.0.119])
	by smtp.gmail.com with ESMTPSA id s140sm7722wmd.1.2017.06.12.07.55.48
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 12 Jun 2017 07:55:48 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: agraf@suse.de, kraxel@redhat.com, lersek@redhat.com,
	ard.biesheuvel@linaro.org
Subject: [PATCH 6/7] efi: restrict arm/arm64 linux loader initrd placement
Date: Mon, 12 Jun 2017 15:53:40 +0100
Message-Id: <20170612145341.3351-7-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20170612145341.3351-1-leif.lindholm@linaro.org>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::236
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
X-List-Received-Date: Mon, 12 Jun 2017 14:55:57 -0000

The 32-bit arm Linux kernel is built as a zImage, which self-decompresses
down to near start of RAM. In order for an initrd/initramfs to be
accessible, it needs to be placed within the first ~768MB of RAM.
The initrd loader built into the kernel EFI stub restricts this down to
512MB for simplicity - so enable the same restriction in grub.

For arm64, the requirement is within a 1GB aligned 32GB window also
covering the (runtime) kernel image. Since the EFI stub loader itself
will attempt to relocate to near start of RAM, force initrd to be loaded
completely within the first 32GB of RAM.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/loader/arm64/linux.c | 39 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
index 8cd44230d..7e989c2b9 100644
--- a/grub-core/loader/arm64/linux.c
+++ b/grub-core/loader/arm64/linux.c
@@ -35,6 +35,23 @@
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
+/*
+ * As per linux/Documentation/arm/Booting
+ * ARM initrd needs to be covered by kernel linear mapping,
+ * so place it in the first 512MB of DRAM.
+ *
+ * As per linux/Documentation/arm64/booting.txt
+ * ARM64 initrd needs to be contained entirely within a 1GB aligned window
+ * of up to 32GB of size that covers the kernel image as well.
+ * Since the EFI stub loader will attempt to load the kernel near start of
+ * RAM, place the buffer in the first 32GB of RAM.
+ */
+#ifdef __arm__
+#define INITRD_MAX_ADDRESS_OFFSET (512U * 1024 * 1024)
+#else /* __aarch64__ */
+#define INITRD_MAX_ADDRESS_OFFSET (32ULL * 1024 * 1024 * 1024)
+#endif
+
 static grub_dl_t my_mod;
 static int loaded;
 
@@ -194,6 +211,25 @@ grub_linux_unload (void)
   return GRUB_ERR_NONE;
 }
 
+/*
+ * This function returns a pointer to a legally allocated initrd buffer,
+ * or NULL if unsuccessful
+ */
+static void *
+allocate_initrd_mem (int initrd_pages)
+{
+  grub_addr_t max_addr;
+
+  if (grub_efi_get_dram_base (&max_addr) != GRUB_ERR_NONE)
+    return NULL;
+
+  max_addr += INITRD_MAX_ADDRESS_OFFSET - 1;
+
+  return grub_efi_allocate_pages_real (max_addr, initrd_pages,
+				       GRUB_EFI_ALLOCATE_MAX_ADDRESS,
+				       GRUB_EFI_LOADER_DATA);
+}
+
 static grub_err_t
 grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),
 		 int argc, char *argv[])
@@ -222,7 +258,8 @@ grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),
   grub_dprintf ("linux", "Loading initrd\n");
 
   initrd_pages = (GRUB_EFI_BYTES_TO_PAGES (initrd_size));
-  initrd_mem = grub_efi_allocate_pages (0, initrd_pages);
+  initrd_mem = allocate_initrd_mem (initrd_pages);
+
   if (!initrd_mem)
     {
       grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
-- 
2.11.0


