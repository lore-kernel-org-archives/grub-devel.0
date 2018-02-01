Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ehJSD-0003x8-7z
	for mharc-grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55443)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ehJS4-0003oH-Sl
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ehJS2-0003U8-4w
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:11 -0500
Received: from mail-wm0-x243.google.com ([2a00:1450:400c:c09::243]:38229)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ehJS1-0003Rv-UI
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:10 -0500
Received: by mail-wm0-x243.google.com with SMTP id 141so7503009wme.3
	for <grub-devel@gnu.org>; Thu, 01 Feb 2018 10:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=73RGxGH1VSixfDeTKR0WjMQMucL+rbQbn9gNFopgUZI=;
	b=guNZOGpwobJC29Z3v/FOWzjA9HCO3Z1tOVf0E8FzNJZZzDauf0IahthXCp+48uh9cP
	owKglwYdFlyrKjwXn5SU4fxPWQ1NvFkmHZzpVk/JYLeFtqWoimSnTDtkvwAFCgtUWn+b
	Q/RjwYDS0nHuELD5qzRR9WrjVjHCrZCgiBZN0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=73RGxGH1VSixfDeTKR0WjMQMucL+rbQbn9gNFopgUZI=;
	b=CBp5sVLaShSNFEyiWrdEleqnQaODu1oviTrM6/WPQ+nKzNdkJ3SiOZU4i3PK9Bn8WF
	8H4a1aSVQ9ipdqgPdEpqHnD8XSvol86gYenZiCE7BNl6V4FxFv8EpkZm2c7u55zyyalC
	5H0rKi4DUS0xKVZOa0xEIpyfKryzlLIzFd89N8MZrRltr/v8g8Q5Bxnv8WvqLbytWAZi
	dkhQJjgbBNuBWE1j69dbJn1JwS6g/zKIYNvzCu41VnsCj2O+yj2a5jHWsZQjB3Btt8eJ
	iF8ml/YZZkVi5hT3F4E1ucVpSV+F7/ab4139WZKdNzprEQ9zBXvrr9q1uxBy4Dc/1GiX
	WheQ==
X-Gm-Message-State: AKwxytdMF0r+Pd4XrU2oko+oexE+vsAyQhNOb9DIi4RENljOg8ZNBe/Q
	fpn/z4qni+rPdqxTkhUh/QAVp6pLWkw=
X-Google-Smtp-Source: AH8x224v8+OH8ZqD/Ro5XYiwW2vJ4pAvGI2zFm5enRyqs1I2h7+3PqNq/MUuWGUIbmp/JHR7OfsDeA==
X-Received: by 10.28.29.81 with SMTP id d78mr29617562wmd.65.1517509148703;
	Thu, 01 Feb 2018 10:19:08 -0800 (PST)
Received: from vanye.hemma.eciton.net
	(cpc92316-cmbg19-2-0-cust118.5-4.cable.virginm.net. [82.12.0.119])
	by smtp.gmail.com with ESMTPSA id b11sm163911wrf.23.2018.02.01.10.19.07
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 01 Feb 2018 10:19:07 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 05/10] arm64: align linux kernel header struct naming with i386
Date: Thu,  1 Feb 2018 18:18:53 +0000
Message-Id: <20180201181858.1472-6-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20180201181858.1472-1-leif.lindholm@linaro.org>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::243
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
X-List-Received-Date: Thu, 01 Feb 2018 18:19:18 -0000

Rename struct grub_arm64_linux_kernel_header -> linux_arm64_kernel_header.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/loader/arm64/linux.c    | 4 ++--
 grub-core/loader/arm64/xen_boot.c | 4 ++--
 include/grub/arm64/linux.h        | 5 ++---
 3 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
index ca01a2349..79f25a711 100644
--- a/grub-core/loader/arm64/linux.c
+++ b/grub-core/loader/arm64/linux.c
@@ -48,7 +48,7 @@ static grub_addr_t initrd_start;
 static grub_addr_t initrd_end;
 
 grub_err_t
-grub_arm64_uefi_check_image (struct grub_arm64_linux_kernel_header * lh)
+grub_arm64_uefi_check_image (struct linux_arm64_kernel_header * lh)
 {
   if (lh->magic != GRUB_ARM64_LINUX_MAGIC)
     return grub_error(GRUB_ERR_BAD_OS, "invalid magic number");
@@ -249,7 +249,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
 		int argc, char *argv[])
 {
   grub_file_t file = 0;
-  struct grub_arm64_linux_kernel_header lh;
+  struct linux_arm64_kernel_header lh;
 
   grub_dl_ref (my_mod);
 
diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/xen_boot.c
index 0a40e16be..258264c79 100644
--- a/grub-core/loader/arm64/xen_boot.c
+++ b/grub-core/loader/arm64/xen_boot.c
@@ -67,7 +67,7 @@ typedef enum module_type module_type_t;
 
 struct xen_hypervisor_header
 {
-  struct grub_arm64_linux_kernel_header efi_head;
+  struct linux_arm64_kernel_header efi_head;
 
   /* This is always PE\0\0.  */
   grub_uint8_t signature[GRUB_PE32_SIGNATURE_SIZE];
@@ -469,7 +469,7 @@ grub_cmd_xen_hypervisor (grub_command_t cmd __attribute__ ((unused)),
   if (grub_file_read (file, &sh, sizeof (sh)) != (long) sizeof (sh))
     goto fail;
   if (grub_arm64_uefi_check_image
-      ((struct grub_arm64_linux_kernel_header *) &sh) != GRUB_ERR_NONE)
+      ((struct linux_arm64_kernel_header *) &sh) != GRUB_ERR_NONE)
     goto fail;
   grub_file_seek (file, 0);
 
diff --git a/include/grub/arm64/linux.h b/include/grub/arm64/linux.h
index a8edf50dc..abe7e9cc3 100644
--- a/include/grub/arm64/linux.h
+++ b/include/grub/arm64/linux.h
@@ -24,7 +24,7 @@
 #define GRUB_ARM64_LINUX_MAGIC 0x644d5241 /* 'ARM\x64' */
 
 /* From linux/Documentation/arm64/booting.txt */
-struct grub_arm64_linux_kernel_header
+struct linux_arm64_kernel_header
 {
   grub_uint32_t code0;		/* Executable code */
   grub_uint32_t code1;		/* Executable code */
@@ -38,8 +38,7 @@ struct grub_arm64_linux_kernel_header
   grub_uint32_t hdr_offset;	/* Offset of PE/COFF header */
 };
 
-grub_err_t grub_arm64_uefi_check_image (struct grub_arm64_linux_kernel_header
-                                        *lh);
+grub_err_t grub_arm64_uefi_check_image (struct linux_arm64_kernel_header *lh);
 grub_err_t grub_arm64_uefi_boot_image (grub_addr_t addr, grub_size_t size,
                                        char *args);
 
-- 
2.11.0


