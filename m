Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dpKf9-00077N-7M
	for mharc-grub-devel@gnu.org; Tue, 05 Sep 2017 16:41:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43649)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dpKf0-00073C-78
	for grub-devel@gnu.org; Tue, 05 Sep 2017 16:41:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dpKev-0003FT-Ja
	for grub-devel@gnu.org; Tue, 05 Sep 2017 16:41:26 -0400
Received: from mail-wr0-x22d.google.com ([2a00:1450:400c:c0c::22d]:38599)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dpKev-0003Ew-Cn
	for grub-devel@gnu.org; Tue, 05 Sep 2017 16:41:21 -0400
Received: by mail-wr0-x22d.google.com with SMTP id 108so10715052wra.5
	for <grub-devel@gnu.org>; Tue, 05 Sep 2017 13:41:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=W3zGMxru4hKhOgiDHuzvUMgXvu50HHmV/9UmxE2lOxc=;
	b=eT2sLmP5Z66TsouiVDGz8rum8bMWv6HcH0cSLmC268Gtd0zOnw2/Umpib6sNHOytHo
	qw9eF2aXPR5j5ScAxTriCda2/lBbXURx1rhrXFIEsLe5BEIGJep0djIp9VMWiUUo4vj4
	RALS4yqhVFtqDIlx2PeNSU6PJEW9OdfHlyxRE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=W3zGMxru4hKhOgiDHuzvUMgXvu50HHmV/9UmxE2lOxc=;
	b=LC5uYE6krHkeIE6WHauP9I7i11PHX1DrgiQMifH4i7km7IMCmbKJB119K1AAip8e/f
	6P9yAA+7lLwAw5C9XptPaP5mwHZ6/4h3wO7fLUefmFpVV8HbIKe387qmXxzBm4JWhxH+
	ttBU/ZJtZscAR9ePR0hrKMCqoj3O8wvs4VRK8IEJ+Oiqe5H3rqw1HZl2t/8KwoZvzm6t
	s8N6KMAA2YeaGT1Ljz3mEILoMZxz1pAHOfIdWEcesF79aBEpJfx2pZpsBqfUdWj7s1uy
	dTkw0G98AT6hVsta0jtoGZdXMW8jBDW/4bLEmOa9x5pEo7gwcGxsHme7l8/uyCCnu4IT
	nqgw==
X-Gm-Message-State: AHPjjUjgE8g6ZEZOGER/sMoIoM0IynkR2Yp0MzPPZR/sITGe8W+wrzHD
	k1m762/hRPX0j9eZmgi6ug==
X-Google-Smtp-Source: ADKCNb74YB+6e5VOeg9TzJ34BhInoIbqew5pzvlOVU5cG0laE1RQPKPlrZw5WMGyL78LA4UaW4qAKw==
X-Received: by 10.223.167.4 with SMTP id c4mr173059wrd.88.1504644080049;
	Tue, 05 Sep 2017 13:41:20 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92316-cmbg19-2-0-cust118.5-4.cable.virginm.net. [82.12.0.119])
	by smtp.gmail.com with ESMTPSA id
	k52sm2291077wrf.62.2017.09.05.13.41.18
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 05 Sep 2017 13:41:19 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
	Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH 2/4] arm64/efi: move EFI_PAGE definitions to efi/memory.h
Date: Tue,  5 Sep 2017 21:41:12 +0100
Message-Id: <20170905204114.9462-3-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20170905204114.9462-1-leif.lindholm@linaro.org>
References: <20170905204114.9462-1-leif.lindholm@linaro.org>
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
X-List-Received-Date: Tue, 05 Sep 2017 20:41:31 -0000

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
index c95d6c5a8..67ada136b 100644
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


