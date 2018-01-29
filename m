Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1egDL9-00018M-3t
	for mharc-grub-devel@gnu.org; Mon, 29 Jan 2018 12:35:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46956)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1egDL6-00016J-CB
	for grub-devel@gnu.org; Mon, 29 Jan 2018 12:35:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1egDL3-0007UX-7P
	for grub-devel@gnu.org; Mon, 29 Jan 2018 12:35:28 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:52543)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1egDL2-0007Sv-In
	for grub-devel@gnu.org; Mon, 29 Jan 2018 12:35:25 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1825170AbeA2RfL (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 29 Jan 2018 18:35:11 +0100
Date: Mon, 29 Jan 2018 18:35:11 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: cjwatson@ubuntu.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] build: Use pkg-config to find Freetype
Message-ID: <20180129173511.GF30244@router-fw-old.local.net-space.pl>
References: <20180125122358.vw56kntowh4b37if@riva.ucam.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20180125122358.vw56kntowh4b37if@riva.ucam.org>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Mon, 29 Jan 2018 17:35:30 -0000

On Thu, Jan 25, 2018 at 12:23:58PM +0000, Colin Watson wrote:
> pkg-config is apparently preferred over freetype-config these days (see
> the BUGS section of freetype-config(1)).  pkg-config support was added
> to Freetype in version 2.1.5, which was released in 2003, so it should

OK but please add somewhere into INSTALL that starting from this patch
Freetype 2.1.5 and newer are only supported versions.

> comfortably be available everywhere by now.
>
> Fixes Debian bug #887721.
>
> Reported-by: Hugh McMaster <hugh.mcmaster@outlook.com>
> Signed-off-by: Colin Watson <cjwatson@ubuntu.com>
> ---
>  INSTALL           |  9 ++++---
>  Makefile.am       |  6 ++---
>  Makefile.util.def |  4 +--
>  configure.ac      | 74 +++++++++++++++++++++++--------------------------=
------
>  4 files changed, 41 insertions(+), 52 deletions(-)
>
> diff --git a/INSTALL b/INSTALL
> index f3c20edc8..899b9cac5 100644
> --- a/INSTALL
> +++ b/INSTALL
> @@ -38,6 +38,7 @@ configuring the GRUB.
>  * GNU binutils 2.9.1.0.23 or later
>  * Flex 2.5.35 or later
>  * Other standard GNU/Unix tools
> +* pkg-config

Please put this after Flex.

>  * a libc with large file support (e.g. glibc 2.1 or later)
>
>  On GNU/Linux, you also need:
> @@ -158,8 +159,8 @@ For this example the configure line might look like (=
more details below)
>  (some options are optional and included here for completeness but some r=
arely
>  used options are omitted):
>
> -./configure BUILD_CC=3Dgcc BUILD_FREETYPE=3Dfreetype-config --host=3Damd=
64-linux-gnu
> -CC=3Damd64-linux-gnu-gcc CFLAGS=3D"-g -O2" FREETYPE=3Damd64-linux-gnu-fr=
eetype-config
> +./configure BUILD_CC=3Dgcc BUILD_PKG_CONFIG=3Dpkg-config --host=3Damd64-=
linux-gnu
> +CC=3Damd64-linux-gnu-gcc CFLAGS=3D"-g -O2" PKG_CONFIG=3Damd64-linux-gnu-=
pkg-config
>  --target=3Darm --with-platform=3Duboot TARGET_CC=3Darm-elf-gcc
>  TARGET_CFLAGS=3D"-Os -march=3Darmv6" TARGET_CCASFLAGS=3D"-march=3Darmv6"
>  TARGET_OBJCOPY=3D"arm-elf-objcopy" TARGET_STRIP=3D"arm-elf-strip"
> @@ -176,7 +177,7 @@ corresponding platform are not needed for the platfor=
m in question.
>      2. BUILD_CFLAGS=3D for C options for build.
>      3. BUILD_CPPFLAGS=3D for C preprocessor options for build.
>      4. BUILD_LDFLAGS=3D for linker options for build.
> -    5. BUILD_FREETYPE=3D for freetype-config for build (optional).
> +    5. BUILD_PKG_CONFIG=3D for pkg-config for build (optional).
>
>    - For host
>      1. --host=3D to autoconf name of host.
> @@ -184,7 +185,7 @@ corresponding platform are not needed for the platfor=
m in question.
>      3. HOST_CFLAGS=3D for C options for host.
>      4. HOST_CPPFLAGS=3D for C preprocessor options for host.
>      5. HOST_LDFLAGS=3D for linker options for host.
> -    6. FREETYPE=3D for freetype-config for host (optional).
> +    6. PKG_CONFIG=3D for pkg-config for host (optional).
>      7. Libdevmapper if any must be in standard linker folders (-ldevmapp=
er) (optional).
>      8. Libfuse if any must be in standard linker folders (-lfuse) (optio=
nal).
>      9. Libzfs if any must be in standard linker folders (-lzfs) (optiona=
l).
> diff --git a/Makefile.am b/Makefile.am
> index 7795baeb6..da4e65bcc 100644
> --- a/Makefile.am
> +++ b/Makefile.am
> @@ -71,7 +71,7 @@ endif
>  starfield_theme_files =3D $(srcdir)/themes/starfield/blob_w.png $(srcdir=
)/themes/starfield/boot_menu_c.png $(srcdir)/themes/starfield/boot_menu_e.p=
ng $(srcdir)/themes/starfield/boot_menu_ne.png $(srcdir)/themes/starfield/b=
oot_menu_n.png $(srcdir)/themes/starfield/boot_menu_nw.png $(srcdir)/themes=
/starfield/boot_menu_se.png $(srcdir)/themes/starfield/boot_menu_s.png $(sr=
cdir)/themes/starfield/boot_menu_sw.png $(srcdir)/themes/starfield/boot_men=
u_w.png $(srcdir)/themes/starfield/slider_c.png $(srcdir)/themes/starfield/=
slider_n.png $(srcdir)/themes/starfield/slider_s.png $(srcdir)/themes/starf=
ield/starfield.png $(srcdir)/themes/starfield/terminal_box_c.png $(srcdir)/=
themes/starfield/terminal_box_e.png $(srcdir)/themes/starfield/terminal_box=
_ne.png $(srcdir)/themes/starfield/terminal_box_n.png $(srcdir)/themes/star=
field/terminal_box_nw.png $(srcdir)/themes/starfield/terminal_box_se.png $(=
srcdir)/themes/starfield/terminal_box_s.png $(srcdir)/themes/starfield/term=
inal_box_sw.png $(srcdir)/themes/starfield/terminal_box_w.png $(srcdir)/the=
mes/starfield/theme.txt $(srcdir)/themes/starfield/README $(srcdir)/themes/=
starfield/COPYING.CC-BY-SA-3.0
>
>  build-grub-mkfont$(BUILD_EXEEXT): util/grub-mkfont.c grub-core/unidata.c=
 grub-core/kern/emu/misc.c util/misc.c
> -	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPPFL=
AGS) $(BUILD_LDFLAGS) -DGRUB_MKFONT=3D1 -DGRUB_BUILD=3D1 -DGRUB_UTIL=3D1 -D=
GRUB_BUILD_PROGRAM_NAME=3D\"build-grub-mkfont\" $^ $(build_freetype_cflags)=
 $(build_freetype_libs)
> +	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPPFL=
AGS) $(BUILD_LDFLAGS) -DGRUB_MKFONT=3D1 -DGRUB_BUILD=3D1 -DGRUB_UTIL=3D1 -D=
GRUB_BUILD_PROGRAM_NAME=3D\"build-grub-mkfont\" $^ $(build_freetype_CFLAGS)=
 $(build_freetype_LIBS)
>  CLEANFILES +=3D build-grub-mkfont$(BUILD_EXEEXT)
>
>  garbage-gen$(BUILD_EXEEXT): util/garbage-gen.c
> @@ -80,11 +80,11 @@ CLEANFILES +=3D garbage-gen$(BUILD_EXEEXT)
>  EXTRA_DIST +=3D util/garbage-gen.c
>
>  build-grub-gen-asciih$(BUILD_EXEEXT): util/grub-gen-asciih.c
> -	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPPFL=
AGS) $(BUILD_LDFLAGS) -DGRUB_MKFONT=3D1 -DGRUB_BUILD=3D1 -DGRUB_UTIL=3D1 $^=
 $(build_freetype_cflags) $(build_freetype_libs) -Wall -Werror
> +	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPPFL=
AGS) $(BUILD_LDFLAGS) -DGRUB_MKFONT=3D1 -DGRUB_BUILD=3D1 -DGRUB_UTIL=3D1 $^=
 $(build_freetype_CFLAGS) $(build_freetype_LIBS) -Wall -Werror
>  CLEANFILES +=3D build-grub-gen-asciih$(BUILD_EXEEXT)
>
>  build-grub-gen-widthspec$(BUILD_EXEEXT): util/grub-gen-widthspec.c
> -	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPPFL=
AGS) $(BUILD_LDFLAGS) -DGRUB_MKFONT=3D1 -DGRUB_BUILD=3D1 -DGRUB_UTIL=3D1 $^=
 $(build_freetype_cflags) $(build_freetype_libs) -Wall -Werror
> +	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPPFL=
AGS) $(BUILD_LDFLAGS) -DGRUB_MKFONT=3D1 -DGRUB_BUILD=3D1 -DGRUB_UTIL=3D1 $^=
 $(build_freetype_CFLAGS) $(build_freetype_LIBS) -Wall -Werror
>  CLEANFILES +=3D build-grub-gen-widthspec$(BUILD_EXEEXT)
>
>  if COND_STARFIELD
> diff --git a/Makefile.util.def b/Makefile.util.def
> index f9caccb97..471b226c9 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
> @@ -302,14 +302,14 @@ program =3D {
>    common =3D grub-core/kern/emu/argp_common.c;
>    common =3D grub-core/osdep/init.c;
>
> -  cflags =3D '$(freetype_cflags)';
> +  cflags =3D '$(freetype_CFLAGS)';

May I ask you to this change in separate patch?
And please use FREETYPE_CFLAGS instead of freetype_CFLAGS.

>    cppflags =3D '-DGRUB_MKFONT=3D1';
>
>    ldadd =3D libgrubmods.a;
>    ldadd =3D libgrubgcry.a;
>    ldadd =3D libgrubkern.a;
>    ldadd =3D grub-core/gnulib/libgnu.a;
> -  ldadd =3D '$(freetype_libs)';
> +  ldadd =3D '$(freetype_LIBS)';

Same as above... And of course s/freetype_LIBS/FREETYPE_LIBS/

>    ldadd =3D '$(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM=
)';
>    condition =3D COND_GRUB_MKFONT;
>  };
> diff --git a/configure.ac b/configure.ac
> index c7888e40f..4797c23df 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -50,6 +50,10 @@ AC_PREREQ(2.60)
>  AC_CONFIG_SRCDIR([include/grub/dl.h])
>  AC_CONFIG_HEADER([config-util.h])
>
> +# Explicitly check for pkg-config early on, since otherwise conditional
> +# calls are problematic.
> +PKG_PROG_PKG_CONFIG
> +
>  # Program name transformations
>  AC_ARG_PROGRAM
>  grub_TRANSFORM([grub-bios-setup])
> @@ -1508,29 +1512,22 @@ if test x"$enable_grub_mkfont" =3D xno ; then
>    grub_mkfont_excuse=3D"explicitly disabled"
>  fi
>
> -if test x"$grub_mkfont_excuse" =3D x ; then
> -  # Check for freetype libraries.
> -  AC_CHECK_TOOLS([FREETYPE], [freetype-config])
> -  if test "x$FREETYPE" =3D x ; then
> -    grub_mkfont_excuse=3D["need freetype2 library"]
> -  fi
> -fi
> -
>  unset ac_cv_header_ft2build_h
>
>  if test x"$grub_mkfont_excuse" =3D x ; then
>    # Check for freetype libraries.
> -  freetype_cflags=3D`$FREETYPE --cflags`
> -  freetype_libs=3D`$FREETYPE --libs`
> -  SAVED_CPPFLAGS=3D"$CPPFLAGS"
> -  SAVED_LIBS=3D"$LIBS"
> -  CPPFLAGS=3D"$CPPFLAGS $freetype_cflags"
> -  LIBS=3D"$LIBS $freetype_libs"
> -  AC_CHECK_HEADERS([ft2build.h], [],
> -  	[grub_mkfont_excuse=3D["need freetype2 headers"]])
> -  AC_LINK_IFELSE([AC_LANG_CALL([], [FT_Load_Glyph])], [], [grub_mkfont_e=
xcuse=3D["freetype2 library unusable"]])
> -  CPPFLAGS=3D"$SAVED_CPPFLAGS"
> -  LIBS=3D"$SAVED_LIBS"
> +  PKG_CHECK_MODULES([freetype], [freetype2], [
> +    SAVED_CPPFLAGS=3D"$CPPFLAGS"
> +    SAVED_LIBS=3D"$LIBS"
> +    CPPFLAGS=3D"$CPPFLAGS $freetype_CFLAGS"
> +    LIBS=3D"$LIBS $freetype_LIBS"
> +    AC_CHECK_HEADERS([ft2build.h], [],
> +      [grub_mkfont_excuse=3D["need freetype2 headers"]])
> +    AC_LINK_IFELSE([AC_LANG_CALL([], [FT_Load_Glyph])], [],
> +      [grub_mkfont_excuse=3D["freetype2 library unusable"]])
> +    CPPFLAGS=3D"$SAVED_CPPFLAGS"
> +    LIBS=3D"$SAVED_LIBS"
> +  ], [grub_mkfont_excuse=3D["need freetype2 library"]])
>  fi
>
>  if test x"$enable_grub_mkfont" =3D xyes && test x"$grub_mkfont_excuse" !=
=3D x ; then
> @@ -1542,8 +1539,6 @@ else
>  enable_grub_mkfont=3Dno
>  fi
>  AC_SUBST([enable_grub_mkfont])
> -AC_SUBST([freetype_cflags])
> -AC_SUBST([freetype_libs])

Could you explain why do you drop this...

>  SAVED_CC=3D"$CC"
>  SAVED_CPP=3D"$CPP"
> @@ -1573,25 +1568,21 @@ AC_SUBST([BUILD_WORDS_BIGENDIAN])
>
>  if test x"$grub_build_mkfont_excuse" =3D x ; then
>    # Check for freetype libraries.
> -  AC_CHECK_PROGS([BUILD_FREETYPE], [freetype-config])
> -  if test "x$BUILD_FREETYPE" =3D x ; then
> -    grub_build_mkfont_excuse=3D["need freetype2 library"]
> -  fi
> -fi
> -
> -if test x"$grub_build_mkfont_excuse" =3D x ; then
> -  # Check for freetype libraries.
> -  build_freetype_cflags=3D`$BUILD_FREETYPE --cflags`
> -  build_freetype_libs=3D`$BUILD_FREETYPE --libs`
> -  SAVED_CPPFLAGS_2=3D"$CPPFLAGS"
> -  SAVED_LIBS=3D"$LIBS"
> -  CPPFLAGS=3D"$CPPFLAGS $build_freetype_cflags"
> -  LIBS=3D"$LIBS $build_freetype_libs"
> -  AC_CHECK_HEADERS([ft2build.h], [],
> -  	[grub_build_mkfont_excuse=3D["need freetype2 headers"]])
> -  AC_LINK_IFELSE([AC_LANG_CALL([], [FT_Load_Glyph])], [], [grub_build_mk=
font_excuse=3D["freetype2 library unusable"]])
> -  LIBS=3D"$SAVED_LIBS"
> -  CPPFLAGS=3D"$SAVED_CPPFLAGS_2"
> +  SAVED_PKG_CONFIG=3D"$PKG_CONFIG"
> +  test -z "$BUILD_PKG_CONFIG" || PKG_CONFIG=3D"$BUILD_PKG_CONFIG"
> +  PKG_CHECK_MODULES([build_freetype], [freetype2], [
> +    SAVED_CPPFLAGS_2=3D"$CPPFLAGS"
> +    SAVED_LIBS=3D"$LIBS"
> +    CPPFLAGS=3D"$CPPFLAGS $build_freetype_CFLAGS"
> +    LIBS=3D"$LIBS $build_freetype_LIBS"
> +    AC_CHECK_HEADERS([ft2build.h], [],
> +      [grub_build_mkfont_excuse=3D["need freetype2 headers"]])
> +    AC_LINK_IFELSE([AC_LANG_CALL([], [FT_Load_Glyph])], [],
> +      [grub_build_mkfont_excuse=3D["freetype2 library unusable"]])
> +    LIBS=3D"$SAVED_LIBS"
> +    CPPFLAGS=3D"$SAVED_CPPFLAGS_2"
> +  ], [grub_build_mkfont_excuse=3D["need freetype2 library"]])
> +  PKG_CONFIG=3D"$SAVED_PKG_CONFIG"
>  fi
>
>  if test x"$enable_build_grub_mkfont" =3D xyes && test x"$grub_build_mkfo=
nt_excuse" !=3D x ; then
> @@ -1610,9 +1601,6 @@ if test x"$enable_build_grub_mkfont" =3D xno && ( t=
est "x$platform" =3D xqemu || tes
>    fi
>  fi
>
> -AC_SUBST([build_freetype_cflags])
> -AC_SUBST([build_freetype_libs])

=2E..and this?

Daniel

