Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UjJ70-0002Vt-1T
	for mharc-grub-devel@gnu.org; Sun, 02 Jun 2013 20:59:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54599)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <piotras@gmail.com>) id 1UjJ6w-0002Ve-PH
	for grub-devel@gnu.org; Sun, 02 Jun 2013 20:59:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <piotras@gmail.com>) id 1UjJ6v-0007ks-4c
	for grub-devel@gnu.org; Sun, 02 Jun 2013 20:58:58 -0400
Received: from mail-ie0-x22a.google.com ([2607:f8b0:4001:c03::22a]:52816)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <piotras@gmail.com>) id 1UjJ6u-0007kZ-T4
	for grub-devel@gnu.org; Sun, 02 Jun 2013 20:58:57 -0400
Received: by mail-ie0-f170.google.com with SMTP id e14so9084798iej.1
	for <grub-devel@gnu.org>; Sun, 02 Jun 2013 17:58:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=2aJFWLXVNA3iac2rGLF1M0YXY7sZUXt2dtb4IBBN6yg=;
	b=wX/Lq88U82A+POyc1Lhpl3T/L0dGRfJ5DmmJ36r9JZWF0ftYIAG4UG019hcTreINlh
	DUdv+cEVCVlTfja1VLRbtZwUJNU4kig5SdBtrLYDBbWc82bPooU+H9O0+w/dfT2+QRwo
	jD2AsE7KTeprqP9ks8yS0f1cSgqGJlJNk0PU7cjS3rWTwdaBycfK7K6v5L2Z+wKeuEcp
	Bg8jA+JyZa+4hl34Z1BP1fFYfatKX+N83LNCewEHVOGkR4i0C0mLlr1JFW5zrhWs3nss
	2d2yx6ybGFCOnghpqEUotgpip9eu+ZioNmie+EWtR0UoOgpyBQbXeEgWJ4cMFJgurJrv
	GSHw==
MIME-Version: 1.0
X-Received: by 10.50.136.168 with SMTP id qb8mr6575630igb.5.1370221135685;
	Sun, 02 Jun 2013 17:58:55 -0700 (PDT)
Received: by 10.64.148.8 with HTTP; Sun, 2 Jun 2013 17:58:55 -0700 (PDT)
Date: Mon, 3 Jun 2013 01:58:55 +0100
Message-ID: <CAFzhf4pWu1Pbz7hYT7vXcCKZemjC8p-rMFgkiBRygm8VSQ0G1A@mail.gmail.com>
Subject: [RFC] Dedicated LVM volume as alternative to embedding
From: Piotras <piotras@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::22a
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
X-List-Received-Date: Mon, 03 Jun 2013 00:59:00 -0000

Hi,

Attached patch allows for using alternative disk area when usual embedding
is not possible. It helps for case where LVM is used on boot disk and user
can create new volume for exclusive use by GRUB.

I currently require for the volume to use contiguous sectors on single disk
(boot disk). Name of the volume is passed with additional parameter for
grub-setup:
> grub-bios-setup --dedicated-loader-volume=lvm/myVG-myLoaderLV --skip-fs-probe ... /dev/sda
Parameter "--skip-fs-probe" is required for current version of the patch.

The implementation is inspired by existing function grub_util_ldm_embed in
grub-core/disk/ldm.c (notice that this function is not working in current
form).

It should be possible to generalize my patch to cover both LVM and LDM with
common function, but I didn't test it. It may also be extend for using with
traditional partition tables (where use can create new partition for
exclusing use by GRUB).

I'd like to check if this feature can be added to official GRUB and what
changes would be required for the attached patch to be merged.


Best regards,

Piotr Krysiuk


---
 grub-core/disk/lvm.c        |   75 ++++++++++++++++++++++++++++++++++++++++++-
 include/grub/emu/hostdisk.h |    7 ++++
 util/grub-setup.c           |   24 +++++++++++---
 3 files changed, 100 insertions(+), 6 deletions(-)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 508e94a..8b7ff44 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -746,7 +746,80 @@ grub_lvm_detect (grub_disk_t disk,
   return NULL;
 }

-
+#ifdef GRUB_UTIL
+
+grub_err_t
+grub_util_lvm_embed (struct grub_disk *disk,
+                     const char *loader_lv_name,
+                     unsigned int *nsectors,
+                     unsigned int max_nsectors,
+                     grub_embed_type_t embed_type,
+                     grub_disk_addr_t **sectors)
+{
+  grub_disk_t loader_disk;
+  struct grub_diskfilter_lv *loader_lv;
+  unsigned i;
+
+  if (embed_type != GRUB_EMBED_PCBIOS)
+    return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
+                       "LVM curently supports only PC-BIOS embedding");
+
+  loader_disk = grub_disk_open (loader_lv_name);
+  if (! loader_disk)
+    grub_util_error ("%s", grub_errmsg);
+
+  if (loader_disk->dev->id != GRUB_DISK_DEVICE_DISKFILTER_ID)
+    goto unable_to_embed;
+
+  loader_lv = loader_disk->data;
+
+  if (loader_lv->size > (1U << 15))
+    return grub_error (GRUB_ERR_OUT_OF_RANGE,
+                       N_("your dedicated loader volume is larger
then 16MBytes;"
+                          " grub won't use it to prevent
unintentional corruption"
+                          " of user data"));
+
+  if (!loader_lv->visible || !loader_lv->fullname)
+    goto unable_to_embed;
+
+  if (loader_lv->segment_count != 1)
+    goto unable_to_embed;
+
+  if (loader_lv->segments->type != GRUB_DISKFILTER_STRIPED
+      || loader_lv->segments->node_count != 1
+      || loader_lv->segments->start_extent != 0)
+    goto unable_to_embed;
+
+  if (disk->partition
+      || grub_strcmp (loader_lv->segments->nodes->pv->disk->name, disk->name))
+    goto unable_to_embed;
+
+  if (loader_lv->size < *nsectors)
+    return grub_error (GRUB_ERR_OUT_OF_RANGE,
+                       N_("your dedicated loader volume is too small;"
+                          " grub can't use it"));
+  *nsectors = loader_lv->size;
+  if (*nsectors > max_nsectors)
+    *nsectors = max_nsectors;
+  *sectors = grub_malloc (*nsectors * sizeof (**sectors));
+  if (!*sectors)
+    return grub_errno;
+  for (i = 0; i < *nsectors; i++)
+    (*sectors)[i] = (loader_lv->segments->nodes->start
+                     + loader_lv->segments->nodes->pv->start_sector
+                     + i);
+
+  grub_disk_close (loader_disk);
+  return GRUB_ERR_NONE;
+
+ unable_to_embed:
+
+  return grub_error (GRUB_ERR_FILE_NOT_FOUND,
+                     N_("your dedicated loader volume is invalid;"
+                        " grub can't use it"));
+}
+
+#endif

 static struct grub_diskfilter grub_lvm_dev = {
   .name = "lvm",
diff --git a/include/grub/emu/hostdisk.h b/include/grub/emu/hostdisk.h
index 058973b..af59b9e 100644
--- a/include/grub/emu/hostdisk.h
+++ b/include/grub/emu/hostdisk.h
@@ -51,6 +51,13 @@ grub_util_ldm_embed (struct grub_disk *disk,
unsigned int *nsectors,
      unsigned int max_nsectors,
      grub_embed_type_t embed_type,
      grub_disk_addr_t **sectors);
+grub_err_t
+grub_util_lvm_embed (struct grub_disk *disk,
+                     const char *loader_lv_name,
+                     unsigned int *nsectors,
+                     unsigned int max_nsectors,
+                     grub_embed_type_t embed_type,
+                     grub_disk_addr_t **sectors);
 #endif
 grub_disk_addr_t
 grub_hostdisk_find_partition_start (const char *dev);
diff --git a/util/grub-setup.c b/util/grub-setup.c
index 27a815f..b95d05b 100644
--- a/util/grub-setup.c
+++ b/util/grub-setup.c
@@ -85,6 +85,7 @@

 #define DEFAULT_BOOT_FILE "boot.img"
 #define DEFAULT_CORE_FILE "core.img"
+#define OPT_LOADER_VOLUME       -3

 #ifdef GRUB_SETUP_SPARC64
 #define grub_target_to_host16(x) grub_be_to_cpu16(x)
@@ -243,7 +244,7 @@ identify_partmap (grub_disk_t disk __attribute__ ((unused)),
 static void
 setup (const char *dir,
        const char *boot_file, const char *core_file,
-       const char *dest, int force,
+       const char *dest, const char *loader_volume, int force,
        int fs_probe, int allow_floppy)
 {
   char *boot_path, *core_path, *core_path_dev, *core_path_dev_full;
@@ -459,12 +460,12 @@ setup (const char *dir,

     free (tmp_img);

-    if (! ctx.dest_partmap && ! fs && !is_ldm)
+    if (! ctx.dest_partmap && ! fs && !is_ldm && !loader_volume)
       {
  grub_util_warn ("%s", _("Attempting to install GRUB to a
partitionless disk or to a partition.  This is a BAD idea."));
  goto unable_to_embed;
       }
-    if (ctx.multiple_partmaps || (ctx.dest_partmap && fs) || (is_ldm && fs))
+    if (ctx.multiple_partmaps || (ctx.dest_partmap && fs) || (is_ldm
&& fs) || (loader_volume && fs))
       {
  grub_util_warn ("%s", _("Attempting to install GRUB to a disk with
multiple partition labels.  This is not supported yet."));
  goto unable_to_embed;
@@ -492,7 +493,10 @@ setup (const char *dir,
       maxsec = ((0x78000 - GRUB_KERNEL_I386_PC_LINK_ADDR)
  >> GRUB_DISK_SECTOR_BITS);

-    if (is_ldm)
+    if (loader_volume)
+      err = grub_util_lvm_embed (dest_dev->disk, loader_volume, &nsec, maxsec,
+ GRUB_EMBED_PCBIOS, &sectors);
+    else if (is_ldm)
       err = grub_util_ldm_embed (dest_dev->disk, &nsec, maxsec,
  GRUB_EMBED_PCBIOS, &sectors);
     else if (ctx.dest_partmap)
@@ -983,6 +987,8 @@ static struct argp_option options[] = {
    N_("use GRUB files in the directory DIR [default=%s]"), 0},
   {"device-map",  'm', N_("FILE"), 0,
    N_("use FILE as the device map [default=%s]"), 0},
+  {"dedicated-loader-volume", OPT_LOADER_VOLUME, N_("VOLUME"), 0,
+   N_("allocate VOLUME for exclusive use by GRUB. Existing data on
VOLUME will be overwritten!"), 0},
   {"force",       'f', 0,      0,
    N_("install even if problems are detected"), 0},
   {"skip-fs-probe",'s',0,      0,
@@ -1024,6 +1030,7 @@ struct arguments
   char *core_file;
   char *dir;
   char *dev_map;
+  char *loader_volume;
   int  force;
   int  fs_probe;
   int allow_floppy;
@@ -1071,6 +1078,13 @@ argp_parser (int key, char *arg, struct
argp_state *state)
         arguments->dev_map = xstrdup (arg);
         break;

+      case OPT_LOADER_VOLUME:
+        if (arguments->loader_volume)
+          free (arguments->loader_volume);
+
+        arguments->loader_volume = xstrdup (arg);
+        break;
+
       case 'f':
         arguments->force = 1;
         break;
@@ -1203,7 +1217,7 @@ main (int argc, char *argv[])
   setup (arguments.dir ? : DEFAULT_DIRECTORY,
  arguments.boot_file ? : DEFAULT_BOOT_FILE,
  arguments.core_file ? : DEFAULT_CORE_FILE,
- dest_dev, arguments.force,
+ dest_dev, arguments.loader_volume, arguments.force,
  arguments.fs_probe, arguments.allow_floppy);

   /* Free resources.  */
--
1.7.9.5

