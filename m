Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ifh8o-0007Xp-HA
	for mharc-grub-devel@gnu.org; Fri, 13 Dec 2019 04:21:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:42717)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <lukasz.hawrylko@linux.intel.com>) id 1ifh8i-0007Xc-1M
 for grub-devel@gnu.org; Fri, 13 Dec 2019 04:21:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <lukasz.hawrylko@linux.intel.com>) id 1ifh8g-0005VH-To
 for grub-devel@gnu.org; Fri, 13 Dec 2019 04:21:35 -0500
Received: from mga18.intel.com ([134.134.136.126]:57447)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <lukasz.hawrylko@linux.intel.com>)
 id 1ifh8g-00044z-M4
 for grub-devel@gnu.org; Fri, 13 Dec 2019 04:21:34 -0500
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from fmsmga008.fm.intel.com ([10.253.24.58])
 by orsmga106.jf.intel.com with ESMTP/TLS/DHE-RSA-AES256-GCM-SHA384;
 13 Dec 2019 01:20:28 -0800
X-IronPort-AV: E=Sophos;i="5.69,309,1571727600"; d="scan'208";a="211393343"
Received: from lhawrylk-desk.igk.intel.com ([10.102.89.27])
 by fmsmga008-auth.fm.intel.com with ESMTP/TLS/DHE-RSA-AES256-GCM-SHA384;
 13 Dec 2019 01:20:27 -0800
From: Lukasz Hawrylko <lukasz.hawrylko@linux.intel.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Lukasz Hawrylko <lukasz.hawrylko@linux.intel.com>
Subject: [PATCH] multiboot2: set min address for mbi allocation to 0x1000
Date: Fri, 13 Dec 2019 10:20:19 +0100
Message-Id: <20191213092019.4588-1-lukasz.hawrylko@linux.intel.com>
X-Mailer: git-send-email 2.20.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 134.134.136.126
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
X-List-Received-Date: Fri, 13 Dec 2019 09:21:41 -0000

In some cases GRUB2 allocates multiboot2 structure at 0 address, that is
a confusing behavior, so define min address for mbi allocation in x86
and x86_64 platforms

Signed-off-by: Lukasz Hawrylko <lukasz.hawrylko@linux.intel.com>
---
 grub-core/loader/multiboot_mbi2.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/grub-core/loader/multiboot_mbi2.c b/grub-core/loader/multiboot_mbi2.c
index 53da78615..18e766c7b 100644
--- a/grub-core/loader/multiboot_mbi2.c
+++ b/grub-core/loader/multiboot_mbi2.c
@@ -48,6 +48,12 @@
 #define HAS_VGA_TEXT 0
 #endif
 
+#if defined (__i386__) || defined (__x86_64__)
+#define MBI_MIN_ADDR 0x1000
+#else
+#define MBI_MIN_ADDR 0
+#endif
+
 struct module
 {
   struct module *next;
@@ -708,7 +714,7 @@ grub_multiboot2_make_mbi (grub_uint32_t *target)
   COMPILE_TIME_ASSERT (MULTIBOOT_TAG_ALIGN % sizeof (grub_properly_aligned_t) == 0);
 
   err = grub_relocator_alloc_chunk_align (grub_multiboot2_relocator, &ch,
-					  0, 0xffffffff - bufsize,
+					  MBI_MIN_ADDR, 0xffffffff - bufsize,
 					  bufsize, MULTIBOOT_TAG_ALIGN,
 					  GRUB_RELOCATOR_PREFERENCE_NONE, 1);
   if (err)
-- 
2.20.1


