Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KBgbR-0006Yl-6e
	for mharc-grub-devel@gnu.org; Wed, 25 Jun 2008 21:48:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KBgbP-0006XM-2w
	for grub-devel@gnu.org; Wed, 25 Jun 2008 21:48:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KBgbO-0006X3-Kg
	for grub-devel@gnu.org; Wed, 25 Jun 2008 21:48:46 -0400
Received: from [199.232.76.173] (port=44485 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KBgXh-00049T-EU
	for grub-devel@gnu.org; Wed, 25 Jun 2008 21:44:57 -0400
Received: from c60.cesmail.net ([216.154.195.49]:3129)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KBgXh-00024G-9F
	for grub-devel@gnu.org; Wed, 25 Jun 2008 21:44:57 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 25 Jun 2008 21:44:56 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 20F03618F22
	for <grub-devel@gnu.org>; Wed, 25 Jun 2008 21:44:56 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1214430514.11716.19.camel@dv>
References: <1214430514.11716.19.camel@dv>
Content-Type: text/plain; charset=UTF-8
Date: Wed, 25 Jun 2008 21:44:55 -0400
Message-Id: <1214444695.18337.15.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 (2.22.2-2.fc9) 
Content-Transfer-Encoding: 8bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Failure to embed core.img is fatal now
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 26 Jun 2008 01:48:47 -0000

On Wed, 2008-06-25 at 17:48 -0400, Pavel Roskin wrote:

> It turns out following happens in grub-setup:
> 
> - core.img is read by the OS facilities
> - the memory image is modified
> - the memory image is compared to core.img read by GRUB FS code and fails
> ﻿- the memory image is modified again
> - first 2 sectors of the memory image are written to core.img
> 
> I think the 2 sectors should be written before the image is read back.
> I tried to fix it, but it didn't work in the first try (GRUB hangs after
> showing "GRUB Loading kernel.")

It turns out the second sector is modified first.  And the first sector
is modified with the locations of the subsequent sectors.  Thus we
should either write the second sector before the first sector or keep an
unmodified image in memory to check that core.img can be read with the
GRUB filesystem code.

I'm not very concerned about memory consumption, but I think it would be
safer and easier to split writing sectors.  We want to write as little
as possible to core.img after it have been tested for readability and
the blocks have been calculated.

ChangeLog:

	* util/i386/pc/grub-setup.c (setup): If core.img cannot be
	embedded, write the second sector before the reading with
	GRUB filesystem code is tested, so that GRUB reads the
	image with the changes made to the second sector.


diff --git a/util/i386/pc/grub-setup.c b/util/i386/pc/grub-setup.c
index 62c1bf1..d8cbb12 100644
--- a/util/i386/pc/grub-setup.c
+++ b/util/i386/pc/grub-setup.c
@@ -365,6 +365,15 @@ setup (const char *dir,
   /* The core image must be put on a filesystem unfortunately.  */
   grub_util_info ("will leave the core image on the filesystem");
   
+  /* Write the second sector of the core image onto the disk.  */
+  grub_util_info ("opening the core image `%s'", core_path);
+  fp = fopen (core_path, "r+b");
+  if (! fp)
+    grub_util_error ("Cannot open `%s'", core_path);
+  grub_util_write_image_at (core_img + GRUB_DISK_SECTOR_SIZE,
+			    GRUB_DISK_SECTOR_SIZE, GRUB_DISK_SECTOR_SIZE, fp);
+  fclose (fp);
+
   /* Make sure that GRUB reads the identical image as the OS.  */
   tmp_img = xmalloc (core_size);
   core_path_dev = grub_util_get_path (DEFAULT_DIRECTORY, core_file);
@@ -485,13 +494,13 @@ setup (const char *dir,
      the boot device.  */
   *root_drive = 0xFF;
 
-  /* Write the first two sectors of the core image onto the disk.  */
+  /* Write the first sector of the core image onto the disk.  */
   grub_util_info ("opening the core image `%s'", core_path);
   fp = fopen (core_path, "r+b");
   if (! fp)
     grub_util_error ("Cannot open `%s'", core_path);
 
-  grub_util_write_image (core_img, GRUB_DISK_SECTOR_SIZE * 2, fp);
+  grub_util_write_image (core_img, GRUB_DISK_SECTOR_SIZE, fp);
   fclose (fp);
 
   /* Write the boot image onto the disk.  */


-- 
Regards,
Pavel Roskin


