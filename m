Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MlqI7-0008B3-SB
	for mharc-grub-devel@gnu.org; Thu, 10 Sep 2009 16:30:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MlqI6-0008Ar-O4
	for grub-devel@gnu.org; Thu, 10 Sep 2009 16:30:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MlqI1-0008AZ-7M
	for grub-devel@gnu.org; Thu, 10 Sep 2009 16:30:49 -0400
Received: from [199.232.76.173] (port=54171 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MlqI1-0008AW-29
	for grub-devel@gnu.org; Thu, 10 Sep 2009 16:30:45 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:55926)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1MlqI0-00079K-IO
	for grub-devel@gnu.org; Thu, 10 Sep 2009 16:30:44 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1MlqHz-0005A0-PU
	for grub-devel@gnu.org; Thu, 10 Sep 2009 20:30:44 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1MlqHz-0006tX-00; Thu, 10 Sep 2009 21:30:43 +0100
Date: Thu, 10 Sep 2009 21:30:43 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20090910203042.GD13423@riva.ucam.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="SFyWQ0h3ruR435lw"
Content-Disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH] loopback vs. 'set root='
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
X-List-Received-Date: Thu, 10 Sep 2009 20:30:50 -0000


--SFyWQ0h3ruR435lw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

For Wubi, I'd like to do something like this:

  set root=... # actually prepare_grub_to_access_device
  loopback loop0 /ubuntu/disks/root.disk
  set root=(loop0)
  linux /boot/...

Unfortunately, if you set root after running loopback, any attempts to
open files on the loopback device resolve the loopback file name
relative to the *new* root, not the root at the time loopback was
invoked, and so the above recurses until it runs out of stack. I think
it's fairly clear that only the root that was in place when you ran
loopback should be relevant to the loopback file name.

I can see two ways to fix this. One is to save and restore root in
grub_loopback_open while opening the loopback file, and the other is
simply to keep the loopback file open and stash it in the grub_loopback
structure. Having implemented both alternatives, I significantly prefer
the cleanliness of the latter and think it's likely to be more
efficient, but I'm attaching both alternatives to this mail. Please let
me know what you think.

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

--SFyWQ0h3ruR435lw
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="loopback-save-root.diff"

2009-09-10  Colin Watson  <cjwatson@ubuntu.com>

	* disk/loopback.c (struct grub_loopback): Add `root' member.
	(delete_loopback): Free `dev->root'.
	(grub_cmd_loopback): Save the `root' environment variable.
	(grub_loopback_open): Set the `root' environment variable
	temporarily to that which was in effect when the `loopback' command
	was run.

Index: disk/loopback.c
===================================================================
--- disk/loopback.c	(revision 2584)
+++ disk/loopback.c	(working copy)
@@ -23,10 +23,12 @@
 #include <grub/disk.h>
 #include <grub/mm.h>
 #include <grub/extcmd.h>
+#include <grub/env.h>
 
 struct grub_loopback
 {
   char *devname;
+  char *root;
   char *filename;
   int has_partitions;
   struct grub_loopback *next;
@@ -62,6 +64,7 @@
   *prev = dev->next;
 
   grub_free (dev->devname);
+  grub_free (dev->root);
   grub_free (dev->filename);
   grub_free (dev);
 
@@ -125,6 +128,13 @@
       return grub_errno;
     }
 
+  newdev->root = grub_strdup (grub_env_get ("root"));
+  if (! newdev->root)
+    {
+      grub_free (newdev);
+      return grub_errno;
+    }
+
   newdev->filename = grub_strdup (args[1]);
   if (! newdev->filename)
     {
@@ -161,6 +171,7 @@
 {
   grub_file_t file;
   struct grub_loopback *dev;
+  char *save_root;
 
   for (dev = loopback_list; dev; dev = dev->next)
     if (grub_strcmp (dev->devname, name) == 0)
@@ -169,9 +180,16 @@
   if (! dev)
     return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "Can't open device");
 
+  save_root = grub_strdup (grub_env_get ("root"));
+  grub_env_set ("root", dev->root);
+
   file = grub_file_open (dev->filename);
   if (! file)
-    return grub_errno;
+    {
+      grub_env_set ("root", save_root);
+      grub_free (save_root);
+      return grub_errno;
+    }
 
   /* Use the filesize for the disk size, round up to a complete sector.  */
   disk->total_sectors = ((file->size + GRUB_DISK_SECTOR_SIZE - 1)
@@ -181,6 +199,9 @@
   disk->has_partitions = dev->has_partitions;
   disk->data = file;
 
+  grub_env_set ("root", save_root);
+  grub_free (save_root);
+
   return 0;
 }
 

--SFyWQ0h3ruR435lw
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="loopback-stash-file.diff"

2009-09-10  Colin Watson  <cjwatson@ubuntu.com>

	* disk/loopback.c (struct grub_loopback): Add `file' member.
	(delete_loopback): Close `dev->file'.
	(grub_cmd_loopback): Keep `file' open unless this command fails.
	Save it in the loopback structure for later.
	(grub_loopback_open): Use the saved file handle rather than opening
	the loopback file again.
	(grub_loopback_close): Remove.
	(grub_loopback_dev): Remove `close' member.

Index: disk/loopback.c
===================================================================
--- disk/loopback.c	(revision 2584)
+++ disk/loopback.c	(working copy)
@@ -28,6 +28,7 @@
 {
   char *devname;
   char *filename;
+  grub_file_t file;
   int has_partitions;
   struct grub_loopback *next;
 };
@@ -61,6 +62,7 @@
   /* Remove the device from the list.  */
   *prev = dev->next;
 
+  grub_file_close (dev->file);
   grub_free (dev->devname);
   grub_free (dev->filename);
   grub_free (dev);
@@ -90,9 +92,6 @@
   if (! file)
     return grub_errno;
 
-  /* Close the file, the only reason for opening it is validation.  */
-  grub_file_close (file);
-
   /* First try to replace the old device.  */
   for (newdev = loopback_list; newdev; newdev = newdev->next)
     if (grub_strcmp (newdev->devname, args[0]) == 0)
@@ -102,10 +101,12 @@
     {
       char *newname = grub_strdup (args[1]);
       if (! newname)
-	return grub_errno;
+	goto fail;
 
       grub_free (newdev->filename);
       newdev->filename = newname;
+      grub_file_close (newdev->file);
+      newdev->file = file;
 
       /* Set has_partitions when `--partitions' was used.  */
       newdev->has_partitions = state[1].set;
@@ -116,13 +117,13 @@
   /* Unable to replace it, make a new entry.  */
   newdev = grub_malloc (sizeof (struct grub_loopback));
   if (! newdev)
-    return grub_errno;
+    goto fail;
 
   newdev->devname = grub_strdup (args[0]);
   if (! newdev->devname)
     {
       grub_free (newdev);
-      return grub_errno;
+      goto fail;
     }
 
   newdev->filename = grub_strdup (args[1]);
@@ -130,9 +131,11 @@
     {
       grub_free (newdev->devname);
       grub_free (newdev);
-      return grub_errno;
+      goto fail;
     }
 
+  newdev->file = file;
+
   /* Set has_partitions when `--partitions' was used.  */
   newdev->has_partitions = state[1].set;
 
@@ -141,6 +144,10 @@
   loopback_list = newdev;
 
   return 0;
+
+fail:
+  grub_file_close (file);
+  return grub_errno;
 }
 
 
@@ -159,7 +166,6 @@
 static grub_err_t
 grub_loopback_open (const char *name, grub_disk_t disk)
 {
-  grub_file_t file;
   struct grub_loopback *dev;
 
   for (dev = loopback_list; dev; dev = dev->next)
@@ -169,29 +175,17 @@
   if (! dev)
     return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "Can't open device");
 
-  file = grub_file_open (dev->filename);
-  if (! file)
-    return grub_errno;
-
   /* Use the filesize for the disk size, round up to a complete sector.  */
-  disk->total_sectors = ((file->size + GRUB_DISK_SECTOR_SIZE - 1)
+  disk->total_sectors = ((dev->file->size + GRUB_DISK_SECTOR_SIZE - 1)
 			 / GRUB_DISK_SECTOR_SIZE);
   disk->id = (unsigned long) dev;
 
   disk->has_partitions = dev->has_partitions;
-  disk->data = file;
+  disk->data = dev->file;
 
   return 0;
 }
 
-static void
-grub_loopback_close (grub_disk_t disk)
-{
-  grub_file_t file = (grub_file_t) disk->data;
-
-  grub_file_close (file);
-}
-
 static grub_err_t
 grub_loopback_read (grub_disk_t disk, grub_disk_addr_t sector,
 		    grub_size_t size, char *buf)
@@ -233,7 +227,6 @@
     .id = GRUB_DISK_DEVICE_LOOPBACK_ID,
     .iterate = grub_loopback_iterate,
     .open = grub_loopback_open,
-    .close = grub_loopback_close,
     .read = grub_loopback_read,
     .write = grub_loopback_write,
     .next = 0

--SFyWQ0h3ruR435lw--


