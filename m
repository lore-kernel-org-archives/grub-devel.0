Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g2dNK-0000vi-Sy
	for mharc-grub-devel@gnu.org; Wed, 19 Sep 2018 10:22:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60980)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g2dNI-0000vC-5v
	for grub-devel@gnu.org; Wed, 19 Sep 2018 10:22:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g2dNE-0008W0-KL
	for grub-devel@gnu.org; Wed, 19 Sep 2018 10:22:39 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:43587)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1g2dN8-00083W-J5
	for grub-devel@gnu.org; Wed, 19 Sep 2018 10:22:32 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1870385AbeISOWM (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 19 Sep 2018 16:22:12 +0200
Date: Wed, 19 Sep 2018 16:22:12 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: cjwatson@ubuntu.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 1/2] build: Capitalise *freetype_* variables
Message-ID: <20180919142212.GH7003@router-fw-old.i.net-space.pl>
References: <20180125122358.vw56kntowh4b37if@riva.ucam.org>
	<20180129173511.GF30244@router-fw-old.local.net-space.pl>
	<20180130215853.bbqrcpvfgkzp4s7f@riva.ucam.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20180130215853.bbqrcpvfgkzp4s7f@riva.ucam.org>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 19 Sep 2018 14:22:41 -0000

Ugh... This and another patch somehow dropped off from my radar.
It reappeared during recent mailbox cleanup. Sorry about that.

Anyway, Colin, may I add your SOB? If yes then

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

On Tue, Jan 30, 2018 at 09:58:53PM +0000, Colin Watson wrote:
> Using FREETYPE_CFLAGS and FREETYPE_LIBS is more in line with the naming
> scheme used by pkg-config macros.
> ---
>  Makefile.am       |  6 +++---
>  Makefile.util.def |  4 ++--
>  configure.ac      | 24 ++++++++++++------------
>  3 files changed, 17 insertions(+), 17 deletions(-)
>
> diff --git a/Makefile.am b/Makefile.am
> index 7795bae..a52a998 100644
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
GRUB_BUILD_PROGRAM_NAME=3D\"build-grub-mkfont\" $^ $(BUILD_FREETYPE_CFLAGS)=
 $(BUILD_FREETYPE_LIBS)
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
 $(BUILD_FREETYPE_CFLAGS) $(BUILD_FREETYPE_LIBS) -Wall -Werror
>  CLEANFILES +=3D build-grub-gen-asciih$(BUILD_EXEEXT)
>
>  build-grub-gen-widthspec$(BUILD_EXEEXT): util/grub-gen-widthspec.c
> -	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPPFL=
AGS) $(BUILD_LDFLAGS) -DGRUB_MKFONT=3D1 -DGRUB_BUILD=3D1 -DGRUB_UTIL=3D1 $^=
 $(build_freetype_cflags) $(build_freetype_libs) -Wall -Werror
> +	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPPFL=
AGS) $(BUILD_LDFLAGS) -DGRUB_MKFONT=3D1 -DGRUB_BUILD=3D1 -DGRUB_UTIL=3D1 $^=
 $(BUILD_FREETYPE_CFLAGS) $(BUILD_FREETYPE_LIBS) -Wall -Werror
>  CLEANFILES +=3D build-grub-gen-widthspec$(BUILD_EXEEXT)
>
>  if COND_STARFIELD
> diff --git a/Makefile.util.def b/Makefile.util.def
> index f9caccb..aac14b7 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
> @@ -302,14 +302,14 @@ program =3D {
>    common =3D grub-core/kern/emu/argp_common.c;
>    common =3D grub-core/osdep/init.c;
>
> -  cflags =3D '$(freetype_cflags)';
> +  cflags =3D '$(FREETYPE_CFLAGS)';
>    cppflags =3D '-DGRUB_MKFONT=3D1';
>
>    ldadd =3D libgrubmods.a;
>    ldadd =3D libgrubgcry.a;
>    ldadd =3D libgrubkern.a;
>    ldadd =3D grub-core/gnulib/libgnu.a;
> -  ldadd =3D '$(freetype_libs)';
> +  ldadd =3D '$(FREETYPE_LIBS)';
>    ldadd =3D '$(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM=
)';
>    condition =3D COND_GRUB_MKFONT;
>  };
> diff --git a/configure.ac b/configure.ac
> index c7888e4..095b0de 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -1520,12 +1520,12 @@ unset ac_cv_header_ft2build_h
>
>  if test x"$grub_mkfont_excuse" =3D x ; then
>    # Check for freetype libraries.
> -  freetype_cflags=3D`$FREETYPE --cflags`
> -  freetype_libs=3D`$FREETYPE --libs`
> +  FREETYPE_CFLAGS=3D`$FREETYPE --cflags`
> +  FREETYPE_LIBS=3D`$FREETYPE --libs`
>    SAVED_CPPFLAGS=3D"$CPPFLAGS"
>    SAVED_LIBS=3D"$LIBS"
> -  CPPFLAGS=3D"$CPPFLAGS $freetype_cflags"
> -  LIBS=3D"$LIBS $freetype_libs"
> +  CPPFLAGS=3D"$CPPFLAGS $FREETYPE_CFLAGS"
> +  LIBS=3D"$LIBS $FREETYPE_LIBS"
>    AC_CHECK_HEADERS([ft2build.h], [],
>    	[grub_mkfont_excuse=3D["need freetype2 headers"]])
>    AC_LINK_IFELSE([AC_LANG_CALL([], [FT_Load_Glyph])], [], [grub_mkfont_e=
xcuse=3D["freetype2 library unusable"]])
> @@ -1542,8 +1542,8 @@ else
>  enable_grub_mkfont=3Dno
>  fi
>  AC_SUBST([enable_grub_mkfont])
> -AC_SUBST([freetype_cflags])
> -AC_SUBST([freetype_libs])
> +AC_SUBST([FREETYPE_CFLAGS])
> +AC_SUBST([FREETYPE_LIBS])
>
>  SAVED_CC=3D"$CC"
>  SAVED_CPP=3D"$CPP"
> @@ -1581,12 +1581,12 @@ fi
>
>  if test x"$grub_build_mkfont_excuse" =3D x ; then
>    # Check for freetype libraries.
> -  build_freetype_cflags=3D`$BUILD_FREETYPE --cflags`
> -  build_freetype_libs=3D`$BUILD_FREETYPE --libs`
> +  BUILD_FREETYPE_CFLAGS=3D`$BUILD_FREETYPE --cflags`
> +  BUILD_FREETYPE_LIBS=3D`$BUILD_FREETYPE --libs`
>    SAVED_CPPFLAGS_2=3D"$CPPFLAGS"
>    SAVED_LIBS=3D"$LIBS"
> -  CPPFLAGS=3D"$CPPFLAGS $build_freetype_cflags"
> -  LIBS=3D"$LIBS $build_freetype_libs"
> +  CPPFLAGS=3D"$CPPFLAGS $BUILD_FREETYPE_CFLAGS"
> +  LIBS=3D"$LIBS $BUILD_FREETYPE_LIBS"
>    AC_CHECK_HEADERS([ft2build.h], [],
>    	[grub_build_mkfont_excuse=3D["need freetype2 headers"]])
>    AC_LINK_IFELSE([AC_LANG_CALL([], [FT_Load_Glyph])], [], [grub_build_mk=
font_excuse=3D["freetype2 library unusable"]])
> @@ -1610,8 +1610,8 @@ if test x"$enable_build_grub_mkfont" =3D xno && ( t=
est "x$platform" =3D xqemu || tes
>    fi
>  fi
>
> -AC_SUBST([build_freetype_cflags])
> -AC_SUBST([build_freetype_libs])
> +AC_SUBST([BUILD_FREETYPE_CFLAGS])
> +AC_SUBST([BUILD_FREETYPE_LIBS])
>
>  CC=3D"$SAVED_CC"
>  CPP=3D"$SAVED_CPP"
> --
> 2.7.4
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

