Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aO8iE-0001D3-TX
	for mharc-grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57377)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO8iC-0001CT-Ph
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO8iB-0001pf-0g
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:32 -0500
Received: from sub5.mail.dreamhost.com ([208.113.200.129]:54571
	helo=homiemail-a114.g.dreamhost.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO8iA-0001pY-Qo
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:30 -0500
Received: from homiemail-a114.g.dreamhost.com (localhost [127.0.0.1])
	by homiemail-a114.g.dreamhost.com (Postfix) with ESMTP id 42E7E600CF22F;
	Tue, 26 Jan 2016 10:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=shealevy.com; h=from:to:cc
	:subject:date:message-id:in-reply-to:references; s=shealevy.com;
	bh=vaQJYS5jS2HZw5OZyrvYG4AwI2A=; b=XtlikpqAtfiyaZAQO2kahWd9wVKS
	9zg59UGE17/DtCNCUdzxEnlSkFh/34u65fnLpmyIq6FlaifdMyrms0In1+j/K8eS
	o7aDHZIAqhFZCH7Q1egztWmWkIARCny39UbPpQ01zlJ+RxXEyB5lb9JFcsKdHllZ
	8EuT1r8dEOdoMrA=
Received: from shlevy-laptop.hsd1.nh.comcast.net.
	(c-73-186-74-217.hsd1.nh.comcast.net [73.186.74.217])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-SHA256 (128/128 bits))
	(No client certificate requested)
	(Authenticated sender: shea@shealevy.com)
	by homiemail-a114.g.dreamhost.com (Postfix) with ESMTPSA id
	D22E3600CF22E; Tue, 26 Jan 2016 10:51:29 -0800 (PST)
From: Shea Levy <shea@shealevy.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 2/7] android_bootimg: Implement dir
Date: Tue, 26 Jan 2016 13:51:17 -0500
Message-Id: <1453834282-28691-3-git-send-email-shea@shealevy.com>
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
X-List-Received-Date: Tue, 26 Jan 2016 18:51:33 -0000

---
 grub-core/fs/android_bootimg.c | 43 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 42 insertions(+), 1 deletion(-)

diff --git a/grub-core/fs/android_bootimg.c b/grub-core/fs/android_bootimg.c
index f6b2283..de49303 100644
--- a/grub-core/fs/android_bootimg.c
+++ b/grub-core/fs/android_bootimg.c
@@ -60,7 +60,48 @@ static grub_err_t
 grub_android_bootimg_dir (grub_device_t device, const char *path_in,
                grub_fs_dir_hook_t hook, void *hook_data)
 {
-  return GRUB_ERR_NOT_IMPLEMENTED_YET;
+  struct boot_img_hdr hd;
+  if (grub_disk_read (device->disk, 0, 0, sizeof hd, &hd))
+    goto fail;
+
+  if (grub_memcmp (hd.magic, BOOT_MAGIC, BOOT_MAGIC_SIZE))
+    goto fail;
+
+  if (hd.unused[0] || hd.unused[1])
+    goto fail;
+
+  const struct grub_dirhook_info info = {
+    .dir = 0,
+    .mtimeset = 0,
+    .case_insensitive = 0,
+    .inodeset = 0,
+    .mtime = 0,
+    .inode = 0
+  };
+
+  if (!grub_strcmp(path_in, "/")) {
+    return GRUB_ERR_FILE_NOT_FOUND;
+  }
+
+  if (hook ("kernel", &info, hook_data)) {
+    return grub_errno;
+  }
+
+  if (hook ("info", &info, hook_data)) {
+    return grub_errno;
+  }
+
+  if (hd.ramdisk_size != 0) {
+    if (hook ("ramdisk", &info, hook_data)) {
+      return grub_errno;
+    }
+  }
+
+  return GRUB_ERR_NONE;
+
+fail:
+  return grub_error (GRUB_ERR_BAD_FS, "%s is not an android bootimg",
+                     device->disk->name);
 }
 
 static grub_err_t
-- 
2.7.0


