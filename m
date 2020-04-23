Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jRkaV-0002B3-GW
	for mharc-grub-devel@gnu.org; Thu, 23 Apr 2020 18:44:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39892)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <hun@n-dimensional.de>) id 1jRkaR-00028M-HI
 for grub-devel@gnu.org; Thu, 23 Apr 2020 18:44:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <hun@n-dimensional.de>) id 1jRkaP-0007On-P9
 for grub-devel@gnu.org; Thu, 23 Apr 2020 18:44:51 -0400
Received: from mailout02.mx.bawue.net ([193.7.176.63]:56047)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hun@n-dimensional.de>)
 id 1jRkaL-0007LG-Oh
 for grub-devel@gnu.org; Thu, 23 Apr 2020 18:44:47 -0400
Received: from infty.fritz.box (p5B0825D9.dip0.t-ipconnect.de [91.8.37.217])
 (Authenticated sender: pdim@bawue.de)
 by smtp.bawue.net (Postfix) with ESMTPSA id CA90A20484;
 Fri, 24 Apr 2020 00:44:40 +0200 (CEST)
From: Hans Ulrich Niedermann <hun@n-dimensional.de>
To: grub-devel@gnu.org
Cc: Hans Ulrich Niedermann <hun@n-dimensional.de>
Subject: [PATCH 5/5] gitignore: Add a few forgotten file patterns
Date: Fri, 24 Apr 2020 00:43:51 +0200
Message-Id: <20200423224351.413371-6-hun@n-dimensional.de>
X-Mailer: git-send-email 2.25.3
In-Reply-To: <20200423224351.413371-1-hun@n-dimensional.de>
References: <20200423224351.413371-1-hun@n-dimensional.de>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanner: SAV Dynamic Interface 2.6.0, Engine: 3.77.1, SAV: 5.74
 (4DC516D4) on relay01.mx.bawue.net using milter-sssp 0.1.0
X-Virus-Scan: Found to be clean.
Received-SPF: pass client-ip=193.7.176.63; envelope-from=hun@n-dimensional.de;
 helo=mailout02.mx.bawue.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/23 18:44:30
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Received-From: 193.7.176.63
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
X-List-Received-Date: Thu, 23 Apr 2020 22:44:52 -0000

Add a few patterns to .gitignore to cover files which are generated
by building grub ("make", "make check", "make dist") but which have
been forgotten in the past.

Signed-off-by: Hans Ulrich Niedermann <hun@n-dimensional.de>
---
 .gitignore | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/.gitignore b/.gitignore
index 50a023205..678e829aa 100644
--- a/.gitignore
+++ b/.gitignore
@@ -59,6 +59,7 @@ widthspec.bin
 /10_*
 /20_linux_xen
 /30_os-prober
+/30_uefi-firmware
 /40_custom
 /41_custom
 /ABOUT-NLS
@@ -66,11 +67,13 @@ widthspec.bin
 /ahci_test
 /ascii.h
 /autom4te.cache/
+/btrfs_test
 /build-aux/
 /build-grub-gen-asciih
 /build-grub-gen-widthspec
 /build-grub-mkfont
 /cdboot_test
+/ChangeLog
 /cmp_test
 /compile
 /config-util.h
@@ -83,8 +86,11 @@ widthspec.bin
 /config.sub
 /configure
 /core_compress_test
+/cpio_test
+/date_test
 /depcomp
 /docs/*.info
+/docs/*.info-[0-9]*
 /docs/stamp-1
 /docs/stamp-vti
 /docs/version-dev.texi
@@ -93,11 +99,18 @@ widthspec.bin
 /example_grub_script_test
 /example_scripted_test
 /example_unit_test
+/exfat_test
+/ext234_test
+/f2fs_test
+/fat_test
 /fddboot_test
+/file_filter_test
 /garbage-gen
 /garbage-gen.exe
 /gettext_strings_test
 /gnulib
+/grub-2.[0-9]*/
+/grub-2.[0-9]*.tar.gz
 /grub-bios-setup
 /grub-bios-setup.exe
 /grub_cmd_date
@@ -105,6 +118,8 @@ widthspec.bin
 /grub_cmd_regexp
 /grub_cmd_set_date
 /grub_cmd_sleep
+/grub_cmd_test
+/grub_cmd_tr
 /grub-core/*.module
 /grub-core/*.module.exe
 /grub-core/*.pp
@@ -196,20 +211,27 @@ widthspec.bin
 /gzcompress_test
 /hddboot_test
 /help_test
+/hfs_test
+/hfsplus_test
 /INSTALL.grub
 /install-sh
 /include/grub/cpu
 /include/grub/gcrypt/g10lib.h
 /include/grub/gcrypt/gcrypt.h
 /include/grub/machine
+/iso9660_test
+/jfs_test
 /lib/libgcrypt-grub
 /libgrub_a_init.c
 /lzocompress_test
 /m4/
 /Makefile.util.am
 /Makefile.utilgcry.def
+/minixfs_test
 /missing
 /netboot_test
+/nilfs2_test
+/ntfs_test
 /ohci_test
 /partmap_test
 /pata_test
@@ -230,11 +252,22 @@ widthspec.bin
 /printf_test
 /priority_queue_unit_test
 /pseries_test
+/reiserfs_test
+/romfs_test
+/squashfs_test
 /stamp-h
 /stamp-h.in
 /stamp-h1
+/syslinux_test
+/tar_test
+/test_sha512sum
+/test_unset
+/tests/syslinux/ubuntu10.04_grub.cfg
 /texinfo.tex
+/udf_test
 /uhci_test
 /util/bash-completion.d/grub
 /widthspec.h
+/xfs_test
 /xzcompress_test
+/zfs_test
-- 
2.25.3


