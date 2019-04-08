Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hDMwc-00081C-3N
	for mharc-grub-devel@gnu.org; Mon, 08 Apr 2019 01:35:46 -0400
Received: from eggs.gnu.org ([209.51.188.92]:38356)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hDMwS-0007bw-LN
	for grub-devel@gnu.org; Mon, 08 Apr 2019 01:35:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hDMq8-0007er-CK
	for grub-devel@gnu.org; Mon, 08 Apr 2019 01:29:09 -0400
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532]:45914)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hDMq7-0007dj-D5
	for grub-devel@gnu.org; Mon, 08 Apr 2019 01:29:03 -0400
Received: by mail-ed1-x532.google.com with SMTP id f19so3414411edw.12
	for <grub-devel@gnu.org>; Sun, 07 Apr 2019 22:29:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=l45AZBi6yl2VvZCODQbYUlebtMRoYrYWMEgwKPngo+k=;
	b=mC5J65CkOaNDqSRHpKs4vOB5aaveos5x4mB0JI1KcKhrEYwU3KmWAUtFWtDe26O0oM
	6na9JZo1QnC1cZhMTaKPi7dLxag1q0M+TOfupzKcxz5z6ztR7RSdSE4aWa41ecracruc
	hG2swMi7F/GVlBD2Pr+SafPJZqBwpM5hYTNlaK/Js62/XPyQ46VyAYYK9YD28Z0mRbpz
	4xjLzslk5dyxFbqXHIT5X9Kisln4oa3+iQUNIyQVWEGFwDkOVJXE9YPxByomdzvMPD6B
	pEXy3PVdF4cFHwhwAdyZ0rebrze9RetwuYiRk5AzzQA5Eba1Vqe8ki0kzB1oSufzI+qT
	9VqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=l45AZBi6yl2VvZCODQbYUlebtMRoYrYWMEgwKPngo+k=;
	b=Ow92f1GrOHI2p+geS3h9aXyHygHcqex/sblFOijfvGnp+Oq1ZAKbNt7aldnsH1PsnM
	M427ATajPWGWTSc5FV9PF3kH/dj8aU6pTB/GR7bmoRePO5Zw/ANHYV/lYSg68DHJrga/
	KyIwozRU6Vm+K06rBFW5kEW0yMWWAhU9IjDK+y6sIGbAtNYnGunX/wtYbrn0N5AIHKf0
	3VMAItFgjuAsEeRkFzLvJldVOX1jVmbHggFLoDpgCvX4OqOz0fRzD4SmL/Qb9rYFqQro
	cydhHSeobRBH6EJOubdElL/GgRsUOxo1fn5Ck5moxJX4XthJhB+FIOuYH3i/45nMdnIW
	klRg==
X-Gm-Message-State: APjAAAUdUyYZ9MyDgCcxEwNyIYBpHPvI9BbOKLdWFSwRdyvZltP97Ouj
	FNcs+zdALqOo9Dy7yFGqrICOQ8VA6mG/MUyisESaOy26SO+4AQ==
X-Google-Smtp-Source: APXvYqxEa6+i1od9TZntfUk2bmrOCgKJcKUbpTxnDTZ9WagYMXW5pxIRBe9O/qzf1xrGrKYDPbzXSZ2V7dGQCF+d5JE=
X-Received: by 2002:a50:ac44:: with SMTP id w4mr17912534edc.241.1554701340425; 
	Sun, 07 Apr 2019 22:29:00 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 8 Apr 2019 15:28:48 +1000
Message-ID: <CAEaD8JN6NhbCJauH_sVsm=_eX8todc7tjyqBMVsjUe5Yejmd=A@mail.gmail.com>
Subject: [PATCH] Change fs functions to add fs_ prefix
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::532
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
X-List-Received-Date: Mon, 08 Apr 2019 05:35:44 -0000

commit 820906d7b1e68559bcf1b3e0cb56e46cded3e84b
Author: Vladimir Serbinenko <phcoder@gmail.com>
Date:   Mon Apr 8 07:24:24 2019 +0200

    Change fs functions to add fs_ prefix

    This avoid conflict with gnulib

    Signed-off-by: Vladimir Serbinenko <phcoder@google.com>

diff --git a/grub-core/commands/ls.c b/grub-core/commands/ls.c
index 2cdb2acc5..5b7491aa4 100644
--- a/grub-core/commands/ls.c
+++ b/grub-core/commands/ls.c
@@ -221,9 +221,9 @@ grub_ls_list_files (char *dirname, int longlist,
int all, int human)
       };

       if (longlist)
- (fs->dir) (dev, path, print_files_long, &ctx);
+ (fs->fs_dir) (dev, path, print_files_long, &ctx);
       else
- (fs->dir) (dev, path, print_files, &ctx);
+ (fs->fs_dir) (dev, path, print_files, &ctx);

       if (grub_errno == GRUB_ERR_BAD_FILE_TYPE
    && path[grub_strlen (path) - 1] != '/')
diff --git a/grub-core/commands/macbless.c b/grub-core/commands/macbless.c
index 18efa1a84..85cefd0f7 100644
--- a/grub-core/commands/macbless.c
+++ b/grub-core/commands/macbless.c
@@ -159,12 +159,12 @@ grub_mac_bless_file (grub_device_t dev, const
char *path_in, int intel)
       *tail = 0;
       ctx.dirname = tail + 1;

-      (fs->dir) (dev, *path == 0 ? "/" : path, find_inode, &ctx);
+      (fs->fs_dir) (dev, *path == 0 ? "/" : path, find_inode, &ctx);
     }
   else
     {
       ctx.dirname = path + 1;
-      (fs->dir) (dev, "/", find_inode, &ctx);
+      (fs->fs_dir) (dev, "/", find_inode, &ctx);
     }
   if (!ctx.found)
     {
diff --git a/grub-core/commands/nativedisk.c b/grub-core/commands/nativedisk.c
index 87a9845fe..699447d11 100644
--- a/grub-core/commands/nativedisk.c
+++ b/grub-core/commands/nativedisk.c
@@ -109,7 +109,7 @@ get_uuid (const char *name, char **uuid, int getnative)
       grub_device_close (dev);
       return grub_errno;
     }
-  if (!fs->uuid || fs->uuid (dev, uuid) || !*uuid)
+  if (!fs->fs_uuid || fs->fs_uuid (dev, uuid) || !*uuid)
     {
       grub_device_close (dev);

diff --git a/grub-core/commands/pgp.c b/grub-core/commands/pgp.c
index d39846d8c..bbf6871fe 100644
--- a/grub-core/commands/pgp.c
+++ b/grub-core/commands/pgp.c
@@ -934,7 +934,7 @@ pseudo_read (struct grub_file *file, char *buf,
grub_size_t len)
 struct grub_fs pseudo_fs =
   {
     .name = "pseudo",
-    .read = pseudo_read
+    .fs_read = pseudo_read
   };

 struct grub_file_verifier grub_pubkey_verifier =
diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
index cf2793e1d..95d272287 100644
--- a/grub-core/commands/probe.c
+++ b/grub-core/commands/probe.c
@@ -113,10 +113,10 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int
argc, char **args)
   if (state[4].set)
     {
       char *uuid;
-      if (! fs->uuid)
+      if (! fs->fs_uuid)
  return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
     N_("%s does not support UUIDs"), fs->name);
-      err = fs->uuid (dev, &uuid);
+      err = fs->fs_uuid (dev, &uuid);
       if (err)
  return err;
       if (! uuid)
@@ -134,11 +134,11 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int
argc, char **args)
   if (state[5].set)
     {
       char *label;
-      if (! fs->label)
+      if (! fs->fs_label)
  return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
     N_("filesystem `%s' does not support labels"),
     fs->name);
-      err = fs->label (dev, &label);
+      err = fs->fs_label (dev, &label);
       if (err)
  return err;
       if (! label)
diff --git a/grub-core/commands/search.c b/grub-core/commands/search.c
index ddda6e7c5..ed090b3af 100644
--- a/grub-core/commands/search.c
+++ b/grub-core/commands/search.c
@@ -103,9 +103,9 @@ iterate_device (const char *name, void *data)
    fs = grub_fs_probe (dev);

 #ifdef DO_SEARCH_FS_UUID
-#define read_fn uuid
+#define read_fn fs_uuid
 #else
-#define read_fn label
+#define read_fn fs_label
 #endif

    if (fs && fs->read_fn)
diff --git a/grub-core/commands/test.c b/grub-core/commands/test.c
index 13c6ed953..4e929e045 100644
--- a/grub-core/commands/test.c
+++ b/grub-core/commands/test.c
@@ -133,15 +133,15 @@ get_fileinfo (char *path, struct test_parse_ctx *ctx)

       /* Fetch writing time. */
       ctx->file_info.mtimeset = 0;
-      if (fs->mtime)
+      if (fs->fs_mtime)
  {
-   if (! fs->mtime (dev, &ctx->file_info.mtime))
+   if (! fs->fs_mtime (dev, &ctx->file_info.mtime))
      ctx->file_info.mtimeset = 1;
    grub_errno = GRUB_ERR_NONE;
  }
     }
   else
-    (fs->dir) (dev, path, find_file, ctx);
+    (fs->fs_dir) (dev, path, find_file, ctx);

   grub_device_close (dev);
   grub_free (path);
diff --git a/grub-core/commands/verifiers.c b/grub-core/commands/verifiers.c
index c638d5f43..0dde48182 100644
--- a/grub-core/commands/verifiers.c
+++ b/grub-core/commands/verifiers.c
@@ -71,8 +71,8 @@ verified_close (struct grub_file *file)
 struct grub_fs verified_fs =
 {
   .name = "verified_read",
-  .read = verified_read,
-  .close = verified_close
+  .fs_read = verified_read,
+  .fs_close = verified_close
 };

 static grub_file_t
diff --git a/grub-core/commands/wildcard.c b/grub-core/commands/wildcard.c
index 9b4e72766..4a106ca04 100644
--- a/grub-core/commands/wildcard.c
+++ b/grub-core/commands/wildcard.c
@@ -370,7 +370,7 @@ match_files (const char *prefix, const char
*suffix, const char *end,
   else
     path = ctx.dir;

-  if (fs->dir (dev, path, match_files_iter, &ctx))
+  if (fs->fs_dir (dev, path, match_files_iter, &ctx))
     goto fail;

   grub_free (ctx.dir);
@@ -452,7 +452,7 @@ check_file (const char *dir, const char *basename)
   else
     path = dir;

-  fs->dir (dev, path[0] ? path : "/", check_file_iter, &ctx);
+  fs->fs_dir (dev, path[0] ? path : "/", check_file_iter, &ctx);
   if (grub_errno == 0 && basename[0] == 0)
     ctx.found = 1;

diff --git a/grub-core/fs/affs.c b/grub-core/fs/affs.c
index f673897e0..6b6a2bc91 100644
--- a/grub-core/fs/affs.c
+++ b/grub-core/fs/affs.c
@@ -685,12 +685,12 @@ grub_affs_mtime (grub_device_t device, grub_int32_t *t)
 static struct grub_fs grub_affs_fs =
   {
     .name = "affs",
-    .dir = grub_affs_dir,
-    .open = grub_affs_open,
-    .read = grub_affs_read,
-    .close = grub_affs_close,
-    .label = grub_affs_label,
-    .mtime = grub_affs_mtime,
+    .fs_dir = grub_affs_dir,
+    .fs_open = grub_affs_open,
+    .fs_read = grub_affs_read,
+    .fs_close = grub_affs_close,
+    .fs_label = grub_affs_label,
+    .fs_mtime = grub_affs_mtime,

 #ifdef GRUB_UTIL
     .reserved_first_sector = 0,
diff --git a/grub-core/fs/bfs.c b/grub-core/fs/bfs.c
index d2b490bce..47dbe2011 100644
--- a/grub-core/fs/bfs.c
+++ b/grub-core/fs/bfs.c
@@ -1082,13 +1082,13 @@ static struct grub_fs grub_bfs_fs = {
 #else
   .name = "bfs",
 #endif
-  .dir = grub_bfs_dir,
-  .open = grub_bfs_open,
-  .read = grub_bfs_read,
-  .close = grub_bfs_close,
-  .label = grub_bfs_label,
+  .fs_dir = grub_bfs_dir,
+  .fs_open = grub_bfs_open,
+  .fs_read = grub_bfs_read,
+  .fs_close = grub_bfs_close,
+  .fs_label = grub_bfs_label,
 #ifndef MODE_AFS
-  .uuid = grub_bfs_uuid,
+  .fs_uuid = grub_bfs_uuid,
 #endif
 #ifdef GRUB_UTIL
   .reserved_first_sector = 1,
diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 3d6d11ec5..48bd3d04a 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -2172,14 +2172,14 @@ grub_btrfs_embed (grub_device_t device
__attribute__ ((unused)),

 static struct grub_fs grub_btrfs_fs = {
   .name = "btrfs",
-  .dir = grub_btrfs_dir,
-  .open = grub_btrfs_open,
-  .read = grub_btrfs_read,
-  .close = grub_btrfs_close,
-  .uuid = grub_btrfs_uuid,
-  .label = grub_btrfs_label,
+  .fs_dir = grub_btrfs_dir,
+  .fs_open = grub_btrfs_open,
+  .fs_read = grub_btrfs_read,
+  .fs_close = grub_btrfs_close,
+  .fs_uuid = grub_btrfs_uuid,
+  .fs_label = grub_btrfs_label,
 #ifdef GRUB_UTIL
-  .embed = grub_btrfs_embed,
+  .fs_embed = grub_btrfs_embed,
   .reserved_first_sector = 1,
   .blocklist_install = 0,
 #endif
diff --git a/grub-core/fs/cbfs.c b/grub-core/fs/cbfs.c
index a47e44656..857bea991 100644
--- a/grub-core/fs/cbfs.c
+++ b/grub-core/fs/cbfs.c
@@ -375,10 +375,10 @@ fini_cbfsdisk (void)

 static struct grub_fs grub_cbfs_fs = {
   .name = "cbfs",
-  .dir = grub_cbfs_dir,
-  .open = grub_cbfs_open,
-  .read = grub_cbfs_read,
-  .close = grub_cbfs_close,
+  .fs_dir = grub_cbfs_dir,
+  .fs_open = grub_cbfs_open,
+  .fs_read = grub_cbfs_read,
+  .fs_close = grub_cbfs_close,
 #ifdef GRUB_UTIL
   .reserved_first_sector = 0,
   .blocklist_install = 0,
diff --git a/grub-core/fs/cpio_common.c b/grub-core/fs/cpio_common.c
index 50fea47d1..ed134d931 100644
--- a/grub-core/fs/cpio_common.c
+++ b/grub-core/fs/cpio_common.c
@@ -233,10 +233,10 @@ grub_cpio_close (grub_file_t file)

 static struct grub_fs grub_cpio_fs = {
   .name = FSNAME,
-  .dir = grub_cpio_dir,
-  .open = grub_cpio_open,
-  .read = grub_cpio_read,
-  .close = grub_cpio_close,
+  .fs_dir = grub_cpio_dir,
+  .fs_open = grub_cpio_open,
+  .fs_read = grub_cpio_read,
+  .fs_close = grub_cpio_close,
 #ifdef GRUB_UTIL
   .reserved_first_sector = 0,
   .blocklist_install = 0,
diff --git a/grub-core/fs/ext2.c b/grub-core/fs/ext2.c
index b8ad75a0f..9b389802a 100644
--- a/grub-core/fs/ext2.c
+++ b/grub-core/fs/ext2.c
@@ -1072,13 +1072,13 @@ grub_ext2_mtime (grub_device_t device, grub_int32_t *tm)
 static struct grub_fs grub_ext2_fs =
   {
     .name = "ext2",
-    .dir = grub_ext2_dir,
-    .open = grub_ext2_open,
-    .read = grub_ext2_read,
-    .close = grub_ext2_close,
-    .label = grub_ext2_label,
-    .uuid = grub_ext2_uuid,
-    .mtime = grub_ext2_mtime,
+    .fs_dir = grub_ext2_dir,
+    .fs_open = grub_ext2_open,
+    .fs_read = grub_ext2_read,
+    .fs_close = grub_ext2_close,
+    .fs_label = grub_ext2_label,
+    .fs_uuid = grub_ext2_uuid,
+    .fs_mtime = grub_ext2_mtime,
 #ifdef GRUB_UTIL
     .reserved_first_sector = 1,
     .blocklist_install = 1,
diff --git a/grub-core/fs/f2fs.c b/grub-core/fs/f2fs.c
index 1cad2615f..644653dbe 100644
--- a/grub-core/fs/f2fs.c
+++ b/grub-core/fs/f2fs.c
@@ -1289,12 +1289,12 @@ grub_f2fs_uuid (grub_device_t device, char **uuid)

 static struct grub_fs grub_f2fs_fs = {
   .name                  = "f2fs",
-  .dir                   = grub_f2fs_dir,
-  .open                  = grub_f2fs_open,
-  .read                  = grub_f2fs_read,
-  .close                 = grub_f2fs_close,
-  .label                 = grub_f2fs_label,
-  .uuid                  = grub_f2fs_uuid,
+  .fs_dir                   = grub_f2fs_dir,
+  .fs_open                  = grub_f2fs_open,
+  .fs_read                  = grub_f2fs_read,
+  .fs_close                 = grub_f2fs_close,
+  .fs_label                 = grub_f2fs_label,
+  .fs_uuid                  = grub_f2fs_uuid,
 #ifdef GRUB_UTIL
   .reserved_first_sector = 1,
   .blocklist_install     = 0,
diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c
index 8d8dc35ce..d544e0af1 100644
--- a/grub-core/fs/fat.c
+++ b/grub-core/fs/fat.c
@@ -1229,12 +1229,12 @@ static struct grub_fs grub_fat_fs =
 #else
     .name = "fat",
 #endif
-    .dir = grub_fat_dir,
-    .open = grub_fat_open,
-    .read = grub_fat_read,
-    .close = grub_fat_close,
-    .label = grub_fat_label,
-    .uuid = grub_fat_uuid,
+    .fs_dir = grub_fat_dir,
+    .fs_open = grub_fat_open,
+    .fs_read = grub_fat_read,
+    .fs_close = grub_fat_close,
+    .fs_label = grub_fat_label,
+    .fs_uuid = grub_fat_uuid,
 #ifdef GRUB_UTIL
 #ifdef MODE_EXFAT
     /* ExFAT BPB is 30 larger than FAT32 one.  */
diff --git a/grub-core/fs/hfs.c b/grub-core/fs/hfs.c
index fc3683178..ac0a40990 100644
--- a/grub-core/fs/hfs.c
+++ b/grub-core/fs/hfs.c
@@ -1417,13 +1417,13 @@ grub_hfs_uuid (grub_device_t device, char **uuid)
 static struct grub_fs grub_hfs_fs =
   {
     .name = "hfs",
-    .dir = grub_hfs_dir,
-    .open = grub_hfs_open,
-    .read = grub_hfs_read,
-    .close = grub_hfs_close,
-    .label = grub_hfs_label,
-    .uuid = grub_hfs_uuid,
-    .mtime = grub_hfs_mtime,
+    .fs_dir = grub_hfs_dir,
+    .fs_open = grub_hfs_open,
+    .fs_read = grub_hfs_read,
+    .fs_close = grub_hfs_close,
+    .fs_label = grub_hfs_label,
+    .fs_uuid = grub_hfs_uuid,
+    .fs_mtime = grub_hfs_mtime,
 #ifdef GRUB_UTIL
     .reserved_first_sector = 1,
     .blocklist_install = 1,
diff --git a/grub-core/fs/hfsplus.c b/grub-core/fs/hfsplus.c
index 21159e858..73ae95fbc 100644
--- a/grub-core/fs/hfsplus.c
+++ b/grub-core/fs/hfsplus.c
@@ -1078,13 +1078,13 @@ grub_hfsplus_uuid (grub_device_t device, char **uuid)
 static struct grub_fs grub_hfsplus_fs =
   {
     .name = "hfsplus",
-    .dir = grub_hfsplus_dir,
-    .open = grub_hfsplus_open,
-    .read = grub_hfsplus_read,
-    .close = grub_hfsplus_close,
-    .label = grub_hfsplus_label,
-    .mtime = grub_hfsplus_mtime,
-    .uuid = grub_hfsplus_uuid,
+    .fs_dir = grub_hfsplus_dir,
+    .fs_open = grub_hfsplus_open,
+    .fs_read = grub_hfsplus_read,
+    .fs_close = grub_hfsplus_close,
+    .fs_label = grub_hfsplus_label,
+    .fs_mtime = grub_hfsplus_mtime,
+    .fs_uuid = grub_hfsplus_uuid,
 #ifdef GRUB_UTIL
     .reserved_first_sector = 1,
     .blocklist_install = 1,
diff --git a/grub-core/fs/iso9660.c b/grub-core/fs/iso9660.c
index c9c8374bf..49c0c632b 100644
--- a/grub-core/fs/iso9660.c
+++ b/grub-core/fs/iso9660.c
@@ -1099,13 +1099,13 @@ grub_iso9660_mtime (grub_device_t device,
grub_int32_t *timebuf)
 static struct grub_fs grub_iso9660_fs =
   {
     .name = "iso9660",
-    .dir = grub_iso9660_dir,
-    .open = grub_iso9660_open,
-    .read = grub_iso9660_read,
-    .close = grub_iso9660_close,
-    .label = grub_iso9660_label,
-    .uuid = grub_iso9660_uuid,
-    .mtime = grub_iso9660_mtime,
+    .fs_dir = grub_iso9660_dir,
+    .fs_open = grub_iso9660_open,
+    .fs_read = grub_iso9660_read,
+    .fs_close = grub_iso9660_close,
+    .fs_label = grub_iso9660_label,
+    .fs_uuid = grub_iso9660_uuid,
+    .fs_mtime = grub_iso9660_mtime,
 #ifdef GRUB_UTIL
     .reserved_first_sector = 1,
     .blocklist_install = 1,
diff --git a/grub-core/fs/jfs.c b/grub-core/fs/jfs.c
index aab3e8c7b..09bc5608d 100644
--- a/grub-core/fs/jfs.c
+++ b/grub-core/fs/jfs.c
@@ -930,12 +930,12 @@ grub_jfs_label (grub_device_t device, char **label)
 static struct grub_fs grub_jfs_fs =
   {
     .name = "jfs",
-    .dir = grub_jfs_dir,
-    .open = grub_jfs_open,
-    .read = grub_jfs_read,
-    .close = grub_jfs_close,
-    .label = grub_jfs_label,
-    .uuid = grub_jfs_uuid,
+    .fs_dir = grub_jfs_dir,
+    .fs_open = grub_jfs_open,
+    .fs_read = grub_jfs_read,
+    .fs_close = grub_jfs_close,
+    .fs_label = grub_jfs_label,
+    .fs_uuid = grub_jfs_uuid,
 #ifdef GRUB_UTIL
     .reserved_first_sector = 1,
     .blocklist_install = 1,
diff --git a/grub-core/fs/minix.c b/grub-core/fs/minix.c
index d451b3426..d0d08363c 100644
--- a/grub-core/fs/minix.c
+++ b/grub-core/fs/minix.c
@@ -687,10 +687,10 @@ static struct grub_fs grub_minix_fs =
     .name = "minix",
 #endif
 #endif
-    .dir = grub_minix_dir,
-    .open = grub_minix_open,
-    .read = grub_minix_read,
-    .close = grub_minix_close,
+    .fs_dir = grub_minix_dir,
+    .fs_open = grub_minix_open,
+    .fs_read = grub_minix_read,
+    .fs_close = grub_minix_close,
 #ifdef GRUB_UTIL
     .reserved_first_sector = 1,
     .blocklist_install = 1,
diff --git a/grub-core/fs/nilfs2.c b/grub-core/fs/nilfs2.c
index 598a2a55b..7ed148d3b 100644
--- a/grub-core/fs/nilfs2.c
+++ b/grub-core/fs/nilfs2.c
@@ -1192,13 +1192,13 @@ grub_nilfs2_mtime (grub_device_t device,
grub_int32_t * tm)

 static struct grub_fs grub_nilfs2_fs = {
   .name = "nilfs2",
-  .dir = grub_nilfs2_dir,
-  .open = grub_nilfs2_open,
-  .read = grub_nilfs2_read,
-  .close = grub_nilfs2_close,
-  .label = grub_nilfs2_label,
-  .uuid = grub_nilfs2_uuid,
-  .mtime = grub_nilfs2_mtime,
+  .fs_dir = grub_nilfs2_dir,
+  .fs_open = grub_nilfs2_open,
+  .fs_read = grub_nilfs2_read,
+  .fs_close = grub_nilfs2_close,
+  .fs_label = grub_nilfs2_label,
+  .fs_uuid = grub_nilfs2_uuid,
+  .fs_mtime = grub_nilfs2_mtime,
 #ifdef GRUB_UTIL
   .reserved_first_sector = 1,
   .blocklist_install = 0,
diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c
index 6f8468862..fc4e1f678 100644
--- a/grub-core/fs/ntfs.c
+++ b/grub-core/fs/ntfs.c
@@ -1212,12 +1212,12 @@ grub_ntfs_uuid (grub_device_t device, char **uuid)
 static struct grub_fs grub_ntfs_fs =
   {
     .name = "ntfs",
-    .dir = grub_ntfs_dir,
-    .open = grub_ntfs_open,
-    .read = grub_ntfs_read,
-    .close = grub_ntfs_close,
-    .label = grub_ntfs_label,
-    .uuid = grub_ntfs_uuid,
+    .fs_dir = grub_ntfs_dir,
+    .fs_open = grub_ntfs_open,
+    .fs_read = grub_ntfs_read,
+    .fs_close = grub_ntfs_close,
+    .fs_label = grub_ntfs_label,
+    .fs_uuid = grub_ntfs_uuid,
 #ifdef GRUB_UTIL
     .reserved_first_sector = 1,
     .blocklist_install = 1,
diff --git a/grub-core/fs/proc.c b/grub-core/fs/proc.c
index 5911c2eb5..5f516502d 100644
--- a/grub-core/fs/proc.c
+++ b/grub-core/fs/proc.c
@@ -183,10 +183,10 @@ static struct grub_disk_dev grub_procfs_dev = {
 static struct grub_fs grub_procfs_fs =
   {
     .name = "procfs",
-    .dir = grub_procfs_dir,
-    .open = grub_procfs_open,
-    .read = grub_procfs_read,
-    .close = grub_procfs_close,
+    .fs_dir = grub_procfs_dir,
+    .fs_open = grub_procfs_open,
+    .fs_read = grub_procfs_read,
+    .fs_close = grub_procfs_close,
     .next = 0
   };

diff --git a/grub-core/fs/reiserfs.c b/grub-core/fs/reiserfs.c
index 39736f63c..af6a226a7 100644
--- a/grub-core/fs/reiserfs.c
+++ b/grub-core/fs/reiserfs.c
@@ -1402,12 +1402,12 @@ grub_reiserfs_uuid (grub_device_t device, char **uuid)
 static struct grub_fs grub_reiserfs_fs =
   {
     .name = "reiserfs",
-    .dir = grub_reiserfs_dir,
-    .open = grub_reiserfs_open,
-    .read = grub_reiserfs_read,
-    .close = grub_reiserfs_close,
-    .label = grub_reiserfs_label,
-    .uuid = grub_reiserfs_uuid,
+    .fs_dir = grub_reiserfs_dir,
+    .fs_open = grub_reiserfs_open,
+    .fs_read = grub_reiserfs_read,
+    .fs_close = grub_reiserfs_close,
+    .fs_label = grub_reiserfs_label,
+    .fs_uuid = grub_reiserfs_uuid,
 #ifdef GRUB_UTIL
     .reserved_first_sector = 1,
     .blocklist_install = 1,
diff --git a/grub-core/fs/romfs.c b/grub-core/fs/romfs.c
index 2e3544408..d97b8fbb8 100644
--- a/grub-core/fs/romfs.c
+++ b/grub-core/fs/romfs.c
@@ -461,11 +461,11 @@ grub_romfs_label (grub_device_t device, char **label)
 static struct grub_fs grub_romfs_fs =
   {
     .name = "romfs",
-    .dir = grub_romfs_dir,
-    .open = grub_romfs_open,
-    .read = grub_romfs_read,
-    .close = grub_romfs_close,
-    .label = grub_romfs_label,
+    .fs_dir = grub_romfs_dir,
+    .fs_open = grub_romfs_open,
+    .fs_read = grub_romfs_read,
+    .fs_close = grub_romfs_close,
+    .fs_label = grub_romfs_label,
 #ifdef GRUB_UTIL
     .reserved_first_sector = 0,
     .blocklist_install = 0,
diff --git a/grub-core/fs/sfs.c b/grub-core/fs/sfs.c
index 57b8d8da6..50c1fe72f 100644
--- a/grub-core/fs/sfs.c
+++ b/grub-core/fs/sfs.c
@@ -741,11 +741,11 @@ grub_sfs_label (grub_device_t device, char **label)
 static struct grub_fs grub_sfs_fs =
   {
     .name = "sfs",
-    .dir = grub_sfs_dir,
-    .open = grub_sfs_open,
-    .read = grub_sfs_read,
-    .close = grub_sfs_close,
-    .label = grub_sfs_label,
+    .fs_dir = grub_sfs_dir,
+    .fs_open = grub_sfs_open,
+    .fs_read = grub_sfs_read,
+    .fs_close = grub_sfs_close,
+    .fs_label = grub_sfs_label,
 #ifdef GRUB_UTIL
     .reserved_first_sector = 0,
     .blocklist_install = 1,
diff --git a/grub-core/fs/squash4.c b/grub-core/fs/squash4.c
index 2c967c65a..95d5c1e1f 100644
--- a/grub-core/fs/squash4.c
+++ b/grub-core/fs/squash4.c
@@ -995,11 +995,11 @@ grub_squash_mtime (grub_device_t dev, grub_int32_t *tm)
 static struct grub_fs grub_squash_fs =
   {
     .name = "squash4",
-    .dir = grub_squash_dir,
-    .open = grub_squash_open,
-    .read = grub_squash_read,
-    .close = grub_squash_close,
-    .mtime = grub_squash_mtime,
+    .fs_dir = grub_squash_dir,
+    .fs_open = grub_squash_open,
+    .fs_read = grub_squash_read,
+    .fs_close = grub_squash_close,
+    .fs_mtime = grub_squash_mtime,
 #ifdef GRUB_UTIL
     .reserved_first_sector = 0,
     .blocklist_install = 0,
diff --git a/grub-core/fs/tar.c b/grub-core/fs/tar.c
index 39bf197aa..7d63e0c99 100644
--- a/grub-core/fs/tar.c
+++ b/grub-core/fs/tar.c
@@ -324,10 +324,10 @@ grub_cpio_close (grub_file_t file)

 static struct grub_fs grub_cpio_fs = {
   .name = "tarfs",
-  .dir = grub_cpio_dir,
-  .open = grub_cpio_open,
-  .read = grub_cpio_read,
-  .close = grub_cpio_close,
+  .fs_dir = grub_cpio_dir,
+  .fs_open = grub_cpio_open,
+  .fs_read = grub_cpio_read,
+  .fs_close = grub_cpio_close,
 #ifdef GRUB_UTIL
   .reserved_first_sector = 0,
   .blocklist_install = 0,
diff --git a/grub-core/fs/udf.c b/grub-core/fs/udf.c
index 00a16098b..dc8b6e2d1 100644
--- a/grub-core/fs/udf.c
+++ b/grub-core/fs/udf.c
@@ -1345,12 +1345,12 @@ grub_udf_uuid (grub_device_t device, char **uuid)

 static struct grub_fs grub_udf_fs = {
   .name = "udf",
-  .dir = grub_udf_dir,
-  .open = grub_udf_open,
-  .read = grub_udf_read,
-  .close = grub_udf_close,
-  .label = grub_udf_label,
-  .uuid = grub_udf_uuid,
+  .fs_dir = grub_udf_dir,
+  .fs_open = grub_udf_open,
+  .fs_read = grub_udf_read,
+  .fs_close = grub_udf_close,
+  .fs_label = grub_udf_label,
+  .fs_uuid = grub_udf_uuid,
 #ifdef GRUB_UTIL
   .reserved_first_sector = 1,
   .blocklist_install = 1,
diff --git a/grub-core/fs/ufs.c b/grub-core/fs/ufs.c
index 293f027aa..fca46baa1 100644
--- a/grub-core/fs/ufs.c
+++ b/grub-core/fs/ufs.c
@@ -875,13 +875,13 @@ static struct grub_fs grub_ufs_fs =
     .name = "ufs1",
 #endif
 #endif
-    .dir = grub_ufs_dir,
-    .open = grub_ufs_open,
-    .read = grub_ufs_read,
-    .close = grub_ufs_close,
-    .label = grub_ufs_label,
-    .uuid = grub_ufs_uuid,
-    .mtime = grub_ufs_mtime,
+    .fs_dir = grub_ufs_dir,
+    .fs_open = grub_ufs_open,
+    .fs_read = grub_ufs_read,
+    .fs_close = grub_ufs_close,
+    .fs_label = grub_ufs_label,
+    .fs_uuid = grub_ufs_uuid,
+    .fs_mtime = grub_ufs_mtime,
     /* FIXME: set reserved_first_sector.  */
 #ifdef GRUB_UTIL
     .blocklist_install = 1,
diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
index 3b00c744e..96ffecbfc 100644
--- a/grub-core/fs/xfs.c
+++ b/grub-core/fs/xfs.c
@@ -1137,12 +1137,12 @@ grub_xfs_uuid (grub_device_t device, char **uuid)
 static struct grub_fs grub_xfs_fs =
   {
     .name = "xfs",
-    .dir = grub_xfs_dir,
-    .open = grub_xfs_open,
-    .read = grub_xfs_read,
-    .close = grub_xfs_close,
-    .label = grub_xfs_label,
-    .uuid = grub_xfs_uuid,
+    .fs_dir = grub_xfs_dir,
+    .fs_open = grub_xfs_open,
+    .fs_read = grub_xfs_read,
+    .fs_close = grub_xfs_close,
+    .fs_label = grub_xfs_label,
+    .fs_uuid = grub_xfs_uuid,
 #ifdef GRUB_UTIL
     .reserved_first_sector = 0,
     .blocklist_install = 1,
diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index 6e1fff9e9..2f72e42bf 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -4348,15 +4348,15 @@ grub_zfs_embed (grub_device_t device
__attribute__ ((unused)),

 static struct grub_fs grub_zfs_fs = {
   .name = "zfs",
-  .dir = grub_zfs_dir,
-  .open = grub_zfs_open,
-  .read = grub_zfs_read,
-  .close = grub_zfs_close,
-  .label = zfs_label,
-  .uuid = zfs_uuid,
-  .mtime = zfs_mtime,
+  .fs_dir = grub_zfs_dir,
+  .fs_open = grub_zfs_open,
+  .fs_read = grub_zfs_read,
+  .fs_close = grub_zfs_close,
+  .fs_label = zfs_label,
+  .fs_uuid = zfs_uuid,
+  .fs_mtime = zfs_mtime,
 #ifdef GRUB_UTIL
-  .embed = grub_zfs_embed,
+  .fs_embed = grub_zfs_embed,
   .reserved_first_sector = 1,
   .blocklist_install = 0,
 #endif
diff --git a/grub-core/io/bufio.c b/grub-core/io/bufio.c
index 21c14c31a..a458c3aca 100644
--- a/grub-core/io/bufio.c
+++ b/grub-core/io/bufio.c
@@ -205,10 +205,10 @@ grub_bufio_close (grub_file_t file)
 static struct grub_fs grub_bufio_fs =
   {
     .name = "bufio",
-    .dir = 0,
-    .open = 0,
-    .read = grub_bufio_read,
-    .close = grub_bufio_close,
-    .label = 0,
+    .fs_dir = 0,
+    .fs_open = 0,
+    .fs_read = grub_bufio_read,
+    .fs_close = grub_bufio_close,
+    .fs_label = 0,
     .next = 0
   };
diff --git a/grub-core/io/gzio.c b/grub-core/io/gzio.c
index 7760d8b97..6208a9763 100644
--- a/grub-core/io/gzio.c
+++ b/grub-core/io/gzio.c
@@ -1389,11 +1389,11 @@ grub_deflate_decompress (char *inbuf,
grub_size_t insize, grub_off_t off,
 static struct grub_fs grub_gzio_fs =
   {
     .name = "gzio",
-    .dir = 0,
-    .open = 0,
-    .read = grub_gzio_read,
-    .close = grub_gzio_close,
-    .label = 0,
+    .fs_dir = 0,
+    .fs_open = 0,
+    .fs_read = grub_gzio_read,
+    .fs_close = grub_gzio_close,
+    .fs_label = 0,
     .next = 0
   };

diff --git a/grub-core/io/lzopio.c b/grub-core/io/lzopio.c
index 84edf6dd2..30144857d 100644
--- a/grub-core/io/lzopio.c
+++ b/grub-core/io/lzopio.c
@@ -531,11 +531,11 @@ grub_lzopio_close (grub_file_t file)

 static struct grub_fs grub_lzopio_fs = {
   .name = "lzopio",
-  .dir = 0,
-  .open = 0,
-  .read = grub_lzopio_read,
-  .close = grub_lzopio_close,
-  .label = 0,
+  .fs_dir = 0,
+  .fs_open = 0,
+  .fs_read = grub_lzopio_read,
+  .fs_close = grub_lzopio_close,
+  .fs_label = 0,
   .next = 0
 };

diff --git a/grub-core/io/offset.c b/grub-core/io/offset.c
index ec8e23208..7e2db4a3a 100644
--- a/grub-core/io/offset.c
+++ b/grub-core/io/offset.c
@@ -52,11 +52,11 @@ grub_offset_close (grub_file_t file)

 static struct grub_fs grub_offset_fs = {
   .name = "offset",
-  .dir = 0,
-  .open = 0,
-  .read = grub_offset_read,
-  .close = grub_offset_close,
-  .label = 0,
+  .fs_dir = 0,
+  .fs_open = 0,
+  .fs_read = grub_offset_read,
+  .fs_close = grub_offset_close,
+  .fs_label = 0,
   .next = 0
 };

diff --git a/grub-core/io/xzio.c b/grub-core/io/xzio.c
index 42afeedcd..516c4dfca 100644
--- a/grub-core/io/xzio.c
+++ b/grub-core/io/xzio.c
@@ -327,11 +327,11 @@ grub_xzio_close (grub_file_t file)

 static struct grub_fs grub_xzio_fs = {
   .name = "xzio",
-  .dir = 0,
-  .open = 0,
-  .read = grub_xzio_read,
-  .close = grub_xzio_close,
-  .label = 0,
+  .fs_dir = 0,
+  .fs_open = 0,
+  .fs_read = grub_xzio_read,
+  .fs_close = grub_xzio_close,
+  .fs_label = 0,
   .next = 0
 };

diff --git a/grub-core/kern/corecmd.c b/grub-core/kern/corecmd.c
index d9412a316..fc54f43f2 100644
--- a/grub-core/kern/corecmd.c
+++ b/grub-core/kern/corecmd.c
@@ -155,7 +155,7 @@ grub_core_cmd_ls (struct grub_command *cmd
__attribute__ ((unused)),
  }
       else if (fs)
  {
-   (fs->dir) (dev, path, grub_mini_print_files, NULL);
+   (fs->fs_dir) (dev, path, grub_mini_print_files, NULL);
    grub_xputs ("\n");
    grub_refresh ();
  }
diff --git a/grub-core/kern/emu/hostfs.c b/grub-core/kern/emu/hostfs.c
index 7b28c001f..cee70413d 100644
--- a/grub-core/kern/emu/hostfs.c
+++ b/grub-core/kern/emu/hostfs.c
@@ -176,11 +176,11 @@ grub_hostfs_label (grub_device_t device
__attribute ((unused)),
 static struct grub_fs grub_hostfs_fs =
   {
     .name = "hostfs",
-    .dir = grub_hostfs_dir,
-    .open = grub_hostfs_open,
-    .read = grub_hostfs_read,
-    .close = grub_hostfs_close,
-    .label = grub_hostfs_label,
+    .fs_dir = grub_hostfs_dir,
+    .fs_open = grub_hostfs_open,
+    .fs_read = grub_hostfs_read,
+    .fs_close = grub_hostfs_close,
+    .fs_label = grub_hostfs_label,
     .next = 0
   };

diff --git a/grub-core/kern/file.c b/grub-core/kern/file.c
index 643154237..58454458c 100644
--- a/grub-core/kern/file.c
+++ b/grub-core/kern/file.c
@@ -107,7 +107,7 @@ grub_file_open (const char *name, enum grub_file_type type)
  goto fail;
     }

-  if ((file->fs->open) (file, file_name) != GRUB_ERR_NONE)
+  if ((file->fs->fs_open) (file, file_name) != GRUB_ERR_NONE)
     goto fail;

   file->name = grub_strdup (name);
@@ -177,7 +177,7 @@ grub_file_read (grub_file_t file, void *buf,
grub_size_t len)
       file->read_hook_data = file;
       file->progress_offset = file->offset;
     }
-  res = (file->fs->read) (file, buf, len);
+  res = (file->fs->fs_read) (file, buf, len);
   file->read_hook = read_hook;
   file->read_hook_data = read_hook_data;
   if (res > 0)
@@ -189,8 +189,8 @@ grub_file_read (grub_file_t file, void *buf,
grub_size_t len)
 grub_err_t
 grub_file_close (grub_file_t file)
 {
-  if (file->fs->close)
-    (file->fs->close) (file);
+  if (file->fs->fs_close)
+    (file->fs->fs_close) (file);

   if (file->device)
     grub_device_close (file->device);
diff --git a/grub-core/kern/fs.c b/grub-core/kern/fs.c
index 9085895b6..2b85f4950 100644
--- a/grub-core/kern/fs.c
+++ b/grub-core/kern/fs.c
@@ -64,13 +64,13 @@ grub_fs_probe (grub_device_t device)
    if (grub_strcmp (p->name, "btrfs") == 0)
      {
        char *label = 0;
-       p->uuid (device, &label);
+       p->fs_uuid (device, &label);
        if (label)
  grub_free (label);
      }
    else
 #endif
-     (p->dir) (device, "/", probe_dummy_iter, NULL);
+     (p->fs_dir) (device, "/", probe_dummy_iter, NULL);
    if (grub_errno == GRUB_ERR_NONE)
      return p;

@@ -94,7 +94,7 @@ grub_fs_probe (grub_device_t device)
      {
        p = grub_fs_list;

-       (p->dir) (device, "/", probe_dummy_iter, NULL);
+       (p->fs_dir) (device, "/", probe_dummy_iter, NULL);
        if (grub_errno == GRUB_ERR_NONE)
  {
    count--;
@@ -243,9 +243,9 @@ grub_fs_blocklist_read (grub_file_t file, char
*buf, grub_size_t len)
 struct grub_fs grub_fs_blocklist =
   {
     .name = "blocklist",
-    .dir = 0,
-    .open = grub_fs_blocklist_open,
-    .read = grub_fs_blocklist_read,
-    .close = 0,
+    .fs_dir = 0,
+    .fs_open = grub_fs_blocklist_open,
+    .fs_read = grub_fs_blocklist_read,
+    .fs_close = 0,
     .next = 0
   };
diff --git a/grub-core/lib/xzembed/xz.h b/grub-core/lib/xzembed/xz.h
index fe7158bb2..f7b32d800 100644
--- a/grub-core/lib/xzembed/xz.h
+++ b/grub-core/lib/xzembed/xz.h
@@ -24,6 +24,7 @@
 #ifndef XZ_H
 #define XZ_H

+#include <config.h>
 #include <stdint.h>
 #include <unistd.h>
 #include <string.h>
diff --git a/grub-core/loader/i386/bsd.c b/grub-core/loader/i386/bsd.c
index c26edb4a9..3730ed382 100644
--- a/grub-core/loader/i386/bsd.c
+++ b/grub-core/loader/i386/bsd.c
@@ -580,9 +580,9 @@ freebsd_get_zfs (void)
   fs = grub_fs_probe (dev);
   if (!fs)
     return;
-  if (!fs->uuid || grub_strcmp (fs->name, "zfs") != 0)
+  if (!fs->fs_uuid || grub_strcmp (fs->name, "zfs") != 0)
     return;
-  err = fs->uuid (dev, &uuid);
+  err = fs->fs_uuid (dev, &uuid);
   if (err)
     return;
   if (!uuid)
diff --git a/grub-core/loader/xnu.c b/grub-core/loader/xnu.c
index ff66be4bf..7f74d1d6f 100644
--- a/grub-core/loader/xnu.c
+++ b/grub-core/loader/xnu.c
@@ -1102,7 +1102,7 @@ grub_xnu_scan_dir_for_kexts (char *dirname,
const char *osbundlerequired,
  path++;

       if (fs)
- (fs->dir) (dev, path, grub_xnu_scan_dir_for_kexts_load, &ctx);
+ (fs->fs_dir) (dev, path, grub_xnu_scan_dir_for_kexts_load, &ctx);
       grub_device_close (dev);
     }
   grub_free (device_name);
@@ -1201,7 +1201,7 @@ grub_xnu_load_kext_from_dir (char *dirname,
const char *osbundlerequired,

       /* Look at the directory. */
       if (fs)
- (fs->dir) (dev, path, grub_xnu_load_kext_from_dir_load, &ctx);
+ (fs->fs_dir) (dev, path, grub_xnu_load_kext_from_dir_load, &ctx);

       if (ctx.plistname && grub_xnu_check_os_bundle_required
    (ctx.plistname, osbundlerequired, &binsuffix))
diff --git a/grub-core/net/net.c b/grub-core/net/net.c
index 10773fc34..d5d726a31 100644
--- a/grub-core/net/net.c
+++ b/grub-core/net/net.c
@@ -1706,13 +1706,13 @@ grub_net_fs_read (grub_file_t file, char *buf,
grub_size_t len)
 static struct grub_fs grub_net_fs =
   {
     .name = "netfs",
-    .dir = grub_net_fs_dir,
-    .open = grub_net_fs_open,
-    .read = grub_net_fs_read,
-    .close = grub_net_fs_close,
-    .label = NULL,
-    .uuid = NULL,
-    .mtime = NULL,
+    .fs_dir = grub_net_fs_dir,
+    .fs_open = grub_net_fs_open,
+    .fs_read = grub_net_fs_read,
+    .fs_close = grub_net_fs_close,
+    .fs_label = NULL,
+    .fs_uuid = NULL,
+    .fs_mtime = NULL,
   };

 static grub_err_t
diff --git a/grub-core/normal/completion.c b/grub-core/normal/completion.c
index 2c9b9e931..596102848 100644
--- a/grub-core/normal/completion.c
+++ b/grub-core/normal/completion.c
@@ -287,7 +287,7 @@ complete_file (void)
       dirfile[1] = '\0';

       /* Iterate the directory.  */
-      (fs->dir) (dev, dir, iterate_dir, NULL);
+      (fs->fs_dir) (dev, dir, iterate_dir, NULL);

       grub_free (dir);

diff --git a/grub-core/normal/misc.c b/grub-core/normal/misc.c
index 38f91b9b9..435cd9234 100644
--- a/grub-core/normal/misc.c
+++ b/grub-core/normal/misc.c
@@ -119,10 +119,10 @@ grub_normal_print_device_info (const char *name)
    if (grub_strcmp (fsname, "ext2") == 0)
      fsname = "ext*";
    grub_printf_ (N_("Filesystem type %s"), fsname);
-   if (fs->label)
+   if (fs->fs_label)
      {
        char *label;
-       (fs->label) (dev, &label);
+       (fs->fs_label) (dev, &label);
        if (grub_errno == GRUB_ERR_NONE)
  {
    if (label && grub_strlen (label))
@@ -134,11 +134,11 @@ grub_normal_print_device_info (const char *name)
  }
        grub_errno = GRUB_ERR_NONE;
      }
-   if (fs->mtime)
+   if (fs->fs_mtime)
      {
        grub_int32_t tm;
        struct grub_datetime datetime;
-       (fs->mtime) (dev, &tm);
+       (fs->fs_mtime) (dev, &tm);
        if (grub_errno == GRUB_ERR_NONE)
  {
    grub_unixtime2datetime (tm, &datetime);
@@ -154,10 +154,10 @@ grub_normal_print_device_info (const char *name)
  }
        grub_errno = GRUB_ERR_NONE;
      }
-   if (fs->uuid)
+   if (fs->fs_uuid)
      {
        char *uuid;
-       (fs->uuid) (dev, &uuid);
+       (fs->fs_uuid) (dev, &uuid);
        if (grub_errno == GRUB_ERR_NONE)
  {
    if (uuid && grub_strlen (uuid))
diff --git a/include/grub/fs.h b/include/grub/fs.h
index 5678c60c2..302e48d4b 100644
--- a/include/grub/fs.h
+++ b/include/grub/fs.h
@@ -58,34 +58,34 @@ struct grub_fs
   const char *name;

   /* Call HOOK with each file under DIR.  */
-  grub_err_t (*dir) (grub_device_t device, const char *path,
+  grub_err_t (*fs_dir) (grub_device_t device, const char *path,
       grub_fs_dir_hook_t hook, void *hook_data);

   /* Open a file named NAME and initialize FILE.  */
-  grub_err_t (*open) (struct grub_file *file, const char *name);
+  grub_err_t (*fs_open) (struct grub_file *file, const char *name);

   /* Read LEN bytes data from FILE into BUF.  */
-  grub_ssize_t (*read) (struct grub_file *file, char *buf, grub_size_t len);
+  grub_ssize_t (*fs_read) (struct grub_file *file, char *buf, grub_size_t len);

   /* Close the file FILE.  */
-  grub_err_t (*close) (struct grub_file *file);
+  grub_err_t (*fs_close) (struct grub_file *file);

   /* Return the label of the device DEVICE in LABEL.  The label is
      returned in a grub_malloc'ed buffer and should be freed by the
      caller.  */
-  grub_err_t (*label) (grub_device_t device, char **label);
+  grub_err_t (*fs_label) (grub_device_t device, char **label);

   /* Return the uuid of the device DEVICE in UUID.  The uuid is
      returned in a grub_malloc'ed buffer and should be freed by the
      caller.  */
-  grub_err_t (*uuid) (grub_device_t device, char **uuid);
+  grub_err_t (*fs_uuid) (grub_device_t device, char **uuid);

   /* Get writing time of filesystem. */
-  grub_err_t (*mtime) (grub_device_t device, grub_int32_t *timebuf);
+  grub_err_t (*fs_mtime) (grub_device_t device, grub_int32_t *timebuf);

 #ifdef GRUB_UTIL
   /* Determine sectors available for embedding.  */
-  grub_err_t (*embed) (grub_device_t device, unsigned int *nsectors,
+  grub_err_t (*fs_embed) (grub_device_t device, unsigned int *nsectors,
         unsigned int max_nsectors,
         grub_embed_type_t embed_type,
         grub_disk_addr_t **sectors);
diff --git a/util/grub-fstest.c b/util/grub-fstest.c
index 7074e8e41..f14e02d97 100644
--- a/util/grub-fstest.c
+++ b/util/grub-fstest.c
@@ -470,9 +470,9 @@ fstest (int n)
  fs = grub_fs_probe (dev);
  if (!fs)
    grub_util_error ("%s", grub_errmsg);
- if (!fs->uuid)
+ if (!fs->fs_uuid)
    grub_util_error ("%s", _("couldn't retrieve UUID"));
- if (fs->uuid (dev, &uuid))
+ if (fs->fs_uuid (dev, &uuid))
    grub_util_error ("%s", grub_errmsg);
  if (!uuid)
    grub_util_error ("%s", _("couldn't retrieve UUID"));
diff --git a/util/grub-install.c b/util/grub-install.c
index 2046c48c4..8a55ad4b8 100644
--- a/util/grub-install.c
+++ b/util/grub-install.c
@@ -1378,8 +1378,8 @@ main (int argc, char *argv[])
  {
    char *uuid = NULL;
    /*  generic method (used on coreboot and ata mod).  */
-   if (!force_file_id && grub_fs->uuid && grub_fs->uuid (grub_dev,
- &uuid))
+   if (!force_file_id
+       && grub_fs->fs_uuid && grub_fs->fs_uuid (grub_dev, &uuid))
      {
        grub_print_error ();
        grub_errno = 0;
diff --git a/util/grub-probe.c b/util/grub-probe.c
index 2e44ec8f4..81d27eead 100644
--- a/util/grub-probe.c
+++ b/util/grub-probe.c
@@ -446,10 +446,10 @@ probe (const char *path, char **device_names, char delim)
       else if (print == PRINT_FS_UUID)
  {
    char *uuid;
-   if (! fs->uuid)
+   if (! fs->fs_uuid)
      grub_util_error (_("%s does not support UUIDs"), fs->name);

-   if (fs->uuid (dev, &uuid) != GRUB_ERR_NONE)
+   if (fs->fs_uuid (dev, &uuid) != GRUB_ERR_NONE)
      grub_util_error ("%s", grub_errmsg);

    printf ("%s", uuid);
@@ -458,11 +458,11 @@ probe (const char *path, char **device_names, char delim)
       else if (print == PRINT_FS_LABEL)
  {
    char *label;
-   if (! fs->label)
+   if (! fs->fs_label)
      grub_util_error (_("filesystem `%s' does not support labels"),
       fs->name);

-   if (fs->label (dev, &label) != GRUB_ERR_NONE)
+   if (fs->fs_label (dev, &label) != GRUB_ERR_NONE)
      grub_util_error ("%s", grub_errmsg);

    printf ("%s", label);
diff --git a/util/setup.c b/util/setup.c
index 92a5af9ba..6f88f3cc4 100644
--- a/util/setup.c
+++ b/util/setup.c
@@ -491,7 +491,7 @@ SETUP (const char *dir,
  goto unable_to_embed;
       }

-    if (fs && !fs->embed)
+    if (fs && !fs->fs_embed)
       {
  grub_util_warn (_("File system `%s' doesn't support embedding"),
  fs->name);
@@ -529,8 +529,8 @@ SETUP (const char *dir,
       err = ctx.dest_partmap->embed (dest_dev->disk, &nsec, maxsec,
       GRUB_EMBED_PCBIOS, &sectors);
     else
-      err = fs->embed (dest_dev, &nsec, maxsec,
-        GRUB_EMBED_PCBIOS, &sectors);
+      err = fs->fs_embed (dest_dev, &nsec, maxsec,
+   GRUB_EMBED_PCBIOS, &sectors);
     if (!err && nsec < core_sectors)
       {
  err = grub_error (GRUB_ERR_OUT_OF_RANGE,


-- 
Regards
Vladimir 'phcoder' Serbinenko

