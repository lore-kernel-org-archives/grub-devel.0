Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aO8iH-0001IJ-74
	for mharc-grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57421)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO8iE-0001Cn-Ax
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO8iD-0001qt-H2
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:34 -0500
Received: from sub5.mail.dreamhost.com ([208.113.200.129]:54586
	helo=homiemail-a114.g.dreamhost.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO8iD-0001qk-B7
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:33 -0500
Received: from homiemail-a114.g.dreamhost.com (localhost [127.0.0.1])
	by homiemail-a114.g.dreamhost.com (Postfix) with ESMTP id C3D49600CF22E;
	Tue, 26 Jan 2016 10:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=shealevy.com; h=from:to:cc
	:subject:date:message-id:in-reply-to:references; s=shealevy.com;
	bh=078HUS+trRWQhpDuAjdSnSTvOFk=; b=a9USSjZ/SeJljQ4VIRLkZ4Admn4y
	1mRuX0JOQSAEug3IFGhHiylBzxBU1qkM279PorYvJG+GqJ6nAuY+BfIa0JBW+ZLm
	Qx938UIgxAa6SIIK3+r+pKKCrn4ezHTEX7RXaM5Sf4D9s3+1YdZZYDslQGRV37BG
	GrppML5N06GIwJU=
Received: from shlevy-laptop.hsd1.nh.comcast.net.
	(c-73-186-74-217.hsd1.nh.comcast.net [73.186.74.217])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-SHA256 (128/128 bits))
	(No client certificate requested)
	(Authenticated sender: shea@shealevy.com)
	by homiemail-a114.g.dreamhost.com (Postfix) with ESMTPSA id
	60E9F600CF230; Tue, 26 Jan 2016 10:51:32 -0800 (PST)
From: Shea Levy <shea@shealevy.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 6/7] android_bootimg: style fixes
Date: Tue, 26 Jan 2016 13:51:21 -0500
Message-Id: <1453834282-28691-7-git-send-email-shea@shealevy.com>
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
X-List-Received-Date: Tue, 26 Jan 2016 18:51:35 -0000

---
 grub-core/fs/android_bootimg.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/grub-core/fs/android_bootimg.c b/grub-core/fs/android_bootimg.c
index 13d77fd..37d7ff7 100644
--- a/grub-core/fs/android_bootimg.c
+++ b/grub-core/fs/android_bootimg.c
@@ -64,13 +64,14 @@ typedef enum
     NOT_FOUND,
     BAD_NAME
   }
-bootimg_file_t;
+grub_android_bootimg_filename_t;
 
-static bootimg_file_t
-grub_android_bootimg_handle_path (const char *path)
+static grub_android_bootimg_filename_t
+handle_path (const char *path)
 {
   if (!path || path[0] != '/')
     return BAD_NAME;
+
   const char *path_iter;
   for (path_iter = path + 1; *path_iter; ++path_iter) {
     if (*path_iter == '/')
@@ -97,7 +98,7 @@ grub_android_bootimg_handle_path (const char *path)
 }
 
 static grub_err_t
-grub_android_bootimg_hdr (grub_disk_t disk, struct boot_img_hdr *hd)
+read_hdr (grub_disk_t disk, struct boot_img_hdr *hd)
 {
   if (grub_disk_read (disk, 0, 0, sizeof *hd, hd))
     goto fail;
@@ -121,10 +122,10 @@ grub_android_bootimg_dir (grub_device_t device, const char *path,
 {
   struct boot_img_hdr hd;
 
-  if (grub_android_bootimg_hdr (device->disk, &hd))
+  if (read_hdr (device->disk, &hd))
     return grub_errno;
 
-  bootimg_file_t file = grub_android_bootimg_handle_path (path);
+  grub_android_bootimg_filename_t file = handle_path (path);
   if (file == NOT_FOUND)
     return grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("directory `%s' not found"),
                        path);
@@ -172,12 +173,12 @@ grub_android_bootimg_open (grub_file_t file, const char *name)
 {
   struct boot_img_hdr hd;
 
-  if (grub_android_bootimg_hdr (file->device->disk, &hd))
+  if (read_hdr (file->device->disk, &hd))
     return grub_errno;
 
   grub_off_t *begin_offset;
 
-  bootimg_file_t fn = grub_android_bootimg_handle_path (name);
+  grub_android_bootimg_filename_t fn = handle_path (name);
   switch (fn)
     {
     case NOT_FOUND:
-- 
2.7.0


