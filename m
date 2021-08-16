Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mFdi6-0003lZ-I0
	for mharc-grub-devel@gnu.org; Mon, 16 Aug 2021 10:35:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35766)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lukasz.hawrylko@linux.intel.com>)
 id 1mFdi5-0003hm-4W
 for grub-devel@gnu.org; Mon, 16 Aug 2021 10:35:29 -0400
Received: from mga06.intel.com ([134.134.136.31]:31154)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lukasz.hawrylko@linux.intel.com>)
 id 1mFdhx-00052N-5G
 for grub-devel@gnu.org; Mon, 16 Aug 2021 10:35:28 -0400
X-IronPort-AV: E=McAfee;i="6200,9189,10078"; a="276900040"
X-IronPort-AV: E=Sophos;i="5.84,326,1620716400"; d="scan'208";a="276900040"
Received: from fmsmga004.fm.intel.com ([10.253.24.48])
 by orsmga104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Aug 2021 07:35:19 -0700
X-IronPort-AV: E=Sophos;i="5.84,326,1620716400"; d="scan'208";a="509744684"
Received: from jossowsk-mobl.ger.corp.intel.com (HELO
 lhawrylk-desk.ger.corp.intel.com) ([10.249.133.23])
 by fmsmga004-auth.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Aug 2021 07:35:18 -0700
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Subject: [PATCH] [MULTIBOOT2 SPEC PATCH V3] multiboot2: Add module load and
 preference tag
X-Mercurial-Node: c77c52c99fa9563fc4e97d8690d859056cfd2bde
X-Mercurial-Series-Index: 1
X-Mercurial-Series-Total: 1
Message-Id: <c77c52c99fa9563fc4e9.1629124512@lhawrylk-desk.ger.corp.intel.com>
X-Mercurial-Series-Id: <c77c52c99fa9563fc4e9.1629124512@lhawrylk-desk.ger.corp.intel.com>
User-Agent: Mercurial-patchbomb/5.4.2
Date: Mon, 16 Aug 2021 16:35:12 +0200
From: =?iso-8859-1?q?Lukasz_Hawrylko?= <lukasz.hawrylko@linux.intel.com>
To: grub-devel@gnu.org
Received-SPF: none client-ip=134.134.136.31;
 envelope-from=lukasz.hawrylko@linux.intel.com; helo=mga06.intel.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 16 Aug 2021 14:35:29 -0000

In the cases of users have preferences over Multiboot2 module load
addresses, currently GRUB has no way to achieve it.

Similar to the relocatable header tag, this new tag allows users to
specify the minimum and maximum load addresses, and other load
preferences on Multiboot2 modules.

Bump version to 2.1, and add 2021 to copyright.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Signed-off-by: Lukasz Hawrylko <lukasz.hawrylko@intel.com>

diff -r cd0488768ea2 -r c77c52c99fa9 configure.ac
--- a/configure.ac	Sat Jun 23 21:32:03 2018 +0200
+++ b/configure.ac	Mon Aug 16 13:52:11 2021 +0200
@@ -13,7 +13,7 @@
 dnl USE OF THIS SOFTWARE.
 
 AC_PREREQ(2.59)
-AC_INIT([Multiboot], [2.0], [bug-grub@gnu.org])
+AC_INIT([Multiboot], [2.1], [bug-grub@gnu.org])
 AC_CONFIG_SRCDIR([doc/multiboot.texi])
 AC_CONFIG_HEADER([config.h])
 AM_INIT_AUTOMAKE
diff -r cd0488768ea2 -r c77c52c99fa9 doc/multiboot.texi
--- a/doc/multiboot.texi	Sat Jun 23 21:32:03 2018 +0200
+++ b/doc/multiboot.texi	Mon Aug 16 13:52:11 2021 +0200
@@ -20,7 +20,7 @@
 
 Copyright @copyright{} 1995,96 Erich Stefan Boleyn <erich@@uruk.org>
 
-Copyright @copyright{} 1999,2000,2001,2002,2005,2006,2009,2010,2016 Free Software Foundation, Inc.
+Copyright @copyright{} 1999,2000,2001,2002,2005,2006,2009,2010,2016,2021 Free Software Foundation, Inc.
 
 @quotation
 Permission is granted to make and distribute verbatim copies of
@@ -356,6 +356,7 @@
 * Module alignment tag::
 * EFI boot services tag::
 * Relocatable header tag::
+* Module load preferences tag::
 
 @end menu
 
@@ -675,6 +676,11 @@
 
 If this tag is present modules must be page aligned.
 
+But if the module load preferences tag is present and its align member
+is nonzero, boot loader should choose the larger number between page
+size and the alignment specified in the module load preferences tag as
+the module load alignment.
+
 @node EFI boot services tag
 @subsection EFI boot services tag
 
@@ -730,8 +736,57 @@
 load image at lowest possible address but not lower than min_addr
 and @samp{2} means load image at highest possible address but not
 higher than max_addr.
+
+@node Module load preferences tag
+@subsection Module load preferences tag
+
+@example
+@group
+        +-------------------+
+u16     | type = 11         |
+u16     | flags             |
+u32     | size = 24         |
+u32     | min_addr          |
+u32     | max_addr          |
+u32     | align             |
+u32     | preference        |
+        +-------------------+
+@end group
+@end example
+
+This tag indicates the load preferences of Multiboot2 modules.
+All of the address fields in this tag are physical addresses.
+
+The meaning of each field is as follows:
+
+@table @code
+@item min_addr
+Lowest possible physical address at which any modules should be
+loaded. The bootloader cannot load any part of any modules below
+this address.
+
+@item max_addr
+Highest possible physical address at which any loaded modules should
+end. The bootloader cannot load any part of any modules above this
+address.
+
+@item align
+Modules alignment in memory, e.g. 4096.
+
+If this field is nonzero and the module alignment tag is present,
+boot loader should choose the larger number between page size and this
+field as the module load alignment.
+
+@item preference
+It contains load address placement suggestion for boot loader.
+Boot loader should follow it. @samp{0} means none, @samp{1} means
+load modules at lowest possible address but not lower than min_addr
+and @samp{2} means load modules at highest possible address but not
+higher than max_addr.
 @end table
 
+This tag is independent to the relocatable header tag.
+
 @node Machine state
 @section MIPS machine state
 
diff -r cd0488768ea2 -r c77c52c99fa9 doc/multiboot2.h
--- a/doc/multiboot2.h	Sat Jun 23 21:32:03 2018 +0200
+++ b/doc/multiboot2.h	Mon Aug 16 13:52:11 2021 +0200
@@ -75,6 +75,7 @@
 #define MULTIBOOT_HEADER_TAG_ENTRY_ADDRESS_EFI32  8
 #define MULTIBOOT_HEADER_TAG_ENTRY_ADDRESS_EFI64  9
 #define MULTIBOOT_HEADER_TAG_RELOCATABLE  10
+#define MULTIBOOT_HEADER_TAG_MODULE_LOAD_PREFERENCES  11
 
 #define MULTIBOOT_ARCHITECTURE_I386  0
 #define MULTIBOOT_ARCHITECTURE_MIPS32  4
@@ -179,6 +180,17 @@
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


