Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YGdCf-0001zj-Di
	for mharc-grub-devel@gnu.org; Wed, 28 Jan 2015 19:43:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56644)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <steve@einval.com>) id 1YGdCb-0001uQ-5G
	for grub-devel@gnu.org; Wed, 28 Jan 2015 19:43:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <steve@einval.com>) id 1YGdCW-0003DF-M4
	for grub-devel@gnu.org; Wed, 28 Jan 2015 19:43:21 -0500
Received: from cheddar.halon.org.uk ([217.10.144.130]:47641)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <steve@einval.com>) id 1YGdCW-0003Cg-GF
	for grub-devel@gnu.org; Wed, 28 Jan 2015 19:43:16 -0500
Received: from bsmtp by cheddar.halon.org.uk with local-bsmtp (Exim 4.80)
	(envelope-from <steve@einval.com>)
	id 1YGdCQ-00064p-V4; Thu, 29 Jan 2015 00:43:11 +0000
Received: from steve by tack.local with local (Exim 4.80)
	(envelope-from <steve@einval.com>)
	id 1YGdC3-0003MN-A6; Thu, 29 Jan 2015 00:42:47 +0000
From: Steve McIntyre <steve@einval.com>
To: grub-devel@gnu.org
Subject: [PATCH] Recognise a 64-bit Linux kernel on a 32-bit EFI firmware
Date: Thu, 29 Jan 2015 00:42:38 +0000
Message-Id: <1422492158-12852-1-git-send-email-steve@einval.com>
X-Mailer: git-send-email 1.7.10.4
In-Reply-To: <20150128064201.644640cc@opensuse.site>
References: <20150128064201.644640cc@opensuse.site>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 217.10.144.130
Cc: Steve McIntyre <steve@einval.com>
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
X-List-Received-Date: Thu, 29 Jan 2015 00:43:22 -0000

Some x86 systems might be capable of running a 64-bit Linux kernel but
only use a 32-bit EFI (e.g. Intel Bay Trail systems). It's useful for
grub-install to be able to recognise such systems, to set the default
x86 platform correctly.

To allow grub-install to know the size of the firmware rather than
just the size of the kernel, there is now an extra EFI sysfs file to
describe the underlying firmware. Read that if possible, otherwise
fall back to the kernel type as before.

Signed-off-by: Steve McIntyre <steve@einval.com>
---
 grub-core/osdep/linux/platform.c |   39 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/grub-core/osdep/linux/platform.c b/grub-core/osdep/linux/platform.c
index 4b9f6ef..775b6c0 100644
--- a/grub-core/osdep/linux/platform.c
+++ b/grub-core/osdep/linux/platform.c
@@ -60,6 +60,43 @@ is_64_kernel (void)
   return strcmp (un.machine, "x86_64") == 0;
 }
 
+static int
+read_platform_size (void)
+{
+  FILE *fp;
+  char *buf = NULL;
+  size_t len = 0;
+  int ret = 0;
+
+  /* Newer kernels can tell us directly about the size of the
+   * underlying firmware - let's see if that interface is there. */
+  fp = grub_util_fopen ("/sys/firmware/efi/fw_platform_size", "r");
+  if (fp != NULL)
+  {
+    if (getline (&buf, &len, fp) >= 3) /* 2 digits plus newline */
+      {
+	if (strncmp (buf, "32", 2) == 0)
+	  ret = 32;
+	else if (strncmp (buf, "64", 2) == 0)
+	  ret = 64;
+      }
+    free (buf);
+    fclose (fp);
+  }
+
+  if (ret == 0)
+    {
+      /* Unrecognised - fall back to matching the kernel size
+       * instead */
+      if (is_64_kernel ())
+	ret = 64;
+      else
+	ret = 32;
+    }
+
+  return ret;
+}
+
 const char *
 grub_install_get_default_x86_platform (void)
 { 
@@ -77,7 +114,7 @@ grub_install_get_default_x86_platform (void)
   if (is_not_empty_directory ("/sys/firmware/efi"))
     {
       grub_util_info ("...found");
-      if (is_64_kernel ())
+      if (read_platform_size() == 64)
 	return "x86_64-efi";
       else
 	return "i386-efi";
-- 
1.7.10.4


