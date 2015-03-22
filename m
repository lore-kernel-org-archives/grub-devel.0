Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YZlci-0002Na-Og
	for mharc-grub-devel@gnu.org; Sun, 22 Mar 2015 15:33:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34916)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1YZlcf-0002Lw-Ic
	for grub-devel@gnu.org; Sun, 22 Mar 2015 15:33:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1YZlcc-0006Aa-0K
	for grub-devel@gnu.org; Sun, 22 Mar 2015 15:33:21 -0400
Received: from che.mayfirst.org ([209.234.253.108]:40123)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1YZlcb-00069w-Ta
	for grub-devel@gnu.org; Sun, 22 Mar 2015 15:33:17 -0400
Received: from fifthhorseman.net (unknown [199.227.110.154])
	by che.mayfirst.org (Postfix) with ESMTPSA id 931DDF984
	for <grub-devel@gnu.org>; Sun, 22 Mar 2015 15:33:12 -0400 (EDT)
Received: by fifthhorseman.net (Postfix, from userid 1000)
	id BF6A7207C0; Sun, 22 Mar 2015 14:33:11 -0500 (CDT)
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
To: grub-devel@gnu.org
Subject: [PATCH] use stock embedded timestamp 2015-01-01T0000+0000
Date: Sun, 22 Mar 2015 14:33:11 -0500
Message-Id: <1427052791-7985-1-git-send-email-dkg@fifthhorseman.net>
X-Mailer: git-send-email 2.1.4
In-Reply-To: <54C158D3.9090806@gmail.com>
References: <54C158D3.9090806@gmail.com>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 209.234.253.108
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 22 Mar 2015 19:33:22 -0000

Variant timestamps make some grub platforms produce non-deterministic
core images.  This makes it difficult to use simple tools to audit the
stability of a system with grub installed.

This patch selects a single timestamp to use for these embedded
timestamps so that the core images will be replicable.
---
 util/mkimage.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/util/mkimage.c b/util/mkimage.c
index 7821dc5..adc1706 100644
--- a/util/mkimage.c
+++ b/util/mkimage.c
@@ -55,6 +55,9 @@
 
 #define TARGET_NO_FIELD 0xffffffff
 
+/* use 2015-01-01T00:00:00+0000 as a stock timestamp */
+#define STABLE_EMBEDDING_TIMESTAMP 1420070400
+
 struct grub_install_image_target_desc
 {
   const char *dirname;
@@ -1439,7 +1442,7 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	c->machine = grub_host_to_target16 (image_target->pe_target);
 
 	c->num_sections = grub_host_to_target16 (4);
-	c->time = grub_host_to_target32 (time (0));
+	c->time = grub_host_to_target32 (STABLE_EMBEDDING_TIMESTAMP);
 	c->characteristics = grub_host_to_target16 (GRUB_PE32_EXECUTABLE_IMAGE
 						    | GRUB_PE32_LINE_NUMS_STRIPPED
 						    | ((image_target->voidp_sizeof == 4)
@@ -1782,7 +1785,7 @@ grub_install_generate_image (const char *dir, const char *prefix,
 
       memset (hdr, 0, sizeof (*hdr));
       hdr->ih_magic = grub_cpu_to_be32_compile_time (GRUB_UBOOT_IH_MAGIC);
-      hdr->ih_time = grub_cpu_to_be32 (time (0));
+      hdr->ih_time = grub_cpu_to_be32 (STABLE_EMBEDDING_TIMESTAMP);
       hdr->ih_size = grub_cpu_to_be32 (core_size);
       hdr->ih_load = grub_cpu_to_be32 (image_target->link_addr);
       hdr->ih_ep = grub_cpu_to_be32 (image_target->link_addr);
@@ -1856,7 +1859,7 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	head->magic = image_target->bigendian ? grub_host_to_target16 (0x160)
 	  : grub_host_to_target16 (0x166);
 	head->nsec = grub_host_to_target16 (1);
-	head->time = grub_host_to_target32 (0);
+	head->time = grub_host_to_target32 (STABLE_EMBEDDING_TIMESTAMP);
 	head->opt = grub_host_to_target16 (0x38);
 	head->flags = image_target->bigendian
 	  ? grub_host_to_target16 (0x207)
-- 
2.1.4


