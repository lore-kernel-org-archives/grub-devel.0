Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fYE4V-0004cS-EM
	for mharc-grub-devel@gnu.org; Wed, 27 Jun 2018 13:17:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57653)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fYE4S-0004b1-8i
	for grub-devel@gnu.org; Wed, 27 Jun 2018 13:17:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fYE4R-0006Qk-8x
	for grub-devel@gnu.org; Wed, 27 Jun 2018 13:17:32 -0400
Received: from mail-wm0-x22d.google.com ([2a00:1450:400c:c09::22d]:50590)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fYE4R-0006P8-14
	for grub-devel@gnu.org; Wed, 27 Jun 2018 13:17:31 -0400
Received: by mail-wm0-x22d.google.com with SMTP id e16-v6so6667116wmd.0
	for <grub-devel@gnu.org>; Wed, 27 Jun 2018 10:17:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=z0Nq9Ij3m9J3jbNyWxzW3B8f4DwIMamSf8WOvEdMQsg=;
	b=MwWL3AS9hzr9oBNFhzVOw2U4mrJNKhUYvObS3jQdQHbnuZMchIu9p9NKakleNEtmn0
	CMDO9jSHzJQI/ZBESTdLeTBg/D7kQLd5UDikNtlNKWJQxW9c9iz3pfstguuL2uc3mAVf
	X37PdGnvFvEhfGf8ln1cB4qoXpqDeFPS72B38=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=z0Nq9Ij3m9J3jbNyWxzW3B8f4DwIMamSf8WOvEdMQsg=;
	b=s1FAHXnC44Cy65fpfN9e9eM6Ha49hC7MHMl6fMb4QRwXB084fxrGvk04IRBeo5BLCD
	I5hgUGgcwA8JAeY+dPSEk0+zYOie/QKiX99ReTmM7ZnpBfkUaOdwhzCoWFm5+VIq1xZb
	0BWwetRUvSDVlzOyxniTldrzJe1ERRaUeYVPcggohSAkUWtQIoMryO9lV/6hL+0OPI+d
	xjMae7mtIJkB7wgPX4nQnV9lxSp7QIuXkDsCaYz0xn7snjtHAE5Uhm+qLqOCBNtMMgRZ
	rkHXMF9bg+IxSGYdNSFMeY9/mwYpuIhiYP/P1WRfkYKjM96h0VxMzIWNJEcErya3gQxK
	d4tQ==
X-Gm-Message-State: APt69E1qXlezThmCQJQFkBTqR0983zpwpLkrO/ixIO0gmOxqH1RV/PcG
	Zi2cmVKCIlMostzhIgF1Om+rmG/3Ch8=
X-Google-Smtp-Source: AAOMgpds/OOXtXb1dPzV25382dj4tZmmXH3MlJ9etUDVuZmYastMIMzgaHmgPk8C/cYFoKIafBUp5w==
X-Received: by 2002:a1c:ad4:: with SMTP id 203-v6mr5419221wmk.98.1530119849709;
	Wed, 27 Jun 2018 10:17:29 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id
	a2-v6sm3406572wmb.6.2018.06.27.10.17.28
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 27 Jun 2018 10:17:28 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 4/6] arm/efi: switch to arm64 linux loader
Date: Wed, 27 Jun 2018 18:17:18 +0100
Message-Id: <20180627171720.27028-5-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20180627171720.27028-1-leif.lindholm@linaro.org>
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::22d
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
X-List-Received-Date: Wed, 27 Jun 2018 17:17:34 -0000

Switch over to the EFI-stub aware arm64 loader for 32-bit ARM platforms.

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
index 10ffa2c9b..b6a3f40f7 100644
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
index cceb9c4a9..54658af1b 100644
--- a/include/grub/arm/linux.h
+++ b/include/grub/arm/linux.h
@@ -34,6 +34,11 @@ struct linux_arm_kernel_header {
   grub_uint32_t hdr_offset;
 };
 
+#if defined(__arm__)
+# define LINUX_ARMXX_MAGIC_SIGNATURE GRUB_LINUX_ARM_MAGIC_SIGNATURE
+# define linux_armxx_kernel_header linux_arm_kernel_header
+#endif
+
 #if defined GRUB_MACHINE_UBOOT
 # include <grub/uboot/uboot.h>
 # define LINUX_ADDRESS        (start_of_ram + 0x8000)
diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
index 5888bf6ac..e75c730c0 100644
--- a/include/grub/efi/efi.h
+++ b/include/grub/efi/efi.h
@@ -92,8 +92,6 @@ extern void (*EXPORT_VAR(grub_efi_net_config)) (grub_efi_handle_t hnd,
 
 #if defined(__arm__) || defined(__aarch64__)
 void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);
-#endif
-#if defined(__aarch64__)
 grub_err_t EXPORT_FUNC(grub_efi_get_ram_base)(grub_addr_t *);
 #include <grub/cpu/linux.h>
 grub_err_t grub_efi_linux_check_image(struct linux_armxx_kernel_header *lh);
-- 
2.11.0


