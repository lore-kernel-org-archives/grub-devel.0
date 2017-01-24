Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cVp8u-0004Nd-6W
	for mharc-grub-devel@gnu.org; Mon, 23 Jan 2017 19:39:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52476)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=019756dbb8=mjg59@codon.org.uk>)
	id 1cVp8s-0004M1-3y
	for grub-devel@gnu.org; Mon, 23 Jan 2017 19:39:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=019756dbb8=mjg59@codon.org.uk>)
	id 1cVp8r-0002Lc-7v
	for grub-devel@gnu.org; Mon, 23 Jan 2017 19:39:22 -0500
Received: from cavan.codon.org.uk ([2a00:1098:0:80:1000:c:0:1]:56489)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <prvs=019756dbb8=mjg59@codon.org.uk>)
	id 1cVp8r-0002Ky-1C
	for grub-devel@gnu.org; Mon, 23 Jan 2017 19:39:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=codon.org.uk;
	s=63138784; 
	h=Subject:References:In-Reply-To:Message-Id:Date:Cc:To:From;
	bh=2x/n4AH/y/E3CzJ+yMt0r7lBCBGLKIN/04Ph1GP+VKc=; 
	b=N2llwlJZoVW6M9+sczT09qBL0VSFqtyoVHPwKKC2F9mYBO0czosdC9MNpKfppxN94OG046GUYkpochjm2s7r2+EVetu4PflLG5/izuuMK0h4uvdUyfFfLDZPhrYeAdTFhAtzu4JrPYruXPHb+1veSslqvQ90NPZtf/R7IHceZFM=;
Received: from [2603:3024:1c06:3af3:3252:cbff:fee6:e579]
	(helo=xps13-mjg59.libcore.so) by cavan.codon.org.uk with esmtpsa
	(TLS1.2:DHE_RSA_AES_256_CBC_SHA256:256) (Exim 4.80)
	(envelope-from <mjg59@codon.org.uk>)
	id 1cVp8m-0002UT-54; Tue, 24 Jan 2017 00:39:19 +0000
From: Matthew Garrett <mjg59@coreos.com>
To: grub-devel@gnu.org
Cc: Matthew Garrett <mjg59@coreos.com>
Date: Mon, 23 Jan 2017 16:38:28 -0800
Message-Id: <20170124003828.24762-8-mjg59@coreos.com>
X-Mailer: git-send-email 2.9.3
In-Reply-To: <20170124003828.24762-1-mjg59@coreos.com>
References: <20170124003828.24762-1-mjg59@coreos.com>
X-SA-Do-Not-Run: Yes
X-SA-Exim-Connect-IP: 2603:3024:1c06:3af3:3252:cbff:fee6:e579
X-SA-Exim-Mail-From: mjg59@codon.org.uk
Subject: [PATCH 7/7] Measure multiboot images and modules
X-SA-Exim-Version: 4.2.1 (built Mon, 26 Dec 2011 16:54:46 +0000)
X-SA-Exim-Scanned: Yes (on cavan.codon.org.uk)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 2a00:1098:0:80:1000:c:0:1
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
X-List-Received-Date: Tue, 24 Jan 2017 00:39:23 -0000

---
 grub-core/loader/i386/multiboot_mbi.c | 4 ++++
 grub-core/loader/multiboot.c          | 3 +++
 grub-core/loader/multiboot_mbi2.c     | 4 ++++
 3 files changed, 11 insertions(+)

diff --git a/grub-core/loader/i386/multiboot_mbi.c b/grub-core/loader/i386/multiboot_mbi.c
index fd7b41b..42372bf 100644
--- a/grub-core/loader/i386/multiboot_mbi.c
+++ b/grub-core/loader/i386/multiboot_mbi.c
@@ -36,6 +36,7 @@
 #include <grub/net.h>
 #include <grub/i18n.h>
 #include <grub/lib/cmdline.h>
+#include <grub/tpm.h>
 
 #ifdef GRUB_MACHINE_EFI
 #include <grub/efi/efi.h>
@@ -173,6 +174,9 @@ grub_multiboot_load (grub_file_t file, const char *filename)
       return grub_errno;
     }
 
+  grub_tpm_measure((unsigned char*)buffer, len, GRUB_BINARY_PCR, "grub_multiboot", filename);
+  grub_print_error();
+
   header = find_header (buffer, len);
 
   if (header == 0)
diff --git a/grub-core/loader/multiboot.c b/grub-core/loader/multiboot.c
index bd9d5b3..a97ed87 100644
--- a/grub-core/loader/multiboot.c
+++ b/grub-core/loader/multiboot.c
@@ -42,6 +42,7 @@
 #include <grub/video.h>
 #include <grub/memory.h>
 #include <grub/i18n.h>
+#include <grub/tpm.h>
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -424,6 +425,8 @@ grub_cmd_module (grub_command_t cmd __attribute__ ((unused)),
     }
 
   grub_file_close (file);
+  grub_tpm_measure (module, size, GRUB_BINARY_PCR, "grub_multiboot", argv[0]);
+  grub_print_error();
   return GRUB_ERR_NONE;
 }
 
diff --git a/grub-core/loader/multiboot_mbi2.c b/grub-core/loader/multiboot_mbi2.c
index b0679a9..c62ced3 100644
--- a/grub-core/loader/multiboot_mbi2.c
+++ b/grub-core/loader/multiboot_mbi2.c
@@ -36,6 +36,7 @@
 #include <grub/i18n.h>
 #include <grub/net.h>
 #include <grub/lib/cmdline.h>
+#include <grub/tpm.h>
 
 #if defined (GRUB_MACHINE_EFI)
 #include <grub/efi/efi.h>
@@ -131,6 +132,9 @@ grub_multiboot_load (grub_file_t file, const char *filename)
 
   COMPILE_TIME_ASSERT (MULTIBOOT_HEADER_ALIGN % 4 == 0);
 
+  grub_tpm_measure ((unsigned char *)mld.buffer, len, GRUB_BINARY_PCR, "grub_multiboot", filename);
+  grub_print_error();
+
   header = find_header (mld.buffer, len);
 
   if (header == 0)
-- 
2.9.3


