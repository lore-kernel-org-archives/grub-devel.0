Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eegZl-0007tL-Qk
	for mharc-grub-devel@gnu.org; Thu, 25 Jan 2018 07:24:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36809)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1eegZi-0007s6-0k
	for grub-devel@gnu.org; Thu, 25 Jan 2018 07:24:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1eegZe-00033N-2Z
	for grub-devel@gnu.org; Thu, 25 Jan 2018 07:24:13 -0500
Received: from b-painless.mh.aa.net.uk ([81.187.30.52]:33353)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1eegZd-00032u-OL
	for grub-devel@gnu.org; Thu, 25 Jan 2018 07:24:10 -0500
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by b-painless.mh.aa.net.uk with esmtps
	(TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1eegZY-0003J4-Sc
	for grub-devel@gnu.org; Thu, 25 Jan 2018 12:24:08 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1eegZS-0003oc-83
	for grub-devel@gnu.org; Thu, 25 Jan 2018 12:23:58 +0000
Date: Thu, 25 Jan 2018 12:23:58 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: [PATCH] build: Use pkg-config to find Freetype
Message-ID: <20180125122358.vw56kntowh4b37if@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 81.187.30.52
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 25 Jan 2018 12:24:17 -0000

pkg-config is apparently preferred over freetype-config these days (see
the BUGS section of freetype-config(1)).  pkg-config support was added
to Freetype in version 2.1.5, which was released in 2003, so it should
comfortably be available everywhere by now.

Fixes Debian bug #887721.

Reported-by: Hugh McMaster <hugh.mcmaster@outlook.com>
Signed-off-by: Colin Watson <cjwatson@ubuntu.com>
---
 INSTALL           |  9 ++++---
 Makefile.am       |  6 ++---
 Makefile.util.def |  4 +--
 configure.ac      | 74 +++++++++++++++++++++++----------------------------=
----
 4 files changed, 41 insertions(+), 52 deletions(-)

diff --git a/INSTALL b/INSTALL
index f3c20edc8..899b9cac5 100644
--- a/INSTALL
+++ b/INSTALL
@@ -38,6 +38,7 @@ configuring the GRUB.
 * GNU binutils 2.9.1.0.23 or later
 * Flex 2.5.35 or later
 * Other standard GNU/Unix tools
+* pkg-config
 * a libc with large file support (e.g. glibc 2.1 or later)
=20
 On GNU/Linux, you also need:
@@ -158,8 +159,8 @@ For this example the configure line might look like (mo=
re details below)
 (some options are optional and included here for completeness but some rar=
ely
 used options are omitted):
=20
-./configure BUILD_CC=3Dgcc BUILD_FREETYPE=3Dfreetype-config --host=3Damd64=
-linux-gnu
-CC=3Damd64-linux-gnu-gcc CFLAGS=3D"-g -O2" FREETYPE=3Damd64-linux-gnu-free=
type-config
+./configure BUILD_CC=3Dgcc BUILD_PKG_CONFIG=3Dpkg-config --host=3Damd64-li=
nux-gnu
+CC=3Damd64-linux-gnu-gcc CFLAGS=3D"-g -O2" PKG_CONFIG=3Damd64-linux-gnu-pk=
g-config
 --target=3Darm --with-platform=3Duboot TARGET_CC=3Darm-elf-gcc
 TARGET_CFLAGS=3D"-Os -march=3Darmv6" TARGET_CCASFLAGS=3D"-march=3Darmv6"
 TARGET_OBJCOPY=3D"arm-elf-objcopy" TARGET_STRIP=3D"arm-elf-strip"
@@ -176,7 +177,7 @@ corresponding platform are not needed for the platform =
in question.
     2. BUILD_CFLAGS=3D for C options for build.
     3. BUILD_CPPFLAGS=3D for C preprocessor options for build.
     4. BUILD_LDFLAGS=3D for linker options for build.
-    5. BUILD_FREETYPE=3D for freetype-config for build (optional).
+    5. BUILD_PKG_CONFIG=3D for pkg-config for build (optional).
=20
   - For host
     1. --host=3D to autoconf name of host.
@@ -184,7 +185,7 @@ corresponding platform are not needed for the platform =
in question.
     3. HOST_CFLAGS=3D for C options for host.
     4. HOST_CPPFLAGS=3D for C preprocessor options for host.
     5. HOST_LDFLAGS=3D for linker options for host.
-    6. FREETYPE=3D for freetype-config for host (optional).
+    6. PKG_CONFIG=3D for pkg-config for host (optional).
     7. Libdevmapper if any must be in standard linker folders (-ldevmapper=
) (optional).
     8. Libfuse if any must be in standard linker folders (-lfuse) (optiona=
l).
     9. Libzfs if any must be in standard linker folders (-lzfs) (optional).
diff --git a/Makefile.am b/Makefile.am
index 7795baeb6..da4e65bcc 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -71,7 +71,7 @@ endif
 starfield_theme_files =3D $(srcdir)/themes/starfield/blob_w.png $(srcdir)/=
themes/starfield/boot_menu_c.png $(srcdir)/themes/starfield/boot_menu_e.png=
 $(srcdir)/themes/starfield/boot_menu_ne.png $(srcdir)/themes/starfield/boo=
t_menu_n.png $(srcdir)/themes/starfield/boot_menu_nw.png $(srcdir)/themes/s=
tarfield/boot_menu_se.png $(srcdir)/themes/starfield/boot_menu_s.png $(srcd=
ir)/themes/starfield/boot_menu_sw.png $(srcdir)/themes/starfield/boot_menu_=
w.png $(srcdir)/themes/starfield/slider_c.png $(srcdir)/themes/starfield/sl=
ider_n.png $(srcdir)/themes/starfield/slider_s.png $(srcdir)/themes/starfie=
ld/starfield.png $(srcdir)/themes/starfield/terminal_box_c.png $(srcdir)/th=
emes/starfield/terminal_box_e.png $(srcdir)/themes/starfield/terminal_box_n=
e.png $(srcdir)/themes/starfield/terminal_box_n.png $(srcdir)/themes/starfi=
eld/terminal_box_nw.png $(srcdir)/themes/starfield/terminal_box_se.png $(sr=
cdir)/themes/starfield/terminal_box_s.png $(srcdir)/themes/starfield/termin=
al_box_sw.png $(srcdir)/themes/starfield/terminal_box_w.png $(srcdir)/theme=
s/starfield/theme.txt $(srcdir)/themes/starfield/README $(srcdir)/themes/st=
arfield/COPYING.CC-BY-SA-3.0
=20
 build-grub-mkfont$(BUILD_EXEEXT): util/grub-mkfont.c grub-core/unidata.c g=
rub-core/kern/emu/misc.c util/misc.c
-	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPPFLAG=
S) $(BUILD_LDFLAGS) -DGRUB_MKFONT=3D1 -DGRUB_BUILD=3D1 -DGRUB_UTIL=3D1 -DGR=
UB_BUILD_PROGRAM_NAME=3D\"build-grub-mkfont\" $^ $(build_freetype_cflags) $=
(build_freetype_libs)
+	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPPFLAG=
S) $(BUILD_LDFLAGS) -DGRUB_MKFONT=3D1 -DGRUB_BUILD=3D1 -DGRUB_UTIL=3D1 -DGR=
UB_BUILD_PROGRAM_NAME=3D\"build-grub-mkfont\" $^ $(build_freetype_CFLAGS) $=
(build_freetype_LIBS)
 CLEANFILES +=3D build-grub-mkfont$(BUILD_EXEEXT)
=20
 garbage-gen$(BUILD_EXEEXT): util/garbage-gen.c
@@ -80,11 +80,11 @@ CLEANFILES +=3D garbage-gen$(BUILD_EXEEXT)
 EXTRA_DIST +=3D util/garbage-gen.c
=20
 build-grub-gen-asciih$(BUILD_EXEEXT): util/grub-gen-asciih.c
-	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPPFLAG=
S) $(BUILD_LDFLAGS) -DGRUB_MKFONT=3D1 -DGRUB_BUILD=3D1 -DGRUB_UTIL=3D1 $^ $=
(build_freetype_cflags) $(build_freetype_libs) -Wall -Werror
+	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPPFLAG=
S) $(BUILD_LDFLAGS) -DGRUB_MKFONT=3D1 -DGRUB_BUILD=3D1 -DGRUB_UTIL=3D1 $^ $=
(build_freetype_CFLAGS) $(build_freetype_LIBS) -Wall -Werror
 CLEANFILES +=3D build-grub-gen-asciih$(BUILD_EXEEXT)
=20
 build-grub-gen-widthspec$(BUILD_EXEEXT): util/grub-gen-widthspec.c
-	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPPFLAG=
S) $(BUILD_LDFLAGS) -DGRUB_MKFONT=3D1 -DGRUB_BUILD=3D1 -DGRUB_UTIL=3D1 $^ $=
(build_freetype_cflags) $(build_freetype_libs) -Wall -Werror
+	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPPFLAG=
S) $(BUILD_LDFLAGS) -DGRUB_MKFONT=3D1 -DGRUB_BUILD=3D1 -DGRUB_UTIL=3D1 $^ $=
(build_freetype_CFLAGS) $(build_freetype_LIBS) -Wall -Werror
 CLEANFILES +=3D build-grub-gen-widthspec$(BUILD_EXEEXT)
=20
 if COND_STARFIELD
diff --git a/Makefile.util.def b/Makefile.util.def
index f9caccb97..471b226c9 100644
--- a/Makefile.util.def
+++ b/Makefile.util.def
@@ -302,14 +302,14 @@ program =3D {
   common =3D grub-core/kern/emu/argp_common.c;
   common =3D grub-core/osdep/init.c;
=20
-  cflags =3D '$(freetype_cflags)';
+  cflags =3D '$(freetype_CFLAGS)';
   cppflags =3D '-DGRUB_MKFONT=3D1';
=20
   ldadd =3D libgrubmods.a;
   ldadd =3D libgrubgcry.a;
   ldadd =3D libgrubkern.a;
   ldadd =3D grub-core/gnulib/libgnu.a;
-  ldadd =3D '$(freetype_libs)';
+  ldadd =3D '$(freetype_LIBS)';
   ldadd =3D '$(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)';
   condition =3D COND_GRUB_MKFONT;
 };
diff --git a/configure.ac b/configure.ac
index c7888e40f..4797c23df 100644
--- a/configure.ac
+++ b/configure.ac
@@ -50,6 +50,10 @@ AC_PREREQ(2.60)
 AC_CONFIG_SRCDIR([include/grub/dl.h])
 AC_CONFIG_HEADER([config-util.h])
=20
+# Explicitly check for pkg-config early on, since otherwise conditional
+# calls are problematic.
+PKG_PROG_PKG_CONFIG
+
 # Program name transformations
 AC_ARG_PROGRAM
 grub_TRANSFORM([grub-bios-setup])
@@ -1508,29 +1512,22 @@ if test x"$enable_grub_mkfont" =3D xno ; then
   grub_mkfont_excuse=3D"explicitly disabled"
 fi
=20
-if test x"$grub_mkfont_excuse" =3D x ; then
-  # Check for freetype libraries.
-  AC_CHECK_TOOLS([FREETYPE], [freetype-config])
-  if test "x$FREETYPE" =3D x ; then
-    grub_mkfont_excuse=3D["need freetype2 library"]
-  fi
-fi
-
 unset ac_cv_header_ft2build_h
=20
 if test x"$grub_mkfont_excuse" =3D x ; then
   # Check for freetype libraries.
-  freetype_cflags=3D`$FREETYPE --cflags`
-  freetype_libs=3D`$FREETYPE --libs`
-  SAVED_CPPFLAGS=3D"$CPPFLAGS"
-  SAVED_LIBS=3D"$LIBS"
-  CPPFLAGS=3D"$CPPFLAGS $freetype_cflags"
-  LIBS=3D"$LIBS $freetype_libs"
-  AC_CHECK_HEADERS([ft2build.h], [],
-  	[grub_mkfont_excuse=3D["need freetype2 headers"]])
-  AC_LINK_IFELSE([AC_LANG_CALL([], [FT_Load_Glyph])], [], [grub_mkfont_exc=
use=3D["freetype2 library unusable"]])
-  CPPFLAGS=3D"$SAVED_CPPFLAGS"
-  LIBS=3D"$SAVED_LIBS"
+  PKG_CHECK_MODULES([freetype], [freetype2], [
+    SAVED_CPPFLAGS=3D"$CPPFLAGS"
+    SAVED_LIBS=3D"$LIBS"
+    CPPFLAGS=3D"$CPPFLAGS $freetype_CFLAGS"
+    LIBS=3D"$LIBS $freetype_LIBS"
+    AC_CHECK_HEADERS([ft2build.h], [],
+      [grub_mkfont_excuse=3D["need freetype2 headers"]])
+    AC_LINK_IFELSE([AC_LANG_CALL([], [FT_Load_Glyph])], [],
+      [grub_mkfont_excuse=3D["freetype2 library unusable"]])
+    CPPFLAGS=3D"$SAVED_CPPFLAGS"
+    LIBS=3D"$SAVED_LIBS"
+  ], [grub_mkfont_excuse=3D["need freetype2 library"]])
 fi
=20
 if test x"$enable_grub_mkfont" =3D xyes && test x"$grub_mkfont_excuse" !=
=3D x ; then
@@ -1542,8 +1539,6 @@ else
 enable_grub_mkfont=3Dno
 fi
 AC_SUBST([enable_grub_mkfont])
-AC_SUBST([freetype_cflags])
-AC_SUBST([freetype_libs])
=20
 SAVED_CC=3D"$CC"
 SAVED_CPP=3D"$CPP"
@@ -1573,25 +1568,21 @@ AC_SUBST([BUILD_WORDS_BIGENDIAN])
=20
 if test x"$grub_build_mkfont_excuse" =3D x ; then
   # Check for freetype libraries.
-  AC_CHECK_PROGS([BUILD_FREETYPE], [freetype-config])
-  if test "x$BUILD_FREETYPE" =3D x ; then
-    grub_build_mkfont_excuse=3D["need freetype2 library"]
-  fi
-fi
-
-if test x"$grub_build_mkfont_excuse" =3D x ; then
-  # Check for freetype libraries.
-  build_freetype_cflags=3D`$BUILD_FREETYPE --cflags`
-  build_freetype_libs=3D`$BUILD_FREETYPE --libs`
-  SAVED_CPPFLAGS_2=3D"$CPPFLAGS"
-  SAVED_LIBS=3D"$LIBS"
-  CPPFLAGS=3D"$CPPFLAGS $build_freetype_cflags"
-  LIBS=3D"$LIBS $build_freetype_libs"
-  AC_CHECK_HEADERS([ft2build.h], [],
-  	[grub_build_mkfont_excuse=3D["need freetype2 headers"]])
-  AC_LINK_IFELSE([AC_LANG_CALL([], [FT_Load_Glyph])], [], [grub_build_mkfo=
nt_excuse=3D["freetype2 library unusable"]])
-  LIBS=3D"$SAVED_LIBS"
-  CPPFLAGS=3D"$SAVED_CPPFLAGS_2"
+  SAVED_PKG_CONFIG=3D"$PKG_CONFIG"
+  test -z "$BUILD_PKG_CONFIG" || PKG_CONFIG=3D"$BUILD_PKG_CONFIG"
+  PKG_CHECK_MODULES([build_freetype], [freetype2], [
+    SAVED_CPPFLAGS_2=3D"$CPPFLAGS"
+    SAVED_LIBS=3D"$LIBS"
+    CPPFLAGS=3D"$CPPFLAGS $build_freetype_CFLAGS"
+    LIBS=3D"$LIBS $build_freetype_LIBS"
+    AC_CHECK_HEADERS([ft2build.h], [],
+      [grub_build_mkfont_excuse=3D["need freetype2 headers"]])
+    AC_LINK_IFELSE([AC_LANG_CALL([], [FT_Load_Glyph])], [],
+      [grub_build_mkfont_excuse=3D["freetype2 library unusable"]])
+    LIBS=3D"$SAVED_LIBS"
+    CPPFLAGS=3D"$SAVED_CPPFLAGS_2"
+  ], [grub_build_mkfont_excuse=3D["need freetype2 library"]])
+  PKG_CONFIG=3D"$SAVED_PKG_CONFIG"
 fi
=20
 if test x"$enable_build_grub_mkfont" =3D xyes && test x"$grub_build_mkfont=
_excuse" !=3D x ; then
@@ -1610,9 +1601,6 @@ if test x"$enable_build_grub_mkfont" =3D xno && ( tes=
t "x$platform" =3D xqemu || tes
   fi
 fi
=20
-AC_SUBST([build_freetype_cflags])
-AC_SUBST([build_freetype_libs])
-
 CC=3D"$SAVED_CC"
 CPP=3D"$SAVED_CPP"
 CFLAGS=3D"$SAVED_CFLAGS"
--=20
2.15.1

