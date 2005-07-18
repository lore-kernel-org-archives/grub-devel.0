Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Duccr-00078D-TC
	for mharc-grub-devel@gnu.org; Mon, 18 Jul 2005 16:54:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DuccY-0006sC-Nn
	for grub-devel@gnu.org; Mon, 18 Jul 2005 16:53:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DuccJ-0006nS-IR
	for grub-devel@gnu.org; Mon, 18 Jul 2005 16:53:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DuccJ-0006hk-0f
	for grub-devel@gnu.org; Mon, 18 Jul 2005 16:53:35 -0400
Received: from [204.127.131.117] (helo=mtiwmhc13.worldnet.att.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Duccj-0007l6-C0
	for grub-devel@gnu.org; Mon, 18 Jul 2005 16:54:01 -0400
Received: from who7 (h-67-102-0-197.nycmny83.dynamic.covad.net[67.102.0.197])
	by worldnet.att.net (mtiwmhc13) with SMTP
	id <2005071820444011300q14eve>; Mon, 18 Jul 2005 20:44:40 +0000
From: "Gregg C Levine" <hansolofalcon@worldnet.att.net>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Mon, 18 Jul 2005 16:45:38 -0400
Message-ID: <000101c58bd9$a8c257c0$6401a8c0@who7>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.6626
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2800.1409
Importance: Normal
Subject: Configure script does not find LZO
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
X-List-Received-Date: Mon, 18 Jul 2005 20:53:54 -0000

Hello from Gregg C Levine
Well now I've started my attempts. I found that I needed to build the
LZO library. Found it, and built and installed version 2.01 of the
library. Now something else happens with the configure script. It just
plain ignores the presence of the library which is in the default
directory of /usr/local/lib, please see the script file presented
below my signature.
-----
Gregg C Levine hansolofalcon@worldnet.att.net
---
"Remember the Force will be with you. Always." Obi-Wan Kenobi=20
----
Script started on Mon 18 Jul 2005 04:32:55 PM EDT
root@who8:/usr/src/grub/grub2# ./configure
checking build system type... i686-pc-linux-gnu
checking host system type... i686-pc-linux-gnu
checking for gcc... gcc
checking for C compiler default output file name... a.out
checking whether the C compiler works... yes
checking whether we are cross compiling... no
checking for suffix of executables...=20
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ANSI C... none needed
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... 64
checking for _LARGE_FILES value needed for large files... no
checking whether optimization for size works... yes
checking whether -falign-loops works... yes
checking if C symbols get an underscore after compilation... no
checking if start is defined by the compiler... no
checking if _start is defined by the compiler... yes
checking if __bss_start is defined by the compiler... yes
checking if edata is defined by the compiler... yes
checking if _edata is defined by the compiler... yes
checking if end is defined by the compiler... yes
checking if _end is defined by the compiler... yes
checking whether addr32 must be in the same line as the instruction...
yes
checking for .code16 addr32 assembler support... yes
checking whether an absolute indirect call/jump must not be prefixed
with an asterisk... no
checking if GCC has the regparm=3D3 bug... no
checking for a BSD-compatible install... /usr/bin/ginstall -c
checking whether make sets $(MAKE)... yes
checking for objcopy... objcopy
checking whether objcopy works for absolute addresses... yes
checking for strip... strip
checking for nm... nm
checking for ld... ld
checking for ruby... no
checking whether byte ordering is bigendian... no
checking how to run the C preprocessor... gcc -E
checking for egrep... grep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for void *... yes
checking size of void *... 4
checking for long... yes
checking size of long... 4
checking for __lzo_init2 in -llzo... no
configure: error: LZO library version 1.02 or later is required
root@who8:/usr/src/grub/grub2# exit
exit

Script done on Mon 18 Jul 2005 04:33:15 PM EDT



