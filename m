Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jSn9H-0001Bz-Av
	for mharc-grub-devel@gnu.org; Sun, 26 Apr 2020 15:41:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49704)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <prvs=37805c48d=atish.patra@wdc.com>)
 id 1jSn98-00016t-6i
 for grub-devel@gnu.org; Sun, 26 Apr 2020 15:41:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <prvs=37805c48d=atish.patra@wdc.com>)
 id 1jSn96-00029d-CI
 for grub-devel@gnu.org; Sun, 26 Apr 2020 15:40:57 -0400
Received: from esa4.hgst.iphmx.com ([216.71.154.42]:29718)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=37805c48d=atish.patra@wdc.com>)
 id 1jSn95-00024w-Rl
 for grub-devel@gnu.org; Sun, 26 Apr 2020 15:40:56 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1587930055; x=1619466055;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=giZm/Nt3PtX5CqcdJkdw5zj7XClROhS15GFwqQ6eksw=;
 b=B337MmCRuFoXIff6ywF/xYg0pdIuWenog+0rdZWRpYsncIuxta22YYPP
 F7nM9hYQTMXe1ZYvrBSD2g7CJeI1pfHcXFyxosh+114UQsUhgCQnng+7Q
 xsHHn4ZrGDtahw4Rg/WxRP73mfqBnjEamObmkoHsfqBRwfitpavtX75yR
 zumClnWXp4m3mvnD3LqTaBm+a3Ohg7pCIn17g8YIfJ7v18zXD6TxXMDTp
 1YH9lad2V+8WqbPvoS+BAjGUMlZJN4bHMXYP0eT49OHXTTeDRtpKCZW3P
 majmS9JA2a3uOZHVhXymRutaaA2eYC4jOm1/C68XyXTi8TtOGxyhuFT8A g==;
IronPort-SDR: tawD5jIT2odUk3/rW4XVH3YZZ5pVmZyxrXjVsVIVv1Vhv3ugmvPGW6KNlTVr5JD5OndjjNnQwO
 wSSdx8zWaWCdpdLLir5o1wDx6RyT7Y18/+nNnapDK0R/0EiG9uBxCh/nj21cdMRowYay458d2L
 O2+vAzII6WpJkqlEnUEvwXqYqGBOBFh6Mw1TVOq50st5mR2xxEgMVWaGseg7puJ4aPmrAfpvf2
 b5cBdMLdDZdDZuzYUv+CQz3PSc5g3DRugPqQfM3ekKr4KJUUB7OtYA3+4uVkIObgat6e9LGz+H
 Uk0=
X-IronPort-AV: E=Sophos;i="5.73,321,1583164800"; d="scan'208";a="136202489"
Received: from h199-255-45-14.hgst.com (HELO uls-op-cesaep01.wdc.com)
 ([199.255.45.14])
 by ob1.hgst.iphmx.com with ESMTP; 27 Apr 2020 03:40:45 +0800
IronPort-SDR: MwX7gGSz9NXDz2rQFMFpbv31UJBqAToFOc4wIq6dJazgiMVq+ZVQ3HdqWF1bgY/l+MAlcEUukj
 Oa2q5bUB8xE+3cWLpOJ+5EOGZL35zSUwk=
Received: from uls-op-cesaip02.wdc.com ([10.248.3.37])
 by uls-op-cesaep01.wdc.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 26 Apr 2020 12:31:28 -0700
IronPort-SDR: 1iQBM4bnBHZzRGub7MwjMyBQ45Mh1D6ICa6ptfDGj3IS8vDbkMQegB+seCX6jDR0ap8M9zfZVP
 NDJ+B4i9SMOg==
WDCIronportException: Internal
Received: from usa002703.ad.shared (HELO yoda.hgst.com) ([10.86.56.73])
 by uls-op-cesaip02.wdc.com with ESMTP; 26 Apr 2020 12:40:45 -0700
From: Atish Patra <atish.patra@wdc.com>
To: grub-devel@gnu.org
Cc: Atish Patra <atish.patra@wdc.com>, Ard Biesheuvel <ardb@kernel.org>,
 David Abdurachmanov <david.abdurachmanov@sifive.com>, leif@nuviainc.com,
 Heinrich Schuchardt <xypron.glpk@gmx.de>, Alexander Graf <agraf@csgraf.de>,
 Daniel Kiper <dkiper@net-space.pl>, Chester Lin <clin@suse.com>
Subject: [PATCH RFC/RFT 1/3] loader: Move arm64 linux loader to common code
Date: Sun, 26 Apr 2020 12:40:05 -0700
Message-Id: <20200426194007.382925-2-atish.patra@wdc.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20200426194007.382925-1-atish.patra@wdc.com>
References: <20200426194007.382925-1-atish.patra@wdc.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=216.71.154.42;
 envelope-from=prvs=37805c48d=atish.patra@wdc.com; helo=esa4.hgst.iphmx.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/26 15:40:45
X-ACL-Warn: Detected OS   = FreeBSD 9.x or newer [fuzzy]
X-Received-From: 216.71.154.42
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 26 Apr 2020 19:41:06 -0000

ARM64 linux loader code is written in such a way that it can be reused
across different architectures without much change. Move it to common
code so that RISC-V doesn't have to define a separate loader.

Signed-off-by: Atish Patra <atish.patra@wdc.com>
---
 grub-core/Makefile.core.def             | 4 ++--
 grub-core/loader/{arm64 => efi}/linux.c | 2 +-
 include/grub/arm/linux.h                | 2 +-
 include/grub/arm64/linux.h              | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)
 rename grub-core/loader/{arm64 => efi}/linux.c (99%)

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 48b82e76322f..57bb70d73764 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1813,9 +1813,9 @@ module = {
   sparc64_ieee1275 = loader/sparc64/ieee1275/linux.c;
   ia64_efi = loader/ia64/efi/linux.c;
   arm_coreboot = loader/arm/linux.c;
-  arm_efi = loader/arm64/linux.c;
+  arm_efi = loader/efi/linux.c;
   arm_uboot = loader/arm/linux.c;
-  arm64 = loader/arm64/linux.c;
+  arm64 = loader/efi/linux.c;
   riscv32 = loader/riscv/linux.c;
   riscv64 = loader/riscv/linux.c;
   common = loader/linux.c;
diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/efi/linux.c
similarity index 99%
rename from grub-core/loader/arm64/linux.c
rename to grub-core/loader/efi/linux.c
index ef3e9f9444ca..8c7a4963f023 100644
--- a/grub-core/loader/arm64/linux.c
+++ b/grub-core/loader/efi/linux.c
@@ -51,7 +51,7 @@ static grub_addr_t initrd_end;
 grub_err_t
 grub_arch_efi_linux_check_image (struct linux_arch_kernel_header * lh)
 {
-  if (lh->magic != GRUB_LINUX_ARMXX_MAGIC_SIGNATURE)
+  if (lh->magic != GRUB_LINUX_ARCH_MAGIC_SIGNATURE)
     return grub_error(GRUB_ERR_BAD_OS, "invalid magic number");
 
   if ((lh->code0 & 0xffff) != GRUB_PE32_MAGIC)
diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
index 2e98a6689696..c924d15446af 100644
--- a/include/grub/arm/linux.h
+++ b/include/grub/arm/linux.h
@@ -35,7 +35,7 @@ struct linux_arm_kernel_header {
 };
 
 #if defined(__arm__)
-# define GRUB_LINUX_ARMXX_MAGIC_SIGNATURE GRUB_LINUX_ARM_MAGIC_SIGNATURE
+# define GRUB_LINUX_ARCH_MAGIC_SIGNATURE GRUB_LINUX_ARM_MAGIC_SIGNATURE
 # define linux_arch_kernel_header linux_arm_kernel_header
 #endif
 
diff --git a/include/grub/arm64/linux.h b/include/grub/arm64/linux.h
index 4269adc6dae5..96aa3bae01ee 100644
--- a/include/grub/arm64/linux.h
+++ b/include/grub/arm64/linux.h
@@ -37,7 +37,7 @@ struct linux_arm64_kernel_header
 };
 
 #if defined(__aarch64__)
-# define GRUB_LINUX_ARMXX_MAGIC_SIGNATURE GRUB_LINUX_ARM64_MAGIC_SIGNATURE
+# define GRUB_LINUX_ARCH_MAGIC_SIGNATURE GRUB_LINUX_ARM64_MAGIC_SIGNATURE
 # define linux_arch_kernel_header linux_arm64_kernel_header
 #endif
 
-- 
2.25.1


