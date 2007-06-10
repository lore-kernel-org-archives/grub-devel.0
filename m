Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HxQun-0002qv-KK
	for mharc-grub-devel@gnu.org; Sun, 10 Jun 2007 13:09:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HxQum-0002qD-BV
	for grub-devel@gnu.org; Sun, 10 Jun 2007 13:09:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HxQul-0002pX-8I
	for grub-devel@gnu.org; Sun, 10 Jun 2007 13:09:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HxQul-0002pU-3G
	for grub-devel@gnu.org; Sun, 10 Jun 2007 13:09:19 -0400
Received: from ug-out-1314.google.com ([66.249.92.175])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shirishag75@gmail.com>) id 1HxQuk-0007VC-Ox
	for grub-devel@gnu.org; Sun, 10 Jun 2007 13:09:19 -0400
Received: by ug-out-1314.google.com with SMTP id 34so1460970ugf
	for <grub-devel@gnu.org>; Sun, 10 Jun 2007 10:09:17 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=hw5JFai030gIUPZQyRBootvaQM4cFb5MGBBNs3U2zSI090zNOCNkFNkRez7+iAUO3DLXCDYuHnDp/LDnsEmKPkdzZb8mDcAR0dgcql2mxRT10wOn0y1C9XPChWz4SQBzabMu9yTsH6AtAU98jeZDRWYiuqG4qT12RVa9Y9/oK10=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=k3RfRDfHwE8C/dNNtgMpAR5rGVtt9+92O3FLOxrFrD3kDdhZMUN3DIfzboWCyYsiGu6E+r4bG6vnP0KJndaykZbvPBVmKKqt9Fuqx1GTNlqRKGfDQVHqDb1gjNIOVlvfI13ya3zbbxCFnZLR9htwzqe6KbKlKO3BUogg3Z0qZaY=
Received: by 10.78.185.15 with SMTP id i15mr1870665huf.1181495357137;
	Sun, 10 Jun 2007 10:09:17 -0700 (PDT)
Received: by 10.78.191.20 with HTTP; Sun, 10 Jun 2007 10:09:17 -0700 (PDT)
Message-ID: <511f47f50706101009j577262b5t68fe13a747c29722@mail.gmail.com>
Date: Sun, 10 Jun 2007 22:39:17 +0530
From: shirish <shirishag75@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Some comments on grub2 on gutsy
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
X-List-Received-Date: Sun, 10 Jun 2007 17:09:20 -0000

Hi there,
           I just installed Grub2 yesterday which installed 2 other
packages like :-

 aptitude show grub2
Package: grub2
State: installed
Automatically installed: no
Version: 1.95+20070604-1ubuntu1
Priority: extra
Section: universe/admin
Maintainer: Ubuntu MOTU Developers <ubuntu-motu@lists.ubuntu.com>
Uncompressed Size: 156k
Depends: debconf, grub-pc
Description: GRand Unified Bootloader, version 2 (dummy package)
 This is a dummy transitional package to handle GRUB 2 upgrades.  It
can be safely removed.

aptitude show grub-pc
Package: grub-pc
State: installed
Automatically installed: yes
Version: 1.95+20070604-1ubuntu1
Priority: extra
Section: universe/admin
Maintainer: Ubuntu MOTU Developers <ubuntu-motu@lists.ubuntu.com>
Uncompressed Size: 2400k
Depends: libc6 (>= 2.5-5), liblzo2-2
Conflicts: pupa, grub
Replaces: pupa, grub, grub2 (< 1.95+20070604-1ubuntu1)
Provides: grub
Description: GRand Unified Bootloader, version 2 (PC/BIOS version)
 GRUB 2 (also known as PUPA) is the Preliminary Universal Programming
Architecture for GRUB. It is a research project for the next
 generation of GNU GRUB. The most important goal is to make GNU GRUB
cleaner, safer, more robust, more powerful, and more portable.

 GRUB 2 targets at the following goals:

 * Scripting support, such as conditionals, loops, variables and functions.
 * Graphical interface.
 * Dynamic loading of modules in order to extend itself at the run
time rather than at the build time.
 * Portability for various architectures.
 * Internationalization. This includes support for non-ASCII character
code, message catalogs like gettext, fonts, graphics console, and so
   on.
 * Real memory management, to make GNU GRUB more extensible.
 * Modular, hierarchical, object-oriented framework for file systems,
files, devices, drives, terminals, commands, partition tables and OS
   loaders.
 * Cross-platform installation which allows for installing GRUB from a
different architecture.
 * Rescue mode saves unbootable cases. Stage 1.5 was eliminated.
 * Fix design mistakes in GRUB Legacy, which could not be solved for
backward-compatibility, such as the way of numbering partitions.

 This package contains a version of GRUB that has been built for use
with traditional PC/BIOS architecture.

Content of /boot/grub

 ls -la
total 656
drwxr-xr-x 2 root root   4096 2007-06-10 22:30 .
drwxr-xr-x 3 root root   4096 2007-06-09 04:55 ..
-rw-r--r-- 1 root root   2256 2007-06-09 14:19 acorn.mod
-rw-r--r-- 1 root root   4840 2007-06-09 14:19 affs.mod
-rw-r--r-- 1 root root   2600 2007-06-09 14:19 amiga.mod
-rw-r--r-- 1 root root   2704 2007-06-09 14:19 apple.mod
-rw-r--r-- 1 root root   2600 2007-06-09 14:19 bitmap.mod
-rw-r--r-- 1 root root   2132 2007-06-09 14:19 blocklist.mod
-rw-r--r-- 1 root root    512 2007-06-09 14:19 boot.img
-rw-r--r-- 1 root root   1360 2007-06-09 14:19 boot.mod
-rw-r--r-- 1 root root   1880 2007-06-09 14:19 cat.mod
-rw-r--r-- 1 root root   2320 2007-06-09 14:19 _chain.mod
-rw-r--r-- 1 root root   1724 2007-06-09 14:19 chain.mod
-rw-r--r-- 1 root root   2212 2007-06-09 14:19 cmp.mod
-rw-r--r-- 1 root root    528 2007-06-09 14:19 command.lst
-rw-r--r-- 1 root root   1908 2007-06-09 14:19 configfile.mod
-rw-r--r-- 1 root root  27297 2007-06-09 14:19 core.img
-rw-r--r-- 1 root root   1592 2007-06-09 14:19 cpuid.mod
-rw-r--r-- 1 root root    197 2007-06-09 08:03 default
-rw-r--r-- 1 root root     45 2007-06-09 14:19 device.map
-rw-r--r-- 1 root root    512 2007-06-09 14:19 diskboot.img
-rw-r--r-- 1 root root   8660 2007-06-09 08:03 e2fs_stage1_5
-rw-r--r-- 1 root root   4492 2007-06-09 14:19 elf.mod
-rw-r--r-- 1 root root   4268 2007-06-09 14:19 ext2.mod
-rw-r--r-- 1 root root   4900 2007-06-09 14:19 fat.mod
-rw-r--r-- 1 root root   8452 2007-06-09 08:03 fat_stage1_5
-rw-r--r-- 1 root root   2576 2007-06-09 14:19 font.mod
-rw-r--r-- 1 root root   2592 2007-06-09 14:19 fshelp.mod
-rw-r--r-- 1 root root     56 2007-06-09 14:19 fs.lst
-rw-r--r-- 1 root root   6716 2007-06-09 14:19 gfxterm.mod
-rw-r--r-- 1 root root   2796 2007-06-09 14:19 gpt.mod
-r--r--r-- 1 root root   1034 2007-06-10 22:30 grub.cfg
-rw-r--r-- 1 root root   8232 2007-06-09 14:19 gzio.mod
-rw-r--r-- 1 root root   1536 2007-06-09 14:19 halt.mod
-rw-r--r-- 1 root root   1288 2007-06-09 14:19 hello.mod
-rw-r--r-- 1 root root   1988 2007-06-09 14:19 help.mod
-rw-r--r-- 1 root root   6500 2007-06-09 14:19 hfs.mod
-rw-r--r-- 1 root root   6400 2007-06-09 14:19 hfsplus.mod
-rw-r--r-- 1 root root     15 2007-06-09 08:04 installed-version
-rw-r--r-- 1 root root   5196 2007-06-09 14:19 iso9660.mod
-rw-r--r-- 1 root root   5140 2007-06-09 14:19 jfs.mod
-rw-r--r-- 1 root root   9152 2007-06-09 08:03 jfs_stage1_5
-rw-r--r-- 1 root root  31128 2007-06-09 14:19 kernel.img
-rw-r--r-- 1 root root   4876 2007-06-09 14:19 _linux.mod
-rw-r--r-- 1 root root   1576 2007-06-09 14:19 linux.mod
-rw-r--r-- 1 root root   3212 2007-06-09 14:19 loopback.mod
-rw-r--r-- 1 root root   3864 2007-06-09 14:19 ls.mod
-rw-r--r-- 1 root root   5128 2007-06-09 14:19 lvm.mod
-rw-r--r-- 1 root root   4221 2007-06-10 22:30 menu.lst
-rw-r--r-- 1 root root   4220 2007-06-09 14:20 menu.lst~
-rw-r--r-- 1 root root   4328 2007-06-09 14:19 minix.mod
-rw-r--r-- 1 root root   7860 2007-06-09 08:03 minix_stage1_5
-rw-r--r-- 1 root root    687 2007-06-09 14:19 moddep.lst
-rw-r--r-- 1 root root   5180 2007-06-09 14:19 _multiboot.mod
-rw-r--r-- 1 root root   1632 2007-06-09 14:19 multiboot.mod
-rw-r--r-- 1 root root  39400 2007-06-09 14:19 normal.mod
-rw-r--r-- 1 root root   3340 2007-06-09 14:19 pc.mod
-rw-r--r-- 1 root root   2204 2007-06-09 14:19 play.mod
-rw-r--r-- 1 root root   1024 2007-06-09 14:19 pxeboot.img
-rw-r--r-- 1 root root   4296 2007-06-09 14:19 raid.mod
-rw-r--r-- 1 root root   1272 2007-06-09 14:19 reboot.mod
-rw-r--r-- 1 root root  10132 2007-06-09 08:03 reiserfs_stage1_5
-rw-r--r-- 1 root root   3168 2007-06-09 14:19 search.mod
-rw-r--r-- 1 root root   4360 2007-06-09 14:19 sfs.mod
-rw-r--r-- 1 root root    512 2007-06-09 08:03 stage1
-rw-r--r-- 1 root root 110260 2007-06-09 08:04 stage2
-rw-r--r-- 1 root root   2552 2007-06-09 14:19 sun.mod
-rw-r--r-- 1 root root   1880 2007-06-09 14:19 terminal.mod
-rw-r--r-- 1 root root   7040 2007-06-09 14:19 terminfo.mod
-rw-r--r-- 1 root root   1664 2007-06-09 14:19 test.mod
-rw-r--r-- 1 root root   2952 2007-06-09 14:19 tga.mod
-rw-r--r-- 1 root root   4724 2007-06-09 14:19 ufs.mod
-rw-r--r-- 1 root root   2200 2007-06-09 14:19 vbeinfo.mod
-rw-r--r-- 1 root root  13944 2007-06-09 14:19 vbe.mod
-rw-r--r-- 1 root root   3076 2007-06-09 14:19 vbetest.mod
-rw-r--r-- 1 root root   3824 2007-06-09 14:19 video.mod
-rw-r--r-- 1 root root   2788 2007-06-09 14:19 videotest.mod
-rw-r--r-- 1 root root   6912 2007-06-09 14:19 xfs.mod
-rw-r--r-- 1 root root   9980 2007-06-09 08:03 xfs_stage1_5


On the GRUB menu apart from the regular entries there is also a
chainload to GRUB 2. When I enter that I get a menu similar to GRUB
menu but without any entries. Dunno why it is there, can anybody
explain ?

This is just a comment on how it looks on gutsy, nothing else, sorry
if its out of line of context of the mailing list.

 Carry on the good work. Cheers !
-- 
          Shirish Agarwal
  This email is licensed under http://creativecommons.org/licenses/by-nc/3.0/

065C 6D79 A68C E7EA 52B3  8D70 950D 53FB 729A 8B17


