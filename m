Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ESwmU-0007Ro-Ex
	for mharc-grub-devel@gnu.org; Fri, 21 Oct 2005 09:17:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ESwmR-0007Qz-JS
	for grub-devel@gnu.org; Fri, 21 Oct 2005 09:17:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ESwmP-0007QD-Ey
	for grub-devel@gnu.org; Fri, 21 Oct 2005 09:17:54 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ESwmO-0007Q3-UQ
	for grub-devel@gnu.org; Fri, 21 Oct 2005 09:17:53 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1ESwmO-0000vY-3c
	for grub-devel@gnu.org; Fri, 21 Oct 2005 09:17:52 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j9LDHici019293
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 21 Oct 2005 14:17:48 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1ESwmF-0000Iy-Gv
	for grub-devel@gnu.org; Fri, 21 Oct 2005 14:17:43 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Fri, 21 Oct 2005 14:17:43 +0100 (BST)
To: grub-devel@gnu.org
Date: Fri, 21 Oct 2005 14:17:40 +0100
User-Agent: KMail/1.8.2
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart3427713.gjZkTu44Ix";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200510211417.41141.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: [patch] 64 bit disk address support (= 8192EiB disks)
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
X-List-Received-Date: Fri, 21 Oct 2005 13:17:56 -0000

--nextPart3427713.gjZkTu44Ix
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline


Only 16EiB on RISC OS, openfirmware and grub-emu.=20

The Linux block device code in util/biosdisk.c still needs fixing or removi=
ng.=20
I am working on a rewrite of the i386 boot sector code which supports 64bit=
=20
disk addresses and understands partition tables (PC and GPT) and some=20
filesystems (maybe only FAT).

RISC OS changes are at:
http://www.majoroak.f2s.com/tim/grub/patches/grub2-patch15.diff.gz

Other changes below and at:
http://www.majoroak.f2s.com/tim/grub/patches/grub2-patch14.diff.gz


2005-10-20  Timothy Baldwin  <T.E.Baldwin99@members.leeds.ac.uk>

        Use 64bit disk addresses.

	* disk/i386/pc/biosdisk.c: Include limits.h.
	(grub_biosdisk_rw): Use grub_lba_t for sector parameter.
	Truncate sector to 32 bits for CHS calculation.
	(grub_biosdisk_read): Use grub_lba_t for sector parameter.
	Avoid 64 bit division calculating len to 100 if
	sector >=3D 0x100000000.
	(grub_biosdisk_write): Likewise.

	* disk/ieee1275/ofdisk.c (grub_ofdisk_read): Use
	grub_lba_t for disk addresses.
	(grub_ofdisk_write): Likewise.

	* disk/loopback.c (grub_loopback_read): Likewise.
	(grub_loopback_write): Likewise.

	* include/grub/partition.h (struct grub_partition): Likewise.
	(grub_partition_get_start): Likewise.
	(grub_partition_get_len): Likewise.

	* include/grub/disk.h (struct grub_disk_dev): Likewise.
	(struct grub_disk): Likewise.
	(grub_disk_read): Likewise.
	(grub_disk_write): Likewise.

	* include/grub/file.h (struct grub_file): Likewise.

	* kern/disk.c (struct grub_disk_cache): Likewise.
	(grub_disk_cache_invalidate): Likewise.
	(grub_disk_cache_fetch): Likewise.
	(grub_disk_cache_unlock): Likewise.
	(grub_disk_cache_store): Likewise.
	(grub_disk_check_range): Likewise.
	(grub_disk_read): Likewise.
	(grub_disk_write): Likewise.

	* util/i386/pc/biosdisk.c (open_device): Likewise.
	(grub_util_biosdisk_read): Likewise.
	(grub_util_biosdisk_write): Likewise.

	* util/i386/pc/grub-setup.c (save_first_sector): Use
	grub_lba_t for sector parameter.  Error if disk address
	above or equal to 0x100000000.
	(save_blocklists): Likewise, and cast disk addresses
	to unsigned for display.

	* fs/affs.c (grub_affs_read_file): Use grub_lba_t
	for disk address parameter of hook function.
	* fs/ext2.c (grub_ext2_read_file): Likewise.
	* fs/fat.c (grub_fat_read_file): Likewise.
	* fs/fshelp.c (grub_fshelp_read_file): Likewise.
	* fs/hfs.c (grub_hfs_read_file): Likewise.
	* fs/jfs.c (grub_jfs_read_file): Likewise.
	* fs/minux.c (grub_minux_read_file): Likewise.
	* fs/sfs.c (grub_sfs_read_file): Likewise.
	* fs/ufs.c (grub_ufs_read_file): Likewise.
	* fs/xfs.c (grub_xfs_read_file): Likewise.
	* include/grub/fshelp.h (grub_fshelp_read_file): Likewise.

	* partmap/amiga.c (amiga_partition_map_iterate): Use 64 bit
	arithmetic to calculate disk addresses.
	* partmap/sun.c (sun_partition_map_iterate): Likewise.
	* partmap/acorn.c (acorn_partition_map_iterate): Likewise.
	(acorn_partition_map_probe): Likewise.

	* partmap/pc.c (pc_partition_map_iterate): Cast disk addresses
	to unsigned for display.

	* include/grub/types.h (grub_lba_t): New typedef.

diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/disk/i386/pc/biosdisk.c grub2-arm/disk/i386/pc=
/biosdisk.c
=2D-- grub2-submitted/disk/i386/pc/biosdisk.c	2005-03-02 19:20:35.000000000=
 +0000
+++ grub2-arm/disk/i386/pc/biosdisk.c	2005-10-20 22:21:20.000000000 +0100
@@ -25,6 +25,7 @@
 #include <grub/misc.h>
 #include <grub/err.h>
 #include <grub/term.h>
+#include <limits.h>
=20
 /* Drive Parameters.  */
 struct grub_biosdisk_drp
@@ -162,9 +163,8 @@ grub_biosdisk_open (const char *name, gr
 	    {
 	      data->flags =3D GRUB_BIOSDISK_FLAG_LBA;
=20
=2D	      /* FIXME: 2TB limit.  */
 	      if (drp->total_sectors)
=2D		total_sectors =3D drp->total_sectors & ~0L;
+		total_sectors =3D drp->total_sectors;
 	      else
                 /* Some buggy BIOSes doesn't return the total sectors
                    correctly but returns zero. So if it is zero, compute
@@ -204,7 +204,7 @@ grub_biosdisk_close (grub_disk_t disk)
=20
 static grub_err_t
 grub_biosdisk_rw (int cmd, grub_disk_t disk,
=2D		  unsigned long sector, unsigned long size,
+		  grub_lba_t sector, unsigned long size,
 		  unsigned segment)
 {
   struct grub_biosdisk_data *data =3D disk->data;
@@ -234,13 +234,14 @@ grub_biosdisk_rw (int cmd, grub_disk_t d
     {
       unsigned coff, hoff, soff;
       unsigned head;
+      unsigned sector32 =3D sector;
      =20
=2D      soff =3D sector % data->sectors + 1;
=2D      head =3D sector / data->sectors;
+      soff =3D sector32 % data->sectors + 1;
+      head =3D sector32 / data->sectors;
       hoff =3D head % data->heads;
       coff =3D head / data->heads;
=20
=2D      if (coff >=3D data->cylinders)
+      if (sector > UINT_MAX || coff >=3D data->cylinders)
 	return grub_error (GRUB_ERR_OUT_OF_RANGE, "out of disk");
=20
       if (grub_biosdisk_rw_standard (cmd + 0x02, data->drive,
@@ -260,7 +261,7 @@ grub_biosdisk_rw (int cmd, grub_disk_t d
 }
=20
 static grub_err_t
=2Dgrub_biosdisk_read (grub_disk_t disk, unsigned long sector,
+grub_biosdisk_read (grub_disk_t disk, grub_lba_t sector,
 		    unsigned long size, char *buf)
 {
   struct grub_biosdisk_data *data =3D disk->data;
@@ -269,7 +270,11 @@ grub_biosdisk_read (grub_disk_t disk, un
     {
       unsigned long len;
=20
=2D      len =3D data->sectors - (sector % data->sectors);
+      if (sector > UINT_MAX)
+	len =3D 100;
+      else
+	len =3D data->sectors - ((grub_uint32_t)sector % data->sectors);
+
       if (len > size)
 	len =3D size;
=20
@@ -288,7 +293,7 @@ grub_biosdisk_read (grub_disk_t disk, un
 }
=20
 static grub_err_t
=2Dgrub_biosdisk_write (grub_disk_t disk, unsigned long sector,
+grub_biosdisk_write (grub_disk_t disk, grub_lba_t sector,
 		     unsigned long size, const char *buf)
 {
   struct grub_biosdisk_data *data =3D disk->data;
@@ -297,7 +302,11 @@ grub_biosdisk_write (grub_disk_t disk, u
     {
       unsigned long len;
=20
=2D      len =3D data->sectors - (sector % data->sectors);
+      if (sector > UINT_MAX)
+	len =3D 100;
+      else
+	len =3D data->sectors - ((grub_uint32_t)sector % data->sectors);
+
       if (len > size)
 	len =3D size;
=20
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/disk/ieee1275/ofdisk.c grub2-arm/disk/ieee1275=
/ofdisk.c
=2D-- grub2-submitted/disk/ieee1275/ofdisk.c	2005-08-22 17:58:16.000000000 =
+0100
+++ grub2-arm/disk/ieee1275/ofdisk.c	2005-10-20 22:21:20.000000000 +0100
@@ -122,7 +122,7 @@ grub_ofdisk_close (grub_disk_t disk)
 }
=20
 static grub_err_t
=2Dgrub_ofdisk_read (grub_disk_t disk, unsigned long sector,
+grub_ofdisk_read (grub_disk_t disk, grub_lba_t sector,
 		  unsigned long size, char *buf)
 {
   grub_ssize_t status, actual;
@@ -149,7 +149,7 @@ grub_ofdisk_read (grub_disk_t disk, unsi
=20
 static grub_err_t
 grub_ofdisk_write (grub_disk_t disk __attribute ((unused)),
=2D		   unsigned long sector __attribute ((unused)),
+		   grub_lba_t sector __attribute ((unused)),
 		   unsigned long size __attribute ((unused)),
 		   const char *buf __attribute ((unused)))
 {
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/disk/loopback.c grub2-arm/disk/loopback.c
=2D-- grub2-submitted/disk/loopback.c	2005-07-17 21:12:03.000000000 +0100
+++ grub2-arm/disk/loopback.c	2005-10-20 22:21:20.000000000 +0100
@@ -193,7 +193,7 @@ grub_loopback_close (grub_disk_t disk)
 }
=20
 static grub_err_t
=2Dgrub_loopback_read (grub_disk_t disk, unsigned long sector,
+grub_loopback_read (grub_disk_t disk, grub_lba_t sector,
 		    unsigned long size, char *buf)
 {
   grub_file_t file =3D (grub_file_t) disk->data;
@@ -220,7 +220,7 @@ grub_loopback_read (grub_disk_t disk, un
=20
 static grub_err_t
 grub_loopback_write (grub_disk_t disk __attribute ((unused)),
=2D		   unsigned long sector __attribute ((unused)),
+		   grub_lba_t sector __attribute ((unused)),
 		   unsigned long size __attribute ((unused)),
 		   const char *buf __attribute ((unused)))
 {
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/fs/affs.c grub2-arm/fs/affs.c
=2D-- grub2-submitted/fs/affs.c	2005-10-07 20:25:46.000000000 +0100
+++ grub2-arm/fs/affs.c	2005-10-20 22:21:20.000000000 +0100
@@ -150,7 +150,7 @@ grub_affs_read_block (grub_fshelp_node_t
    POS.  Return the amount of read bytes in READ.  */
 static grub_ssize_t
 grub_affs_read_file (grub_fshelp_node_t node,
=2D		     void (*read_hook) (unsigned long sector,
+		     void (*read_hook) (grub_lba_t sector,
 					unsigned offset, unsigned length),
 		     int pos, unsigned int len, char *buf)
 {
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/fs/ext2.c grub2-arm/fs/ext2.c
=2D-- grub2-submitted/fs/ext2.c	2005-07-20 19:38:10.000000000 +0100
+++ grub2-arm/fs/ext2.c	2005-10-20 22:21:20.000000000 +0100
@@ -252,7 +252,7 @@ grub_ext2_read_block (grub_fshelp_node_t
    POS.  Return the amount of read bytes in READ.  */
 static grub_ssize_t
 grub_ext2_read_file (grub_fshelp_node_t node,
=2D		     void (*read_hook) (unsigned long sector,
+		     void (*read_hook) (grub_lba_t sector,
 					unsigned offset, unsigned length),
 		     int pos, unsigned int len, char *buf)
 {
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/fs/fat.c grub2-arm/fs/fat.c
=2D-- grub2-submitted/fs/fat.c	2005-07-31 17:07:28.000000000 +0100
+++ grub2-arm/fs/fat.c	2005-10-20 22:21:20.000000000 +0100
@@ -310,7 +310,7 @@ grub_fat_mount (grub_disk_t disk)
=20
 static grub_ssize_t
 grub_fat_read_data (grub_disk_t disk, struct grub_fat_data *data,
=2D		    void (*read_hook) (unsigned long sector,
+		    void (*read_hook) (grub_lba_t sector,
 				       unsigned offset, unsigned length),
 		    grub_ssize_t offset, grub_ssize_t len, char *buf)
 {
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/fs/fshelp.c grub2-arm/fs/fshelp.c
=2D-- grub2-submitted/fs/fshelp.c	2005-01-20 17:25:39.000000000 +0000
+++ grub2-arm/fs/fshelp.c	2005-10-20 22:21:20.000000000 +0100
@@ -222,7 +222,7 @@ grub_fshelp_find_file (const char *path,
    blocks have a size of LOG2BLOCKSIZE (in log2).  */
 grub_ssize_t
 grub_fshelp_read_file (grub_disk_t disk, grub_fshelp_node_t node,
=2D		       void (*read_hook) (unsigned long sector,
+		       void (*read_hook) (grub_lba_t sector,
 					  unsigned offset, unsigned length),
 		       int pos, unsigned int len, char *buf,
 		       int (*get_block) (grub_fshelp_node_t node, int block),
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/fs/hfs.c grub2-arm/fs/hfs.c
=2D-- grub2-submitted/fs/hfs.c	2004-11-01 16:14:16.000000000 +0000
+++ grub2-arm/fs/hfs.c	2005-10-20 22:21:20.000000000 +0100
@@ -256,7 +256,7 @@ grub_hfs_block (struct grub_hfs_data *da
    POS.  Return the amount of read bytes in READ.  */
 static grub_ssize_t
 grub_hfs_read_file (struct grub_hfs_data *data,
=2D		    void (*read_hook) (unsigned long sector,
+		    void (*read_hook) (grub_lba_t sector,
 				       unsigned offset, unsigned length),
 		     int pos, unsigned int len, char *buf)
 {
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/fs/jfs.c grub2-arm/fs/jfs.c
=2D-- grub2-submitted/fs/jfs.c	2004-11-01 16:14:16.000000000 +0000
+++ grub2-arm/fs/jfs.c	2005-10-20 22:21:20.000000000 +0100
@@ -540,7 +540,7 @@ grub_jfs_getent (struct grub_jfs_diropen
    POS.  Return the amount of read bytes in READ.  */
 static grub_ssize_t
 grub_jfs_read_file (struct grub_jfs_data *data,
=2D		    void (*read_hook) (unsigned long sector,
+		    void (*read_hook) (grub_lba_t sector,
 				       unsigned offset, unsigned length),
 		    int pos, unsigned int len, char *buf)
 {
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/fs/minix.c grub2-arm/fs/minix.c
=2D-- grub2-submitted/fs/minix.c	2005-01-21 22:34:18.000000000 +0000
+++ grub2-arm/fs/minix.c	2005-10-20 22:21:20.000000000 +0100
@@ -187,7 +187,7 @@ grub_minix_get_file_block (struct grub_m
    POS.  Return the amount of read bytes in READ.  */
 static grub_ssize_t
 grub_minix_read_file (struct grub_minix_data *data,
=2D		      void (*read_hook) (unsigned long sector,
+		      void (*read_hook) (grub_lba_t sector,
 					 unsigned offset, unsigned length),
 		      int pos, unsigned int len, char *buf)
 {
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/fs/sfs.c grub2-arm/fs/sfs.c
=2D-- grub2-submitted/fs/sfs.c	2005-10-11 17:42:32.000000000 +0100
+++ grub2-arm/fs/sfs.c	2005-10-20 22:21:20.000000000 +0100
@@ -259,7 +259,7 @@ grub_sfs_read_block (grub_fshelp_node_t=20
    POS.  Return the amount of read bytes in READ.  */
 static grub_ssize_t
 grub_sfs_read_file (grub_fshelp_node_t node,
=2D		    void (*read_hook) (unsigned long sector,
+		    void (*read_hook) (grub_lba_t sector,
 				       unsigned offset, unsigned length),
 		    int pos, unsigned int len, char *buf)
 {
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/fs/ufs.c grub2-arm/fs/ufs.c
=2D-- grub2-submitted/fs/ufs.c	2004-11-01 16:14:16.000000000 +0000
+++ grub2-arm/fs/ufs.c	2005-10-20 22:21:20.000000000 +0100
@@ -241,7 +241,7 @@ grub_ufs_get_file_block (struct grub_ufs
    POS.  Return the amount of read bytes in READ.  */
 static grub_ssize_t
 grub_ufs_read_file (struct grub_ufs_data *data,
=2D		    void (*read_hook) (unsigned long sector,
+		    void (*read_hook) (grub_lba_t sector,
 				       unsigned offset, unsigned length),
 		    int pos, unsigned int len, char *buf)
 {
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/fs/xfs.c grub2-arm/fs/xfs.c
=2D-- grub2-submitted/fs/xfs.c	2005-10-15 10:20:16.000000000 +0100
+++ grub2-arm/fs/xfs.c	2005-10-20 22:21:20.000000000 +0100
@@ -237,7 +237,7 @@ grub_xfs_read_block (grub_fshelp_node_t=20
    POS.  Return the amount of read bytes in READ.  */
 static grub_ssize_t
 grub_xfs_read_file (grub_fshelp_node_t node,
=2D		     void (*read_hook) (unsigned long sector,
+		     void (*read_hook) (grub_lba_t sector,
 					unsigned offset, unsigned length),
 		     int pos, unsigned int len, char *buf)
 {
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/include/grub/disk.h grub2-arm/include/grub/dis=
k.h
=2D-- grub2-submitted/include/grub/disk.h	2005-10-20 14:45:22.000000000 +01=
00
+++ grub2-arm/include/grub/disk.h	2005-10-20 22:21:20.000000000 +0100
@@ -57,11 +57,11 @@ struct grub_disk_dev
   void (*close) (struct grub_disk *disk);
=20
   /* Read SIZE sectors from the sector SECTOR of the disk DISK into BUF.  =
*/
=2D  grub_err_t (*read) (struct grub_disk *disk, unsigned long sector,
+  grub_err_t (*read) (struct grub_disk *disk, grub_lba_t sector,
 		      unsigned long size, char *buf);
=20
   /* Write SIZE sectors from BUF into the sector SECTOR of the disk DISK. =
 */
=2D  grub_err_t (*write) (struct grub_disk *disk, unsigned long sector,
+  grub_err_t (*write) (struct grub_disk *disk, grub_lba_t sector,
 		       unsigned long size, const char *buf);
=20
   /* The next disk device.  */
@@ -81,7 +81,7 @@ struct grub_disk
   grub_disk_dev_t dev;
=20
   /* The total number of sectors.  */
=2D  unsigned long total_sectors;
+  grub_lba_t total_sectors;
=20
   /* If partitions can be stored.  */
   int has_partitions;
@@ -89,11 +89,11 @@ struct grub_disk
   /* The id used by the disk cache manager.  */
   unsigned long id;
  =20
=2D  /* The partition information. This is machine-specific.  */
+  /* The partition information. This is partition scheme specific.  */
   struct grub_partition *partition;
=20
   /* Called when a sector was read.  */
=2D  void (*read_hook) (unsigned long sector, unsigned offset, unsigned len=
gth);
+  void (*read_hook) (grub_lba_t sector, unsigned offset, unsigned length);
=20
   /* Device-specific data.  */
   void *data;
@@ -121,12 +121,12 @@ int EXPORT_FUNC(grub_disk_dev_iterate) (
 grub_disk_t EXPORT_FUNC(grub_disk_open) (const char *name);
 void EXPORT_FUNC(grub_disk_close) (grub_disk_t disk);
 grub_err_t EXPORT_FUNC(grub_disk_read) (grub_disk_t disk,
=2D					unsigned long sector,
+					grub_lba_t sector,
 					unsigned long offset,
 					unsigned long size,
 					char *buf);
 grub_err_t EXPORT_FUNC(grub_disk_write) (grub_disk_t disk,
=2D					 unsigned long sector,
+					 grub_lba_t sector,
 					 unsigned long offset,
 					 unsigned long size,
 					 const char *buf);
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/include/grub/file.h grub2-arm/include/grub/fil=
e.h
=2D-- grub2-submitted/include/grub/file.h	2004-04-04 14:46:00.000000000 +01=
00
+++ grub2-arm/include/grub/file.h	2005-10-20 22:21:20.000000000 +0100
@@ -44,7 +44,7 @@ struct grub_file
   void *data;
=20
   /* This is called when a sector is read. Used only for a disk device.  */
=2D  void (*read_hook) (unsigned long sector, unsigned offset, unsigned len=
gth);
+  void (*read_hook) (grub_lba_t sector, unsigned offset, unsigned length);
 };
 typedef struct grub_file *grub_file_t;
=20
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/include/grub/fshelp.h grub2-arm/include/grub/f=
shelp.h
=2D-- grub2-submitted/include/grub/fshelp.h	2004-09-11 12:42:43.000000000 +=
0100
+++ grub2-arm/include/grub/fshelp.h	2005-10-20 22:21:20.000000000 +0100
@@ -64,7 +64,7 @@ EXPORT_FUNC(grub_fshelp_find_file) (cons
    blocks have a size of LOG2BLOCKSIZE (in log2).  */
 grub_ssize_t
 EXPORT_FUNC(grub_fshelp_read_file) (grub_disk_t disk, grub_fshelp_node_t n=
ode,
=2D				    void (*read_hook) (unsigned long sector,
+				    void (*read_hook) (grub_lba_t sector,
 						       unsigned offset,
 						       unsigned length),
 				    int pos, unsigned int len, char *buf,
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/include/grub/partition.h grub2-arm/include/gru=
b/partition.h
=2D-- grub2-submitted/include/grub/partition.h	2005-10-20 14:46:20.00000000=
0 +0100
+++ grub2-arm/include/grub/partition.h	2005-10-20 22:21:20.000000000 +0100
@@ -52,13 +52,13 @@ typedef struct grub_partition_map *grub_
 struct grub_partition
 {
   /* The start sector.  */
=2D  unsigned long start;
+  grub_lba_t start;
=20
   /* The length in sector units.  */
=2D  unsigned long len;
+  grub_lba_t len;
=20
   /* The offset of the partition table.  */
=2D  unsigned long offset;
+  grub_lba_t offset;
=20
   /* The index of this partition in the partition table.  */
   int index;
@@ -96,13 +96,13 @@ void grub_acorn_partition_map_init (void
 void grub_acorn_partition_map_fini (void);
 #endif
 =0C
=2Dstatic inline unsigned long
+static inline grub_lba_t
 grub_partition_get_start (const grub_partition_t p)
 {
   return p->start;
 }
=20
=2Dstatic inline unsigned long
+static inline grub_lba_t
 grub_partition_get_len (const grub_partition_t p)
 {
   return p->len;
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/include/grub/types.h grub2-arm/include/grub/ty=
pes.h
=2D-- grub2-submitted/include/grub/types.h	2005-10-20 14:45:38.000000000 +0=
100
+++ grub2-arm/include/grub/types.h	2005-10-20 22:21:20.000000000 +0100
@@ -152,4 +152,7 @@ typedef grub_int32_t	grub_ssize_t;
 # define grub_be_to_cpu64(x)	grub_swap_bytes64(x)
 #endif /* ! WORDS_BIGENDIAN */
=20
+/* Data type to hold a disk pointer */
+typedef grub_uint64_t grub_lba_t;
+
 #endif /* ! GRUB_TYPES_HEADER */
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/kern/disk.c grub2-arm/kern/disk.c
=2D-- grub2-submitted/kern/disk.c	2005-10-15 18:20:22.000000000 +0100
+++ grub2-arm/kern/disk.c	2005-10-20 22:21:20.000000000 +0100
@@ -37,7 +37,7 @@ struct grub_disk_cache
 {
   unsigned long dev_id;
   unsigned long disk_id;
=2D  unsigned long sector;
+  grub_lba_t sector;
   char *data;
   int lock;
 };
@@ -67,12 +67,12 @@ grub_disk_cache_get_index (unsigned long
=20
 static void
 grub_disk_cache_invalidate (unsigned long dev_id, unsigned long disk_id,
=2D			    unsigned long sector)
+			    grub_lba_t sector)
 {
   unsigned index;
   struct grub_disk_cache *cache;
=20
=2D  sector &=3D ~(GRUB_DISK_CACHE_SIZE - 1);
+  sector &=3D ~(grub_lba_t)(GRUB_DISK_CACHE_SIZE - 1);
   index =3D grub_disk_cache_get_index (dev_id, disk_id, sector);
   cache =3D grub_disk_cache_table + index;
=20
@@ -105,7 +105,7 @@ grub_disk_cache_invalidate_all (void)
=20
 static char *
 grub_disk_cache_fetch (unsigned long dev_id, unsigned long disk_id,
=2D		       unsigned long sector)
+		       grub_lba_t sector)
 {
   struct grub_disk_cache *cache;
   unsigned index;
@@ -132,7 +132,7 @@ grub_disk_cache_fetch (unsigned long dev
=20
 static void
 grub_disk_cache_unlock (unsigned long dev_id, unsigned long disk_id,
=2D			unsigned long sector)
+			grub_lba_t sector)
 {
   struct grub_disk_cache *cache;
   unsigned index;
@@ -147,7 +147,7 @@ grub_disk_cache_unlock (unsigned long de
=20
 static grub_err_t
 grub_disk_cache_store (unsigned long dev_id, unsigned long disk_id,
=2D		       unsigned long sector, const char *data)
+		       grub_lba_t sector, const char *data)
 {
   unsigned index;
   struct grub_disk_cache *cache;
@@ -306,7 +306,7 @@ grub_disk_close (grub_disk_t disk)
 }
=20
 static grub_err_t
=2Dgrub_disk_check_range (grub_disk_t disk, unsigned long *sector,
+grub_disk_check_range (grub_disk_t disk, grub_lba_t *sector,
 		       unsigned long *offset, grub_ssize_t size)
 {
   *sector +=3D *offset >> GRUB_DISK_SECTOR_BITS;
@@ -337,7 +337,7 @@ grub_disk_check_range (grub_disk_t disk,
=20
 /* Read data from the disk.  */
 grub_err_t
=2Dgrub_disk_read (grub_disk_t disk, unsigned long sector,
+grub_disk_read (grub_disk_t disk, grub_lba_t sector,
 		unsigned long offset, unsigned long size, char *buf)
 {
   char *tmp_buf;
@@ -355,12 +355,12 @@ grub_disk_read (grub_disk_t disk, unsign
   while (size)
     {
       char *data;
=2D      unsigned long start_sector;
+      grub_lba_t start_sector;
       unsigned long len;
       unsigned long pos;
=20
       /* For reading bulk data.  */
=2D      start_sector =3D sector & ~(GRUB_DISK_CACHE_SIZE - 1);
+      start_sector =3D sector & ~(grub_lba_t)(GRUB_DISK_CACHE_SIZE - 1);
       pos =3D (sector - start_sector) << GRUB_DISK_SECTOR_BITS;
       len =3D (GRUB_DISK_SECTOR_SIZE << GRUB_DISK_CACHE_BITS) - pos - offs=
et;
       if (len > size)
@@ -424,7 +424,7 @@ grub_disk_read (grub_disk_t disk, unsign
       /* Call the read hook, if any.  */
       if (disk->read_hook)
 	{
=2D	  unsigned long s =3D sector;
+	  grub_lba_t s =3D sector;
 	  unsigned long l =3D len;
 	 =20
 	  while (l)
@@ -457,7 +457,7 @@ grub_disk_read (grub_disk_t disk, unsign
 }
=20
 grub_err_t
=2Dgrub_disk_write (grub_disk_t disk, unsigned long sector,
+grub_disk_write (grub_disk_t disk, grub_lba_t sector,
 		 unsigned long offset, unsigned long size, const char *buf)
 {
   if (grub_disk_check_range (disk, &sector, &offset, size) !=3D GRUB_ERR_N=
ONE)
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/partmap/acorn.c grub2-arm/partmap/acorn.c
=2D-- grub2-submitted/partmap/acorn.c	2005-10-20 14:46:20.000000000 +0100
+++ grub2-arm/partmap/acorn.c	2005-10-20 22:21:20.000000000 +0100
@@ -113,7 +113,7 @@ acorn_partition_map_iterate (grub_disk_t
 	  && map[i].magic !=3D LINUX_SWAP_MAGIC)
 	return GRUB_ERR_NONE;
=20
=2D      part.start =3D sector + map[i].start;
+      part.start =3D (grub_lba_t)sector + map[i].start;
       part.len =3D map[i].size;
       part.offset =3D 6;
       part.index =3D i;
@@ -153,7 +153,7 @@ acorn_partition_map_probe (grub_disk_t d
   if (!p)
     return 0;
=20
=2D  p->start =3D sector + map[partnum].start;
+  p->start =3D (grub_lba_t)sector + map[partnum].start;
   p->len =3D map[partnum].size;
   p->offset =3D 6;
   p->index =3D partnum;
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/partmap/amiga.c grub2-arm/partmap/amiga.c
=2D-- grub2-submitted/partmap/amiga.c	2005-08-18 01:08:21.000000000 +0100
+++ grub2-arm/partmap/amiga.c	2005-10-20 22:21:20.000000000 +0100
@@ -121,10 +121,10 @@ amiga_partition_map_iterate (grub_disk_t
 	return grub_errno;
      =20
       /* Calculate the first block and the size of the partition.  */
=2D      part.start =3D (grub_be_to_cpu32 (apart.lowcyl)=20
+      part.start =3D ((grub_lba_t)grub_be_to_cpu32 (apart.lowcyl)=20
 		    * grub_be_to_cpu32 (apart.heads)
 		    * grub_be_to_cpu32 (apart.block_per_track));
=2D      part.len =3D ((grub_be_to_cpu32 (apart.highcyl)
+      part.len =3D ((grub_lba_t)(grub_be_to_cpu32 (apart.highcyl)
 		   - grub_be_to_cpu32 (apart.lowcyl) + 1)
 		  * grub_be_to_cpu32 (apart.heads)
 		  * grub_be_to_cpu32 (apart.block_per_track));
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/partmap/pc.c grub2-arm/partmap/pc.c
=2D-- grub2-submitted/partmap/pc.c	2005-08-20 08:14:58.000000000 +0100
+++ grub2-arm/partmap/pc.c	2005-10-20 23:41:22.000000000 +0100
@@ -137,8 +137,9 @@ pc_partition_map_iterate (grub_disk_t di
 	  pcdata.bsd_type =3D -1;
=20
 	  grub_dprintf ("partition",
=2D			"partition %d: flag 0x%x, type 0x%x, start 0x%lx, len 0x%lx\n",
=2D			p.index, e->flag, pcdata.dos_type, p.start, p.len);
+			"partition %d: flag 0x%x, type 0x%x, start 0x%x, len 0x%x\n",
+			p.index, e->flag, pcdata.dos_type,
+			(unsigned)p.start, (unsigned)p.len);
=20
 	  /* If this partition is a normal one, call the hook.  */
 	  if (! grub_pc_partition_is_empty (e->type)
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/partmap/sun.c grub2-arm/partmap/sun.c
=2D-- grub2-submitted/partmap/sun.c	2005-08-18 01:10:05.000000000 +0100
+++ grub2-arm/partmap/sun.c	2005-10-20 22:21:20.000000000 +0100
@@ -115,7 +115,7 @@ sun_partition_map_iterate (grub_disk_t d
 	  if (block.infos[partnum].id =3D=3D 0 ||
 	      block.infos[partnum].id =3D=3D GRUB_PARTMAP_SUN_WHOLE_DISK_ID)
 	    continue;
=2D	  p->start =3D grub_be_to_cpu32
+	  p->start =3D (grub_lba_t)grub_be_to_cpu32
 	    (block.partitions[partnum].start_cylinder)
 	    * grub_be_to_cpu16 (block.ntrks)
 	    * grub_be_to_cpu16 (block.nsect);
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/util/i386/pc/biosdisk.c grub2-arm/util/i386/pc=
/biosdisk.c
=2D-- grub2-submitted/util/i386/pc/biosdisk.c	2005-08-18 00:44:32.000000000=
 +0100
+++ grub2-arm/util/i386/pc/biosdisk.c	2005-10-20 22:21:20.000000000 +0100
@@ -285,7 +285,7 @@ linux_find_partition (char *dev, unsigne
 #endif /* __linux__ */
=20
 static int
=2Dopen_device (const grub_disk_t disk, unsigned long sector, int flags)
+open_device (const grub_disk_t disk, grub_lba_t sector, int flags)
 {
   int fd;
=20
@@ -421,7 +421,7 @@ nwrite (int fd, const char *buf, size_t=20
 }
=20
 static grub_err_t
=2Dgrub_util_biosdisk_read (grub_disk_t disk, unsigned long sector,
+grub_util_biosdisk_read (grub_disk_t disk, grub_lba_t sector,
 			 unsigned long size, char *buf)
 {
   int fd;
@@ -458,7 +458,7 @@ grub_util_biosdisk_read (grub_disk_t dis
 }
=20
 static grub_err_t
=2Dgrub_util_biosdisk_write (grub_disk_t disk, unsigned long sector,
+grub_util_biosdisk_write (grub_disk_t disk, grub_lba_t sector,
 			  unsigned long size, const char *buf)
 {
   int fd;
@@ -726,6 +726,7 @@ grub_util_biosdisk_get_grub_dev (const c
      partition, so mapping them to GRUB devices is not trivial.
      Here, get the start sector of a partition by HDIO_GETGEO, and
      compare it with each partition GRUB recognizes.  */
+  /* FIXME: 64 bit disk addresses.  */
   {
     char *name;
     grub_disk_t disk;
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/util/i386/pc/grub-setup.c grub2-arm/util/i386/=
pc/grub-setup.c
=2D-- grub2-submitted/util/i386/pc/grub-setup.c	2005-08-18 00:34:44.0000000=
00 +0100
+++ grub2-arm/util/i386/pc/grub-setup.c	2005-10-21 10:09:01.000000000 +0100
@@ -101,9 +101,9 @@ setup (const char *prefix, const char *d
   FILE *fp;
   unsigned long first_start =3D ~0UL;
  =20
=2D  auto void save_first_sector (unsigned long sector, unsigned offset,
+  auto void save_first_sector (grub_lba_t sector, unsigned offset,
 			       unsigned length);
=2D  auto void save_blocklists (unsigned long sector, unsigned offset,
+  auto void save_blocklists (grub_lba_t sector, unsigned offset,
 			     unsigned length);
=20
   auto int find_first_partition_start (grub_disk_t disk,
@@ -122,24 +122,31 @@ setup (const char *prefix, const char *d
       return 0;
     }
  =20
=2D  void save_first_sector (unsigned long sector, unsigned offset,
+  void save_first_sector (grub_lba_t sector, unsigned offset,
 			  unsigned length)
     {
       grub_util_info ("the fist sector is <%lu,%u,%u>",
 		      sector, offset, length);
      =20
+      if (sector >=3D 0x100000000ULL)
+	grub_util_error ("The first sector of the core file is above 2TiB");
+
       if (offset !=3D 0 || length !=3D GRUB_DISK_SECTOR_SIZE)
 	grub_util_error ("The first sector of the core file is not sector-aligned=
");
=20
       first_sector =3D sector;
     }
=20
=2D  void save_blocklists (unsigned long sector, unsigned offset, unsigned =
length)
+  void save_blocklists (grub_lba_t sector, unsigned offset, unsigned lengt=
h)
     {
       struct boot_blocklist *prev =3D block + 1;
=20
=2D      grub_util_info ("saving <%lu,%u,%u> with the segment 0x%x",
=2D		      sector, offset, length, (unsigned) current_segment);
+      if (sector >=3D 0x100000000ULL)
+	grub_util_error ("Part of the core file is above 2TiB");
+
+      grub_util_info ("saving <%u,%u,%u> with the segment 0x%x",
+		      (unsigned) sector, offset, length,
+		      (unsigned) current_segment);
      =20
       if (offset !=3D 0 || last_length !=3D GRUB_DISK_SECTOR_SIZE)
 	grub_util_error ("Non-sector-aligned data is found in the core file");


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart3427713.gjZkTu44Ix
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDWOp1jXSPyZ9/z+QRAp1RAKDdLkvZZT08tTesr8d89iK0RtUyGgCfRDNi
07ipQD+mfqGCYY/oUE0Kt+M=
=5LbW
-----END PGP SIGNATURE-----

--nextPart3427713.gjZkTu44Ix--


