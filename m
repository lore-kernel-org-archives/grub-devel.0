Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mFdhQ-0002pH-2p
	for mharc-grub-devel@gnu.org; Mon, 16 Aug 2021 10:34:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35564)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lukasz.hawrylko@linux.intel.com>)
 id 1mFdhO-0002p4-As
 for grub-devel@gnu.org; Mon, 16 Aug 2021 10:34:46 -0400
Received: from mga12.intel.com ([192.55.52.136]:62472)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lukasz.hawrylko@linux.intel.com>)
 id 1mFdhL-0004bQ-VA
 for grub-devel@gnu.org; Mon, 16 Aug 2021 10:34:46 -0400
X-IronPort-AV: E=McAfee;i="6200,9189,10078"; a="195455828"
X-IronPort-AV: E=Sophos;i="5.84,326,1620716400"; d="scan'208";a="195455828"
Received: from fmsmga004.fm.intel.com ([10.253.24.48])
 by fmsmga106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Aug 2021 07:34:39 -0700
X-IronPort-AV: E=Sophos;i="5.84,326,1620716400"; d="scan'208";a="509744535"
Received: from jossowsk-mobl.ger.corp.intel.com (HELO
 lhawrylk-desk.ger.corp.intel.com) ([10.249.133.23])
 by fmsmga004-auth.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Aug 2021 07:34:38 -0700
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Subject: [PATCH v3] multiboot2: Implement the new module load and preferences
 tag
X-Mercurial-Node: 94ff59f2d22c6f1fcb06f0d4f0057bc7fbf5b616
X-Mercurial-Series-Index: 1
X-Mercurial-Series-Total: 1
Message-Id: <94ff59f2d22c6f1fcb06.1629124471@lhawrylk-desk.ger.corp.intel.com>
X-Mercurial-Series-Id: <94ff59f2d22c6f1fcb06.1629124471@lhawrylk-desk.ger.corp.intel.com>
User-Agent: Mercurial-patchbomb/5.4.2
Date: Mon, 16 Aug 2021 16:34:31 +0200
From: =?iso-8859-1?q?Lukasz_Hawrylko?= <lukasz.hawrylko@linux.intel.com>
To: grub-devel@gnu.org
Received-SPF: none client-ip=192.55.52.136;
 envelope-from=lukasz.hawrylko@linux.intel.com; helo=mga12.intel.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Mon, 16 Aug 2021 14:34:46 -0000

In contrast to Mulitboot, in Mulitboot2, there is currently no way to
control where to load the modules to. This could be a problem, e.g., the
OS loaded by Multiboot2 needs to reserve low address for some particular
purposes and not for loading modules.

This new tag gives it flexibility to control the modules load addresses,
which is independent to whether the kernel relocatable tag is present or
not.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Signed-off-by: Lukasz Hawrylko <lukasz.hawrylko@intel.com>

diff -r 7fb546da47c0 -r 94ff59f2d22c grub-core/loader/multiboot.c
--- a/grub-core/loader/multiboot.c	Thu Jul 15 17:35:28 2021 +0200
+++ b/grub-core/loader/multiboot.c	Mon Aug 16 12:02:52 2021 +0200
@@ -363,12 +363,15 @@
 		 int argc, char *argv[])
 {
   grub_file_t file = 0;
-  grub_ssize_t size;
+  grub_size_t size;
   void *module = NULL;
   grub_addr_t target;
   grub_err_t err;
   int nounzip = 0;
   grub_uint64_t lowest_addr = 0;
+  grub_uint64_t max_addr;
+  grub_size_t align = MULTIBOOT_MOD_ALIGN;
+  int preference = GRUB_RELOCATOR_PREFERENCE_NONE;
 
   if (argc == 0)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
@@ -401,11 +404,33 @@
   size = grub_file_size (file);
   if (size)
   {
+    max_addr = UP_TO_TOP32 (size);
+
+#ifdef GRUB_USE_MULTIBOOT2
+    if (grub_multiboot2_mlp.relocatable)
+      {
+        lowest_addr = grub_multiboot2_mlp.min_addr;
+        max_addr = grub_multiboot2_mlp.max_addr;
+        preference = grub_multiboot2_mlp.preference;
+
+        if (grub_multiboot2_mlp.align)
+          {
+            align = grub_max(grub_multiboot2_mlp.align, align);
+          }
+
+        if (size > max_addr || lowest_addr > max_addr - size)
+          {
+            grub_file_close (file);
+            return grub_error (GRUB_ERR_BAD_ARGUMENT, "invalid min/max address and/or load size for modules");
+          }
+      }
+#endif
+
     grub_relocator_chunk_t ch;
     err = grub_relocator_alloc_chunk_align (GRUB_MULTIBOOT (relocator), &ch,
-					    lowest_addr, UP_TO_TOP32 (size),
-					    size, MULTIBOOT_MOD_ALIGN,
-					    GRUB_RELOCATOR_PREFERENCE_NONE, 1);
+					    lowest_addr, max_addr,
+					    size, align,
+					    preference, 1);
     if (err)
       {
 	grub_file_close (file);
@@ -427,7 +452,7 @@
       return err;
     }
 
-  if (size && grub_file_read (file, module, size) != size)
+  if (size && grub_file_read (file, module, size) != (grub_ssize_t)size)
     {
       grub_file_close (file);
       if (!grub_errno)
diff -r 7fb546da47c0 -r 94ff59f2d22c grub-core/loader/multiboot_mbi2.c
--- a/grub-core/loader/multiboot_mbi2.c	Thu Jul 15 17:35:28 2021 +0200
+++ b/grub-core/loader/multiboot_mbi2.c	Mon Aug 16 12:02:52 2021 +0200
@@ -75,6 +75,7 @@
 static void *elf_sections;
 static int keep_bs = 0;
 static grub_uint32_t load_base_addr;
+struct module_load_preferences grub_multiboot2_mlp;
 
 void
 grub_multiboot2_add_elfsyms (grub_size_t num, grub_size_t entsize,
@@ -114,6 +115,7 @@
   struct multiboot_header_tag *tag;
   struct multiboot_header_tag_address *addr_tag = NULL;
   struct multiboot_header_tag_relocatable *rel_tag;
+  struct multiboot_header_tag_module_load_preferences *mod_load_tag;
   int entry_specified = 0, efi_entry_specified = 0;
   grub_addr_t entry = 0, efi_entry = 0;
   grub_uint32_t console_required = 0;
@@ -123,6 +125,7 @@
 
   mld.mbi_ver = 2;
   mld.relocatable = 0;
+  grub_multiboot2_mlp.relocatable = 0;
 
   mld.buffer = grub_malloc (MULTIBOOT_SEARCH);
   if (!mld.buffer)
@@ -248,6 +251,27 @@
 	  }
 	break;
 
+      case MULTIBOOT_HEADER_TAG_MODULE_LOAD_PREFERENCES:
+	grub_multiboot2_mlp.relocatable = 1;
+	mod_load_tag = (struct multiboot_header_tag_module_load_preferences *) tag;
+	grub_multiboot2_mlp.min_addr = mod_load_tag->min_addr;
+	grub_multiboot2_mlp.max_addr = mod_load_tag->max_addr;
+	grub_multiboot2_mlp.align = mod_load_tag->align;
+	switch (mod_load_tag->preference)
+	  {
+	  case MULTIBOOT_LOAD_PREFERENCE_LOW:
+	    grub_multiboot2_mlp.preference = GRUB_RELOCATOR_PREFERENCE_LOW;
+	    break;
+
+	  case MULTIBOOT_LOAD_PREFERENCE_HIGH:
+	    grub_multiboot2_mlp.preference = GRUB_RELOCATOR_PREFERENCE_HIGH;
+	    break;
+
+	  default:
+	    grub_multiboot2_mlp.preference = GRUB_RELOCATOR_PREFERENCE_NONE;
+	  }
+	break;
+
 	/* GRUB always page-aligns modules.  */
       case MULTIBOOT_HEADER_TAG_MODULE_ALIGN:
 	break;
diff -r 7fb546da47c0 -r 94ff59f2d22c include/grub/multiboot2.h
--- a/include/grub/multiboot2.h	Thu Jul 15 17:35:28 2021 +0200
+++ b/include/grub/multiboot2.h	Mon Aug 16 12:02:52 2021 +0200
@@ -92,6 +92,15 @@
 };
 typedef struct mbi_load_data mbi_load_data_t;
 
+struct module_load_preferences
+{
+  int relocatable;
+  grub_uint32_t min_addr;
+  grub_uint32_t max_addr;
+  grub_uint32_t align;
+  grub_uint32_t preference;
+};
+
 /* Load ELF32 or ELF64.  */
 grub_err_t
 grub_multiboot2_load_elf (mbi_load_data_t *mld);
@@ -99,6 +108,7 @@
 extern grub_size_t grub_multiboot2_pure_size;
 extern grub_size_t grub_multiboot2_alloc_mbi;
 extern grub_uint32_t grub_multiboot2_payload_eip;
+extern struct module_load_preferences grub_multiboot2_mlp;
 
 
 #endif /* ! GRUB_MULTIBOOT_HEADER */
diff -r 7fb546da47c0 -r 94ff59f2d22c include/multiboot2.h
--- a/include/multiboot2.h	Thu Jul 15 17:35:28 2021 +0200
+++ b/include/multiboot2.h	Mon Aug 16 12:02:52 2021 +0200
@@ -74,6 +74,7 @@
 #define MULTIBOOT_HEADER_TAG_EFI_BS  7
 #define MULTIBOOT_HEADER_TAG_ENTRY_ADDRESS_EFI64  9
 #define MULTIBOOT_HEADER_TAG_RELOCATABLE  10
+#define MULTIBOOT_HEADER_TAG_MODULE_LOAD_PREFERENCES  11
 
 #define MULTIBOOT2_ARCHITECTURE_I386  0
 #define MULTIBOOT2_ARCHITECTURE_MIPS32  4
@@ -178,6 +179,17 @@
   multiboot_uint32_t preference;
 };
 
+struct multiboot_header_tag_module_load_preferences
+{
+  multiboot_uint16_t type;
+  multiboot_uint16_t flags;
+  multiboot_uint32_t size;
+  multiboot_uint32_t min_addr;
+  multiboot_uint32_t max_addr;
+  multiboot_uint32_t align;
+  multiboot_uint32_t preference;
+};
+
 struct multiboot_color
 {
   multiboot_uint8_t red;


