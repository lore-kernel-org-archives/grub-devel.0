Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRV1v-0002NT-2I
	for mharc-grub-devel@gnu.org; Thu, 16 Jul 2009 13:46:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRV1t-0002Mn-FS
	for grub-devel@gnu.org; Thu, 16 Jul 2009 13:46:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRV1p-0002LR-To
	for grub-devel@gnu.org; Thu, 16 Jul 2009 13:46:01 -0400
Received: from [199.232.76.173] (port=59239 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRV1p-0002LL-P4
	for grub-devel@gnu.org; Thu, 16 Jul 2009 13:45:57 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:59846)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1MRV1o-0005Vs-Gq
	for grub-devel@gnu.org; Thu, 16 Jul 2009 13:45:57 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 14D1E4C8134
	for <grub-devel@gnu.org>; Thu, 16 Jul 2009 19:45:47 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id C96774C806C
	for <grub-devel@gnu.org>; Thu, 16 Jul 2009 19:45:44 +0200 (CEST)
Message-Id: <844C0E3A-87BD-4982-9249-520A2B8F431A@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=Apple-Mail-6-1023688215
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Thu, 16 Jul 2009 19:45:44 +0200
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH] Support for OSX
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
X-List-Received-Date: Thu, 16 Jul 2009 17:46:01 -0000


--Apple-Mail-6-1023688215
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed;
	delsp=yes
Content-Transfer-Encoding: 7bit

Hi,

here's a patch so grub-setup can be compiled and work on MacOSX.

The only problem remaining is trampoline (nested functions), because  
OSX don't want
to execute code in the heap.

Best Regards
Yves Blusseau


--Apple-Mail-6-1023688215
Content-Disposition: attachment;
	filename=osx_support.diff
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name="osx_support.diff"
Content-Transfer-Encoding: 7bit

commit 2217a1fc949054e18ee210e4bde749691387f7e8
Author: Yves Blusseau <yves.grub-devel@zetam.org>
Date:   Thu Jul 16 17:38:46 2009 +0200

    Adding support for OSX

diff --git a/ChangeLog b/ChangeLog
index d6c793f..fd839cf 100644
--- a/ChangeLog
+++ b/ChangeLog
@@ -1,3 +1,10 @@
+2009-07-16  Yves BLUSSEAU  <yves.grub-devel@zetam.org>
+
+	Adding support to OSX
+
+	* util/getroot.c  find_root_device now work on OSX
+	* util/hostdisk.c add macros and calls to support OSX
+
 2009-07-16  Vladimir Serbinenko  <phcoder@gmail.com>
 
 	Fix libusb
diff --git a/util/getroot.c b/util/getroot.c
index b50979d..120ab13 100644
--- a/util/getroot.c
+++ b/util/getroot.c
@@ -238,7 +238,7 @@ find_root_device (const char *dir, dev_t dev)
 	    }
 	}
 
-#if defined(__FreeBSD__) || defined(__FreeBSD_kernel__)
+#if defined(__FreeBSD__) || defined(__FreeBSD_kernel__) || defined(__APPLE__)
       if (S_ISCHR (st.st_mode) && st.st_rdev == dev)
 #else
       if (S_ISBLK (st.st_mode) && st.st_rdev == dev)
diff --git a/util/hostdisk.c b/util/hostdisk.c
index 4fc96bb..83ab393 100644
--- a/util/hostdisk.c
+++ b/util/hostdisk.c
@@ -92,6 +92,9 @@ struct hd_geometry
 # include <sys/sysctl.h>
 #endif
 
+#if defined(__APPLE__)
+# include <sys/disk.h>
+#endif
 struct
 {
   char *drive;
@@ -185,7 +188,7 @@ grub_util_biosdisk_open (const char *name, grub_disk_t disk)
 
     return GRUB_ERR_NONE;
   }
-#elif defined(__linux__) || defined(__CYGWIN__) || defined(__FreeBSD__) || defined(__FreeBSD_kernel__)
+#elif defined(__linux__) || defined(__CYGWIN__) || defined(__FreeBSD__) || defined(__FreeBSD_kernel__) || defined(__APPLE__)
   {
     unsigned long long nr;
     int fd;
@@ -194,7 +197,7 @@ grub_util_biosdisk_open (const char *name, grub_disk_t disk)
     if (fd == -1)
       return grub_error (GRUB_ERR_BAD_DEVICE, "cannot open `%s' while attempting to get disk size", map[drive].device);
 
-# if defined(__FreeBSD__) || defined(__FreeBSD_kernel__)
+# if defined(__FreeBSD__) || defined(__FreeBSD_kernel__) || defined(__APPLE__)
     if (fstat (fd, &st) < 0 || ! S_ISCHR (st.st_mode))
 # else
     if (fstat (fd, &st) < 0 || ! S_ISBLK (st.st_mode))
@@ -206,6 +209,8 @@ grub_util_biosdisk_open (const char *name, grub_disk_t disk)
 
 # if defined(__FreeBSD__) || defined(__FreeBSD_kernel__)
     if (ioctl (fd, DIOCGMEDIASIZE, &nr))
+# elif defined(__APPLE__)
+	if (ioctl (fd, DKIOCGETBLOCKCOUNT, &nr))
 # else
     if (ioctl (fd, BLKGETSIZE64, &nr))
 # endif
@@ -213,12 +218,16 @@ grub_util_biosdisk_open (const char *name, grub_disk_t disk)
 	close (fd);
 	goto fail;
       }
-
     close (fd);
+
+#if defined (__APPLE__)
+	disk->total_sectors = nr;
+#else
     disk->total_sectors = nr / 512;
 
     if (nr % 512)
       grub_util_error ("unaligned device size");
+#endif
 
     grub_util_info ("the size of %s is %llu", name, disk->total_sectors);
 
@@ -371,11 +380,18 @@ open_device (const grub_disk_t disk, grub_disk_addr_t sector, int flags)
     }
 #endif
 
-  if (fd < 0)
-    {
-      grub_error (GRUB_ERR_BAD_DEVICE, "cannot open `%s' in open_device()", map[disk->id].device);
-      return -1;
-    }
+#if defined(__APPLE__)
+  if (fd < 0) {
+    // if we can't have exclusive access, attempt
+    // to gracefully degrade to shared access
+    fd = open(map[disk->id].device, flags|O_SHLOCK);
+  }
+#endif
+
+  if (fd < 0) {
+    grub_error (GRUB_ERR_BAD_DEVICE, "cannot open `%s' in open_device()", map[disk->id].device);
+    return -1;
+  }
 #endif /* ! __linux__ */
 
 #if defined(__linux__) && (!defined(__GLIBC__) || \
@@ -811,7 +827,7 @@ convert_system_partition_to_system_disk (const char *os_dev)
     path[8] = 0;
   return path;
 
-#elif defined(__FreeBSD__) || defined(__FreeBSD_kernel__)
+#elif defined(__FreeBSD__) || defined(__FreeBSD_kernel__) || defined(__APPLE__)
   char *path = xstrdup (os_dev);
   if (strncmp ("/dev/", path, 5) == 0)
     {
@@ -890,7 +906,7 @@ grub_util_biosdisk_get_grub_dev (const char *os_dev)
       == 0)
     return make_device_name (drive, -1, -1);
 
-#if defined(__FreeBSD__) || defined(__FreeBSD_kernel__)
+#if defined(__FreeBSD__) || defined(__FreeBSD_kernel__) || defined(__APPLE__)
   if (! S_ISCHR (st.st_mode))
 #else
   if (! S_ISBLK (st.st_mode))
@@ -1039,7 +1055,7 @@ grub_util_biosdisk_get_grub_dev (const char *os_dev)
     return make_device_name (drive, dos_part, bsd_part);
   }
 
-#elif defined(__FreeBSD__) || defined(__FreeBSD_kernel__)
+#elif defined(__FreeBSD__) || defined(__FreeBSD_kernel__) || defined(__APPLE__)
   /* FreeBSD uses "/dev/[a-z]+[0-9]+(s[0-9]+[a-z]?)?".  */
   {
     int dos_part = -1;
@@ -1047,11 +1063,10 @@ grub_util_biosdisk_get_grub_dev (const char *os_dev)
 
     if (strncmp ("/dev/", os_dev, 5) == 0)
       {
-        const char *p;
-        char *q;
+        char *p, *q;
         long int n;
 
-        for (p = os_dev + 5; *p; ++p)
+        for (p = (char *) os_dev + 5; *p; ++p)
           if (grub_isdigit(*p))
             {
               p = strchr (p, 's');

--Apple-Mail-6-1023688215--


