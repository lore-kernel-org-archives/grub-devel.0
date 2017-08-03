Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddD1p-0000RE-2n
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 06:06:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45946)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ddD1m-0000OX-P5
	for grub-devel@gnu.org; Thu, 03 Aug 2017 06:06:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ddD1l-0004IZ-OX
	for grub-devel@gnu.org; Thu, 03 Aug 2017 06:06:50 -0400
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:33516)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ddD1l-0004Hh-Hw
	for grub-devel@gnu.org; Thu, 03 Aug 2017 06:06:49 -0400
Received: by mail-wm0-x22e.google.com with SMTP id k20so3355858wmg.0
	for <grub-devel@gnu.org>; Thu, 03 Aug 2017 03:06:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=ckTreSR6iDYDUDIVWewLS0lTVTiop8S3dutqHJfhtCo=;
	b=BNULt0GymvU3SLL5KqBpkoo1So7edmLU7grvCLaKVswp7UrzJDlj7VdQ5XfzAqx64b
	ciVdy8J6jjF6ciyt3uwa3xXRe+vwIg2B60QKKONkKctsBrsOE/svnM3bPiUHniQe/aiH
	YXsRV8wDMHMiHFLEcm5niT0eVvhDbwxdR3AJ8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=ckTreSR6iDYDUDIVWewLS0lTVTiop8S3dutqHJfhtCo=;
	b=LDo/Cbr/Fmckpp2wztDZEffIoogjfF65kNc5+9h2YZg6ll71uIhDfQAJvcdhj+elEm
	jPw9tn2LtGMMLDmdtr2+Vz41mRU8cH3HR67rWtQqR2T0zT5nv64MPwkkUsrGI/gE35aN
	4OCaVy4vn8GaI9SRBeJsVbFFYNHXIVaupI3w7YnDlmUUfgHp0ecQJQtyndDJth+jcn5b
	k5CB2XDUxufalvxN912fGP0YcLfTJ+T2RiwVAilGlI76nJGv0uRaV2itBp8Q2Lkq54Ed
	0SfILLDUKvf0qgqghfnvh66Cs/bK+9ZEvdLxy9Avip853lbzMAuNB8ktC6FEvTxu91Ei
	WJQw==
X-Gm-Message-State: AIVw11029Dey5UOpNqutvmuo5BtbIEniIVwGPr9rE7eDtQ/JM+ADOV8J
	LqvyiKqLg+eDD8AABxM1cA==
X-Received: by 10.28.199.207 with SMTP id x198mr761456wmf.156.1501754808302;
	Thu, 03 Aug 2017 03:06:48 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92316-cmbg19-2-0-cust118.5-4.cable.virginm.net. [82.12.0.119])
	by smtp.gmail.com with ESMTPSA id e5sm2274543wre.24.2017.08.03.03.06.45
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 03 Aug 2017 03:06:46 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH v2 13/14] efi: restrict arm/arm64 linux loader initrd placement
Date: Thu,  3 Aug 2017 11:04:31 +0100
Message-Id: <20170803100432.29913-14-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20170803100432.29913-1-leif.lindholm@linaro.org>
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::22e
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
X-List-Received-Date: Thu, 03 Aug 2017 10:06:52 -0000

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
index 8cd44230d..a96019a3b 100644
--- a/grub-core/loader/arm64/linux.c
+++ b/grub-core/loader/arm64/linux.c
@@ -194,6 +194,42 @@ grub_linux_unload (void)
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
+  if (grub_efi_get_ram_base (&max_addr) != GRUB_ERR_NONE)
+    return NULL;
+
+  /*
+   * As per linux/Documentation/arm/Booting
+   * ARM initrd needs to be covered by kernel linear mapping,
+   * so place it in the first 512MB of DRAM.
+   *
+   * As per linux/Documentation/arm64/booting.txt
+   * ARM64 initrd needs to be contained entirely within a 1GB aligned window
+   * of up to 32GB of size that covers the kernel image as well.
+   * Since the EFI stub loader will attempt to load the kernel near start of
+   * RAM, place the buffer in the first 32GB of RAM.
+   */
+#ifdef __arm__
+#define INITRD_MAX_ADDRESS_OFFSET (512U * 1024 * 1024)
+#else /* __aarch64__ */
+#define INITRD_MAX_ADDRESS_OFFSET (32ULL * 1024 * 1024 * 1024)
+#endif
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


