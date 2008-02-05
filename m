Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JMHLw-00070S-67
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2008 01:32:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JMHLt-0006x7-52
	for grub-devel@gnu.org; Tue, 05 Feb 2008 01:32:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JMHLq-0006vM-Sr
	for grub-devel@gnu.org; Tue, 05 Feb 2008 01:32:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JMHLq-0006v1-Mq
	for grub-devel@gnu.org; Tue, 05 Feb 2008 01:32:14 -0500
Received: from ti-out-0910.google.com ([209.85.142.191])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JMHLp-000057-BC
	for grub-devel@gnu.org; Tue, 05 Feb 2008 01:32:14 -0500
Received: by ti-out-0910.google.com with SMTP id a20so189237tia.10
	for <grub-devel@gnu.org>; Mon, 04 Feb 2008 22:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=rRI4b1DmbJB7h4Pg7C2vfWf1qoGq2uMtADDryblib+s=;
	b=wNtQuKXPEKz2YMr649ZoL7Es5OKL+TNkyANO/bnzlDxlF6lEUkX+25kstqH/1ZU/O7BzZehLVSlzSaH9udH6nvOH/oFI2Tvb6DoyVohNt2OwN5/no7m0mZNUah7qFCU0Fl5cR0n8saaskVlrhoitIOuLgC4hNj5YvzcFeXoUJP0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=RUkrSFpU2lpQH2K+NJWNdN3lJS48G5C0GQq3uap10N88q0+qZrm/lpJTxpzVMidPCIaPAIkMfCuIHzddLFOHst/hvNjlIygbgpfUwDGcvHzR9uCYuqVvNcL8VtpXAbThrvcF6lqEhbYxznVQLqmQRuHRmy8V0y80aFqc/0Kkvf0=
Received: by 10.110.3.15 with SMTP id 15mr3604456tic.51.1202193131321;
	Mon, 04 Feb 2008 22:32:11 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Mon, 4 Feb 2008 22:32:11 -0800 (PST)
Message-ID: <ca0f59980802042232ib31d016pd59c59c16c05d6f2@mail.gmail.com>
Date: Tue, 5 Feb 2008 14:32:11 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980802042045m36723379gef677efd7534fc79@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802041251q67b6f4c3le5a42b7fd610f53@mail.gmail.com>
	<20080204223110.GB28299@thorin>
	<ca0f59980802042045m36723379gef677efd7534fc79@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] udf filesystem driver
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
X-List-Received-Date: Tue, 05 Feb 2008 06:32:18 -0000

Hi,

this new version fix the byte order problem.


2007-02-05  Bean  <bean123ch@gmail.com>

	* conf/common.rmk (pkgdata_MODULES): Add udf.mod.
	(udf_mod_SOURCES): New variable.
	(udf_mod_CFLAGS): Likewise.
	(udf_mod_LDFLAGS): Likewise.
	(grub_setup_SOURCES): Add fs/udf.c.
	(grub_fstest_SOURCES): Likewise.

	* conf/i386-pc.rmk (grub_setup_SOURCES): Add fs/udf.c.
	(grub_emu_SOURCES): Likewise.

	* conf/i386-efi.rmk (grub_emu_SOURCES): Likewise.

	* conf/i386-ieee1275.rmk (grub_emu_SOURCES): Likewise.

	* conf/i386-linuxbios.rmk (grub_emu_SOURCES): Likewise.

	* conf/powerpc-ieee1275.rmk (grub_emu_SOURCES): Likewise.

	* fs/udf.c: New file.

diff --git a/conf/common.rmk b/conf/common.rmk
index ec4c663..e79e294 100644
--- a/conf/common.rmk
+++ b/conf/common.rmk
@@ -9,7 +9,7 @@ grub_probe_SOURCES = util/grub-probe.c	\
 	kern/parser.c kern/partition.c kern/file.c		\
 	\
 	fs/affs.c fs/cpio.c fs/ext2.c fs/fat.c fs/hfs.c		\
-	fs/hfsplus.c fs/iso9660.c fs/jfs.c fs/minix.c		\
+	fs/hfsplus.c fs/iso9660.c fs/udf.c fs/jfs.c fs/minix.c	\
 	fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c		\
 	fs/ufs.c fs/xfs.c					\
 	\
@@ -17,6 +17,26 @@ grub_probe_SOURCES = util/grub-probe.c	\
 	kern/fs.c kern/env.c fs/fshelp.c			\
 	disk/lvm.c disk/raid.c grub_probe_init.c

+ifeq ($(enable_grub_fstest), yes)
+bin_UTILITIES += grub-fstest
+endif
+
+# For grub-fstest.
+util/grub-fstest.c_DEPENDENCIES = grub_fstest_init.h
+grub_fstest_SOURCES = util/grub-fstest.c util/hostfs.c util/misc.c 	\
+	kern/file.c kern/device.c kern/disk.c kern/err.c kern/misc.c	\
+	disk/host.c disk/loopback.c  normal/arg.c normal/misc.c		\
+	io/gzio.c commands/hexdump.c commands/blocklist.c commands/ls.c \
+	\
+	fs/affs.c fs/cpio.c fs/ext2.c fs/fat.c fs/hfs.c			\
+	fs/hfsplus.c fs/iso9660.c fs/udf.c fs/jfs.c fs/minix.c		\
+	fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c			\
+	fs/ufs.c fs/xfs.c						\
+	\
+	kern/partition.c partmap/pc.c partmap/apple.c partmap/gpt.c 	\
+	kern/fs.c kern/env.c fs/fshelp.c disk/lvm.c disk/raid.c	\
+	grub_fstest_init.c
+
 # For the parser.
 grub_script.tab.c grub_script.tab.h: normal/parser.y
 	$(YACC) -d -p grub_script_yy -b grub_script $(srcdir)/normal/parser.y
@@ -111,7 +131,7 @@ update-grub_DATA += util/grub.d/README
 # Filing systems.
 pkglib_MODULES += fshelp.mod fat.mod ufs.mod ext2.mod ntfs.mod		\
 	ntfscomp.mod minix.mod hfs.mod jfs.mod iso9660.mod xfs.mod	\
-	affs.mod sfs.mod hfsplus.mod reiserfs.mod cpio.mod
+	affs.mod sfs.mod hfsplus.mod reiserfs.mod cpio.mod udf.mod

 # For fshelp.mod.
 fshelp_mod_SOURCES = fs/fshelp.c
@@ -193,6 +213,11 @@ cpio_mod_SOURCES = fs/cpio.c
 cpio_mod_CFLAGS = $(COMMON_CFLAGS)
 cpio_mod_LDFLAGS = $(COMMON_LDFLAGS)

+# For udf.mod.
+udf_mod_SOURCES = fs/udf.c
+udf_mod_CFLAGS = $(COMMON_CFLAGS)
+udf_mod_LDFLAGS = $(COMMON_LDFLAGS)
+
 # Partition maps.
 pkglib_MODULES += amiga.mod apple.mod pc.mod sun.mod acorn.mod gpt.mod

@@ -344,23 +369,3 @@ gzio_mod_LDFLAGS = $(COMMON_LDFLAGS)
 read_mod_SOURCES = commands/read.c
 read_mod_CFLAGS = $(COMMON_CFLAGS)
 read_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-ifeq ($(enable_grub_fstest), yes)
-bin_UTILITIES += grub-fstest
-endif
-
-# For grub-fstest.
-util/grub-fstest.c_DEPENDENCIES = grub_fstest_init.h
-grub_fstest_SOURCES = util/grub-fstest.c util/hostfs.c util/misc.c 	\
-	kern/file.c kern/device.c kern/disk.c kern/err.c kern/misc.c	\
-	disk/host.c disk/loopback.c  normal/arg.c normal/misc.c		\
-	io/gzio.c commands/hexdump.c commands/blocklist.c commands/ls.c \
-	\
-	fs/affs.c fs/cpio.c fs/ext2.c fs/fat.c fs/hfs.c			\
-	fs/hfsplus.c fs/iso9660.c fs/jfs.c fs/minix.c			\
-	fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c			\
-	fs/ufs.c fs/xfs.c						\
-	\
-	kern/partition.c partmap/pc.c partmap/apple.c partmap/gpt.c 	\
-	kern/fs.c kern/env.c fs/fshelp.c disk/lvm.c disk/raid.c	\
-	grub_fstest_init.c
diff --git a/conf/i386-efi.rmk b/conf/i386-efi.rmk
index 3d47181..54f423d 100644
--- a/conf/i386-efi.rmk
+++ b/conf/i386-efi.rmk
@@ -42,7 +42,7 @@ grub_emu_SOURCES = commands/boot.c commands/cat.c
commands/cmp.c 	\
 	disk/loopback.c							\
 	\
 	fs/affs.c fs/cpio.c fs/ext2.c fs/fat.c fs/hfs.c			\
-	fs/hfsplus.c fs/iso9660.c fs/jfs.c fs/minix.c			\
+	fs/hfsplus.c fs/iso9660.c fs/udf.c fs/jfs.c fs/minix.c		\
 	fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c			\
 	fs/ufs.c fs/xfs.c						\
 	\
diff --git a/conf/i386-ieee1275.rmk b/conf/i386-ieee1275.rmk
index de0b1b7..337d0c5 100644
--- a/conf/i386-ieee1275.rmk
+++ b/conf/i386-ieee1275.rmk
@@ -67,7 +67,7 @@ grub_emu_SOURCES = commands/boot.c commands/cat.c
commands/cmp.c	\
 	disk/host.c disk/loopback.c	disk/raid.c disk/lvm.c		\
 	\
 	fs/affs.c fs/cpio.c fs/ext2.c fs/fat.c fs/hfs.c			\
-	fs/hfsplus.c fs/iso9660.c fs/jfs.c fs/minix.c			\
+	fs/hfsplus.c fs/iso9660.c fs/udf.c fs/jfs.c fs/minix.c		\
 	fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c			\
 	fs/ufs.c fs/xfs.c						\
 	\
diff --git a/conf/i386-linuxbios.rmk b/conf/i386-linuxbios.rmk
index 218352a..5180a71 100644
--- a/conf/i386-linuxbios.rmk
+++ b/conf/i386-linuxbios.rmk
@@ -66,7 +66,7 @@ grub_emu_SOURCES = commands/boot.c commands/cat.c
commands/cmp.c	\
 	disk/host.c disk/loopback.c	disk/raid.c disk/lvm.c		\
 	\
 	fs/affs.c fs/cpio.c fs/ext2.c fs/fat.c fs/hfs.c			\
-	fs/hfsplus.c fs/iso9660.c fs/jfs.c fs/minix.c			\
+	fs/hfsplus.c fs/iso9660.c fs/udf.c fs/jfs.c fs/minix.c		\
 	fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c			\
 	fs/ufs.c fs/xfs.c						\
 	\
diff --git a/conf/i386-pc.rmk b/conf/i386-pc.rmk
index 78e4f00..d118ece 100644
--- a/conf/i386-pc.rmk
+++ b/conf/i386-pc.rmk
@@ -86,7 +86,7 @@ grub_setup_SOURCES = util/i386/pc/grub-setup.c
util/biosdisk.c	\
 	kern/file.c kern/fs.c kern/env.c fs/fshelp.c		\
 	\
 	fs/affs.c fs/cpio.c fs/ext2.c fs/fat.c fs/hfs.c		\
-	fs/hfsplus.c fs/iso9660.c fs/jfs.c fs/minix.c		\
+	fs/hfsplus.c fs/iso9660.c fs/udf.c fs/jfs.c fs/minix.c	\
 	fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c		\
 	fs/ufs.c fs/xfs.c					\
 	\
@@ -121,7 +121,7 @@ grub_emu_SOURCES = commands/boot.c commands/cat.c
commands/cmp.c	\
 	partmap/acorn.c partmap/gpt.c					\
 	\
 	fs/affs.c fs/cpio.c fs/ext2.c fs/fat.c fs/hfs.c			\
-	fs/hfsplus.c fs/iso9660.c fs/jfs.c fs/minix.c			\
+	fs/hfsplus.c fs/iso9660.c fs/udf.c fs/jfs.c fs/minix.c		\
 	fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c			\
 	fs/ufs.c fs/xfs.c						\
 	\
diff --git a/conf/powerpc-ieee1275.rmk b/conf/powerpc-ieee1275.rmk
index f742267..820f356 100644
--- a/conf/powerpc-ieee1275.rmk
+++ b/conf/powerpc-ieee1275.rmk
@@ -53,7 +53,7 @@ grub_emu_SOURCES = commands/boot.c commands/cat.c
commands/cmp.c 	\
 	disk/loopback.c							\
 	\
 	fs/affs.c fs/cpio.c fs/ext2.c fs/fat.c fs/hfs.c		\
-	fs/hfsplus.c fs/iso9660.c fs/jfs.c fs/minix.c		\
+	fs/hfsplus.c fs/iso9660.c fs/udf.c fs/jfs.c fs/minix.c	\
 	fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c		\
 	fs/ufs.c fs/xfs.c					\
 	\
diff --git a/fs/udf.c b/fs/udf.c
new file mode 100644
index 0000000..e07d962
--- /dev/null
+++ b/fs/udf.c
@@ -0,0 +1,929 @@
+/* udf.c - Universal Disk Format filesystem.  */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2008  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#include <grub/err.h>
+#include <grub/file.h>
+#include <grub/mm.h>
+#include <grub/misc.h>
+#include <grub/disk.h>
+#include <grub/dl.h>
+#include <grub/types.h>
+#include <grub/fshelp.h>
+
+#define GRUB_UDF_MAX_PDS		2
+#define GRUB_UDF_MAX_PMS		6
+
+#define U16				grub_le_to_cpu16
+#define U32				grub_le_to_cpu32
+#define U64				grub_le_to_cpu64
+
+#define GRUB_UDF_LOG2_BLKSZ		2
+#define GRUB_UDF_BLKSZ			2048
+
+#define GRUB_UDF_TAG_IDENT_PVD		0x0001
+#define GRUB_UDF_TAG_IDENT_AVDP		0x0002
+#define GRUB_UDF_TAG_IDENT_VDP		0x0003
+#define GRUB_UDF_TAG_IDENT_IUVD		0x0004
+#define GRUB_UDF_TAG_IDENT_PD		0x0005
+#define GRUB_UDF_TAG_IDENT_LVD		0x0006
+#define GRUB_UDF_TAG_IDENT_USD		0x0007
+#define GRUB_UDF_TAG_IDENT_TD		0x0008
+#define GRUB_UDF_TAG_IDENT_LVID		0x0009
+
+#define GRUB_UDF_TAG_IDENT_FSD		0x0100
+#define GRUB_UDF_TAG_IDENT_FID		0x0101
+#define GRUB_UDF_TAG_IDENT_AED		0x0102
+#define GRUB_UDF_TAG_IDENT_IE		0x0103
+#define GRUB_UDF_TAG_IDENT_TE		0x0104
+#define GRUB_UDF_TAG_IDENT_FE		0x0105
+#define GRUB_UDF_TAG_IDENT_EAHD		0x0106
+#define GRUB_UDF_TAG_IDENT_USE		0x0107
+#define GRUB_UDF_TAG_IDENT_SBD		0x0108
+#define GRUB_UDF_TAG_IDENT_PIE		0x0109
+#define GRUB_UDF_TAG_IDENT_EFE		0x010A
+
+#define GRUB_UDF_ICBTAG_TYPE_UNDEF	0x00
+#define GRUB_UDF_ICBTAG_TYPE_USE	0x01
+#define GRUB_UDF_ICBTAG_TYPE_PIE	0x02
+#define GRUB_UDF_ICBTAG_TYPE_IE		0x03
+#define GRUB_UDF_ICBTAG_TYPE_DIRECTORY	0x04
+#define GRUB_UDF_ICBTAG_TYPE_REGULAR	0x05
+#define GRUB_UDF_ICBTAG_TYPE_BLOCK	0x06
+#define GRUB_UDF_ICBTAG_TYPE_CHAR	0x07
+#define GRUB_UDF_ICBTAG_TYPE_EA		0x08
+#define GRUB_UDF_ICBTAG_TYPE_FIFO	0x09
+#define GRUB_UDF_ICBTAG_TYPE_SOCKET	0x0A
+#define GRUB_UDF_ICBTAG_TYPE_TE		0x0B
+#define GRUB_UDF_ICBTAG_TYPE_SYMLINK	0x0C
+#define GRUB_UDF_ICBTAG_TYPE_STREAMDIR	0x0D
+
+#define GRUB_UDF_ICBTAG_FLAG_AD_MASK	0x0007
+#define GRUB_UDF_ICBTAG_FLAG_AD_SHORT	0x0000
+#define GRUB_UDF_ICBTAG_FLAG_AD_LONG	0x0001
+#define GRUB_UDF_ICBTAG_FLAG_AD_EXT	0x0002
+#define GRUB_UDF_ICBTAG_FLAG_AD_IN_ICB	0x0003
+
+#define GRUB_UDF_EXT_NORMAL		0x00000000
+#define GRUB_UDF_EXT_NREC_ALLOC		0x40000000
+#define GRUB_UDF_EXT_NREC_NALLOC	0x80000000
+#define GRUB_UDF_EXT_MASK		0xC0000000
+
+#define GRUB_UDF_FID_CHAR_HIDDEN	0x01
+#define GRUB_UDF_FID_CHAR_DIRECTORY	0x02
+#define GRUB_UDF_FID_CHAR_DELETED	0x04
+#define GRUB_UDF_FID_CHAR_PARENT	0x08
+#define GRUB_UDF_FID_CHAR_METADATA	0x10
+
+#define GRUB_UDF_STD_IDENT_BEA01	"BEA01"
+#define GRUB_UDF_STD_IDENT_BOOT2	"BOOT2"
+#define GRUB_UDF_STD_IDENT_CD001	"CD001"
+#define GRUB_UDF_STD_IDENT_CDW02	"CDW02"
+#define GRUB_UDF_STD_IDENT_NSR02	"NSR02"
+#define GRUB_UDF_STD_IDENT_NSR03	"NSR03"
+#define GRUB_UDF_STD_IDENT_TEA01	"TEA01"
+
+#define GRUB_UDF_CHARSPEC_TYPE_CS0	0x00
+#define GRUB_UDF_CHARSPEC_TYPE_CS1	0x01
+#define GRUB_UDF_CHARSPEC_TYPE_CS2	0x02
+#define GRUB_UDF_CHARSPEC_TYPE_CS3	0x03
+#define GRUB_UDF_CHARSPEC_TYPE_CS4	0x04
+#define GRUB_UDF_CHARSPEC_TYPE_CS5	0x05
+#define GRUB_UDF_CHARSPEC_TYPE_CS6	0x06
+#define GRUB_UDF_CHARSPEC_TYPE_CS7	0x07
+#define GRUB_UDF_CHARSPEC_TYPE_CS8	0x08
+
+#define GRUB_UDF_PARTMAP_TYPE_1		1
+#define GRUB_UDF_PARTMAP_TYPE_2		2
+
+struct grub_udf_lb_addr
+{
+  grub_uint32_t block_num;
+  grub_uint16_t part_ref;
+} __attribute__ ((packed));
+
+struct grub_udf_short_ad
+{
+  grub_uint32_t length;
+  grub_uint32_t position;
+} __attribute__ ((packed));
+
+struct grub_udf_long_ad
+{
+  grub_uint32_t length;
+  struct grub_udf_lb_addr block;
+  grub_uint8_t imp_use[6];
+} __attribute__ ((packed));
+
+struct grub_udf_extent_ad
+{
+  grub_uint32_t length;
+  grub_uint32_t start;
+} __attribute__ ((packed));
+
+struct grub_udf_charspec
+{
+  grub_uint8_t charset_type;
+  grub_uint8_t charset_info[63];
+} __attribute__ ((packed));
+
+struct grub_udf_timestamp
+{
+  grub_uint16_t type_and_timezone;
+  grub_uint16_t year;
+  grub_uint8_t month;
+  grub_uint8_t day;
+  grub_uint8_t hour;
+  grub_uint8_t minute;
+  grub_uint8_t second;
+  grub_uint8_t centi_seconds;
+  grub_uint8_t hundreds_of_micro_seconds;
+  grub_uint8_t micro_seconds;
+} __attribute__ ((packed));
+
+struct grub_udf_regid
+{
+  grub_uint8_t flags;
+  grub_uint8_t ident[23];
+  grub_uint8_t ident_suffix[8];
+} __attribute__ ((packed));
+
+struct grub_udf_tag
+{
+  grub_uint16_t tag_ident;
+  grub_uint16_t desc_version;
+  grub_uint8_t tag_checksum;
+  grub_uint8_t reserved;
+  grub_uint16_t tag_serial_number;
+  grub_uint16_t desc_crc;
+  grub_uint16_t desc_crc_length;
+  grub_uint32_t tag_location;
+} __attribute__ ((packed));
+
+struct grub_udf_fileset
+{
+  struct grub_udf_tag tag;
+  struct grub_udf_timestamp datetime;
+  grub_uint16_t interchange_level;
+  grub_uint16_t max_interchange_level;
+  grub_uint32_t charset_list;
+  grub_uint32_t max_charset_list;
+  grub_uint32_t fileset_num;
+  grub_uint32_t fileset_desc_num;
+  struct grub_udf_charspec vol_charset;
+  grub_uint8_t vol_ident[128];
+  struct grub_udf_charspec fileset_charset;
+  grub_uint8_t fileset_ident[32];
+  grub_uint8_t copyright_file_ident[32];
+  grub_uint8_t abstract_file_ident[32];
+  struct grub_udf_long_ad root_icb;
+  struct grub_udf_regid domain_ident;
+  struct grub_udf_long_ad next_ext;
+  struct grub_udf_long_ad streamdir_icb;
+} __attribute__ ((packed));
+
+struct grub_udf_icbtag
+{
+  grub_uint32_t prior_recorded_num_direct_entries;
+  grub_uint16_t strategy_type;
+  grub_uint16_t strategy_parameter;
+  grub_uint16_t num_entries;
+  grub_uint8_t reserved;
+  grub_uint8_t file_type;
+  struct grub_udf_lb_addr parent_idb;
+  grub_uint16_t flags;
+} __attribute__ ((packed));
+
+struct grub_udf_file_ident
+{
+  struct grub_udf_tag tag;
+  grub_uint16_t version_num;
+  grub_uint8_t characteristics;
+  grub_uint8_t file_ident_length;
+  struct grub_udf_long_ad icb;
+  grub_uint16_t imp_use_length;
+} __attribute__ ((packed));
+
+struct grub_udf_file_entry
+{
+  struct grub_udf_tag tag;
+  struct grub_udf_icbtag icbtag;
+  grub_uint32_t uid;
+  grub_uint32_t gid;
+  grub_uint32_t permissions;
+  grub_uint16_t link_count;
+  grub_uint8_t record_format;
+  grub_uint8_t record_display_attr;
+  grub_uint32_t record_length;
+  grub_uint64_t file_size;
+  grub_uint64_t blocks_recorded;
+  struct grub_udf_timestamp access_time;
+  struct grub_udf_timestamp modification_time;
+  struct grub_udf_timestamp attr_time;
+  grub_uint32_t checkpoint;
+  struct grub_udf_long_ad extended_attr_idb;
+  struct grub_udf_regid imp_ident;
+  grub_uint64_t unique_id;
+  grub_uint32_t ext_attr_length;
+  grub_uint32_t alloc_descs_length;
+  grub_uint8_t ext_attr[1872];
+} __attribute__ ((packed));
+
+struct grub_udf_extended_file_entry
+{
+  struct grub_udf_tag tag;
+  struct grub_udf_icbtag icbtag;
+  grub_uint32_t uid;
+  grub_uint32_t gid;
+  grub_uint32_t permissions;
+  grub_uint16_t link_count;
+  grub_uint8_t record_format;
+  grub_uint8_t record_display_attr;
+  grub_uint32_t record_length;
+  grub_uint64_t file_size;
+  grub_uint64_t object_size;
+  grub_uint64_t blocks_recorded;
+  struct grub_udf_timestamp access_time;
+  struct grub_udf_timestamp modification_time;
+  struct grub_udf_timestamp create_time;
+  struct grub_udf_timestamp attr_time;
+  grub_uint32_t checkpoint;
+  grub_uint32_t reserved;
+  struct grub_udf_long_ad extended_attr_icb;
+  struct grub_udf_long_ad streamdir_icb;
+  struct grub_udf_regid imp_ident;
+  grub_uint64_t unique_id;
+  grub_uint32_t ext_attr_length;
+  grub_uint32_t alloc_descs_length;
+  grub_uint8_t ext_attr[1832];
+} __attribute__ ((packed));
+
+struct grub_udf_vrs
+{
+  grub_uint8_t type;
+  grub_uint8_t magic[5];
+  grub_uint8_t version;
+} __attribute__ ((packed));
+
+struct grub_udf_avdp
+{
+  struct grub_udf_tag tag;
+  struct grub_udf_extent_ad vds;
+} __attribute__ ((packed));
+
+struct grub_udf_pd
+{
+  struct grub_udf_tag tag;
+  grub_uint32_t seq_num;
+  grub_uint16_t flags;
+  grub_uint16_t part_num;
+  struct grub_udf_regid contents;
+  grub_uint8_t contents_use[128];
+  grub_uint32_t access_type;
+  grub_uint32_t start;
+  grub_uint32_t length;
+} __attribute__ ((packed));
+
+struct grub_udf_partmap
+{
+  grub_uint8_t type;
+  grub_uint8_t length;
+  union
+  {
+    struct
+    {
+      grub_uint16_t seq_num;
+      grub_uint16_t part_num;
+    } type1;
+
+    struct
+    {
+      grub_uint8_t ident[62];
+    } type2;
+  };
+};
+
+struct grub_udf_lvd
+{
+  struct grub_udf_tag tag;
+  grub_uint32_t seq_num;
+  struct grub_udf_charspec charset;
+  grub_uint8_t ident[128];
+  grub_uint32_t bsize;
+  struct grub_udf_regid domain_ident;
+  struct grub_udf_long_ad root_fileset;
+  grub_uint32_t map_table_length;
+  grub_uint32_t num_part_maps;
+  struct grub_udf_regid imp_ident;
+  grub_uint8_t imp_use[128];
+  struct grub_udf_extent_ad integrity_seq_ext;
+  grub_uint8_t part_maps[1608];
+} __attribute__ ((packed));
+
+struct grub_udf_data
+{
+  grub_disk_t disk;
+  struct grub_udf_lvd lvd;
+  struct grub_udf_pd pds[GRUB_UDF_MAX_PDS];
+  struct grub_udf_partmap *pms[GRUB_UDF_MAX_PMS];
+  struct grub_udf_long_ad root_icb;
+  int npd, npm;
+};
+
+struct grub_fshelp_node
+{
+  struct grub_udf_data *data;
+  union
+  {
+    struct grub_udf_file_entry fe;
+    struct grub_udf_extended_file_entry efe;
+  };
+  int part_ref;
+};
+
+#ifndef GRUB_UTIL
+static grub_dl_t my_mod;
+#endif
+
+static grub_uint32_t
+grub_udf_get_block (struct grub_udf_data *data,
+		    grub_uint16_t part_ref, grub_uint32_t block)
+{
+  part_ref = U16 (part_ref);
+
+  if (part_ref >= data->npm)
+    {
+      grub_error (GRUB_ERR_BAD_FS, "invalid part ref");
+      return 0;
+    }
+
+  return (U32 (data->pds[data->pms[part_ref]->type1.part_num].start)
+          + U32 (block));
+}
+
+static grub_err_t
+grub_udf_read_icb (struct grub_udf_data *data,
+		   struct grub_udf_long_ad *icb,
+		   struct grub_fshelp_node *node)
+{
+  grub_uint32_t block;
+
+  block = grub_udf_get_block (data,
+			      icb->block.part_ref,
+                              icb->block.block_num);
+
+  if (grub_errno)
+    return grub_errno;
+
+  if (grub_disk_read (data->disk, block << GRUB_UDF_LOG2_BLKSZ, 0,
+		      sizeof (struct grub_udf_file_entry),
+		      (char *) &node->fe))
+    return grub_errno;
+
+  if ((U16 (node->fe.tag.tag_ident) != GRUB_UDF_TAG_IDENT_FE) &&
+      (U16 (node->fe.tag.tag_ident) != GRUB_UDF_TAG_IDENT_EFE))
+    return grub_error (GRUB_ERR_BAD_FS, "invalid fe/efe descriptor");
+
+  node->part_ref = icb->block.part_ref;
+  node->data = data;
+  return 0;
+}
+
+static int
+grub_udf_read_block (grub_fshelp_node_t node, int fileblock)
+{
+  char *ptr;
+  int len;
+
+  if (U16 (node->fe.tag.tag_ident) == GRUB_UDF_TAG_IDENT_FE)
+    {
+      ptr = (char *) &node->fe.ext_attr[0] + U32 (node->fe.ext_attr_length);
+      len = U32 (node->fe.alloc_descs_length);
+    }
+  else
+    {
+      ptr = (char *) &node->efe.ext_attr[0] + U32 (node->efe.ext_attr_length);
+      len = U32 (node->efe.alloc_descs_length);
+    }
+
+  if ((U16 (node->fe.icbtag.flags) & GRUB_UDF_ICBTAG_FLAG_AD_MASK)
+      == GRUB_UDF_ICBTAG_FLAG_AD_SHORT)
+    {
+      struct grub_udf_short_ad *ad = (struct grub_udf_short_ad *) ptr;
+
+      len /= sizeof (struct grub_udf_short_ad);
+      while (len > 0)
+	{
+	  if (fileblock < (int) U32 (ad->length))
+	    return ((U32 (ad->position) & GRUB_UDF_EXT_MASK) ? 0 :
+                    (grub_udf_get_block (node->data,
+                                         node->part_ref,
+                                         ad->position)
+                     + fileblock));
+
+	  fileblock -= U32 (ad->length);
+	  ad++;
+	  len--;
+	}
+    }
+  else
+    {
+      struct grub_udf_long_ad *ad = (struct grub_udf_long_ad *) ptr;
+
+      len /= sizeof (struct grub_udf_long_ad);
+      while (len > 0)
+	{
+	  if (fileblock < (int) U32 (ad->length))
+	    return ((U32 (ad->block.block_num) & GRUB_UDF_EXT_MASK) ?  0 :
+                    (grub_udf_get_block (node->data,
+                                         ad->block.part_ref,
+                                         ad->block.block_num)
+                    + fileblock));
+
+	  fileblock -= U32 (ad->length);
+	  ad++;
+	  len--;
+	}
+    }
+
+  return 0;
+}
+
+static grub_ssize_t
+grub_udf_read_file (grub_fshelp_node_t node,
+		    void NESTED_FUNC_ATTR
+		    (*read_hook) (grub_disk_addr_t sector,
+				  unsigned offset, unsigned length),
+		    int pos, grub_size_t len, char *buf)
+{
+  switch (U16 (node->fe.icbtag.flags) & GRUB_UDF_ICBTAG_FLAG_AD_MASK)
+    {
+    case GRUB_UDF_ICBTAG_FLAG_AD_IN_ICB:
+      {
+	char *ptr;
+
+	ptr = ((U16 (node->fe.tag.tag_ident) == GRUB_UDF_TAG_IDENT_FE) ?
+	       ((char *) &node->fe.ext_attr[0]
+                + U32 (node->fe.ext_attr_length)) :
+	       ((char *) &node->efe.ext_attr[0]
+                + U32 (node->efe.ext_attr_length)));
+
+	grub_memcpy (buf, ptr + pos, len);
+
+	return len;
+      }
+
+    case GRUB_UDF_ICBTAG_FLAG_AD_EXT:
+      grub_error (GRUB_ERR_BAD_FS, "invalid extent type");
+      return 0;
+    }
+
+  return  grub_fshelp_read_file (node->data->disk, node, read_hook,
+                                 pos, len, buf, grub_udf_read_block,
+                                 U64 (node->fe.file_size),
+                                 GRUB_UDF_LOG2_BLKSZ);
+}
+
+static int sblocklist[] = { 256, 512, 0 };
+
+static struct grub_udf_data *
+grub_udf_mount (grub_disk_t disk)
+{
+  struct grub_udf_data *data = 0;
+  struct grub_udf_fileset root_fs;
+  int *sblklist = sblocklist;
+  grub_uint32_t block;
+  int i;
+
+  data = grub_malloc (sizeof (struct grub_udf_data));
+  if (!data)
+    return 0;
+
+  data->disk = disk;
+
+  /* Search for Volume Recognition Sequence (VRS).  */
+  for (block = 16;; block++)
+    {
+      struct grub_udf_vrs vrs;
+
+      if (grub_disk_read (disk, block << GRUB_UDF_LOG2_BLKSZ, 0,
+			  sizeof (struct grub_udf_vrs), (char *) &vrs))
+	{
+	  grub_error (GRUB_ERR_BAD_FS, "not an udf filesystem");
+	  goto fail;
+	}
+
+      if ((!grub_memcmp (vrs.magic, GRUB_UDF_STD_IDENT_NSR03, 5)) ||
+	  (!grub_memcmp (vrs.magic, GRUB_UDF_STD_IDENT_NSR02, 5)))
+	break;
+
+      if ((grub_memcmp (vrs.magic, GRUB_UDF_STD_IDENT_BEA01, 5)) &&
+	  (grub_memcmp (vrs.magic, GRUB_UDF_STD_IDENT_BOOT2, 5)) &&
+	  (grub_memcmp (vrs.magic, GRUB_UDF_STD_IDENT_CD001, 5)) &&
+	  (grub_memcmp (vrs.magic, GRUB_UDF_STD_IDENT_CDW02, 5)) &&
+	  (grub_memcmp (vrs.magic, GRUB_UDF_STD_IDENT_TEA01, 5)))
+	{
+	  grub_error (GRUB_ERR_BAD_FS, "not an udf filesystem");
+	  goto fail;
+	}
+    }
+
+  /* Search for Anchor Volume Descriptor Pointer (AVDP).  */
+  while (1)
+    {
+      struct grub_udf_avdp avdp;
+
+      if (grub_disk_read (disk, *sblklist << GRUB_UDF_LOG2_BLKSZ, 0,
+			  sizeof (struct grub_udf_avdp), (char *) &avdp))
+	{
+	  grub_error (GRUB_ERR_BAD_FS, "not an udf filesystem");
+	  goto fail;
+	}
+
+      if (U16 (avdp.tag.tag_ident) == GRUB_UDF_TAG_IDENT_AVDP)
+	{
+	  block = U32 (avdp.vds.start);
+	  break;
+	}
+
+      sblklist++;
+      if (*sblklist == 0)
+	{
+	  grub_error (GRUB_ERR_BAD_FS, "not an udf filesystem");
+	  goto fail;
+	}
+    }
+
+  data->npd = data->npm = 0;
+  /* Locate Partiton Descriptor (PD) and Logical Volume Descriptor (LVD).  */
+  while (1)
+    {
+      struct grub_udf_tag tag;
+
+      if (grub_disk_read (disk, block << GRUB_UDF_LOG2_BLKSZ, 0,
+			  sizeof (struct grub_udf_tag), (char *) &tag))
+	{
+	  grub_error (GRUB_ERR_BAD_FS, "not an udf filesystem");
+	  goto fail;
+	}
+
+      tag.tag_ident = U16 (tag.tag_ident);
+      if (tag.tag_ident == GRUB_UDF_TAG_IDENT_PD)
+	{
+	  if (data->npd >= GRUB_UDF_MAX_PDS)
+	    {
+	      grub_error (GRUB_ERR_BAD_FS, "too many PDs");
+	      goto fail;
+	    }
+
+	  if (grub_disk_read (disk, block << GRUB_UDF_LOG2_BLKSZ, 0,
+			      sizeof (struct grub_udf_pd),
+			      (char *) &data->pds[data->npd]))
+	    {
+	      grub_error (GRUB_ERR_BAD_FS, "not an udf filesystem");
+	      goto fail;
+	    }
+
+	  data->npd++;
+	}
+      else if (tag.tag_ident == GRUB_UDF_TAG_IDENT_LVD)
+	{
+	  int i;
+
+	  struct grub_udf_partmap *ppm;
+
+	  if (grub_disk_read (disk, block << GRUB_UDF_LOG2_BLKSZ, 0,
+			      sizeof (struct grub_udf_lvd),
+			      (char *) &data->lvd))
+	    {
+	      grub_error (GRUB_ERR_BAD_FS, "not an udf filesystem");
+	      goto fail;
+	    }
+
+	  if (data->npm + U32 (data->lvd.num_part_maps) > GRUB_UDF_MAX_PMS)
+	    {
+	      grub_error (GRUB_ERR_BAD_FS, "too many partition maps");
+	      goto fail;
+	    }
+
+	  ppm = (struct grub_udf_partmap *) &data->lvd.part_maps;
+	  for (i = U32 (data->lvd.num_part_maps); i > 0; i--)
+	    {
+	      if (ppm->type != GRUB_UDF_PARTMAP_TYPE_1)
+		{
+		  grub_error (GRUB_ERR_BAD_FS, "partmap type not supported");
+		  goto fail;
+		}
+
+	      data->pms[data->npm++] = ppm;
+	      ppm = (struct grub_udf_partmap *) ((char *) ppm +
+                                                 U32 (ppm->length));
+	    }
+	}
+      else if (tag.tag_ident > GRUB_UDF_TAG_IDENT_TD)
+	{
+	  grub_error (GRUB_ERR_BAD_FS, "invalid tag ident");
+	  goto fail;
+	}
+      else if (tag.tag_ident == GRUB_UDF_TAG_IDENT_TD)
+	break;
+
+      block++;
+    }
+
+  for (i = 0; i < data->npm; i++)
+    {
+      int j;
+
+      for (j = 0; j < data->npd; j++)
+	if (data->pms[i]->type1.part_num == data->pds[j].part_num)
+	  {
+	    data->pms[i]->type1.part_num = j;
+	    break;
+	  }
+
+      if (j == data->npd)
+	{
+	  grub_error (GRUB_ERR_BAD_FS, "can\'t find PD");
+	  goto fail;
+	}
+    }
+
+  block = grub_udf_get_block (data,
+			      data->lvd.root_fileset.block.part_ref,
+			      data->lvd.root_fileset.block.block_num);
+
+  if (grub_errno)
+    goto fail;
+
+  if (grub_disk_read (disk, block << GRUB_UDF_LOG2_BLKSZ, 0,
+		      sizeof (struct grub_udf_fileset), (char *) &root_fs))
+    {
+      grub_error (GRUB_ERR_BAD_FS, "not an udf filesystem");
+      goto fail;
+    }
+
+  if (U16 (root_fs.tag.tag_ident) != GRUB_UDF_TAG_IDENT_FSD)
+    {
+      grub_error (GRUB_ERR_BAD_FS, "invalid fileset descriptor");
+      goto fail;
+    }
+
+  data->root_icb = root_fs.root_icb;
+
+  return data;
+
+fail:
+  grub_free (data);
+  return 0;
+}
+
+static int
+grub_udf_iterate_dir (grub_fshelp_node_t dir,
+		      int NESTED_FUNC_ATTR
+		      (*hook) (const char *filename,
+			       enum grub_fshelp_filetype filetype,
+			       grub_fshelp_node_t node))
+{
+  grub_fshelp_node_t child;
+  struct grub_udf_file_ident dirent;
+  grub_uint32_t offset = 0;
+
+  child = grub_malloc (sizeof (struct grub_fshelp_node));
+  if (!child)
+    return 0;
+
+  /* The current directory is not stored.  */
+  grub_memcpy ((char *) child, (char *) dir,
+	       sizeof (struct grub_fshelp_node));
+
+  if (hook (".", GRUB_FSHELP_DIR, child))
+    return 1;
+
+  while (offset < U64 (dir->fe.file_size))
+    {
+      if (grub_udf_read_file (dir, 0, offset, sizeof (dirent),
+			      (char *) &dirent) != sizeof (dirent))
+	return 0;
+
+      if (U16 (dirent.tag.tag_ident) != GRUB_UDF_TAG_IDENT_FID)
+	{
+	  grub_error (GRUB_ERR_BAD_FS, "invalid fid tag");
+	  return 0;
+	}
+
+      child = grub_malloc (sizeof (struct grub_fshelp_node));
+      if (!child)
+	return 0;
+
+      if (grub_udf_read_icb (dir->data, &dirent.icb, child))
+	return 0;
+
+      offset += sizeof (dirent) + U16 (dirent.imp_use_length);
+      if (dirent.characteristics & GRUB_UDF_FID_CHAR_PARENT)
+	{
+	  /* This is the parent directory.  */
+	  if (hook ("..", GRUB_FSHELP_DIR, child))
+	    return 1;
+	}
+      else
+	{
+	  enum grub_fshelp_filetype type;
+	  char filename[dirent.file_ident_length + 1];
+
+	  type = ((dirent.characteristics & GRUB_UDF_FID_CHAR_DIRECTORY) ?
+		  (GRUB_FSHELP_DIR) : (GRUB_FSHELP_REG));
+
+	  if ((grub_udf_read_file (dir, 0, offset,
+				   dirent.file_ident_length, filename))
+	      != dirent.file_ident_length)
+	    return 0;
+
+	  filename[dirent.file_ident_length] = 0;
+	  if (hook (&filename[1], type, child))
+	    return 1;
+	}
+
+      /* Align to dword boundary.  */
+      offset = (offset + dirent.file_ident_length + 3) & (~3);
+    }
+
+  return 0;
+}
+
+static grub_err_t
+grub_udf_dir (grub_device_t device, const char *path,
+	      int (*hook) (const char *filename, int dir))
+{
+  struct grub_udf_data *data = 0;
+  struct grub_fshelp_node rootnode;
+  struct grub_fshelp_node *foundnode;
+
+  auto int NESTED_FUNC_ATTR iterate (const char *filename,
+				     enum grub_fshelp_filetype filetype,
+				     grub_fshelp_node_t node);
+
+  int NESTED_FUNC_ATTR iterate (const char *filename,
+				enum grub_fshelp_filetype filetype,
+				grub_fshelp_node_t node)
+  {
+    grub_free (node);
+
+    if (filetype == GRUB_FSHELP_DIR)
+      return hook (filename, 1);
+    else
+      return hook (filename, 0);
+
+    return 0;
+  }
+
+#ifndef GRUB_UTIL
+  grub_dl_ref (my_mod);
+#endif
+
+  data = grub_udf_mount (device->disk);
+  if (!data)
+    goto fail;
+
+  if (grub_udf_read_icb (data, &data->root_icb, &rootnode))
+    goto fail;
+
+  if (grub_fshelp_find_file (path, &rootnode,
+			     &foundnode,
+			     grub_udf_iterate_dir, 0, GRUB_FSHELP_DIR))
+    goto fail;
+
+  grub_udf_iterate_dir (foundnode, iterate);
+
+  if (foundnode != &rootnode)
+    grub_free (foundnode);
+
+fail:
+  grub_free (data);
+
+#ifndef GRUB_UTIL
+  grub_dl_unref (my_mod);
+#endif
+
+  return grub_errno;
+}
+
+static grub_err_t
+grub_udf_open (struct grub_file *file, const char *name)
+{
+  struct grub_udf_data *data;
+  struct grub_fshelp_node rootnode;
+  struct grub_fshelp_node *foundnode;
+
+#ifndef GRUB_UTIL
+  grub_dl_ref (my_mod);
+#endif
+
+  data = grub_udf_mount (file->device->disk);
+  if (!data)
+    goto fail;
+
+  if (grub_udf_read_icb (data, &data->root_icb, &rootnode))
+    goto fail;
+
+  if (grub_fshelp_find_file (name, &rootnode,
+			     &foundnode,
+			     grub_udf_iterate_dir, 0, GRUB_FSHELP_REG))
+    goto fail;
+
+  file->data = foundnode;
+  file->offset = 0;
+  file->size = U64 (foundnode->fe.file_size);
+
+  return 0;
+
+fail:
+#ifndef GRUB_UTIL
+  grub_dl_unref (my_mod);
+#endif
+
+  grub_free (data);
+
+  return grub_errno;
+}
+
+static grub_ssize_t
+grub_udf_read (grub_file_t file, char *buf, grub_size_t len)
+{
+  struct grub_fshelp_node *node = (struct grub_fshelp_node *) file->data;
+
+  return grub_udf_read_file (node, file->read_hook, file->offset, len, buf);
+}
+
+static grub_err_t
+grub_udf_close (grub_file_t file)
+{
+  if (file->data)
+    {
+      struct grub_fshelp_node *node = (struct grub_fshelp_node *) file->data;
+
+      grub_free (node->data);
+      grub_free (node);
+    }
+
+#ifndef GRUB_UTIL
+  grub_dl_unref (my_mod);
+#endif
+
+  return GRUB_ERR_NONE;
+}
+
+static grub_err_t
+grub_udf_label (grub_device_t device, char **label)
+{
+  struct grub_udf_data *data;
+  data = grub_udf_mount (device->disk);
+
+  if (data)
+    {
+      *label = grub_strdup ((char *) &data->lvd.ident[1]);
+      grub_free (data);
+    }
+  else
+    *label = 0;
+
+  return grub_errno;
+}
+
+static struct grub_fs grub_udf_fs = {
+  .name = "udf",
+  .dir = grub_udf_dir,
+  .open = grub_udf_open,
+  .read = grub_udf_read,
+  .close = grub_udf_close,
+  .label = grub_udf_label,
+  .next = 0
+};
+
+GRUB_MOD_INIT (udf)
+{
+  grub_fs_register (&grub_udf_fs);
+#ifndef GRUB_UTIL
+  my_mod = mod;
+#endif
+}
+
+GRUB_MOD_FINI (udf)
+{
+  grub_fs_unregister (&grub_udf_fs);
+}

-- 
Bean


