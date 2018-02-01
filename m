Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ehJSC-0003wJ-MA
	for mharc-grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55504)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ehJS9-0003tI-Tz
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ehJS5-0003b6-A0
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:17 -0500
Received: from mail-wm0-x244.google.com ([2a00:1450:400c:c09::244]:39904)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ehJS5-0003Yd-3a
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:13 -0500
Received: by mail-wm0-x244.google.com with SMTP id b21so7523712wme.4
	for <grub-devel@gnu.org>; Thu, 01 Feb 2018 10:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=Do/O/HDi4YkZchAgjSaFM2IIHKEKTA0bEqj9o6HoBeE=;
	b=aTxNQl3yM0CCvITDnWB9HXmjT4UAoJ7OS5XJDWltkWQRzbtakdt0aHOJqUqddP0SGp
	h98hEwtN8lTGq2ylMJMKY6VNVeGRK+8cQpNUTIOwa1lW/PbUog/gKTCcJpQV/I1vDtYj
	cfw16H2pBT3LI57yC3hMsUoz3N1DzY1CeDwyM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=Do/O/HDi4YkZchAgjSaFM2IIHKEKTA0bEqj9o6HoBeE=;
	b=VH6qF/B++jBYSovXT1Cg2vkXHqjnx/R0f0iq96HOjty8X5yi9TPiFs2LLA2Byxd4Z7
	OufQVvIPgfWqPYlspNo93MFTwkP5OupSPXBZ9NfdG01O3IBd8D9+/EFPeKcjKQNVjEGc
	tkxuzNIX5CiYdRYTvo9uWBI+h3X0HNkiogZJp0NSWTtka3fbE/byooC8A4kI02e6tUGe
	HyxUs9JMFCVIzeA/+ZNJbqEgSfQsefgac1BVVFgEj6ZZxQ2uUNytSYR0UngmCVGVm2Od
	KRnexyoiRWQPpzzOadPTdhtB6KPT9Ozk4WiWan3K7sdA/utfkLZX5jj7raIA3hcQthjo
	PFbA==
X-Gm-Message-State: AKwxyte+izLUjunSnwuL4g31pVv+p+gbPbo/1MH4c7r9ycIj3uEH3yTA
	AwC/z0UFTLNdhKRM5ew/0wk+0ch7BKM=
X-Google-Smtp-Source: AH8x227ZlQnymZXRTqXR0L5zPCrZAQSG1EBsxNMg2otHfjmqG/EUBPgbbmC0xk6/rsZ7dh3HIX0f4g==
X-Received: by 10.28.247.25 with SMTP id v25mr29619903wmh.10.1517509151658;
	Thu, 01 Feb 2018 10:19:11 -0800 (PST)
Received: from vanye.hemma.eciton.net
	(cpc92316-cmbg19-2-0-cust118.5-4.cable.virginm.net. [82.12.0.119])
	by smtp.gmail.com with ESMTPSA id b11sm163911wrf.23.2018.02.01.10.19.10
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 01 Feb 2018 10:19:10 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 07/10] arm: switch linux loader to linux_arm_kernel_header
	struct
Date: Thu,  1 Feb 2018 18:18:55 +0000
Message-Id: <20180201181858.1472-8-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20180201181858.1472-1-leif.lindholm@linaro.org>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::244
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
X-List-Received-Date: Thu, 01 Feb 2018 18:19:19 -0000

Use kernel header struct and magic definition to align (and coexist) with
i386/arm64 ports.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/loader/arm/linux.c | 11 +++++------
 include/grub/arm/linux.h     | 15 ++++++++++++---
 2 files changed, 17 insertions(+), 9 deletions(-)

diff --git a/grub-core/loader/arm/linux.c b/grub-core/loader/arm/linux.c
index e64c79a95..9f43e41bb 100644
--- a/grub-core/loader/arm/linux.c
+++ b/grub-core/loader/arm/linux.c
@@ -46,9 +46,6 @@ static const void *current_fdt;
 
 typedef void (*kernel_entry_t) (int, unsigned long, void *);
 
-#define LINUX_ZIMAGE_OFFSET	0x24
-#define LINUX_ZIMAGE_MAGIC	0x016f2818
-
 #define LINUX_PHYS_OFFSET        (0x00008000)
 #define LINUX_INITRD_PHYS_OFFSET (LINUX_PHYS_OFFSET + 0x02000000)
 #define LINUX_FDT_PHYS_OFFSET    (LINUX_INITRD_PHYS_OFFSET - 0x10000)
@@ -315,6 +312,7 @@ linux_boot (void)
 static grub_err_t
 linux_load (const char *filename, grub_file_t file)
 {
+  struct linux_arm_kernel_header *lh;
   int size;
 
   size = grub_file_size (file);
@@ -337,9 +335,10 @@ linux_load (const char *filename, grub_file_t file)
       return grub_errno;
     }
 
-  if (size > LINUX_ZIMAGE_OFFSET + 4
-      && *(grub_uint32_t *) (linux_addr + LINUX_ZIMAGE_OFFSET)
-      == LINUX_ZIMAGE_MAGIC)
+  lh = (void *) linux_addr;
+
+  if ((grub_size_t) size > sizeof (*lh) &&
+      lh->magic == GRUB_LINUX_ARM_MAGIC_SIGNATURE)
     ;
   else if (size > 0x8000 && *(grub_uint32_t *) (linux_addr) == 0xea000006
 	   && machine_type == GRUB_ARM_MACHINE_TYPE_RASPBERRY_PI)
diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
index 3706c46c6..64dd3173c 100644
--- a/include/grub/arm/linux.h
+++ b/include/grub/arm/linux.h
@@ -20,11 +20,20 @@
 #ifndef GRUB_ARM_LINUX_HEADER
 #define GRUB_ARM_LINUX_HEADER 1
 
-#define LINUX_ZIMAGE_OFFSET 0x24
-#define LINUX_ZIMAGE_MAGIC  0x016f2818
-
 #include "system.h"
 
+#define GRUB_LINUX_ARM_MAGIC_SIGNATURE 0x016f2818
+
+struct linux_arm_kernel_header {
+  grub_uint32_t code0;
+  grub_uint32_t reserved1[8];
+  grub_uint32_t magic;
+  grub_uint32_t start; /* _start */
+  grub_uint32_t end;   /* _edata */
+  grub_uint32_t reserved2[4];
+  grub_uint32_t hdr_offset;
+};
+
 #if defined GRUB_MACHINE_UBOOT
 # include <grub/uboot/uboot.h>
 # define LINUX_ADDRESS        (start_of_ram + 0x8000)
-- 
2.11.0


