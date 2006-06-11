Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FpRrz-00028h-7r
	for mharc-grub-devel@gnu.org; Sun, 11 Jun 2006 11:28:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FpRrx-00028c-B4
	for grub-devel@gnu.org; Sun, 11 Jun 2006 11:28:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FpRrv-00026C-PJ
	for grub-devel@gnu.org; Sun, 11 Jun 2006 11:28:52 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FpRrv-00025x-JQ
	for grub-devel@gnu.org; Sun, 11 Jun 2006 11:28:51 -0400
Received: from [207.152.70.127] (helo=baz.foobar-qux.org)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FpS0R-0007ih-LF
	for grub-devel@gnu.org; Sun, 11 Jun 2006 11:37:40 -0400
Received: from baz.foobar-qux.org (localhost.foobar-qux.org [127.0.0.1])
	by baz.foobar-qux.org (8.13.3/8.13.3) with ESMTP id k5BFSmwu040170
	for <grub-devel@gnu.org>; Sun, 11 Jun 2006 10:28:48 -0500 (CDT)
	(envelope-from hde@foobar-qux.org)
Received: (from hde@localhost)
	by baz.foobar-qux.org (8.13.3/8.13.3/Submit) id k5BFSjKs040167;
	Sun, 11 Jun 2006 10:28:45 -0500 (CDT)
	(envelope-from hde@foobar-qux.org)
X-Authentication-Warning: baz.foobar-qux.org: hde set sender to
	hde@foobar-qux.org using -f
Sender: hde@baz.foobar-qux.org
Mail-Copies-To: hde@gnu.org
To: grub-devel@gnu.org
From: hde@foobar-qux.org (Harley D. Eades III)
Date: 11 Jun 2006 10:28:44 -0500
Message-ID: <86mzcju2xf.fsf@baz.foobar-qux.org>
User-Agent: Gnus/5.09 (Gnus v5.9.0) Emacs/21.3
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Subject: Patch for successful compilation on FreeBSD Release-6.1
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
X-List-Received-Date: Sun, 11 Jun 2006 15:28:53 -0000

Hello,
        I managed to work up a small patch for grub2.  She makes it
        possible to build grub2 on FreeBSD Release-6.1.  There is one
        thing I am not sure on. In configure.ac I had to move the
        lines which restore the compiler flags above the checks for
        _start etc..see the patch.  I would like as much
        feedback as possible.  Thanks. :)



2006-06-10  Harley D. Eades III  <hde@gnu.org>

        * configure.ac: Check for <malloc.h>.  Check for memalign().
        * include/grub/util/misc.h: Include <unistd.h>.
        * util/grub-emu.c [HAVE_MALLOC_H]: Include <malloc.h>.
        * util/misc.c: Likewise.
        (grub_memalign) [!HAVE_MEMALIGN]: Don't call memalign, but
        generate an error instead.

diff --exclude=CVS --exclude=configure --exclude=config.log
--exclude=config.h.in -ru grub2/configure.ac grub2Hacked/configure.ac
--- grub2/configure.ac  Mon May 29 19:32:29 2006
+++ grub2Hacked/configure.ac    Mon Jun  5 15:50:36 2006
@@ -122,6 +122,15 @@
 AC_CHECK_SIZEOF(void *)
 AC_CHECK_SIZEOF(long)
 
+# BSD checks. 
+AC_CHECK_HEADER([malloc.h],
+               [AC_DEFINE(HAVE_MALLOC_H, [], 
+               [Define to 1 if you have the malloc.h header file.])],
,)
+
+AC_CHECK_FUNC([memalign], 
+             [AC_DEFINE(HAVE_MEMALIGN, [], 
+             [Define to 1 if you have the memalign function.])], ,)
+
 if test "x$host_m32" = x1; then
   # Force 32-bit mode.
   CFLAGS="$CFLAGS -m32"
@@ -232,6 +241,12 @@
 AC_SUBST(TARGET_CPPFLAGS)
 AC_SUBST(TARGET_LDFLAGS)
 
+# Restore the flags.
+CC="$tmp_CC"
+CFLAGS="$tmp_CFLAGS"
+CPPFLAGS="$tmp_CPPFLAGS"
+LDFLAGS="$tmp_LDFLAGS"
+
 # Defined in aclocal.m4.
 grub_PROG_OBJCOPY_ABSOLUTE
 grub_ASM_USCORE
@@ -246,12 +261,6 @@
 else
   AC_DEFINE([NESTED_FUNC_ATTR], [], [Catch gcc bug])
 fi
-
-# Restore the flags.
-CC="$tmp_CC"
-CFLAGS="$tmp_CFLAGS"
-CPPFLAGS="$tmp_CPPFLAGS"
-LDFLAGS="$tmp_LDFLAGS"
 
 # Check for options.
 AC_ARG_ENABLE([mm-debug], 
diff --exclude=CVS --exclude=configure --exclude=config.log
 --exclude=config.h.in -ru grub2/include/grub/util/misc.h
 grub2Hacked/include/grub/util/misc.h
--- grub2/include/grub/util/misc.h      Mon Feb 14 18:07:01 2005
+++ grub2Hacked/include/grub/util/misc.h        Mon Jun  5 15:25:38
 2006
@@ -23,6 +23,7 @@
 #include <stdlib.h>
 #include <stdio.h>
 #include <setjmp.h>
+#include <unistd.h>
 
 extern char *progname;
 extern int verbosity;
diff --exclude=CVS --exclude=configure --exclude=config.log
 --exclude=config.h.in -ru grub2/util/grub-emu.c
 grub2Hacked/util/grub-emu.c
--- grub2/util/grub-emu.c       Wed Apr 26 16:58:36 2006
+++ grub2Hacked/util/grub-emu.c Mon Jun  5 15:26:30 2006
@@ -18,7 +18,11 @@
  */
 
 #include <stdlib.h>
+
+#ifdef HAVE_MALLOC_H
 #include <malloc.h>
+#endif
+
 #include <sys/stat.h>
 #include <argp.h>
 #include <string.h>
diff --exclude=CVS --exclude=configure --exclude=config.log
--exclude=config.h.in -ru grub2/util/misc.c grub2Hacked/util/misc.c
--- grub2/util/misc.c   Sun Apr 23 08:37:36 2006
+++ grub2Hacked/util/misc.c     Mon Jun  5 15:28:12 2006
@@ -24,7 +24,11 @@
 #include <sys/types.h>
 #include <sys/stat.h>
 #include <sys/time.h>
+
+#ifdef HAVE_MALLOC_H
 #include <malloc.h>
+#endif 
+
 #include <unistd.h>
 
 #include <grub/util/misc.h>
@@ -228,8 +232,13 @@
 grub_memalign (grub_size_t align, grub_size_t size)
 {
   void *p;
-  
+
+#ifdef HAVE_MEMALIGN
   p = memalign (align, size);
+#else
+  grub_util_error ("memalign not available");
+#endif
+  
   if (! p)
     grub_util_error ("out of memory");


