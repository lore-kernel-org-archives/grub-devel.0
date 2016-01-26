Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aO8iH-0001Jj-QC
	for mharc-grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57389)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO8iD-0001CV-6A
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO8iC-0001q5-0A
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:33 -0500
Received: from sub5.mail.dreamhost.com ([208.113.200.129]:54574
	helo=homiemail-a114.g.dreamhost.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO8iB-0001pu-ML
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:31 -0500
Received: from homiemail-a114.g.dreamhost.com (localhost [127.0.0.1])
	by homiemail-a114.g.dreamhost.com (Postfix) with ESMTP id D9FE8600CF22F;
	Tue, 26 Jan 2016 10:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=shealevy.com; h=from:to:cc
	:subject:date:message-id:in-reply-to:references; s=shealevy.com;
	bh=uPT4VyYDvgFavDMHadZwmgCuF6M=; b=CL90aljpt2T60YU470GAO+TGoH+a
	BY/ZAV6ZX7IMt3xyvga6cECRAvINB2H9oAcPRWlZFYJMr/plG8jD/9RrEfEDaUig
	l6vzlN9DYnve14yzbJqlIhRt68FdiwrqTwUwtqeP4xRQtJl6nLTN6u6RmeqmbYEq
	deeP1FOkmuxwmu0=
Received: from shlevy-laptop.hsd1.nh.comcast.net.
	(c-73-186-74-217.hsd1.nh.comcast.net [73.186.74.217])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-SHA256 (128/128 bits))
	(No client certificate requested)
	(Authenticated sender: shea@shealevy.com)
	by homiemail-a114.g.dreamhost.com (Postfix) with ESMTPSA id
	70880600CF22E; Tue, 26 Jan 2016 10:51:30 -0800 (PST)
From: Shea Levy <shea@shealevy.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 3/7] android_bootimg: Implement open
Date: Tue, 26 Jan 2016 13:51:18 -0500
Message-Id: <1453834282-28691-4-git-send-email-shea@shealevy.com>
X-Mailer: git-send-email 2.7.0
In-Reply-To: <1453834282-28691-1-git-send-email-shea@shealevy.com>
References: <1453834282-28691-1-git-send-email-shea@shealevy.com>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 208.113.200.129
Cc: Shea Levy <shea@shealevy.com>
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
X-List-Received-Date: Tue, 26 Jan 2016 18:51:34 -0000

---
 grub-core/fs/android_bootimg.c | 132 +++++++++++++++++++++++++++++++++++------
 1 file changed, 114 insertions(+), 18 deletions(-)

diff --git a/grub-core/fs/android_bootimg.c b/grub-core/fs/android_bootimg.c
index de49303..249f8ca 100644
--- a/grub-core/fs/android_bootimg.c
+++ b/grub-core/fs/android_bootimg.c
@@ -56,22 +56,87 @@ struct boot_img_hdr
   uint8_t extra_cmdline[BOOT_EXTRA_ARGS_SIZE];
 } GRUB_PACKED;
 
+typedef enum
+  {
+    ROOT,
+    KERNEL,
+    RAMDISK,
+    NOT_FOUND,
+    BAD_NAME
+  }
+bootimg_file_t;
+
+static bootimg_file_t
+grub_android_bootimg_handle_path (const char * path)
+{
+  if (!path || path[0] != '/')
+    return BAD_NAME;
+  const char * path_iter;
+  for (path_iter = path + 1; *path_iter; ++path_iter) {
+    if (*path_iter == '/')
+      continue;
+    if (*path_iter == '.') {
+      if (*(++path_iter) == '/')
+	continue;
+      else if (*path_iter == '.' && *(++path_iter) == '/')
+	continue;
+      else
+	return NOT_FOUND;
+    }
+    break;
+  }
+
+  if (!*path_iter)
+    return ROOT;
+  else if (grub_strcmp (path_iter, "kernel") == 0)
+    return KERNEL;
+  else if (grub_strcmp (path_iter, "ramdisk") == 0)
+    return RAMDISK;
+  else
+    return NOT_FOUND;
+}
+
 static grub_err_t
-grub_android_bootimg_dir (grub_device_t device, const char *path_in,
-               grub_fs_dir_hook_t hook, void *hook_data)
+grub_android_bootimg_hdr (grub_disk_t disk, struct boot_img_hdr * hd)
 {
-  struct boot_img_hdr hd;
-  if (grub_disk_read (device->disk, 0, 0, sizeof hd, &hd))
+  if (grub_disk_read (disk, 0, 0, sizeof *hd, hd))
     goto fail;
 
-  if (grub_memcmp (hd.magic, BOOT_MAGIC, BOOT_MAGIC_SIZE))
+  if (grub_memcmp (hd->magic, BOOT_MAGIC, BOOT_MAGIC_SIZE))
     goto fail;
 
-  if (hd.unused[0] || hd.unused[1])
+  if (hd->unused[0] || hd->unused[1])
     goto fail;
 
-  const struct grub_dirhook_info info = {
-    .dir = 0,
+  return GRUB_ERR_NONE;
+
+fail:
+  return grub_error (GRUB_ERR_BAD_FS, N_("%s not an android bootimg"),
+                     disk->name);
+}
+
+static grub_err_t
+grub_android_bootimg_dir (grub_device_t device, const char * path,
+               grub_fs_dir_hook_t hook, void *hook_data)
+{
+  struct boot_img_hdr hd;
+
+  if (grub_android_bootimg_hdr (device->disk, &hd))
+    return grub_errno;
+
+  bootimg_file_t file = grub_android_bootimg_handle_path (path);
+  if (file == NOT_FOUND)
+    return grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("directory `%s' not found"),
+                       path);
+  else if (file == BAD_NAME)
+    return grub_error (GRUB_ERR_BAD_FILENAME, N_("invalid directory name `%s'"),
+                       path);
+  else if (file != ROOT)
+    return grub_error (GRUB_ERR_BAD_FILE_TYPE, N_("`%s' not a directory"),
+                       path);
+
+  struct grub_dirhook_info info = {
+    .dir = 1,
     .mtimeset = 0,
     .case_insensitive = 0,
     .inodeset = 0,
@@ -79,15 +144,17 @@ grub_android_bootimg_dir (grub_device_t device, const char *path_in,
     .inode = 0
   };
 
-  if (!grub_strcmp(path_in, "/")) {
-    return GRUB_ERR_FILE_NOT_FOUND;
+  if (hook (".", &info, hook_data)) {
+    return grub_errno;
   }
 
-  if (hook ("kernel", &info, hook_data)) {
+  if (hook ("..", &info, hook_data)) {
     return grub_errno;
   }
 
-  if (hook ("info", &info, hook_data)) {
+  info.dir = 0;
+
+  if (hook ("kernel", &info, hook_data)) {
     return grub_errno;
   }
 
@@ -98,16 +165,45 @@ grub_android_bootimg_dir (grub_device_t device, const char *path_in,
   }
 
   return GRUB_ERR_NONE;
-
-fail:
-  return grub_error (GRUB_ERR_BAD_FS, "%s is not an android bootimg",
-                     device->disk->name);
 }
 
 static grub_err_t
-grub_android_bootimg_open (grub_file_t file, const char *name_in)
+grub_android_bootimg_open (grub_file_t file, const char *name)
 {
-  return GRUB_ERR_NOT_IMPLEMENTED_YET;
+  struct boot_img_hdr hd;
+
+  if (grub_android_bootimg_hdr (file->device->disk, &hd))
+    return grub_errno;
+
+  grub_off_t * begin_offset;
+
+  bootimg_file_t fn = grub_android_bootimg_handle_path (name);
+  switch (fn)
+    {
+    case NOT_FOUND:
+      return grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("file `%s' not found"),
+                         name);
+    case BAD_NAME:
+      return grub_error (GRUB_ERR_BAD_FILENAME, N_("bad file name `%s'"), name);
+    case ROOT:
+      return grub_error (GRUB_ERR_BAD_FILE_TYPE, N_("`%s' not a regular file"),
+                         name);
+    case KERNEL:
+      begin_offset = grub_malloc (sizeof *begin_offset);
+      *begin_offset = hd.page_size;
+      file->data = begin_offset;
+      file->size = hd.kernel_size;
+      break;
+    case RAMDISK:
+      begin_offset = grub_malloc (sizeof *begin_offset);
+      *begin_offset =
+        hd.page_size * (1 + (hd.kernel_size + hd.page_size - 1) / hd.page_size);
+      file->data = begin_offset;
+      file->size = hd.ramdisk_size;
+      break;
+    }
+
+  return GRUB_ERR_NONE;
 }
 
 static grub_ssize_t
-- 
2.7.0


