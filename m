Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ege2c-0003BG-Bm
	for mharc-grub-devel@gnu.org; Tue, 30 Jan 2018 17:06:10 -0500
Received: from eggs.gnu.org ([208.118.235.92]:33825)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1ege1P-0002p3-OI
	for grub-devel@gnu.org; Tue, 30 Jan 2018 17:06:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1egdvc-0007x0-R7
	for grub-devel@gnu.org; Tue, 30 Jan 2018 16:59:55 -0500
Received: from b-painless.mh.aa.net.uk ([81.187.30.52]:36927)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1egdvb-0007vU-Pi
	for grub-devel@gnu.org; Tue, 30 Jan 2018 16:58:56 -0500
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by b-painless.mh.aa.net.uk with esmtps
	(TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1egdva-0003UK-FT
	for grub-devel@gnu.org; Tue, 30 Jan 2018 21:58:54 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1egdvZ-0005mC-I3
	for grub-devel@gnu.org; Tue, 30 Jan 2018 21:58:53 +0000
Date: Tue, 30 Jan 2018 21:58:53 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 1/2] build: Capitalise *freetype_* variables
Message-ID: <20180130215853.bbqrcpvfgkzp4s7f@riva.ucam.org>
Mail-Followup-To: grub-devel@gnu.org
References: <20180125122358.vw56kntowh4b37if@riva.ucam.org>
	<20180129173511.GF30244@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20180129173511.GF30244@router-fw-old.local.net-space.pl>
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
X-List-Received-Date: Tue, 30 Jan 2018 22:06:08 -0000

Using FREETYPE_CFLAGS and FREETYPE_LIBS is more in line with the naming
scheme used by pkg-config macros.
---
 Makefile.am       |  6 +++---
 Makefile.util.def |  4 ++--
 configure.ac      | 24 ++++++++++++------------
 3 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/Makefile.am b/Makefile.am
index 7795bae..a52a998 100644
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
UB_BUILD_PROGRAM_NAME=3D\"build-grub-mkfont\" $^ $(BUILD_FREETYPE_CFLAGS) $=
(BUILD_FREETYPE_LIBS)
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
(BUILD_FREETYPE_CFLAGS) $(BUILD_FREETYPE_LIBS) -Wall -Werror
 CLEANFILES +=3D build-grub-gen-asciih$(BUILD_EXEEXT)
=20
 build-grub-gen-widthspec$(BUILD_EXEEXT): util/grub-gen-widthspec.c
-	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPPFLAG=
S) $(BUILD_LDFLAGS) -DGRUB_MKFONT=3D1 -DGRUB_BUILD=3D1 -DGRUB_UTIL=3D1 $^ $=
(build_freetype_cflags) $(build_freetype_libs) -Wall -Werror
+	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPPFLAG=
S) $(BUILD_LDFLAGS) -DGRUB_MKFONT=3D1 -DGRUB_BUILD=3D1 -DGRUB_UTIL=3D1 $^ $=
(BUILD_FREETYPE_CFLAGS) $(BUILD_FREETYPE_LIBS) -Wall -Werror
 CLEANFILES +=3D build-grub-gen-widthspec$(BUILD_EXEEXT)
=20
 if COND_STARFIELD
diff --git a/Makefile.util.def b/Makefile.util.def
index f9caccb..aac14b7 100644
--- a/Makefile.util.def
+++ b/Makefile.util.def
@@ -302,14 +302,14 @@ program =3D {
   common =3D grub-core/kern/emu/argp_common.c;
   common =3D grub-core/osdep/init.c;
=20
-  cflags =3D '$(freetype_cflags)';
+  cflags =3D '$(FREETYPE_CFLAGS)';
   cppflags =3D '-DGRUB_MKFONT=3D1';
=20
   ldadd =3D libgrubmods.a;
   ldadd =3D libgrubgcry.a;
   ldadd =3D libgrubkern.a;
   ldadd =3D grub-core/gnulib/libgnu.a;
-  ldadd =3D '$(freetype_libs)';
+  ldadd =3D '$(FREETYPE_LIBS)';
   ldadd =3D '$(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)';
   condition =3D COND_GRUB_MKFONT;
 };
diff --git a/configure.ac b/configure.ac
index c7888e4..095b0de 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1520,12 +1520,12 @@ unset ac_cv_header_ft2build_h
=20
 if test x"$grub_mkfont_excuse" =3D x ; then
   # Check for freetype libraries.
-  freetype_cflags=3D`$FREETYPE --cflags`
-  freetype_libs=3D`$FREETYPE --libs`
+  FREETYPE_CFLAGS=3D`$FREETYPE --cflags`
+  FREETYPE_LIBS=3D`$FREETYPE --libs`
   SAVED_CPPFLAGS=3D"$CPPFLAGS"
   SAVED_LIBS=3D"$LIBS"
-  CPPFLAGS=3D"$CPPFLAGS $freetype_cflags"
-  LIBS=3D"$LIBS $freetype_libs"
+  CPPFLAGS=3D"$CPPFLAGS $FREETYPE_CFLAGS"
+  LIBS=3D"$LIBS $FREETYPE_LIBS"
   AC_CHECK_HEADERS([ft2build.h], [],
   	[grub_mkfont_excuse=3D["need freetype2 headers"]])
   AC_LINK_IFELSE([AC_LANG_CALL([], [FT_Load_Glyph])], [], [grub_mkfont_exc=
use=3D["freetype2 library unusable"]])
@@ -1542,8 +1542,8 @@ else
 enable_grub_mkfont=3Dno
 fi
 AC_SUBST([enable_grub_mkfont])
-AC_SUBST([freetype_cflags])
-AC_SUBST([freetype_libs])
+AC_SUBST([FREETYPE_CFLAGS])
+AC_SUBST([FREETYPE_LIBS])
=20
 SAVED_CC=3D"$CC"
 SAVED_CPP=3D"$CPP"
@@ -1581,12 +1581,12 @@ fi
=20
 if test x"$grub_build_mkfont_excuse" =3D x ; then
   # Check for freetype libraries.
-  build_freetype_cflags=3D`$BUILD_FREETYPE --cflags`
-  build_freetype_libs=3D`$BUILD_FREETYPE --libs`
+  BUILD_FREETYPE_CFLAGS=3D`$BUILD_FREETYPE --cflags`
+  BUILD_FREETYPE_LIBS=3D`$BUILD_FREETYPE --libs`
   SAVED_CPPFLAGS_2=3D"$CPPFLAGS"
   SAVED_LIBS=3D"$LIBS"
-  CPPFLAGS=3D"$CPPFLAGS $build_freetype_cflags"
-  LIBS=3D"$LIBS $build_freetype_libs"
+  CPPFLAGS=3D"$CPPFLAGS $BUILD_FREETYPE_CFLAGS"
+  LIBS=3D"$LIBS $BUILD_FREETYPE_LIBS"
   AC_CHECK_HEADERS([ft2build.h], [],
   	[grub_build_mkfont_excuse=3D["need freetype2 headers"]])
   AC_LINK_IFELSE([AC_LANG_CALL([], [FT_Load_Glyph])], [], [grub_build_mkfo=
nt_excuse=3D["freetype2 library unusable"]])
@@ -1610,8 +1610,8 @@ if test x"$enable_build_grub_mkfont" =3D xno && ( tes=
t "x$platform" =3D xqemu || tes
   fi
 fi
=20
-AC_SUBST([build_freetype_cflags])
-AC_SUBST([build_freetype_libs])
+AC_SUBST([BUILD_FREETYPE_CFLAGS])
+AC_SUBST([BUILD_FREETYPE_LIBS])
=20
 CC=3D"$SAVED_CC"
 CPP=3D"$SAVED_CPP"
--=20
2.7.4

