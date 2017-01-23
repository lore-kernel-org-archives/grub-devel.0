Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cVxdp-00010b-A3
	for mharc-grub-devel@gnu.org; Tue, 24 Jan 2017 04:43:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43803)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=0196bdc672=mjg59@codon.org.uk>)
	id 1cVoNd-0001gY-0T
	for grub-devel@gnu.org; Mon, 23 Jan 2017 18:50:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=0196bdc672=mjg59@codon.org.uk>)
	id 1cVoNb-00084f-Rr
	for grub-devel@gnu.org; Mon, 23 Jan 2017 18:50:32 -0500
Received: from cavan.codon.org.uk ([2a00:1098:0:80:1000:c:0:1]:55912)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <prvs=0196bdc672=mjg59@codon.org.uk>)
	id 1cVoNb-00084G-Jf
	for grub-devel@gnu.org; Mon, 23 Jan 2017 18:50:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=codon.org.uk;
	s=63138784; 
	h=Subject:References:In-Reply-To:Message-Id:Date:Cc:To:From;
	bh=F++SBEH98/s4QuZzaHyLhdtv5MQT8OHLJoKeNYHqOfQ=; 
	b=fUH2lu0WWDy16oBBYKWo3GnTcbwCpWFJkCGl5JXBv8plILiS9Z97mAX2jV70D8O4vIFklZGSwBpKcOGqG84VmkT3HwIzDdcFaRfSEB1a6LrH47HvppsijhLTeDALlnAiwkmlVT8fLmnPvvL+XRgHS226xxjSf4iloHqTRPChSek=;
Received: from [2603:3024:1c06:3af3:3252:cbff:fee6:e579]
	(helo=xps13-mjg59.libcore.so) by cavan.codon.org.uk with esmtpsa
	(TLS1.2:DHE_RSA_AES_256_CBC_SHA256:256) (Exim 4.80)
	(envelope-from <mjg59@codon.org.uk>)
	id 1cVoNV-00028t-MA; Mon, 23 Jan 2017 23:50:28 +0000
From: Matthew Garrett <mjg59@coreos.com>
To: grub-devel@gnu.org
Cc: Matthew Garrett <mjg59@coreos.com>
Date: Mon, 23 Jan 2017 15:49:50 -0800
Message-Id: <20170123234954.22689-4-mjg59@coreos.com>
X-Mailer: git-send-email 2.9.3
In-Reply-To: <20170123234954.22689-1-mjg59@coreos.com>
References: <20170123234954.22689-1-mjg59@coreos.com>
X-SA-Do-Not-Run: Yes
X-SA-Exim-Connect-IP: 2603:3024:1c06:3af3:3252:cbff:fee6:e579
X-SA-Exim-Mail-From: mjg59@codon.org.uk
Subject: [PATCH 3/7] Rework linux16 command
X-SA-Exim-Version: 4.2.1 (built Mon, 26 Dec 2011 16:54:46 +0000)
X-SA-Exim-Scanned: Yes (on cavan.codon.org.uk)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 2a00:1098:0:80:1000:c:0:1
X-Mailman-Approved-At: Tue, 24 Jan 2017 04:43:51 -0500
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
X-List-Received-Date: Mon, 23 Jan 2017 23:50:34 -0000

We want a single buffer that contains the entire kernel image in order to
perform a TPM measurement. Allocate one and copy the entire kernel int it
before pulling out the individual blocks later on.
---
 grub-core/loader/i386/pc/linux.c | 34 +++++++++++++++++++++-------------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/grub-core/loader/i386/pc/linux.c b/grub-core/loader/i386/pc/linux.c
index a293b17..1ac9cd1 100644
--- a/grub-core/loader/i386/pc/linux.c
+++ b/grub-core/loader/i386/pc/linux.c
@@ -123,13 +123,14 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
   grub_file_t file = 0;
   struct linux_kernel_header lh;
   grub_uint8_t setup_sects;
-  grub_size_t real_size;
+  grub_size_t real_size, kernel_offset = 0;
   grub_ssize_t len;
   int i;
   char *grub_linux_prot_chunk;
   int grub_linux_is_bzimage;
   grub_addr_t grub_linux_prot_target;
   grub_err_t err;
+  grub_uint8_t *kernel = NULL;
 
   grub_dl_ref (my_mod);
 
@@ -143,7 +144,15 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
   if (! file)
     goto fail;
 
-  if (grub_file_read (file, &lh, sizeof (lh)) != sizeof (lh))
+  len = grub_file_size (file);
+  kernel = grub_malloc (len);
+  if (!kernel)
+    {
+      grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("cannot allocate kernel buffer"));
+      goto fail;
+    }
+
+  if (grub_file_read (file, kernel, len) != len)
     {
       if (!grub_errno)
 	grub_error (GRUB_ERR_BAD_OS, N_("premature end of file %s"),
@@ -151,6 +160,9 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
       goto fail;
     }
 
+  grub_memcpy (&lh, kernel, sizeof (lh));
+  kernel_offset = sizeof (lh);
+
   if (lh.boot_flag != grub_cpu_to_le16_compile_time (0xaa55))
     {
       grub_error (GRUB_ERR_BAD_OS, "invalid magic number");
@@ -314,13 +326,9 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
   grub_memmove (grub_linux_real_chunk, &lh, sizeof (lh));
 
   len = real_size + GRUB_DISK_SECTOR_SIZE - sizeof (lh);
-  if (grub_file_read (file, grub_linux_real_chunk + sizeof (lh), len) != len)
-    {
-      if (!grub_errno)
-	grub_error (GRUB_ERR_BAD_OS, N_("premature end of file %s"),
-		    argv[0]);
-      goto fail;
-    }
+  grub_memcpy (grub_linux_real_chunk + sizeof (lh), kernel + kernel_offset,
+	       len);
+  kernel_offset += len;
 
   if (lh.header != grub_cpu_to_le32_compile_time (GRUB_LINUX_MAGIC_SIGNATURE)
       || grub_le_to_cpu16 (lh.version) < 0x0200)
@@ -355,10 +363,8 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
   }
 
   len = grub_linux16_prot_size;
-  if (grub_file_read (file, grub_linux_prot_chunk, grub_linux16_prot_size)
-      != (grub_ssize_t) grub_linux16_prot_size && !grub_errno)
-    grub_error (GRUB_ERR_BAD_OS, N_("premature end of file %s"),
-		argv[0]);
+  grub_memcpy (grub_linux_prot_chunk, kernel + kernel_offset, len);
+  kernel_offset += len;
 
   if (grub_errno == GRUB_ERR_NONE)
     {
@@ -368,6 +374,8 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
 
  fail:
 
+  grub_free (kernel);
+
   if (file)
     grub_file_close (file);
 
-- 
2.9.3


