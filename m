Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j48Gg-0005u7-Ic
	for mharc-grub-devel@gnu.org; Tue, 18 Feb 2020 14:10:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:47821)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <paul.dagnelie@delphix.com>) id 1j48Gb-0005en-5j
 for Grub-devel@gnu.org; Tue, 18 Feb 2020 14:10:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <paul.dagnelie@delphix.com>) id 1j48GX-0002ls-0D
 for Grub-devel@gnu.org; Tue, 18 Feb 2020 14:10:44 -0500
Received: from mail-vs1-xe2b.google.com ([2607:f8b0:4864:20::e2b]:37168)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <paul.dagnelie@delphix.com>)
 id 1j48GW-0002fW-Kd
 for Grub-devel@gnu.org; Tue, 18 Feb 2020 14:10:40 -0500
Received: by mail-vs1-xe2b.google.com with SMTP id x18so13775591vsq.4
 for <Grub-devel@gnu.org>; Tue, 18 Feb 2020 11:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=delphix.com; s=google;
 h=mime-version:from:date:message-id:subject:to:cc;
 bh=Cd0t4B1gpKgtWd6dha0QCLZKTtzAgXaLH62d5uGgeoI=;
 b=cvdpc1wcqGxJymPgSPPQIojvOBFqh/o2x0wVLo8W3Jq4RDE4ueDYW/fkCKBEtUZbzA
 IxjnIkNqlanOY6EbEYmwMOkVU++B237+iSYm7A4nHTd9NWAds2N/Z7NmyEh9//e+x+vt
 zZgdoGUuNKHnUh4/ClBEh2KgBzueoEMR3+yP8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to:cc;
 bh=Cd0t4B1gpKgtWd6dha0QCLZKTtzAgXaLH62d5uGgeoI=;
 b=G/8mX45x7XZkJ1cIztuY88Az1a/PdOymtO4mghKUPTCV7Iq5C4Rg48Q6QdAJN/nzXx
 TF1gxY9o3s5fPwKwe352vD+N6B7QRCA92zmTxp5k4zTpL/aaDkhSmyWo+txqU5np8xNw
 0FwWHZrzHf9CJY9VOwJEpd7RWEqW0ZHIJ3RL0BCSUqWmLuBD+ZjzzyxR8jIxGP1CsN9r
 F3hWiSQneEiiVXOdSL4WrCvaccjqB9Yrmt/9gSJWaTk5wy5ok+P1fZx5pnSabu4//MRA
 M1+mx3OGPT1WrsdA468nzJtoAOu0YACLEgRWWfDHh1hqCM2b8MHVfGa+voSC4OIqNcsF
 DAcw==
X-Gm-Message-State: APjAAAVuK92rgcvlIinuCUi1sUV4PVcOpeRNVmd6IsSrD6oBQieT9FRl
 SlEZMkU3x+EvxS5XRk35n6WdN7iSj3Qhp6KZrY94AVDJg1o=
X-Google-Smtp-Source: APXvYqwmozO7bZds1oj6fG7OUMbL23a7Wj/Rw7TAkfORvFXWCJ2OI6sig8+JrCv4TQ22lyv245c8+PdAIRsksyVe48c=
X-Received: by 2002:a67:d703:: with SMTP id p3mr12771053vsj.185.1582053033618; 
 Tue, 18 Feb 2020 11:10:33 -0800 (PST)
MIME-Version: 1.0
From: Paul Dagnelie <pcd@delphix.com>
Date: Tue, 18 Feb 2020 11:10:07 -0800
Message-ID: <CAJ-UWOfwYDB458WdvqEaFqyWt7v7eaSqJ5z58S8VOb9N7=AerA@mail.gmail.com>
Subject: [PATCH] ZFS/other CoW FS save_env support
To: Grub-devel@gnu.org
Cc: Matthew Ahrens <mahrens@delphix.com>,
 Brian Behlendorf <behlendorf1@llnl.gov>, 
 George Wilson <george.wilson@delphix.com>,
 Sebastien Roy <sebastien.roy@delphix.com>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::e2b
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 18 Feb 2020 19:10:49 -0000

Hey all, I previously discussed my concept for this patch in my email
https://lists.gnu.org/archive/html/grub-devel/2020-01/msg00004.html .
I'm pleased to announce that I've gotten it into a working state and
it is ready to review.  There are a number of changes here, which I
will break down below.

First, the concept of "special files" is introduced into grub. These
are files that are manipulated using different functions from the
remainder of the filesystem. A filesystem advertises its support for
these files by filling in new entries in the grub_fs struct.

Second, the loadenv command was modified to use the special file
functions of the root filesystem if they are detected. If that
happens, these functions are used to open, read, and write to the
loadenv file instead of the normal grub file functions.  A variable
was also added that allows the user to force a file to be used instead
of the special files, or vice versa.

Third, the grub-editenv command was modified to teach it to probe the
root filesystem and then check in an array of structures that contain
functions that will read and modify the filesystem's special file in
userland. These functions are very similar to normal read and write
functions, and so don't result in a very different code flow.

Finally, the GRUB ZFS logic was modified to have new special_file
functions. These functions manipulate the pad2 area of the ZFS label,
which was previously unused. It now stores a version number, the raw
contents of the grubenv file, and an embedded checksum for integrity
purposes. GRUB was taught to read and verify these areas, and also to
modify them, computing the embeddded checksum appropriately.  In
addition, if GRUB is build with libzfs support, an entry is added to
the grub-editenv table that points GRUB to the appropriate libzfs
functions, and init and fini functions are built into grub-editenv
itself.

Future work:
* In the ZFS code could store a packed nvlist instead of a raw file,
but this would involve further changes to the grub environment file
code and was deferred for when it would be more useful and important.
* For the special files code, there is only one special file allowed
per filesystem, but a specification interface (using either an enum or
a set of names) could be added in the future.
* Other filesystem support was not built into this change, but
extensibility was a primary goal, so adding support for btrfs or other
filesystems should be relatively straightforward.
* I did not implement the proposed UEFI variable support, but I did
develop this with that future in mind, so adding it should be a
relatively simple extension of these changes.

This patch has been tested on systems with and without ZFS as the boot
filesystem, and built with and without ZFS libraries installed. It
worked in each case I tried, including with manual corruption applied
to the ZFS labels to force GRUB to read from the other label.  This
was tested in conjunction with
https://github.com/zfsonlinux/zfs/pull/10009 , the ZoL patch that
enables ZFS to read from and write to the padding areas we reserved
for the data.

Let me know if you have any feedback, I'm sure there's some stuff I'm
doing wrong or in a non-idiomatic fashion.  In addition, if you'd like
this patch divided into multiple smaller patches, I would also be
happy to oblige.

  grub-core/commands/loadenv.c | 122 +++++++++++++++++---
 grub-core/fs/zfs/zfs.c       | 131 +++++++++++++++++++--
 grub-core/kern/file.c        |  74 ++++++++----
 grub-core/lib/envblk.c       |   2 +-
 include/grub/file.h          |  10 ++
 include/grub/fs.h            |  12 +-
 include/grub/lib/envblk.h    |   2 +
 include/grub/util/install.h  |   3 +
 include/grub/util/libzfs.h   |   5 +
 include/grub/zfs/vdev_impl.h |  33 +++---
 util/editenv.c               |  26 +++--
 util/grub-editenv.c          | 267 +++++++++++++++++++++++++++++++++++++++++--
 12 files changed, 603 insertions(+), 84 deletions(-)

diff --git a/grub-core/commands/loadenv.c b/grub-core/commands/loadenv.c
index 3fd664aac..3553c2f94 100644
--- a/grub-core/commands/loadenv.c
+++ b/grub-core/commands/loadenv.c
@@ -79,6 +79,94 @@ open_envblk_file (char *filename,
   return file;
 }

+static grub_file_t
+open_envblk_block (grub_fs_t fs, grub_device_t dev, enum grub_file_type type)
+{
+  if (!fs->fs_special_open)
+    return NULL;
+  return grub_file_special_open(fs, dev, type);
+}
+
+static grub_file_t
+open_envblk (grub_extcmd_context_t ctxt, enum grub_file_type type)
+{
+  struct grub_arg_list *state = ctxt->state;
+  grub_file_t file = NULL;
+  grub_device_t device = NULL;
+  const char *force;
+  grub_fs_t fs = NULL;
+  char *filename = (state[0].set) ? state[0].arg : 0;
+
+  force = grub_env_get ("grubenv_force");
+  if (! force || ! grub_strcmp (force, GRUB_ENVBLK_FRCBLK))
+    {
+      grub_dprintf ("loadenv", "checking for envblk\n");
+      char *device_name;
+      const char *prefix;
+
+      prefix = grub_env_get ("prefix");
+      if (! prefix)
+        {
+          grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("variable `%s'
isn't set"), "prefix");
+          return 0;
+        }
+
+      device_name = grub_file_get_device_name (prefix);
+      if (grub_errno)
+    return 0;
+
+      device = grub_device_open (device_name);
+      if (! device)
+    return 0;
+
+      fs = grub_fs_probe (device);
+      if (! fs) {
+        grub_device_close (device);
+    return 0;
+      }
+
+      /* We have to reopen the device here because it will be closed
in grub_fs_probe. */
+      device = grub_device_open (device_name);
+      grub_free (device_name);
+      if (! device)
+    return 0;
+
+    }
+  if (! force)
+    {
+      if (fs->fs_special_open)
+    {
+      force = GRUB_ENVBLK_FRCBLK;
+      grub_dprintf ("loadenv", "envblk support detected\n");
+    }
+      else
+    {
+      force = GRUB_ENVBLK_FRCFILE;
+      grub_dprintf ("loadenv", "envblk support not detected\n");
+    }
+    }
+
+  if (! grub_strcmp (force, GRUB_ENVBLK_FRCFILE))
+    {
+      if (device)
+        grub_device_close (device);
+      file = open_envblk_file (filename, type);
+
+      if (! file)
+    return 0;
+    }
+  else if (! grub_strcmp (force, GRUB_ENVBLK_FRCBLK))
+    {
+      file = open_envblk_block (fs, device, type);
+      if (! file)
+    {
+      grub_device_close (device);
+      return 0;
+    }
+    }
+  return file;
+}
+
 static grub_envblk_t
 read_envblk_file (grub_file_t file)
 {
@@ -165,11 +253,10 @@ grub_cmd_load_env (grub_extcmd_context_t ctxt,
int argc, char **args)
   whitelist.len = argc;
   whitelist.list = args;

-  /* state[0] is the -f flag; state[1] is the --skip-sig flag */
-  file = open_envblk_file ((state[0].set) ? state[0].arg : 0,
-               GRUB_FILE_TYPE_LOADENV
-               | (state[1].set
-                  ? GRUB_FILE_TYPE_SKIP_SIGNATURE : GRUB_FILE_TYPE_NONE));
+  file = open_envblk (ctxt, GRUB_FILE_TYPE_LOADENV
+                            | (state[1].set
+                   ? GRUB_FILE_TYPE_SKIP_SIGNATURE :
+                   GRUB_FILE_TYPE_NONE));
   if (! file)
     return grub_errno;

@@ -204,10 +291,9 @@ grub_cmd_list_env (grub_extcmd_context_t ctxt,
   grub_file_t file;
   grub_envblk_t envblk;

-  file = open_envblk_file ((state[0].set) ? state[0].arg : 0,
-               GRUB_FILE_TYPE_LOADENV
-               | (state[1].set
-                  ? GRUB_FILE_TYPE_SKIP_SIGNATURE : GRUB_FILE_TYPE_NONE));
+  file = open_envblk (ctxt, GRUB_FILE_TYPE_LOADENV
+                | (state[1].set
+                   ? GRUB_FILE_TYPE_SKIP_SIGNATURE : GRUB_FILE_TYPE_NONE));
   if (! file)
     return grub_errno;

@@ -379,7 +465,6 @@ save_env_read_hook (grub_disk_addr_t sector,
unsigned offset, unsigned length,
 static grub_err_t
 grub_cmd_save_env (grub_extcmd_context_t ctxt, int argc, char **args)
 {
-  struct grub_arg_list *state = ctxt->state;
   grub_file_t file;
   grub_envblk_t envblk;
   struct grub_cmd_save_env_ctx ctx = {
@@ -390,9 +475,8 @@ grub_cmd_save_env (grub_extcmd_context_t ctxt, int
argc, char **args)
   if (! argc)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "no variable is specified");

-  file = open_envblk_file ((state[0].set) ? state[0].arg : 0,
-               GRUB_FILE_TYPE_SAVEENV
-               | GRUB_FILE_TYPE_SKIP_SIGNATURE);
+  file = open_envblk (ctxt, GRUB_FILE_TYPE_SAVEENV
+                | GRUB_FILE_TYPE_SKIP_SIGNATURE);
   if (! file)
     return grub_errno;

@@ -409,7 +493,7 @@ grub_cmd_save_env (grub_extcmd_context_t ctxt, int
argc, char **args)
   if (! envblk)
     goto fail;

-  if (check_blocklists (envblk, ctx.head, file))
+  if (! grub_file_special (file) && check_blocklists (envblk, ctx.head, file))
     goto fail;

   while (argc)
@@ -432,7 +516,15 @@ grub_cmd_save_env (grub_extcmd_context_t ctxt,
int argc, char **args)
       args++;
     }

-  write_blocklists (envblk, ctx.head, file);
+  if (grub_file_special (file))
+    {
+      grub_file_seek (file, 0);
+      file->fs->fs_special_write (file, grub_envblk_buffer (envblk),
grub_envblk_size (envblk));
+    }
+  else
+    {
+      write_blocklists (envblk, ctx.head, file);
+    }

  fail:
   if (envblk)
diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index 2f72e42bf..f64aa3ae7 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -30,6 +30,7 @@
  *
  */

+#include <stddef.h>
 #include <grub/err.h>
 #include <grub/file.h>
 #include <grub/mm.h>
@@ -439,7 +440,7 @@ zio_checksum_verify (zio_cksum_t zc, grub_uint32_t checksum,
   if (grub_memcmp (&actual_cksum, &zc,
            checksum != ZIO_CHECKSUM_SHA256_MAC ? 32 : 20) != 0)
     {
-      grub_dprintf ("zfs", "checksum %s verification failed\n", ci->ci_name);
+      grub_dprintf ("zfss", "checksum %s verification failed\n", ci->ci_name);
       grub_dprintf ("zfs", "actual checksum %016llx %016llx %016llx %016llx\n",
             (unsigned long long) actual_cksum.zc_word[0],
             (unsigned long long) actual_cksum.zc_word[1],
@@ -1146,7 +1147,6 @@ scan_disk (grub_device_t dev, struct grub_zfs_data *data,
 {
   int label = 0;
   uberblock_phys_t *ub_array, *ubbest = NULL;
-  vdev_boot_header_t *bh;
   grub_err_t err;
   int vdevnum;
   struct grub_zfs_device_desc desc;
@@ -1155,13 +1155,6 @@ scan_disk (grub_device_t dev, struct grub_zfs_data *data,
   if (!ub_array)
     return grub_errno;

-  bh = grub_malloc (VDEV_BOOT_HEADER_SIZE);
-  if (!bh)
-    {
-      grub_free (ub_array);
-      return grub_errno;
-    }
-
   vdevnum = VDEV_LABELS;

   desc.dev = dev;
@@ -1175,7 +1168,7 @@ scan_disk (grub_device_t dev, struct grub_zfs_data *data,
     {
       desc.vdev_phys_sector
     = label * (sizeof (vdev_label_t) >> SPA_MINBLOCKSHIFT)
-    + ((VDEV_SKIP_SIZE + VDEV_BOOT_HEADER_SIZE) >> SPA_MINBLOCKSHIFT)
+    + ((VDEV_PAD_SIZE * 2) >> SPA_MINBLOCKSHIFT)
     + (label < VDEV_LABELS / 2 ? 0 :
        ALIGN_DOWN (grub_disk_get_size (dev->disk), sizeof (vdev_label_t))
        - VDEV_LABELS * (sizeof (vdev_label_t) >> SPA_MINBLOCKSHIFT));
@@ -1184,6 +1177,7 @@ scan_disk (grub_device_t dev, struct grub_zfs_data *data,
       err = grub_disk_read (dev->disk, desc.vdev_phys_sector
                 + (VDEV_PHYS_SIZE >> SPA_MINBLOCKSHIFT),
                 0, VDEV_UBERBLOCK_RING, (char *) ub_array);
+      if (label == 0)
       if (err)
     {
       grub_errno = GRUB_ERR_NONE;
@@ -1219,12 +1213,10 @@ scan_disk (grub_device_t dev, struct
grub_zfs_data *data,
     continue;
 #endif
       grub_free (ub_array);
-      grub_free (bh);
       return GRUB_ERR_NONE;
     }

   grub_free (ub_array);
-  grub_free (bh);

   return grub_error (GRUB_ERR_BAD_FS, "couldn't find a valid label");
 }
@@ -3765,6 +3757,58 @@ zfs_mtime (grub_device_t device, grub_int32_t *mt)
   return GRUB_ERR_NONE;
 }

+static grub_err_t
+zfs_devs_read_zbt (struct grub_zfs_data *data, grub_uint64_t offset,
char *buf, grub_size_t len)
+{
+  grub_err_t err = GRUB_ERR_NONE;
+  zio_cksum_t zc;
+  unsigned int i;
+  ZIO_SET_CHECKSUM(&zc, offset, 0, 0, 0);
+
+  for (i = 0; i < data->n_devices_attached; i++)
+    {
+      err = grub_disk_read (data->devices_attached[i].dev->disk,
+                offset >> SPA_MINBLOCKSHIFT,
+                offset & ((1 << SPA_MINBLOCKSHIFT) - 1),
+                len, buf);
+      if (err)
+    continue;
+      ZIO_SET_CHECKSUM(&zc, offset, 0, 0, 0);
+      err = zio_checksum_verify (zc, ZIO_CHECKSUM_LABEL,
GRUB_ZFS_LITTLE_ENDIAN,
+                 buf, len);
+      if (!err)
+    return GRUB_ERR_NONE;
+    }
+  return err;
+}
+
+static grub_err_t
+grub_zfs_special_open (struct grub_file *file)
+{
+  grub_err_t err;
+  struct grub_zfs_data *data;
+  vdev_boot_envblock_t *vbe;
+  int l;
+  file->offset = 0;
+  data = zfs_mount (file->device);
+  file->data = data;
+  data->file_buf = grub_malloc (sizeof (vdev_boot_envblock_t));
+  for (l = 0; l < VDEV_LABELS / 2; l++)
+    {
+      grub_uint64_t offset = l * sizeof (vdev_label_t) + offsetof
(vdev_label_t, vl_be);
+      err = zfs_devs_read_zbt (data, offset, data->file_buf,
+                   sizeof (vdev_boot_envblock_t));
+      if (err == GRUB_ERR_NONE)
+    {
+      vbe = (vdev_boot_envblock_t *)data->file_buf;
+      file->size = grub_strlen (vbe->vbe_bootenv);
+      return err;
+    }
+    }
+  zfs_unmount (data);
+  return err;
+}
+
 /*
  * zfs_open() locates a file in the rootpool by following the
  * MOS and places the dnode of the file in the memory address DNODE.
@@ -3850,6 +3894,19 @@ grub_zfs_open (struct grub_file *file, const
char *fsfilename)
   return GRUB_ERR_NONE;
 }

+static grub_ssize_t
+grub_zfs_special_read (grub_file_t file, char *buf, grub_size_t len)
+{
+  struct grub_zfs_data *data = (struct grub_zfs_data *) file->data;
+  grub_ssize_t olen = len;
+  grub_uint64_t offset = file->offset + offsetof
(vdev_boot_envblock_t, vbe_bootenv);
+
+  if (len + file->offset > file->size)
+    olen = file->size - file->offset;
+  grub_memmove (buf, data->file_buf + offset, olen);
+  return olen;
+}
+
 static grub_ssize_t
 grub_zfs_read (grub_file_t file, char *buf, grub_size_t len)
 {
@@ -3859,6 +3916,9 @@ grub_zfs_read (grub_file_t file, char *buf,
grub_size_t len)
   grub_size_t read;
   grub_err_t err;

+  if (grub_file_special (file))
+      return grub_zfs_special_read (file, buf, len);
+
   /*
    * If offset is in memory, move it into the buffer provided and return.
    */
@@ -3924,6 +3984,49 @@ grub_zfs_read (grub_file_t file, char *buf,
grub_size_t len)
   return len;
 }

+static grub_err_t
+grub_zfs_special_write (struct grub_file *file, char *buf, grub_size_t len)
+{
+  grub_uint64_t offset = file->offset + offsetof
(vdev_boot_envblock_t, vbe_bootenv);
+  grub_err_t err = GRUB_ERR_NONE;
+  struct grub_zfs_data *data = file->data;
+  unsigned int i, l;
+  zio_cksum_t cksum;
+  vdev_boot_envblock_t *vbe = (vdev_boot_envblock_t *)data->file_buf;
+  if (len + file->offset > file->size)
+    return GRUB_ERR_OUT_OF_RANGE;
+
+  grub_memmove (data->file_buf + offset, buf, len);
+
+  for (l = 0; l < VDEV_LABELS / 2; l++)
+    {
+      offset = l * sizeof (vdev_label_t) + offsetof (vdev_label_t, vl_be);
+      vbe->vbe_zbt.zec_magic = ZEC_MAGIC;
+      ZIO_SET_CHECKSUM(&vbe->vbe_zbt.zec_cksum, offset, 0, 0, 0);
+      vbe->vbe_zbt.zec_magic = ZEC_MAGIC;
+      zio_checksum_SHA256(vbe, VDEV_PAD_SIZE, GRUB_ZFS_LITTLE_ENDIAN, &cksum);
+      vbe->vbe_zbt.zec_cksum = cksum;
+
+      for (i = 0; i < data->n_devices_attached; i++)
+    {
+      struct grub_zfs_device_desc *desc = &data->devices_attached[i];
+      int num_sectors = VDEV_PAD_SIZE >> desc->ashift;
+      int label_seek = l * sizeof (vdev_label_t) >> desc->ashift;
+      int j;
+      for (j = 0; j < num_sectors; j++)
+        {
+          grub_err_t err2;
+          err2 = grub_disk_write (desc->dev->disk, label_seek +
num_sectors + j, 0,
+                      1 << desc->ashift,
+                      data->file_buf + (j << desc->ashift));
+          if (err2 != GRUB_ERR_NONE)
+        err = err2;
+        }
+    }
+    }
+  return err;
+}
+
 static grub_err_t
 grub_zfs_close (grub_file_t file)
 {
@@ -4360,6 +4463,10 @@ static struct grub_fs grub_zfs_fs = {
   .reserved_first_sector = 1,
   .blocklist_install = 0,
 #endif
+  .fs_special_open = grub_zfs_special_open,
+  .fs_special_read = grub_zfs_read,
+  .fs_special_write = grub_zfs_special_write,
+  .fs_special_close = grub_zfs_close,
   .next = 0
 };

diff --git a/grub-core/kern/file.c b/grub-core/kern/file.c
index 58454458c..ee67833a1 100644
--- a/grub-core/kern/file.c
+++ b/grub-core/kern/file.c
@@ -57,14 +57,37 @@ grub_file_get_device_name (const char *name)
   return 0;
 }

+static grub_file_t
+grub_apply_file_filters (grub_file_t file, enum grub_file_type type,
const char *name)
+{
+  grub_file_filter_id_t filter;
+  grub_file_t last_file = 0;
+
+  for (filter = 0; file && filter < ARRAY_SIZE (grub_file_filters);
+       filter++)
+    if (grub_file_filters[filter])
+      {
+    last_file = file;
+    file = grub_file_filters[filter] (file, type);
+    if (file && file != last_file)
+      {
+        file->name = grub_strdup (name);
+        grub_errno = GRUB_ERR_NONE;
+      }
+      }
+  if (!file)
+    grub_file_close (last_file);
+
+  return file;
+}
+
 grub_file_t
 grub_file_open (const char *name, enum grub_file_type type)
 {
   grub_device_t device = 0;
-  grub_file_t file = 0, last_file = 0;
+  grub_file_t file = 0;
   char *device_name;
   const char *file_name;
-  grub_file_filter_id_t filter;

   device_name = grub_file_get_device_name (name);
   if (grub_errno)
@@ -113,22 +136,7 @@ grub_file_open (const char *name, enum grub_file_type type)
   file->name = grub_strdup (name);
   grub_errno = GRUB_ERR_NONE;

-  for (filter = 0; file && filter < ARRAY_SIZE (grub_file_filters);
-       filter++)
-    if (grub_file_filters[filter])
-      {
-    last_file = file;
-    file = grub_file_filters[filter] (file, type);
-    if (file && file != last_file)
-      {
-        file->name = grub_strdup (name);
-        grub_errno = GRUB_ERR_NONE;
-      }
-      }
-  if (!file)
-    grub_file_close (last_file);
-
-  return file;
+  return grub_apply_file_filters(file, type, name);

  fail:
   if (device)
@@ -141,6 +149,27 @@ grub_file_open (const char *name, enum grub_file_type type)
   return 0;
 }

+grub_file_t
+grub_file_special_open (grub_fs_t fs, grub_device_t device, enum
grub_file_type type)
+{
+  grub_file_t file = 0;
+  file = (grub_file_t) grub_zalloc (sizeof (*file));
+  if (! file)
+    return 0;
+  file->device = device;
+  file->special = 1;
+
+  if ((fs->fs_special_open) (file) != GRUB_ERR_NONE) {
+    grub_free(file);
+    return 0;
+  }
+
+  file->fs = fs;
+  grub_errno = GRUB_ERR_NONE;
+
+  return grub_apply_file_filters(file, type, NULL);
+}
+
 grub_disk_read_hook_t grub_file_progress_hook;

 grub_ssize_t
@@ -177,7 +206,10 @@ grub_file_read (grub_file_t file, void *buf,
grub_size_t len)
       file->read_hook_data = file;
       file->progress_offset = file->offset;
     }
-  res = (file->fs->fs_read) (file, buf, len);
+  if (grub_file_special (file))
+    res = (file->fs->fs_special_read) (file, buf, len);
+  else
+    res = (file->fs->fs_read) (file, buf, len);
   file->read_hook = read_hook;
   file->read_hook_data = read_hook_data;
   if (res > 0)
@@ -189,7 +221,9 @@ grub_file_read (grub_file_t file, void *buf,
grub_size_t len)
 grub_err_t
 grub_file_close (grub_file_t file)
 {
-  if (file->fs->fs_close)
+  if (grub_file_special (file) && file->fs->fs_special_close)
+    (file->fs->fs_special_close) (file);
+  else if (file->fs->fs_close)
     (file->fs->fs_close) (file);

   if (file->device)
diff --git a/grub-core/lib/envblk.c b/grub-core/lib/envblk.c
index 230e0e9d9..1bd24ff56 100644
--- a/grub-core/lib/envblk.c
+++ b/grub-core/lib/envblk.c
@@ -30,7 +30,7 @@ grub_envblk_open (char *buf, grub_size_t size)

   if (size < sizeof (GRUB_ENVBLK_SIGNATURE)
       || grub_memcmp (buf, GRUB_ENVBLK_SIGNATURE,
-                      sizeof (GRUB_ENVBLK_SIGNATURE) - 1))
+                      sizeof (GRUB_ENVBLK_SIGNATURE) - 1) != 0)
     {
       grub_error (GRUB_ERR_BAD_FILE_TYPE, "invalid environment block");
       return 0;
diff --git a/include/grub/file.h b/include/grub/file.h
index 31567483c..3a9b19b94 100644
--- a/include/grub/file.h
+++ b/include/grub/file.h
@@ -170,6 +170,9 @@ struct grub_file

   /* Caller-specific data passed to the read hook.  */
   void *read_hook_data;
+
+  /* If the file is an FS's special file, which uses separate
functions for interaction. */
+  int special;
 };
 typedef struct grub_file *grub_file_t;

@@ -211,6 +214,7 @@ grub_ssize_t EXPORT_FUNC(grub_file_read)
(grub_file_t file, void *buf,
                       grub_size_t len);
 grub_off_t EXPORT_FUNC(grub_file_seek) (grub_file_t file, grub_off_t offset);
 grub_err_t EXPORT_FUNC(grub_file_close) (grub_file_t file);
+grub_file_t EXPORT_FUNC(grub_file_special_open) (grub_fs_t fs,
grub_device_t device, enum grub_file_type type);

 /* Return value of grub_file_size() in case file size is unknown. */
 #define GRUB_FILE_SIZE_UNKNOWN     0xffffffffffffffffULL
@@ -233,6 +237,12 @@ grub_file_seekable (const grub_file_t file)
   return !file->not_easily_seekable;
 }

+static inline int
+grub_file_special (const grub_file_t file)
+{
+  return file->special;
+}
+
 grub_file_t
 grub_file_offset_open (grub_file_t parent, enum grub_file_type type,
                grub_off_t start, grub_off_t size);
diff --git a/include/grub/fs.h b/include/grub/fs.h
index 302e48d4b..99a1bf71e 100644
--- a/include/grub/fs.h
+++ b/include/grub/fs.h
@@ -65,7 +65,7 @@ struct grub_fs
   grub_err_t (*fs_open) (struct grub_file *file, const char *name);

   /* Read LEN bytes data from FILE into BUF.  */
-  grub_ssize_t (*fs_read) (struct grub_file *file, char *buf, grub_size_t len);
+  grub_ssize_t (*fs_read) (struct grub_file *file, char *buf, grub_size_t len);

   /* Close the file FILE.  */
   grub_err_t (*fs_close) (struct grub_file *file);
@@ -96,6 +96,16 @@ struct grub_fs
   /* Whether blocklist installs have a chance to work.  */
   int blocklist_install;
 #endif
+
+  /* The special file functions are defined on filesystems that need to
+     handle grub-writable files in a special way. This is most commonly the
+     case for CoW filesystems like btrfs and ZFS.  The normal read and close
+     functions should detect that they are being called on a special file and
+     act appropriately.  */
+  grub_err_t (*fs_special_open) (struct grub_file *file);
+  grub_ssize_t (*fs_special_read) (struct grub_file *file, char *buf,
grub_size_t len);
+  grub_err_t (*fs_special_write) (struct grub_file *file, char *buf,
grub_size_t len);
+  grub_err_t (*fs_special_close) (struct grub_file *file);
 };
 typedef struct grub_fs *grub_fs_t;

diff --git a/include/grub/lib/envblk.h b/include/grub/lib/envblk.h
index c3e655921..45125626e 100644
--- a/include/grub/lib/envblk.h
+++ b/include/grub/lib/envblk.h
@@ -21,6 +21,8 @@

 #define GRUB_ENVBLK_SIGNATURE    "# GRUB Environment Block\n"
 #define GRUB_ENVBLK_DEFCFG    "grubenv"
+#define GRUB_ENVBLK_FRCBLK    "block"
+#define GRUB_ENVBLK_FRCFILE    "file"

 #ifndef ASM_FILE

diff --git a/include/grub/util/install.h b/include/grub/util/install.h
index 2631b1074..2ca349503 100644
--- a/include/grub/util/install.h
+++ b/include/grub/util/install.h
@@ -246,6 +246,9 @@ grub_install_get_blocklist (grub_device_t root_dev,
                           void *data),
                 void *hook_data);

+void
+grub_util_create_envblk_buffer (char *, size_t);
+
 void
 grub_util_create_envblk_file (const char *name);

diff --git a/include/grub/util/libzfs.h b/include/grub/util/libzfs.h
index a02caa335..b81859f2d 100644
--- a/include/grub/util/libzfs.h
+++ b/include/grub/util/libzfs.h
@@ -40,6 +40,11 @@ extern int zpool_get_physpath (zpool_handle_t *,
const char *);

 extern nvlist_t *zpool_get_config (zpool_handle_t *, nvlist_t **);

+extern libzfs_handle_t *zpool_get_handle(zpool_handle_t *);
+
+extern int zpool_set_bootenv(zpool_handle_t *, const char *);
+extern int zpool_get_bootenv(zpool_handle_t *, char *, size_t, off_t);
+
 #endif /* ! HAVE_LIBZFS_H */

 libzfs_handle_t *grub_get_libzfs_handle (void);
diff --git a/include/grub/zfs/vdev_impl.h b/include/grub/zfs/vdev_impl.h
index 9b5f0a7a8..48ec59003 100644
--- a/include/grub/zfs/vdev_impl.h
+++ b/include/grub/zfs/vdev_impl.h
@@ -23,34 +23,33 @@
 #ifndef _SYS_VDEV_IMPL_H
 #define    _SYS_VDEV_IMPL_H

-#define    VDEV_SKIP_SIZE        (8 << 10)
-#define    VDEV_BOOT_HEADER_SIZE    (8 << 10)
+#define    VDEV_PAD_SIZE        (8 << 10)
 #define    VDEV_PHYS_SIZE        (112 << 10)
 #define    VDEV_UBERBLOCK_RING    (128 << 10)

-/* ZFS boot block */
-#define    VDEV_BOOT_MAGIC        0x2f5b007b10cULL
-#define    VDEV_BOOT_VERSION    1        /* version number    */
-
-typedef struct vdev_boot_header {
-    grub_uint64_t    vb_magic;        /* VDEV_BOOT_MAGIC    */
-    grub_uint64_t    vb_version;        /* VDEV_BOOT_VERSION    */
-    grub_uint64_t    vb_offset;        /* start offset    (bytes) */
-    grub_uint64_t    vb_size;        /* size (bytes)        */
-    char        vb_pad[VDEV_BOOT_HEADER_SIZE - 4 * sizeof (grub_uint64_t)];
-} vdev_boot_header_t;
-
 typedef struct vdev_phys {
     char        vp_nvlist[VDEV_PHYS_SIZE - sizeof (zio_eck_t)];
     zio_eck_t    vp_zbt;
 } vdev_phys_t;

+typedef enum vbe_vers {
+    VB_RAW,
+    VB_NVLIST
+} vb_evers_t;
+
+typedef struct vdev_boot_envblock {
+    grub_uint64_t    vbe_version;
+    char        vbe_bootenv[VDEV_PAD_SIZE - sizeof (grub_uint64_t) -
+            sizeof (zio_eck_t)];
+    zio_eck_t    vbe_zbt;
+} vdev_boot_envblock_t;
+
 typedef struct vdev_label {
-    char        vl_pad[VDEV_SKIP_SIZE];            /*   8K    */
-    vdev_boot_header_t vl_boot_header;            /*   8K    */
+    char        vl_pad1[VDEV_PAD_SIZE];            /*  8K */
+    vdev_boot_envblock_t    vl_be;                /*  8K */
     vdev_phys_t    vl_vdev_phys;                /* 112K    */
     char        vl_uberblock[VDEV_UBERBLOCK_RING];    /* 128K    */
-} vdev_label_t;                            /* 256K total */
+} vdev_label_t;                        /* 256K total */

 /*
  * Size and offset of embedded boot loader region on each label.
diff --git a/util/editenv.c b/util/editenv.c
index 81f68bd10..45aeba259 100644
--- a/util/editenv.c
+++ b/util/editenv.c
@@ -32,13 +32,29 @@
 #define DEFAULT_ENVBLK_SIZE    1024
 #define GRUB_ENVBLK_MESSAGE    "# WARNING: Do not edit this file by
tools other than "PACKAGE"-editenv!!!\n"

+void
+grub_util_create_envblk_buffer (char *buf, size_t size)
+{
+  if (size < DEFAULT_ENVBLK_SIZE)
+    grub_util_error (_("Envblock buffer too small"));
+  char *pbuf;
+  pbuf = buf;
+  memcpy (pbuf, GRUB_ENVBLK_SIGNATURE, sizeof (GRUB_ENVBLK_SIGNATURE) - 1);
+  pbuf += sizeof (GRUB_ENVBLK_SIGNATURE) - 1;
+  memcpy (pbuf, GRUB_ENVBLK_MESSAGE, sizeof (GRUB_ENVBLK_MESSAGE) - 1);
+  pbuf += sizeof (GRUB_ENVBLK_MESSAGE) - 1;
+  memset (pbuf , '#',
+          size - sizeof (GRUB_ENVBLK_SIGNATURE) - sizeof
(GRUB_ENVBLK_MESSAGE) + 2);
+}
+
 void
 grub_util_create_envblk_file (const char *name)
 {
   FILE *fp;
-  char *buf, *pbuf, *namenew;
+  char *buf, *namenew;

   buf = xmalloc (DEFAULT_ENVBLK_SIZE);
+  grub_util_create_envblk_buffer(buf, DEFAULT_ENVBLK_SIZE);

   namenew = xasprintf ("%s.new", name);
   fp = grub_util_fopen (namenew, "wb");
@@ -46,14 +62,6 @@ grub_util_create_envblk_file (const char *name)
     grub_util_error (_("cannot open `%s': %s"), namenew,
              strerror (errno));

-  pbuf = buf;
-  memcpy (pbuf, GRUB_ENVBLK_SIGNATURE, sizeof (GRUB_ENVBLK_SIGNATURE) - 1);
-  pbuf += sizeof (GRUB_ENVBLK_SIGNATURE) - 1;
-  memcpy (pbuf, GRUB_ENVBLK_MESSAGE, sizeof (GRUB_ENVBLK_MESSAGE) - 1);
-  pbuf += sizeof (GRUB_ENVBLK_MESSAGE) - 1;
-  memset (pbuf , '#',
-          DEFAULT_ENVBLK_SIZE - sizeof (GRUB_ENVBLK_SIGNATURE) -
sizeof (GRUB_ENVBLK_MESSAGE) + 2);
-
   if (fwrite (buf, 1, DEFAULT_ENVBLK_SIZE, fp) != DEFAULT_ENVBLK_SIZE)
     grub_util_error (_("cannot write to `%s': %s"), namenew,
              strerror (errno));
diff --git a/util/grub-editenv.c b/util/grub-editenv.c
index f3662c95b..f7f6fde15 100644
--- a/util/grub-editenv.c
+++ b/util/grub-editenv.c
@@ -24,7 +24,12 @@
 #include <grub/lib/envblk.h>
 #include <grub/i18n.h>
 #include <grub/emu/hostfile.h>
+#include <grub/emu/hostdisk.h>
 #include <grub/util/install.h>
+#include <grub/util/libzfs.h>
+#include <grub/emu/getroot.h>
+#include <grub/fs.h>
+#include <grub/crypto.h>

 #include <stdio.h>
 #include <unistd.h>
@@ -36,7 +41,6 @@
 #pragma GCC diagnostic error "-Wmissing-prototypes"
 #pragma GCC diagnostic error "-Wmissing-declarations"

-
 #include "progname.h"

 #define DEFAULT_ENVBLK_PATH DEFAULT_DIRECTORY "/" GRUB_ENVBLK_DEFCFG
@@ -120,6 +124,68 @@ block, use `rm %s'."),
   NULL, help_filter, NULL
 };

+struct fs_envblk_spec {
+  const char *fs_name;
+  int (*fs_read) (void *, char *, size_t, off_t);
+  int (*fs_write) (void *, const char *);
+  void *(*fs_init) (grub_device_t);
+  void (*fs_fini) (void *);
+};
+
+struct fs_envblk {
+  struct fs_envblk_spec *spec;
+  grub_fs_t fs;
+  void *data;
+};
+
+typedef struct fs_envblk_spec fs_envblk_spec_t;
+typedef struct fs_envblk fs_envblk_t;
+
+fs_envblk_t *fs_envblk = NULL;
+
+#if defined(HAVE_LIBZFS) && defined(HAVE_LIBNVPAIR)
+static void *
+grub_zfs_init (grub_device_t dev)
+{
+  libzfs_handle_t *g_zfs = libzfs_init();
+  int err;
+  char *name;
+  zpool_handle_t *zhp;
+
+  if (g_zfs == NULL)
+    return NULL;
+
+  err = fs_envblk->fs->fs_label(dev, &name);
+  if (err != GRUB_ERR_NONE) {
+    libzfs_fini(g_zfs);
+    return NULL;
+  }
+  zhp = zpool_open(g_zfs, name);
+  if (zhp == NULL)
+    {
+      libzfs_fini(g_zfs);
+      return NULL;
+    }
+  return zhp;
+}
+
+static void
+grub_zfs_fini (void *arg)
+{
+  zpool_handle_t *zhp = arg;
+  libzfs_handle_t *g_zfs = zpool_get_handle(zhp);
+  zpool_close(zhp);
+  libzfs_fini(g_zfs);
+}
+#endif
+
+fs_envblk_spec_t fs_envblk_table[] = {
+#if defined(HAVE_LIBZFS) && defined(HAVE_LIBNVPAIR)
+  { "zfs",  zpool_get_bootenv, zpool_set_bootenv, grub_zfs_init,
grub_zfs_fini},
+#endif
+  { NULL, NULL, NULL, NULL, NULL }
+};
+
 static grub_envblk_t
 open_envblk_file (const char *name)
 {
@@ -164,6 +230,51 @@ open_envblk_file (const char *name)
   return envblk;
 }

+static grub_envblk_t
+open_envblk (const char *name)
+{
+  char *buf = NULL;
+  off_t off = 0;
+  size_t size = 1024;
+  grub_envblk_t envblk;
+
+  if (fs_envblk == NULL)
+    return open_envblk_file(name);
+
+  while (1)
+    {
+      int res;
+      buf = xrealloc(buf, size);
+      res = fs_envblk->spec->fs_read(fs_envblk->data, buf + off, size, off);
+      if (res < 0)
+    {
+      grub_util_error (_("cannot read envblock: %s"), strerror (errno));
+      free(buf);
+      return NULL;
+    }
+      if (res < size)
+    {
+      envblk = grub_envblk_open (buf, res + off);
+      if (! envblk)
+        grub_util_error ("%s", _("invalid environment block"));
+      return envblk;
+    }
+      off += size;
+      size *= 2;
+    }
+}
+
+static void
+close_envblk (grub_envblk_t envblk)
+{
+  grub_envblk_close (envblk);
+  if (fs_envblk != NULL)
+    {
+      fs_envblk->spec->fs_fini (fs_envblk->data);
+      fs_envblk->data = NULL;
+    }
+}
+
 static int
 print_var (const char *varname, const char *value,
            void *hook_data __attribute__ ((unused)))
@@ -177,13 +288,13 @@ list_variables (const char *name)
 {
   grub_envblk_t envblk;

-  envblk = open_envblk_file (name);
+  envblk = open_envblk (name);
   grub_envblk_iterate (envblk, NULL, print_var);
-  grub_envblk_close (envblk);
+  close_envblk (envblk);
 }

 static void
-write_envblk (const char *name, grub_envblk_t envblk)
+write_envblk_file (const char *name, grub_envblk_t envblk)
 {
   FILE *fp;

@@ -202,12 +313,37 @@ write_envblk (const char *name, grub_envblk_t envblk)
   fclose (fp);
 }

+static void
+write_envblk (const char *name, grub_envblk_t envblk)
+{
+  if (fs_envblk == NULL)
+    return write_envblk_file(name, envblk);
+
+  if (fs_envblk->spec->fs_write (fs_envblk->data, grub_envblk_buffer
(envblk)) != 0)
+    grub_util_error (_("cannot write to envblock: %s"), strerror (errno));
+}
+
+static void
+create_envblk (const char *name)
+{
+  char *buf;
+  grub_envblk_t envblk;
+  if (fs_envblk == NULL)
+    grub_util_create_envblk_file (name);
+  buf = xmalloc (1024);
+  grub_util_create_envblk_buffer(buf, 1024);
+
+  envblk = grub_envblk_open (buf, 1024);
+  write_envblk (name, envblk);
+  close_envblk (envblk);
+}
+
 static void
 set_variables (const char *name, int argc, char *argv[])
 {
   grub_envblk_t envblk;

-  envblk = open_envblk_file (name);
+  envblk = open_envblk (name);
   while (argc)
     {
       char *p;
@@ -226,7 +362,7 @@ set_variables (const char *name, int argc, char *argv[])
     }

   write_envblk (name, envblk);
-  grub_envblk_close (envblk);
+  close_envblk (envblk);
 }

 static void
@@ -234,7 +370,7 @@ unset_variables (const char *name, int argc, char *argv[])
 {
   grub_envblk_t envblk;

-  envblk = open_envblk_file (name);
+  envblk = open_envblk (name);
   while (argc)
     {
       grub_envblk_delete (envblk, argv[0]);
@@ -244,7 +380,117 @@ unset_variables (const char *name, int argc, char *argv[])
     }

   write_envblk (name, envblk);
-  grub_envblk_close (envblk);
+  close_envblk (envblk);
+}
+
+int have_abstraction = 0;
+static void
+probe_abstraction (grub_disk_t disk)
+{
+  if (disk->partition == NULL)
+    grub_util_info ("no partition map found for %s", disk->name);
+
+  if (disk->dev->id == GRUB_DISK_DEVICE_DISKFILTER_ID ||
+      disk->dev->id == GRUB_DISK_DEVICE_CRYPTODISK_ID)
+    {
+      have_abstraction = 1;
+    }
+ }
+
+static fs_envblk_t *
+probe_fs_envblk (fs_envblk_spec_t *spec)
+{
+  char **grub_devices;
+  char **curdev, **curdrive;
+  size_t ndev = 0;
+  char **grub_drives;
+  grub_device_t grub_dev = NULL;
+  grub_fs_t grub_fs;
+  const char *fs_envblk_device;
+
+#ifdef __s390x__
+  return NULL;
+#endif
+
+  grub_util_biosdisk_init (DEFAULT_DEVICE_MAP);
+  grub_init_all ();
+  grub_gcry_init_all ();
+
+  grub_lvm_fini ();
+  grub_mdraid09_fini ();
+  grub_mdraid1x_fini ();
+  grub_diskfilter_fini ();
+  grub_diskfilter_init ();
+  grub_mdraid09_init ();
+  grub_mdraid1x_init ();
+  grub_lvm_init ();
+
+  grub_devices = grub_guess_root_devices (DEFAULT_DIRECTORY);
+
+  if (!grub_devices || !grub_devices[0])
+    grub_util_error (_("cannot find a device for %s (is /dev
mounted?)"), DEFAULT_DIRECTORY);
+
+  fs_envblk_device = grub_devices[0];
+
+  for (curdev = grub_devices; *curdev; curdev++)
+    {
+      grub_util_pull_device (*curdev);
+      ndev++;
+    }
+
+  grub_drives = xmalloc (sizeof (grub_drives[0]) * (ndev + 1));
+
+  for (curdev = grub_devices, curdrive = grub_drives; *curdev; curdev++,
+       curdrive++)
+    {
+      *curdrive = grub_util_get_grub_dev (*curdev);
+      if (! *curdrive)
+    grub_util_error (_("cannot find a GRUB drive for %s.  Check your
device.map"),
+             *curdev);
+    }
+  *curdrive = 0;
+
+  grub_dev = grub_device_open (grub_drives[0]);
+
+  grub_fs = grub_fs_probe (grub_dev);
+
+  if (grub_dev->disk)
+    {
+     probe_abstraction (grub_dev->disk);
+    }
+  for (curdrive = grub_drives + 1; *curdrive; curdrive++)
+    {
+      grub_device_t dev = grub_device_open (*curdrive);
+      if (!dev)
+    continue;
+      if (dev->disk)
+    probe_abstraction (dev->disk);
+      grub_device_close (dev);
+    }
+
+  free (grub_drives);
+  grub_gcry_fini_all ();
+  grub_fini_all ();
+  grub_util_biosdisk_fini ();
+
+  fs_envblk_spec_t *p;
+
+  for (p = spec; p->fs_name; p++)
+    {
+      if (strcmp (grub_fs->name, p->fs_name) == 0 && !have_abstraction)
+    {
+      grub_util_info ("Detected envblock support in %s, leveraging",
grub_fs->name);
+      fs_envblk = xmalloc (sizeof (fs_envblk_t));
+      fs_envblk->spec = p;
+      fs_envblk->fs = grub_fs;
+      fs_envblk->data = p->fs_init (grub_dev);
+      grub_device_close (grub_dev);
+      return fs_envblk;
+    }
+    }
+
+  grub_device_close (grub_dev);
+  return NULL;
 }

 int
@@ -278,8 +524,11 @@ main (int argc, char *argv[])
       command  = argv[curindex++];
     }

+  if (strcmp (filename, DEFAULT_ENVBLK_PATH) == 0)
+    fs_envblk = probe_fs_envblk (fs_envblk_table);
+
   if (strcmp (command, "create") == 0)
-    grub_util_create_envblk_file (filename);
+    create_envblk (filename);
   else if (strcmp (command, "list") == 0)
     list_variables (filename);
   else if (strcmp (command, "set") == 0)


-- 
Paul Dagnelie

