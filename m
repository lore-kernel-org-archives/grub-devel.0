Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ehJS6-0003pK-3f
	for mharc-grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55386)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ehJRz-0003mD-KN
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ehJRw-0003Af-1R
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:07 -0500
Received: from mail-wr0-x244.google.com ([2a00:1450:400c:c0c::244]:42982)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ehJRv-000390-Qi
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:03 -0500
Received: by mail-wr0-x244.google.com with SMTP id 41so18625213wrc.9
	for <grub-devel@gnu.org>; Thu, 01 Feb 2018 10:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=c+P6XR6FHtjjXn8KX6k3ISFOn8qGbbo1e+rGs2MR4ig=;
	b=VV7uyUQfXEZybAuLWCe8FAkWOvJ87NSs/YWGlSVXKJLxeuBERKk7ldBhP1RVhwZxfz
	mWT2PBNKQRhMGjtsycvENIeXYs77pXYaIO2hBXyrsa2ymhnene9+1iu1DdPfXmOw9nMb
	oVeSNy83UXcaw0pwJpaxRgTZx8XkN+Sfoufx4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=c+P6XR6FHtjjXn8KX6k3ISFOn8qGbbo1e+rGs2MR4ig=;
	b=s5UoQwDsXgAiIw8DAM+rj67J+uEcYq3uAi4qYbv5E3Gd70zw05z6s4+NIEe/o4JSu2
	FFrBQFxue91iW2d+J2nc7De2r58KVS027Ez14nLg10JzCQOHf+cRu4xMt+UIbiJUh/VE
	v84dZvS8tZUkm4hUNTOTfiiF0yyj5nyom/yyJbp34G6BmW/i7atC4BRVz2mq/H5kshal
	/h00HfHUe6nfh1Xq/nJFtT7RuicETVmwVN2jFku+FGboTqXzFjMr3RUPhRIYsr1KbPiq
	yy7/L96jp7bSACact+lnVxSG/g4XCa6XSqIap4dHKFLKruh8VJQz4v5k9vHDX2QjoplN
	k1aw==
X-Gm-Message-State: AKwxytcGuN7VpHcU3qUxa9XS0G2lBmoziznoAbsOz/xWc5O6gbmfIt1w
	yCeZ36nXKysJ4pCILLvgGQBG9G3Jtrw=
X-Google-Smtp-Source: AH8x226JsAak4LLaW82Nm3C2RPycOudKfKFRphVkDzktGchOFC0nmE0hS0eUvj0Ah2CNs4v8RNYgHA==
X-Received: by 10.223.163.195 with SMTP id m3mr11395299wrb.90.1517509142567;
	Thu, 01 Feb 2018 10:19:02 -0800 (PST)
Received: from vanye.hemma.eciton.net
	(cpc92316-cmbg19-2-0-cust118.5-4.cable.virginm.net. [82.12.0.119])
	by smtp.gmail.com with ESMTPSA id b11sm163911wrf.23.2018.02.01.10.19.00
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 01 Feb 2018 10:19:00 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 01/10] arm64/efi: move EFI_PAGE definitions to efi/memory.h
Date: Thu,  1 Feb 2018 18:18:49 +0000
Message-Id: <20180201181858.1472-2-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20180201181858.1472-1-leif.lindholm@linaro.org>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::244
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
X-List-Received-Date: Thu, 01 Feb 2018 18:19:09 -0000

The EFI page definitions and macros are generic and should not be confined
to arm64 headers - so move to efi/memory.h.
Also add EFI_PAGE_SIZE macro.

Update loader sources to reflect new header location.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/loader/arm64/linux.c    | 1 +
 grub-core/loader/arm64/xen_boot.c | 1 +
 grub-core/loader/efi/fdt.c        | 1 +
 include/grub/efi/fdtload.h        | 3 ---
 include/grub/efi/memory.h         | 7 +++++++
 5 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
index 746edd104..ca01a2349 100644
--- a/grub-core/loader/arm64/linux.c
+++ b/grub-core/loader/arm64/linux.c
@@ -28,6 +28,7 @@
 #include <grub/cpu/linux.h>
 #include <grub/efi/efi.h>
 #include <grub/efi/fdtload.h>
+#include <grub/efi/memory.h>
 #include <grub/efi/pe32.h>
 #include <grub/i18n.h>
 #include <grub/lib/cmdline.h>
diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/xen_boot.c
index 6780b1f0c..0a40e16be 100644
--- a/grub-core/loader/arm64/xen_boot.c
+++ b/grub-core/loader/arm64/xen_boot.c
@@ -30,6 +30,7 @@
 #include <grub/cpu/linux.h>
 #include <grub/efi/efi.h>
 #include <grub/efi/fdtload.h>
+#include <grub/efi/memory.h>
 #include <grub/efi/pe32.h>	/* required by struct xen_hypervisor_header */
 #include <grub/i18n.h>
 #include <grub/lib/cmdline.h>
diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c
index 17212c38d..c0c6800f7 100644
--- a/grub-core/loader/efi/fdt.c
+++ b/grub-core/loader/efi/fdt.c
@@ -24,6 +24,7 @@
 #include <grub/file.h>
 #include <grub/efi/efi.h>
 #include <grub/efi/fdtload.h>
+#include <grub/efi/memory.h>
 
 static void *loaded_fdt;
 static void *fdt;
diff --git a/include/grub/efi/fdtload.h b/include/grub/efi/fdtload.h
index 7b9ddba91..713c9424d 100644
--- a/include/grub/efi/fdtload.h
+++ b/include/grub/efi/fdtload.h
@@ -29,7 +29,4 @@ grub_fdt_unload (void);
 grub_err_t
 grub_fdt_install (void);
 
-#define GRUB_EFI_PAGE_SHIFT	12
-#define GRUB_EFI_BYTES_TO_PAGES(bytes)   (((bytes) + 0xfff) >> GRUB_EFI_PAGE_SHIFT)
-
 #endif
diff --git a/include/grub/efi/memory.h b/include/grub/efi/memory.h
index 20526b146..08fe62277 100644
--- a/include/grub/efi/memory.h
+++ b/include/grub/efi/memory.h
@@ -22,6 +22,13 @@
 #include <grub/err.h>
 #include <grub/types.h>
 
+/* The term "page" in UEFI refers only to a 4 KiB-aligned 4 KiB size region of
+   memory. It is not concerned with underlying translation management concepts,
+   but only used as the granule for memory allocations. */
+#define GRUB_EFI_PAGE_SHIFT             12
+#define GRUB_EFI_PAGE_SIZE              (1 << GRUB_EFI_PAGE_SHIFT)
+#define GRUB_EFI_BYTES_TO_PAGES(bytes)  (((bytes) + 0xfff) >> GRUB_EFI_PAGE_SHIFT)
+
 #define GRUB_MMAP_REGISTER_BY_FIRMWARE  1
 
 grub_err_t grub_machine_mmap_register (grub_uint64_t start, grub_uint64_t size,
-- 
2.11.0


