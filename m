Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fca2I-0000ML-0Z
	for mharc-grub-devel@gnu.org; Mon, 09 Jul 2018 13:33:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44281)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fca2F-0000Js-PJ
	for grub-devel@gnu.org; Mon, 09 Jul 2018 13:33:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fca2E-0002hC-Ow
	for grub-devel@gnu.org; Mon, 09 Jul 2018 13:33:15 -0400
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:39044)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fca2E-0002gq-Ij
	for grub-devel@gnu.org; Mon, 09 Jul 2018 13:33:14 -0400
Received: by mail-wm0-x236.google.com with SMTP id h20-v6so5691396wmb.4
	for <grub-devel@gnu.org>; Mon, 09 Jul 2018 10:33:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=xDGlRpSaOOQ50Q0B5HRZ7Qljf02tkbpV7Dbe7rz6rh4=;
	b=OEnv/rk1XdrVARTvbbO6QtTPjTfa4YfpKjHTEAxqW2Oy8MLC18n4398G+AA4IVY09M
	0EXs8rH0y8mMrP54B18086mndRso4butn9zCQN/NYIsu40oFp1uMxW0nAqPG+utsdCBN
	EedwOPZ4c6jmFoSwY4+BGMRZmMfNnyathrbIQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=xDGlRpSaOOQ50Q0B5HRZ7Qljf02tkbpV7Dbe7rz6rh4=;
	b=osLuVlMsYDdtuv48PrZffGaYl3RPnA17nmgcoaZsi8psZp3sjuqjLYIGVscwVgm74y
	9AI/a/nbz2MVwncJaLrzR+GC3yLhEQ4RrotizaPqIcWOvYqyBGH+I5Cse7uomDiTED/G
	6xUNkIBnaozGHtn29vEHYqzc1pIPaW77ncYWucPchPh0/ylaQdbLSDCgPhtAmIM7uMkQ
	mohV9WH5lMl0zv4gPJ+FHNfX4+gj2Bl3vSlUue/GMEWYuAn+sFElBGWSzHI/o8sdbXWe
	F4Ywzwk76upIS33WnlD+LKsAomFZFdUFm7cgUJ/PAPflQLZxAQtuXwApdJ6fCRj4Vxbm
	LK8A==
X-Gm-Message-State: APt69E04sZG2r3OpDuH/38f/TbwxwTuKPkCsOdmOO4C4i/2vOoGyTHrD
	d73zzK3V2GPi9/ZdUPAVE0dnGlI3rJY=
X-Google-Smtp-Source: AAOMgpej1Gd67fTg5w2lq1qQdxmbJF9MpC9iTgn1o/0Pzld5eTQbCHOWtZfIRAWHVnzc0tCJe7N00Q==
X-Received: by 2002:a1c:3282:: with SMTP id
	y124-v6mr12331594wmy.11.1531157593281; 
	Mon, 09 Jul 2018 10:33:13 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id
	p3-v6sm27742988wrg.47.2018.07.09.10.33.11
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 09 Jul 2018 10:33:12 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v4 4/6] arm/efi: switch to arm64 linux loader
Date: Mon,  9 Jul 2018 18:33:03 +0100
Message-Id: <20180709173305.17588-5-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20180709173305.17588-1-leif.lindholm@linaro.org>
References: <20180709173305.17588-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::236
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
X-List-Received-Date: Mon, 09 Jul 2018 17:33:16 -0000

The arm64 and arm linux kernel EFI-stub support presents pretty much
identical interfaces, so the same linux loader source can be used for
both architectures.

Switch 32-bit ARM UEFI platforms over to the existing EFI-stub aware
loader initially developed for arm64.

This *WILL* stop non-efistub Linux kernels from booting on arm-efi.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/Makefile.core.def | 7 ++++---
 grub-core/kern/efi/mm.c     | 2 +-
 include/grub/arm/linux.h    | 5 +++++
 include/grub/efi/efi.h      | 2 --
 4 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index fc4767f19..9590e87d9 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -229,7 +229,6 @@ kernel = {
   ia64_efi = kern/ia64/cache.c;
 
   arm_efi = kern/arm/efi/init.c;
-  arm_efi = kern/arm/efi/misc.c;
   arm_efi = kern/efi/fdt.c;
 
   arm64_efi = kern/arm64/efi/init.c;
@@ -1693,7 +1692,9 @@ module = {
   powerpc_ieee1275 = loader/powerpc/ieee1275/linux.c;
   sparc64_ieee1275 = loader/sparc64/ieee1275/linux.c;
   ia64_efi = loader/ia64/efi/linux.c;
-  arm = loader/arm/linux.c;
+  arm_coreboot = loader/arm/linux.c;
+  arm_efi = loader/arm64/linux.c;
+  arm_uboot = loader/arm/linux.c;
   arm64 = loader/arm64/linux.c;
   common = loader/linux.c;
   common = lib/cmdline.c;
@@ -1702,7 +1703,7 @@ module = {
 
 module = {
   name = fdt;
-  arm64 = loader/efi/fdt.c;
+  efi = loader/efi/fdt.c;
   common = lib/fdt.c;
   enable = fdt;
 };
diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index b7cf144e5..f443b8955 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -630,7 +630,7 @@ grub_efi_mm_init (void)
 		       2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
 }
 
-#if defined (__aarch64__)
+#if defined (__aarch64__) || defined (__arm__)
 grub_err_t
 grub_efi_get_ram_base(grub_addr_t *base_addr)
 {
diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
index cceb9c4a9..3d0d15eb4 100644
--- a/include/grub/arm/linux.h
+++ b/include/grub/arm/linux.h
@@ -34,6 +34,11 @@ struct linux_arm_kernel_header {
   grub_uint32_t hdr_offset;
 };
 
+#if defined(__arm__)
+# define GRUB_LINUX_ARMXX_MAGIC_SIGNATURE GRUB_LINUX_ARM_MAGIC_SIGNATURE
+# define linux_armxx_kernel_header linux_arm_kernel_header
+#endif
+
 #if defined GRUB_MACHINE_UBOOT
 # include <grub/uboot/uboot.h>
 # define LINUX_ADDRESS        (start_of_ram + 0x8000)
diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
index 1deaa3c8f..2c6648d46 100644
--- a/include/grub/efi/efi.h
+++ b/include/grub/efi/efi.h
@@ -92,8 +92,6 @@ extern void (*EXPORT_VAR(grub_efi_net_config)) (grub_efi_handle_t hnd,
 
 #if defined(__arm__) || defined(__aarch64__)
 void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);
-#endif
-#if defined(__aarch64__)
 grub_err_t EXPORT_FUNC(grub_efi_get_ram_base)(grub_addr_t *);
 #include <grub/cpu/linux.h>
 grub_err_t grub_armxx_efi_linux_check_image(struct linux_armxx_kernel_header *lh);
-- 
2.11.0


