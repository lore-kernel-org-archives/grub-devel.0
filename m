Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CY7MC-0007bs-2T
	for mharc-grub-devel@gnu.org; Sat, 27 Nov 2004 13:31:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CY7MA-0007bW-4g
	for grub-devel@gnu.org; Sat, 27 Nov 2004 13:31:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CY7M9-0007bK-Ky
	for grub-devel@gnu.org; Sat, 27 Nov 2004 13:31:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CY7M9-0007bH-Iq
	for grub-devel@gnu.org; Sat, 27 Nov 2004 13:31:37 -0500
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CY7CZ-0000NE-MU
	for grub-devel@gnu.org; Sat, 27 Nov 2004 13:21:44 -0500
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	iARILfnG014592
	(version=TLSv1/SSLv3 cipher=RC4-SHA bits=128 verify=NO)
	for <grub-devel@gnu.org>; Sat, 27 Nov 2004 18:21:42 GMT
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.34)
	id 1CY7CW-0005QK-9c
	for grub-devel@gnu.org; Sat, 27 Nov 2004 18:21:40 +0000
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sat, 27 Nov 2004 18:21:39 +0000 (GMT)
To: grub-devel@gnu.org
User-Agent: KMail/1.7
References: <200411231701.07309.T.E.Baldwin99@members.leeds.ac.uk>
	<87sm6wrk0a.fsf@marco.marco-g.com>
	<200411270136.33598.T.E.Baldwin99@members.leeds.ac.uk>
In-Reply-To: <200411270136.33598.T.E.Baldwin99@members.leeds.ac.uk>
MIME-Version: 1.0
Date: Sat, 27 Nov 2004 18:21:25 +0000
Content-Type: multipart/signed; boundary="nextPart8301779.YVslZiIDB9";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200411271821.34605.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Sender: Timothy Baldwin <tim@majoroak.f2s.com>
Subject: Re: RISC OS port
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
X-List-Received-Date: Sat, 27 Nov 2004 18:31:38 -0000

--nextPart8301779.YVslZiIDB9
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Saturday 27 Nov 2004 01:36, I wrote:

> 1. Portability fixes and configure.ac changes.

Here they are. However cross-compiling is broken in that
the utilities are only built for the build system, without
this patch they are only built for the host system. Either
way, the result is not a complete installation.

I propose to solve this problem by running configure twice
when cross-compiling, once for the host, once for the build
system. This could be done by adding these make rules:

build/%: build/Makefile
 cd build && $(MAKE) $*
 touch $@

build/Makefile: $(srcdir)/configure
 cd build && $(srcdir)/configure --host=3D$(build) --target=3D$(host)

Define BUILD to "build/" when cross compiling or to ""
when not cross-compiling and prefix use of the utilites
in makefiles with $(BUILD).

Shall I do that?


diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x CVS=
 grub2-submitted/commands/cmp.c grub2-arm/commands/cmp.c
=2D-- grub2-submitted/commands/cmp.c 2004-04-04 14:46:00.000000000 +0100
+++ grub2-arm/commands/cmp.c 2004-11-26 21:46:02.000000000 +0000
@@ -1,4 +1,4 @@
=2D/* cmd.c - command to cmp an operating system */
+/* cmd.c - command to compare two files. */
 /*
  *  GRUB  --  GRand Unified Bootloader
  *  Copyright (C) 2003  Free Software Foundation, Inc.
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x CVS=
 grub2-submitted/configure.ac grub2-arm/configure.ac
=2D-- grub2-submitted/configure.ac 2004-06-19 14:43:01.000000000 +0100
+++ grub2-arm/configure.ac 2004-11-26 21:46:02.000000000 +0000
@@ -23,12 +23,14 @@ AC_CANONICAL_HOST
 case "$host_cpu" in
   i[[3456]]86) host_cpu=3Di386 ;;
   powerpc) ;;
+  arm) ;;
   *) AC_MSG_ERROR([unsupported CPU type]) ;;
 esac
=20
 case "$host_cpu"-"$host_vendor" in
   i386-*) host_vendor=3Dpc ;;
   powerpc-*) host_vendor=3Dieee1275 ;;
+  arm-*) host_vendor=3DRISC_OS ;;
   *) AC_MSG_ERROR([unsupported machine type]) ;;
 esac
=20
@@ -62,6 +64,15 @@ if test "x$default_CFLAGS" =3D xyes; then
     tmp_CFLAGS=3D"$tmp_CFLAGS -O2 -fno-strength-reduce -fno-unroll-loops"
   fi
=20
+  # C99.
+  AC_CACHE_CHECK([whether -std=3Dgnu99 works], c99_flag, [
+    CFLAGS=3D-std=3Dgnu99
+    AC_TRY_COMPILE(, , c99_flag=3Dyes, c99_flag=3Dno)
+  ])
+  if test "x$c99_flag" =3D xyes; then
+    tmp_CFLAGS=3D"$tmp_CFLAGS -std=3Dgnu99"
+  fi
+
   # Force no alignment to save space on i386.
   if test "x$host_cpu" =3D xi386; then
     AC_CACHE_CHECK([whether -falign-loops works], [falign_loop_flag], [
@@ -97,6 +108,10 @@ else
   AC_DEFINE([NESTED_FUNC_ATTR], [],[Catch gcc bug])
 fi
=20
+if test "x$host_cpu" =3D xarm; then
+  AC_PATH_PROG(PERL, perl)
+fi
+
 AC_PROG_INSTALL
 AC_PROG_MAKE_SET
 AC_CHECK_TOOL(OBJCOPY, objcopy)
@@ -109,7 +124,7 @@ AC_CHECK_TOOL(LD, ld)
 AC_PATH_PROG(RUBY, ruby)
=20
 # For cross-compiling.
=2Dif test "x$build" =3D "x$host"; then
+if test "x$build" !=3D "x$host"; then
   AC_CHECK_PROGS(BUILD_CC, [gcc egcs cc],
    [AC_MSG_ERROR([none of gcc, egcs and cc is found. set BUILD_CC manually=
=2E])])
 else
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x CVS=
 grub2-submitted/include/grub/disk.h grub2-arm/include/grub/disk.h
=2D-- grub2-submitted/include/grub/disk.h 2004-10-02 11:28:45.000000000 +01=
00
+++ grub2-arm/include/grub/disk.h 2004-11-26 21:46:02.000000000 +0000
@@ -31,6 +31,7 @@ enum grub_disk_dev_id
   {
     GRUB_DISK_DEVICE_BIOSDISK_ID,
     GRUB_DISK_DEVICE_OFDISK_ID,
+    GRUB_DISK_DEVICE_FILECORE_ID,
   };
=20
 struct grub_disk;
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x CVS=
 grub2-submitted/include/grub/err.h grub2-arm/include/grub/err.h
=2D-- grub2-submitted/include/grub/err.h 2004-10-02 11:28:45.000000000 +0100
+++ grub2-arm/include/grub/err.h 2004-11-26 21:46:02.000000000 +0000
@@ -49,7 +49,10 @@ typedef enum
     GRUB_ERR_NO_KERNEL,
     GRUB_ERR_BAD_FONT,
     GRUB_ERR_NOT_IMPLEMENTED_YET,
=2D    GRUB_ERR_SYMLINK_LOOP
+    GRUB_ERR_SYMLINK_LOOP,
+    GRUB_ERR_FILE_CLOSE_ERROR,
+    GRUB_ERR_FILE_OPEN_ERROR,
+    GRUB_ERR_DIR_READ_ERROR
   }
 grub_err_t;
=20
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x CVS=
 grub2-submitted/include/grub/misc.h grub2-arm/include/grub/misc.h
=2D-- grub2-submitted/include/grub/misc.h 2004-11-19 00:55:52.000000000 +00=
00
+++ grub2-arm/include/grub/misc.h 2004-11-26 21:46:02.000000000 +0000
@@ -26,10 +26,11 @@
 #include <grub/symbol.h>
 #include <grub/err.h>
=20
 /* XXX: If grub_memmove is too slow, we must implement grub_memcpy.  */
 #define grub_memcpy(d,s,n) grub_memmove ((d), (s), (n))
=20
 void *EXPORT_FUNC(grub_memmove) (void *dest, const void *src, grub_size_t =
n);
+void *EXPORT_FUNC(memcpy) (void *dest, const void *src, grub_size_t n);
 char *EXPORT_FUNC(grub_strcpy) (char *dest, const char *src);
 char *EXPORT_FUNC(grub_strncpy) (char *dest, const char *src, int c);
 char *EXPORT_FUNC(grub_stpcpy) (char *dest, const char *src);
@@ -53,6 +56,7 @@ unsigned long EXPORT_FUNC(grub_strtoul)=20
 char *EXPORT_FUNC(grub_strdup) (const char *s);
 char *EXPORT_FUNC(grub_strndup) (const char *s, grub_size_t n);
 void *EXPORT_FUNC(grub_memset) (void *s, int c, grub_size_t n);
+void *EXPORT_FUNC(memset) (void *s, int c, grub_size_t n);
 grub_size_t EXPORT_FUNC(grub_strlen) (const char *s);
 int EXPORT_FUNC(grub_printf) (const char *fmt, ...) __attribute__ ((format=
 (printf, 1, 2)));
 int EXPORT_FUNC(grub_vprintf) (const char *fmt, va_list args);
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x CVS=
 grub2-submitted/include/grub/symbol.h grub2-arm/include/grub/symbol.h
=2D-- grub2-submitted/include/grub/symbol.h 2004-06-19 14:43:01.000000000 +=
0100
+++ grub2-arm/include/grub/symbol.h 2004-11-26 21:46:02.000000000 +0000
@@ -29,8 +29,8 @@
 # define EXT_C(sym) sym
 #endif
=20
=2D#define FUNCTION(x) .globl EXT_C(x) ; .type EXT_C(x), @function ; EXT_C(=
x):
=2D#define VARIABLE(x) .globl EXT_C(x) ; .type EXT_C(x), @object ; EXT_C(x):
+#define FUNCTION(x) .globl EXT_C(x) ; .type EXT_C(x), "function" ; EXT_C(x=
):
+#define VARIABLE(x) .globl EXT_C(x) ; .type EXT_C(x), "object" ; EXT_C(x):
=20
 /* Mark an exported symbol.  */
 #define EXPORT_FUNC(x) x
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x CVS=
 grub2-submitted/kern/misc.c grub2-arm/kern/misc.c
=2D-- grub2-submitted/kern/misc.c 2004-11-19 00:55:52.000000000 +0000
+++ grub2-arm/kern/misc.c 2004-11-26 21:46:02.000000000 +0000
@@ -45,8 +45,10 @@ grub_memmove (void *dest, const void *sr
  =20
   return dest;
 }
+
 void *memmove (void *dest, const void *src, grub_size_t n)
   __attribute__ ((alias ("grub_memmove")));
+
 /* GCC emits references to memcpy() for struct copies etc.  */
 void *memcpy (void *dest, const void *src, grub_size_t n)
   __attribute__ ((alias ("grub_memmove")));
@@ -294,7 +296,7 @@ grub_strtoul (const char *str, char **en
        str +=3D 2;
      }
  }
=2D      else if (str[1] >=3D '0' && str[1] <=3D '7')
+      else if (base =3D=3D 0 && str[1] >=3D '0' && str[1] <=3D '7')
  base =3D 8;
     }
  =20
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x CVS=
 grub2-submitted/Makefile.in grub2-arm/Makefile.in
=2D-- grub2-submitted/Makefile.in 2004-10-02 11:28:45.000000000 +0100
+++ grub2-arm/Makefile.in 2004-11-26 21:46:02.000000000 +0000
@@ -66,6 +66,7 @@ STRIP =3D @STRIP@
 NM =3D @NM@
 LD =3D @LD@
 RUBY =3D @RUBY@
+PERL =3D @PERL@
=20
 ### General variables.
=20


=2D-=20
Member AFFS, WYLUG, SWP (UK), ANL, RESPECT, Leeds SA, Leeds Anti-war coalit=
ion
No to software patents!    Victory to the iraqi resistance!

--nextPart8301779.YVslZiIDB9
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.5 (GNU/Linux)

iD8DBQBBqMWujXSPyZ9/z+QRAgoEAKCjG+h7Y6EZjON96Anc87eXnNSKxgCggWQZ
Nakgk7hUzTBffHM7XQ8YOIo=
=DNcF
-----END PGP SIGNATURE-----

--nextPart8301779.YVslZiIDB9--


