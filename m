Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EhSn5-0003a3-Mk
	for mharc-grub-devel@gnu.org; Wed, 30 Nov 2005 09:18:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EhSmw-0003Yu-QD
	for grub-devel@gnu.org; Wed, 30 Nov 2005 09:18:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EhSmu-0003Xf-Gr
	for grub-devel@gnu.org; Wed, 30 Nov 2005 09:18:25 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EhSmt-0003XP-7g
	for grub-devel@gnu.org; Wed, 30 Nov 2005 09:18:23 -0500
Received: from [86.110.227.43] (helo=mail.erap.sk)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EhSms-0004eV-30
	for grub-devel@gnu.org; Wed, 30 Nov 2005 09:18:23 -0500
Received: from mail.erap.sk (localhost [127.0.0.1])
	by mail.erap.sk (Postfix) with ESMTP id 8DDC41C940;
	Wed, 30 Nov 2005 15:43:33 +0100 (CET)
Received: from 158.195.32.9 (proxying for 158.195.37.79)
	(SquirrelMail authenticated user lkundrak);
	by mail.erap.sk with HTTP; Wed, 30 Nov 2005 15:43:33 +0100 (CET)
Message-ID: <1372.158.195.32.9.1133361813.squirrel@158.195.32.9>
Date: Wed, 30 Nov 2005 15:43:33 +0100 (CET)
From: "Lubomir Kundrak" <lkundrak@skosi.org>
To: grub-devel@gnu.org
User-Agent: SquirrelMail/1.4.3a
X-Mailer: SquirrelMail/1.4.3a
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: [PATCH] NetBSD/i386 port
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
X-List-Received-Date: Wed, 30 Nov 2005 14:18:27 -0000

Hi,

I've made some effort to port GNU GRUB to NetBSD/i386, possibly making it
more system independent and portable.

Most of my work is a couple of small bugfixes, but there are some bigger
issues that have to be dealt with and undoubtly need some more work and
discussion. Anyways, with my patches whole grub builds, but since I didn'=
t
do any extensive testing I can't tell whether it behaves correctly.

My environment is: NetBSD/i386 3.99.9 (gcc 3.3.3)

Well, here is summary of issues:
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D

1.) Non-executable stack mappings.
----------------------------------

Files affected: kern/mm.c, normal/misc.c

This is probably more a gcc issue (my is gcc version 3.3.3 (NetBSD nb3
20040520)). As of 2.0, NetBSD/i386 uses non-executable mapping of stack
and thus when nested functions are used it generates call to
__enable_execute_stack() (which is actually in libgcc) even if -nostdlib
is used. Since I know no way to disable this behavior (but there might be
some) only workaround known to me is providing dumb __enable_execute_stac=
k()
functions where apropriate.

Anyways, kern/mm.c and normal/misc.c are really not the best places for
such a
hack to take place.

2.) memalign()
--------------

Files affected: util/misc.c configure.ac Makefile.in conf/i386-pc.rmk

The missing memalign() issue is was already discussed some time ago, and
mr. Okuji also provided some solution here:
http://lists.gnu.org/archive/html/grub-devel/2004-03/msg00048.html
http://lists.gnu.org/archive/html/grub-devel/2004-03/msg00053.html

I don't know about other systems, but NetBSD base installation contains
GNU malloc library, which provides memalign(). Unlike some other commerci=
al
UNIX environments Microsoft SFU's Interix has no memalign()
implementation, but
I think there is no need and probably no way to support this plattform.

3.) argp
--------

Files affected: util/grub-emu.c, configure.ac, Makefile.in, conf/i386-pc.=
rmk

Argp framework is also GNU libc specific. For it is not present in other
libcs we might have to exclude grub-emu from nonGNU builds, replace argp
with getopt, or provide argp routines. As excluding grub-emu is undoubtly
unacceptable and there was certainly some reason why argp was used, glibc=
's
argp needs some replacement.

The same problem rose in effort to make LSH portable. LSH authors decided
to include argp code in their distribution. Their version is a hacked gli=
bc
splitout that is not even dependent on getopt. Fortunatelly, they provide
and maintain the agrp code also separately from LSH.

LSH and their way to handle argp dependency:
http://www.lysator.liu.se/~nisse/lsh/
http://cvs.lysator.liu.se/viewcvs/viewcvs.cgi/lsh/src/argp/?root=3Dlsh

Argp-standalone:
http://www.lysator.liu.se/~nisse/misc/
http://lists.gnu.org/archive/html/bug-gnulib/2003-03/msg00002.html
http://www.freshports.org/devel/argp-standalone/

The way that seems most wise to me is not to incude argp code, but make
GRUB on nonGNU platforms dependent on arpg-standalone. Assuming that
package systems (such as Free|OpenBSD ports and pkgsrc) will be primary w=
ay
to install GRUB, we will need argp-standalone package to appear in them.
There already exists FreeBSD package for it and I may write pkgsrc packag=
e
(for NetBSD and DragonFly).

And small bugfixes:
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

1.) BUILD_ options handling
---------------------------

Files affected: configure.ac, Makefile.in

I found no better way to specify build flags than passsing BUILD_*
options. This is what my configure line looks like:
(i have liblzo in /usr/pkg and argp-standalone in /usr/local)

./configure \
        BUILD_LDFLAGS=3D'-L/usr/pkg/lib -L/usr/local/lib'                =
  =20
            \
        BUILD_CPPFLAGS=3D'-I/usr/pkg/include -I/usr/local/include -Wall -=
W'=20
      \
        BUILD_CFLAGS=3D'-g'

Another issue is that -O2 doesn't work correctly for me.
In util/i386/pc/getroot.c:find_root_device() dev variable is stored
in ebx register (when level 2 optimalizations used) and this register is
modified by call to lstat(). And call  to lstat() also clobbers ent
structure ... I haven&#8217;t investigated that yet. This is likely not a
GRUB bug,
but to work it around I had to override BUILD_CFLAGS ommiting -O2.

2.) GNU bison dependency
------------------------

Files affected: configure.ac, Makefile.in

Set $(YACC) to bison if bison is found.
This is currently mandatory on platforms where 'yacc' binary is not bison=
,
because only bison works. Should this be changed (corrected?).

3.) bindir's not sbindir
------------------------

Files affected: util/i386/pc/grub-install.in

4.) GNU uniq
------------

Files affected: geninit.sh

Still haven't found out what uniq's -W1 and -t':' parameters do.
Found them in some manuals (ok, didn't read them :) and in some no.
Are they still part of current coreutils? And if yes, they are certainly
not standard and should be replaced by something else.

My opinion about using utils like uniq is that only SUSv2 or POSIX or
...I mean that only standard and portable switches should be used.

Compile-time Warnings:
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

$ gmake -s 2>&1 | sort | uniq

...Will certainly need some more work

uniq: unknown option -- W
usage: uniq [-c | -du] [-f fields] [-s chars] [input [output]]

Patch follows:
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Machine generated files (configure, i386-pc.mk) are ommited,
so one should autoreconf before ./configure -ing.

Index: INSTALL
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /usr/home/lkundrak/cvs/grub/grub/INSTALL,v
retrieving revision 1.3
retrieving revision 1.3.2.2
diff -u -r1.3 -r1.3.2.2
--- INSTALL        4 Apr 2004 13:45:59 -0000        1.3
+++ INSTALL        29 Nov 2005 20:41:45 -0000        1.3.2.2
@@ -14,6 +14,8 @@
 * GCC 2.95 or later
 * GNU Make
 * GNU binutils 2.9.1.0.23 or later
+* GNU glibc or argp-standalone and memalign
+* GNU bison
 * Other standard GNU/Unix tools
 * LZO 1.02 or later

Index: Makefile.in
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /usr/home/lkundrak/cvs/grub/grub/Makefile.in,v
retrieving revision 1.16
retrieving revision 1.16.2.5
diff -u -r1.16 -r1.16.2.5
--- Makefile.in        18 Nov 2005 14:56:55 -0000        1.16
+++ Makefile.in        30 Nov 2005 08:46:24 -0000        1.16.2.5
@@ -57,17 +57,23 @@
 CC =3D @CC@
 CFLAGS =3D @CFLAGS@
 CPPFLAGS =3D -I. -Iinclude -I$(srcdir)/include -Wall -W
+
 BUILD_CC =3D @BUILD_CC@
-BUILD_CFLAGS =3D -g -O2
-BUILD_CPPFLAGS =3D -I. -Iinclude -I$(srcdir)/include -Wall -W \
-        -DGRUB_DATADIR=3D\"$(pkgdatadir)\"
+BUILD_CFLAGS =3D @BUILD_CFLAGS@
+BUILD_CPPFLAGS =3D @BUILD_CPPFLAGS@
+BUILD_CPPFLAGS +=3D -I. -Iinclude -I$(srcdir)/include
-DGRUB_DATADIR=3D\"$(pkgdatadir)\"
+BUILD_LDFLAGS =3D @BUILD_LDFLAGS@
+
 OBJCOPY =3D @OBJCOPY@
 STRIP =3D @STRIP@
 NM =3D @NM@
 LD =3D @LD@
 RUBY =3D @RUBY@
+YACC =3D @YACC@
 LIBCURSES =3D @LIBCURSES@
 LIBLZO =3D @LIBLZO@
+LIBARGP =3D @LIBARGP@
+LIBMALLOC =3D @LIBMALLOC@

 ### General variables.

Index: configure.ac
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /usr/home/lkundrak/cvs/grub/grub/configure.ac,v
retrieving revision 1.16
retrieving revision 1.16.2.4
diff -u -r1.16 -r1.16.2.4
--- configure.ac        6 Nov 2005 22:19:58 -0000        1.16
+++ configure.ac        30 Nov 2005 08:46:25 -0000        1.16.2.4
@@ -122,7 +122,6 @@
                  [AC_MSG_ERROR([none of gcc, egcs and cc is found. set
BUILD_CC
manually.])])
 else
   BUILD_CC=3D"$CC"
-  AC_SUBST(BUILD_CC)
 fi

 # Test the C compiler for the build environment.
@@ -133,7 +132,20 @@
 CC=3D"$BUILD_CC"
 CFLAGS=3D"$BUILD_CFLAGS"
 CPPFLAGS=3D"$BUILD_CPPFLAGS"
-LDFLAGS=3D"$BUILD_LDDFLAGS"
+LDFLAGS=3D"$BUILD_LDFLAGS"
+
+if test "x$BUILD_CFLAGS" =3D x; then
+  BUILD_CFLAGS=3D"-g -O2"
+fi
+
+if test "x$BUILD_CPPFLAGS" =3D x; then
+  BUILD_CPPFLAGS=3D"-Wall -W"
+fi
+
+AC_SUBST(BUILD_CC)
+AC_SUBST(BUILD_CFLAGS)
+AC_SUBST(BUILD_CPPFLAGS)
+AC_SUBST(BUILD_LDFLAGS)

 # Identify characteristics of the build architecture.
 AC_C_BIGENDIAN
@@ -162,6 +174,18 @@
   [AC_CHECK_LIB(curses, wgetch, [LIBCURSES=3D"-lcurses"])])
 AC_SUBST(LIBCURSES)

+# Check for argp
+AC_CHECK_FUNC(argp_parse,,
+  AC_CHECK_LIB(argp, argp_parse, [LIBARGP=3D"-largp"],
+    AC_MSG_ERROR([Argp required. Either use glibc or install
argp-standalone.])))
+AC_SUBST(LIBARGP)
+
+# Check for memalign()
+AC_CHECK_FUNC(memalign,,
+  AC_CHECK_LIB(gnumalloc, memalign, [LIBMALLOC=3D"-lgnumalloc"],
+    AC_MSG_ERROR([memalign() required. Either use glibc or install
libgnumalloc.])))
+AC_SUBST(LIBMALLOC)
+
 # Check for headers.
 AC_CHECK_HEADERS(ncurses/curses.h ncurses.h curses.h)

Index: conf/i386-pc.rmk
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /usr/home/lkundrak/cvs/grub/grub/conf/i386-pc.rmk,v
retrieving revision 1.55
retrieving revision 1.55.2.2
diff -u -r1.55 -r1.55.2.2
--- conf/i386-pc.rmk        18 Nov 2005 14:56:55 -0000        1.55
+++ conf/i386-pc.rmk        29 Nov 2005 20:27:29 -0000        1.55.2.2
@@ -57,7 +57,7 @@
 # For grub-mkimage.
 grub_mkimage_SOURCES =3D util/i386/pc/grub-mkimage.c util/misc.c \
         util/resolve.c
-grub_mkimage_LDFLAGS =3D $(LIBLZO)
+grub_mkimage_LDFLAGS =3D $(LIBLZO) $(LIBMALLOC)

 # For grub-setup.
 grub_setup_SOURCES =3D util/i386/pc/grub-setup.c util/i386/pc/biosdisk.c=
 \
@@ -65,9 +65,11 @@
         kern/err.c kern/misc.c fs/fat.c fs/ext2.c fs/xfs.c fs/affs.c  \
         fs/sfs.c kern/parser.c kern/partition.c partmap/pc.c \
         fs/ufs.c fs/minix.c fs/hfs.c fs/jfs.c kern/file.c kern/fs.c
kern/env.c
fs/fshelp.c
+grub_setup_LDFLAGS =3D $(LIBMALLOC)

 # For grub-mkdevicemap.
 grub_mkdevicemap_SOURCES =3D util/i386/pc/grub-mkdevicemap.c util/misc.c
+grub_mkdevicemap_LDFLAGS =3D $(LIBMALLOC)

 # For grub-probefs.
 grub_probefs_SOURCES =3D util/i386/pc/grub-probefs.c        \
@@ -76,6 +78,7 @@
         fs/ext2.c kern/parser.c kern/partition.c partmap/pc.c fs/ufs.c  =
=20
     \
         fs/minix.c fs/hfs.c fs/jfs.c kern/fs.c kern/env.c fs/fshelp.c   =
=20
    \
         fs/xfs.c fs/affs.c fs/sfs.c
+grub_probefs_LDFLAGS =3D $(LIBMALLOC)

 # For grub-emu.
 grub_emu_SOURCES =3D commands/boot.c commands/cat.c commands/cmp.c      =
  =20
       \
@@ -100,7 +103,7 @@
         util/i386/pc/biosdisk.c util/i386/pc/getroot.c                  =
=20
    \
         util/i386/pc/misc.c grub_emu_init.c

-grub_emu_LDFLAGS =3D $(LIBCURSES)
+grub_emu_LDFLAGS =3D $(LIBCURSES) $(LIBARGP) $(LIBMALLOC)

 # For genmoddep.
 genmoddep_SOURCES =3D util/genmoddep.c
Index: kern/mm.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /usr/home/lkundrak/cvs/grub/grub/kern/mm.c,v
retrieving revision 1.13
retrieving revision 1.13.2.1
diff -u -r1.13 -r1.13.2.1
--- kern/mm.c        21 Aug 2005 18:42:54 -0000        1.13
+++ kern/mm.c        28 Nov 2005 19:36:06 -0000        1.13.2.1
@@ -420,3 +420,13 @@
   grub_printf ("\n");
 }
 #endif /* MM_DEBUG */
+
+/*
+ * XXX: gcc on systems using non-executable mapping of stack generate
+ * reference to __enable_execute_stack() (libgcc)
+ * Probably there's better way to solve this, than such an ugly workarou=
nd.
+ */
+
+void __enable_execute_stack (void);
+void __enable_execute_stack (void) {}
+
Index: normal/misc.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /usr/home/lkundrak/cvs/grub/grub/normal/misc.c,v
retrieving revision 1.2
retrieving revision 1.2.2.1
diff -u -r1.2 -r1.2.2.1
--- normal/misc.c        19 Aug 2005 00:32:01 -0000        1.2
+++ normal/misc.c        28 Nov 2005 19:36:08 -0000        1.2.2.1
@@ -69,3 +69,13 @@
   grub_printf ("\n");
   return grub_errno;
 }
+
+/*
+ * XXX: gcc on systems using non-executable mapping of stack generate
+ * reference to __enable_execute_stack() (libgcc)
+ * Probably there's better way to solve this, than such an ugly workarou=
nd.
+ */
+
+void __enable_execute_stack (void);
+void __enable_execute_stack (void) {}
+
Index: util/i386/pc/grub-install.in
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /usr/home/lkundrak/cvs/grub/grub/util/i386/pc/grub-install.in,v
retrieving revision 1.4
retrieving revision 1.4.2.1
diff -u -r1.4 -r1.4.2.1
--- util/i386/pc/grub-install.in        7 Aug 2005 17:12:52 -0000        =
1.4
+++ util/i386/pc/grub-install.in        27 Nov 2005 13:03:56 -0000      =20
1.4.2.1
@@ -21,6 +21,7 @@
 prefix=3D@prefix@
 exec_prefix=3D@exec_prefix@
 sbindir=3D@sbindir@
+bindir=3D@bindir@
 datadir=3D@datadir@
 PACKAGE_NAME=3D@PACKAGE_NAME@
 PACKAGE_TARNAME=3D@PACKAGE_TARNAME@
@@ -31,7 +32,7 @@
 pkgdatadir=3D${datadir}/${PACKAGE_TARNAME}/${host_cpu}-${host_vendor}

 grub_setup=3D${sbindir}/grub-setup
-grub_mkimage=3D${sbindir}/grub-mkimage
+grub_mkimage=3D${bindir}/grub-mkimage
 grub_mkdevicemap=3D${sbindir}/grub-mkdevicemap
 grub_probefs=3D${sbindir}/grub-probefs
 rootdir=3D

Cheers!

-------------------------------------------------------------------------=
--
  o	Lubomir Kundrak
 =B0O=B0	<lkundrak@skosi.org>, http://skosi.org/~lkundrak/
 (_)	SKOSI -- Slovak OpenSource Initiative
-------------------------------------------------------------------------=
--



