Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EQaDN-0001zc-HY
	for mharc-grub-devel@gnu.org; Fri, 14 Oct 2005 20:47:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EQaDM-0001zW-1I
	for grub-devel@gnu.org; Fri, 14 Oct 2005 20:47:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EQaDK-0001yc-ET
	for grub-devel@gnu.org; Fri, 14 Oct 2005 20:47:55 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EQaDK-0001yZ-BL
	for grub-devel@gnu.org; Fri, 14 Oct 2005 20:47:54 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EQaDK-0002Cn-8Q
	for grub-devel@gnu.org; Fri, 14 Oct 2005 20:47:54 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j9F0lnci005437
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sat, 15 Oct 2005 01:47:51 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EQaDD-0001MH-RS
	for grub-devel@gnu.org; Sat, 15 Oct 2005 01:47:47 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sat, 15 Oct 2005 01:47:47 +0100 (BST)
To: grub-devel@gnu.org
Date: Sat, 15 Oct 2005 01:47:32 +0100
User-Agent: KMail/1.8.2
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1413142.WNuX4OiquX";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200510150147.45096.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: gzio is broken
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
X-List-Received-Date: Sat, 15 Oct 2005 00:47:56 -0000

--nextPart1413142.WNuX4OiquX
Content-Type: multipart/mixed;
  boundary="Boundary-01=_lGFUDeQs4cCFriY"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

--Boundary-01=_lGFUDeQs4cCFriY
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline


Problem 1: In the function test_header, the array buf is accessed via point=
ers
to grub_uint32_t and grub_uint16_t without ensuring correct alignment of the
pointers.  This does not work on ARM.  Fixed by:

2005-10-15  Timothy Baldwin <T.E.Baldwin99@members.leeds.ac.uk>

	* io/gzio.c (test_header): Align buf.

diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/io/gzio.c grub2-split/io/gzio.c
=2D-- grub2-submitted/io/gzio.c	2005-08-22 18:28:59.000000000 +0100
+++ grub2-split/io/gzio.c	2005-10-14 22:49:55.000000000 +0100
@@ -165,7 +165,7 @@ typedef unsigned long ulg;
 static int
 test_header (grub_file_t file)
 {
=2D  unsigned char buf[10];
+  unsigned char buf[10] __attribute__((aligned));
   grub_gzio_t gzio =3D file->data;
=20
   if (grub_file_tell (gzio->file) !=3D 0)



Problem 2: Reading gzip files all at once results in corruption of the data.
It can be exposed by this patch:

diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/commands/cmp.c grub2-split/commands/cmp.c
=2D-- grub2-submitted/commands/cmp.c	2005-08-26 09:04:11.000000000 +0100
+++ grub2-split/commands/cmp.c	2005-10-15 00:44:12.000000000 +0100
@@ -26,7 +26,7 @@
 #include <grub/mm.h>
 #include <grub/gzio.h>
=20
=2D#define BUFFER_SIZE 512
+#define BUFFER_SIZE 1024*1024*4
=20
 static grub_err_t
 grub_cmd_cmp (struct grub_arg_list *state __attribute__ ((unused)),


Test file at:
http://www.majoroak.f2s.com/tim/grub/downloads/grub2-20051007.tar.gz

Valgrind output attached.

=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--Boundary-01=_lGFUDeQs4cCFriY
Content-Type: text/plain;
  charset="us-ascii";
  name="valgrind"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
	filename="valgrind"

=3D=3D5120=3D=3D Memcheck, a memory error detector.
=3D=3D5120=3D=3D Copyright (C) 2002-2005, and GNU GPL'd, by Julian Seward e=
t al.
=3D=3D5120=3D=3D Using LibVEX rev 1367, a library for dynamic binary transl=
ation.
=3D=3D5120=3D=3D Copyright (C) 2004-2005, and GNU GPL'd, by OpenWorks LLP.
=3D=3D5120=3D=3D Using valgrind-3.0.1, a dynamic binary instrumentation fra=
mework.
=3D=3D5120=3D=3D Copyright (C) 2000-2005, and GNU GPL'd, by Julian Seward e=
t al.
=3D=3D5120=3D=3D For more details, rerun with: -v
=3D=3D5120=3D=3D=20
=2D-5120-- DWARF2 CFI reader: unhandled CFI instruction 0:50
=2D-5120-- DWARF2 CFI reader: unhandled CFI instruction 0:50
=3D=3D5120=3D=3D Conditional jump or move depends on uninitialised value(s)
=3D=3D5120=3D=3D    at 0x1B8EC7D3: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8E631C: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8F2BDD: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8E7675: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8E47C6: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D=20
=3D=3D5120=3D=3D Conditional jump or move depends on uninitialised value(s)
=3D=3D5120=3D=3D    at 0x1B8ECB13: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8E631C: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8F2BDD: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8E7675: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8E47C6: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D=20
=3D=3D5120=3D=3D Conditional jump or move depends on uninitialised value(s)
=3D=3D5120=3D=3D    at 0x1B8EC6B6: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8E6376: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8F2BDD: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8E7675: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8E47C6: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D=20
=3D=3D5120=3D=3D Conditional jump or move depends on uninitialised value(s)
=3D=3D5120=3D=3D    at 0x1B8EC6C2: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8E6376: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8F2BDD: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8E7675: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8E47C6: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D=20
=3D=3D5120=3D=3D Conditional jump or move depends on uninitialised value(s)
=3D=3D5120=3D=3D    at 0x1B8EC7D3: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8E6376: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8F2BDD: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8E7675: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D    by 0x1B8E47C6: (within /lib/ld-2.3.5.so)
=3D=3D5120=3D=3D Warning: noted but unhandled ioctl 0x1261 with no size/dir=
ection hints
=3D=3D5120=3D=3D    This could cause spurious value errors to appear.
=3D=3D5120=3D=3D    See README_MISSING_SYSCALL_OR_IOCTL for guidance on wri=
ting a proper wrapper.
=3D=3D5120=3D=3D Warning: noted but unhandled ioctl 0x1261 with no size/dir=
ection hints
=3D=3D5120=3D=3D    This could cause spurious value errors to appear.
=3D=3D5120=3D=3D    See README_MISSING_SYSCALL_OR_IOCTL for guidance on wri=
ting a proper wrapper.
=3D=3D5120=3D=3D Warning: noted but unhandled ioctl 0x1261 with no size/dir=
ection hints
=3D=3D5120=3D=3D    This could cause spurious value errors to appear.
=3D=3D5120=3D=3D    See README_MISSING_SYSCALL_OR_IOCTL for guidance on wri=
ting a proper wrapper.
=3D=3D5120=3D=3D=20
=3D=3D5120=3D=3D Invalid read of size 1
=3D=3D5120=3D=3D    at 0x80567DA: memcpy (misc.c:42)
=3D=3D5120=3D=3D    by 0x80534FC: grub_gzio_read (gzio.c:1200)
=3D=3D5120=3D=3D    by 0x8055FBC: grub_file_read (file.c:125)
=3D=3D5120=3D=3D    by 0x80498BE: grub_cmd_cmp (cmp.c:69)
=3D=3D5120=3D=3D    by 0x805A939: grub_command_execute (command.c:249)
=3D=3D5120=3D=3D    by 0x805A3C3: grub_cmdline_run (cmdline.c:163)
=3D=3D5120=3D=3D    by 0x805C92D: grub_menu_run (menu.c:327)
=3D=3D5120=3D=3D    by 0x805BD1E: grub_normal_execute (main.c:485)
=3D=3D5120=3D=3D    by 0x805BF1D: grub_enter_normal_mode (main.c:302)
=3D=3D5120=3D=3D    by 0x805BF8D: grub_rescue_cmd_normal (main.c:512)
=3D=3D5120=3D=3D    by 0x8058A27: grub_enter_rescue_mode (rescue.c:591)
=3D=3D5120=3D=3D    by 0x805FB14: main (grub-emu.c:226)
=3D=3D5120=3D=3D  Address 0x1BAEAB8F is 1 bytes before a block of size 4096=
 alloc'd
=3D=3D5120=3D=3D    at 0x1B8FF8A6: malloc (vg_replace_malloc.c:149)
=3D=3D5120=3D=3D    by 0x805FC4E: xmalloc (misc.c:71)
=3D=3D5120=3D=3D    by 0x805484D: grub_disk_read (disk.c:160)
=3D=3D5120=3D=3D    by 0x804BB27: grub_fat_read_data (fat.c:421)
=3D=3D5120=3D=3D    by 0x8055FBC: grub_file_read (file.c:125)
=3D=3D5120=3D=3D    by 0x80498A6: grub_cmd_cmp (cmp.c:68)
=3D=3D5120=3D=3D    by 0x805A939: grub_command_execute (command.c:249)
=3D=3D5120=3D=3D    by 0x805A3C3: grub_cmdline_run (cmdline.c:163)
=3D=3D5120=3D=3D    by 0x805C92D: grub_menu_run (menu.c:327)
=3D=3D5120=3D=3D    by 0x805BD1E: grub_normal_execute (main.c:485)
=3D=3D5120=3D=3D    by 0x805BF1D: grub_enter_normal_mode (main.c:302)
=3D=3D5120=3D=3D    by 0x805BF8D: grub_rescue_cmd_normal (main.c:512)
=3D=3D5120=3D=3D=20
=3D=3D5120=3D=3D Invalid read of size 1
=3D=3D5120=3D=3D    at 0x80567D0: memcpy (misc.c:43)
=3D=3D5120=3D=3D    by 0x80534FC: grub_gzio_read (gzio.c:1200)
=3D=3D5120=3D=3D    by 0x8055FBC: grub_file_read (file.c:125)
=3D=3D5120=3D=3D    by 0x80498BE: grub_cmd_cmp (cmp.c:69)
=3D=3D5120=3D=3D    by 0x805A939: grub_command_execute (command.c:249)
=3D=3D5120=3D=3D    by 0x805A3C3: grub_cmdline_run (cmdline.c:163)
=3D=3D5120=3D=3D    by 0x805C92D: grub_menu_run (menu.c:327)
=3D=3D5120=3D=3D    by 0x805BD1E: grub_normal_execute (main.c:485)
=3D=3D5120=3D=3D    by 0x805BF1D: grub_enter_normal_mode (main.c:302)
=3D=3D5120=3D=3D    by 0x805BF8D: grub_rescue_cmd_normal (main.c:512)
=3D=3D5120=3D=3D    by 0x8058A27: grub_enter_rescue_mode (rescue.c:591)
=3D=3D5120=3D=3D    by 0x805FB14: main (grub-emu.c:226)
=3D=3D5120=3D=3D  Address 0x1BAEAB8E is 2 bytes before a block of size 4096=
 alloc'd
=3D=3D5120=3D=3D    at 0x1B8FF8A6: malloc (vg_replace_malloc.c:149)
=3D=3D5120=3D=3D    by 0x805FC4E: xmalloc (misc.c:71)
=3D=3D5120=3D=3D    by 0x805484D: grub_disk_read (disk.c:160)
=3D=3D5120=3D=3D    by 0x804BB27: grub_fat_read_data (fat.c:421)
=3D=3D5120=3D=3D    by 0x8055FBC: grub_file_read (file.c:125)
=3D=3D5120=3D=3D    by 0x80498A6: grub_cmd_cmp (cmp.c:68)
=3D=3D5120=3D=3D    by 0x805A939: grub_command_execute (command.c:249)
=3D=3D5120=3D=3D    by 0x805A3C3: grub_cmdline_run (cmdline.c:163)
=3D=3D5120=3D=3D    by 0x805C92D: grub_menu_run (menu.c:327)
=3D=3D5120=3D=3D    by 0x805BD1E: grub_normal_execute (main.c:485)
=3D=3D5120=3D=3D    by 0x805BF1D: grub_enter_normal_mode (main.c:302)
=3D=3D5120=3D=3D    by 0x805BF8D: grub_rescue_cmd_normal (main.c:512)
=3D=3D5120=3D=3D=20
=3D=3D5120=3D=3D More than 30000 total errors detected.  I'm not reporting =
any more.
=3D=3D5120=3D=3D Final error counts will be inaccurate.  Go fix your progra=
m!
=3D=3D5120=3D=3D Rerun with --error-limit=3Dno to disable this cutoff.  Note
=3D=3D5120=3D=3D that errors may occur in your program without prior warnin=
g from
=3D=3D5120=3D=3D Valgrind, because errors are no longer being displayed.
=3D=3D5120=3D=3D=20
=3D=3D5120=3D=3D=20
=3D=3D5120=3D=3D ERROR SUMMARY: 30000 errors from 7 contexts (suppressed: 0=
 from 0)
=3D=3D5120=3D=3D malloc/free: in use at exit: 2874558 bytes in 1196 blocks.
=3D=3D5120=3D=3D malloc/free: 7013 allocs, 5817 frees, 33235044 bytes alloc=
ated.
=3D=3D5120=3D=3D For counts of detected errors, rerun with: -v
=3D=3D5120=3D=3D searching for pointers to 1196 not-freed blocks.
=3D=3D5120=3D=3D checked 2965380 bytes.
=3D=3D5120=3D=3D=20
=3D=3D5120=3D=3D LEAK SUMMARY:
=3D=3D5120=3D=3D    definitely lost: 60619 bytes in 85 blocks.
=3D=3D5120=3D=3D      possibly lost: 1664 bytes in 1 blocks.
=3D=3D5120=3D=3D    still reachable: 2812275 bytes in 1110 blocks.
=3D=3D5120=3D=3D         suppressed: 0 bytes in 0 blocks.
=3D=3D5120=3D=3D Use --leak-check=3Dfull to see details of leaked memory.

--Boundary-01=_lGFUDeQs4cCFriY--

--nextPart1413142.WNuX4OiquX
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDUFGxjXSPyZ9/z+QRAnVrAKCSJw6z6dXpyeQtMjFoMD8/P0XxEgCghe1x
2S3DdXJ9ePHNR8UjylK28c4=
=7VJz
-----END PGP SIGNATURE-----

--nextPart1413142.WNuX4OiquX--


