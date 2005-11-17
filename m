Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EcpOP-0002KS-3Y
	for mharc-grub-devel@gnu.org; Thu, 17 Nov 2005 14:25:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EcpON-0002Jj-7A
	for grub-devel@gnu.org; Thu, 17 Nov 2005 14:25:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EcpOL-0002JQ-Jt
	for grub-devel@gnu.org; Thu, 17 Nov 2005 14:25:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EcpOL-0002JM-He
	for grub-devel@gnu.org; Thu, 17 Nov 2005 14:25:53 -0500
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EcpOL-0000fJ-3w
	for grub-devel@gnu.org; Thu, 17 Nov 2005 14:25:53 -0500
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	jAHJPkci021355
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 17 Nov 2005 19:25:48 GMT
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EcpOD-0001aL-9w
	for grub-devel@gnu.org; Thu, 17 Nov 2005 19:25:45 +0000
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Thu, 17 Nov 2005 19:25:45 +0000 (GMT)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 17 Nov 2005 19:25:34 +0000
User-Agent: KMail/1.8.2
References: <200511132106.37668.T.E.Baldwin99@members.leeds.ac.uk>
	<200511152213.47689.T.E.Baldwin99@members.leeds.ac.uk>
	<87y83pxf28.fsf@student.han.nl>
In-Reply-To: <87y83pxf28.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart2205177.eHheWaRI7Z";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200511171925.42940.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: Re: Support for including *.mk files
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
X-List-Received-Date: Thu, 17 Nov 2005 19:25:55 -0000

--nextPart2205177.eHheWaRI7Z
Content-Type: multipart/mixed;
  boundary="Boundary-01=_vkNfDrgHknbQqFc"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

--Boundary-01=_vkNfDrgHknbQqFc
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Wednesday 16 Nov 2005 06:49, Marco Gerards wrote:
> Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:
> > On Sunday 13 Nov 2005 21:16, Marco Gerards wrote:
> >> It would be nice if you can
> >> send in the patch that actually splits up the rmk files so I can see
> >> why you made some changes in this patch.
> >
> > Here it is, and I have included the previous patch, as the tabs got
> > changed to spaces.
>
> Nice!  Can you include the changelog entry for the second patch?

Here it is, with revised patch as I split out to much.


2005-11-17  Timothy Baldwin  <T.E.Baldwin99@members.leeds.ac.uk>

	* Makefile.in (RMKFILES): Add common.rmk and sparc64-ieee1275.rmk.

	* conf/common.rmk: New file.

	* conf/i386-pc.rmk: include conf/common.mk.

        (pkgdata_MODULES): Removed fshelp.mod, fat.mod, ext2.mod, ufs.mod,
	minux.mod, hfs.mod, jfs.mod, xfs.mod, affs.mod, sfs.mod, hello.mod,
	boot.mod, terminal.mod, ls.mod, cmp.mod, cat.mod, help.mod, font.mod,
	terminfo.mod, amiga.mod, apple.mod, pc.mod, sun.mod, acorn.mod,
	loopback.mod, default.mod, timeout.mod, configfile.mod, search.mod,
	gzio.mod and test.mod.

        (symlist.c): Moved rule to common.rmk.
        (grub_script.tab.c): Likewise.
        (grub_script.tab.h): Likewise.
        (kernel_syms.lst): Likewise.
        (grub_modules_init.lst): Likewise.
        (grub_modules_init.h): Likewise.
        (grub_emu_init.c): Likewise.

        (fshelp_mod_SOURCES): Moved variable to common.rmk.
        (fshelp_mod_CFLAGS): Likewise.
        (fshelp_mod_LDFLAGS): Likewise.
        (fat_mod_SOURCES): Likewise.
        (fat_mod_CFLAGS): Likewise.
        (fat_mod_LDFLAGS): Likewise.
        (ext2_mod_SOURCES): Likewise.
        (ext2_mod_CFLAGS): Likewise.
        (ext2_mod_LDFLAGS): Likewise.
        (ufs_mod_SOURCES): Likewise.
        (ufs_mod_CFLAGS): Likewise.
        (ufs_mod_LDFLAGS): Likewise.
        (minix_mod_SOURCES): Likewise.
        (minix_mod_CFLAGS): Likewise.
        (minix_mod_LDFLAGS): Likewise.
        (hfs_mod_SOURCES): Likewise.
        (hfs_mod_CFLAGS): Likewise.
        (hfs_mod_LDFLAGS): Likewise.
        (jfs_mod_SOURCES): Likewise.
        (jfs_mod_CFLAGS): Likewise.
        (jfs_mod_LDFLAGS): Likewise.
        (iso9660_mod_SOURCES): Likewise.
        (iso9660_mod_CFLAGS): Likewise.
        (iso9660_mod_LDFLAGS): Likewise.
        (xfs_mod_SOURCES): Likewise.
        (xfs_mod_CFLAGS): Likewise.
        (xfs_mod_LDFLAGS): Likewise.
        (affs_mod_SOURCES): Likewise.
        (affs_mod_CFLAGS): Likewise.
        (affs_mod_LDFLAGS): Likewise.
        (sfs_mod_SOURCES): Likewise.
        (sfs_mod_CFLAGS): Likewise.
        (sfs_mod_LDFLAGS): Likewise.
        (hello_mod_SOURCES): Likewise.
        (hello_mod_CFLAGS): Likewise.
        (hello_mod_LDFLAGS): Likewise.
        (boot_mod_SOURCES): Likewise.
        (boot_mod_CFLAGS): Likewise.
        (boot_mod_LDFLAGS): Likewise.
        (terminal_mod_SOURCES): Likewise.
        (terminal_mod_CFLAGS): Likewise.
        (terminal_mod_LDFLAGS): Likewise.
        (ls_mod_SOURCES): Likewise.
        (ls_mod_CFLAGS): Likewise.
        (ls_mod_LDFLAGS): Likewise.
        (cmp_mod_SOURCES): Likewise.
        (cmp_mod_CFLAGS): Likewise.
        (cmp_mod_LDFLAGS): Likewise.
        (cat_mod_SOURCES): Likewise.
        (cat_mod_CFLAGS): Likewise.
        (cat_mod_LDFLAGS): Likewise.
        (help_mod_SOURCES): Likewise.
        (help_mod_CFLAGS): Likewise.
        (help_mod_LDFLAGS): Likewise.
        (font_mod_SOURCES): Likewise.
        (font_mod_CFLAGS): Likewise.
        (font_mod_LDFLAGS): Likewise.
        (terminfo_mod_SOURCES): Likewise.
        (terminfo_mod_CFLAGS): Likewise.
        (terminfo_mod_LDFLAGS): Likewise.
        (amiga_mod_SOURCES): Likewise.
        (amiga_mod_CFLAGS): Likewise.
        (amiga_mod_LDFLAGS): Likewise.
        (apple_mod_SOURCES): Likewise.
        (apple_mod_CFLAGS): Likewise.
        (apple_mod_LDFLAGS): Likewise.
        (pc_mod_SOURCES): Likewise.
        (pc_mod_CFLAGS): Likewise.
        (pc_mod_LDFLAGS): Likewise.
        (sun_mod_SOURCES): Likewise.
        (sun_mod_CFLAGS): Likewise.
        (sun_mod_LDFLAGS): Likewise.
        (acorn_mod_SOURCES): Likewise.
        (acorn_mod_CFLAGS): Likewise.
        (acorn_mod_LDFLAGS): Likewise.
        (loopback_mod_SOURCES): Likewise.
        (loopback_mod_CFLAGS): Likewise.
        (loopback_mod_LDFLAGS): Likewise.
        (default_mod_SOURCES): Likewise.
        (default_mod_CFLAGS): Likewise.
        (default_mod_LDFLAGS): Likewise.
        (timeout_mod_SOURCES): Likewise.
        (timeout_mod_CFLAGS): Likewise.
        (timeout_mod_LDFLAGS): Likewise.
        (configfile_mod_SOURCES): Likewise.
        (configfile_mod_CFLAGS): Likewise.
        (configfile_mod_LDFLAGS): Likewise.
        (search_mod_SOURCES): Likewise.
        (search_mod_CFLAGS): Likewise.
        (search_mod_LDFLAGS): Likewise.
        (gzio_mod_SOURCES): Likewise.
        (gzio_mod_CFLAGS): Likewise.
        (gzio_mod_LDFLAGS): Likewise.
        (test_mod_SOURCES): Likewise.
        (test_mod_CFLAGS): Likewise.
        (test_mod_LDFLAGS): Likewise.


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--Boundary-01=_vkNfDrgHknbQqFc
Content-Type: text/x-diff;
  charset="iso-8859-1";
  name="split2.diff"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline;
	filename="split2.diff"

diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x '*.rej' -x CVS grub2-genmk/conf/common.rmk grub2-split/conf/common=
=2Ermk
=2D-- grub2-genmk/conf/common.rmk	1970-01-01 01:00:00.000000000 +0100
+++ grub2-split/conf/common.rmk	2005-11-17 18:58:41.000000000 +0000
@@ -0,0 +1,201 @@
+# -*- makefile -*-
+
+grub_script.tab.c: normal/parser.y
+	$(YACC) -d -p grub_script_yy -b grub_script $(srcdir)/normal/parser.y
+grub_script.tab.h: normal/parser.y
+	$(YACC) -d -p grub_script_yy -b grub_script $(srcdir)/normal/parser.y
+
+
+grub_modules_init.lst: geninit.sh
+	(cd $(srcdir); grep -r --include=3D"*.c" GRUB_MOD_INIT *) > $@
+
+grub_modules_init.h: $(filter-out grub_emu_init.c,$(grub_emu_SOURCES)) gen=
initheader.sh grub_modules_init.lst
+	sh $(srcdir)/geninitheader.sh > $@
+
+grub_emu_init.c: $(filter-out grub_emu_init.c,$(grub_emu_SOURCES)) geninit=
=2Esh grub_modules_init.lst grub_modules_init.h
+	sh $(srcdir)/geninit.sh $(filter %.c,$^) > $@
+
+
+
+# Filing systems.
+pkgdata_MODULES +=3D fshelp.mod fat.mod ufs.mod ext2.mod		\
+	minix.mod hfs.mod jfs.mod iso9660.mod xfs.mod affs.mod	\
+	sfs.mod
+
+# For fshelp.mod.
+fshelp_mod_SOURCES =3D fs/fshelp.c
+fshelp_mod_CFLAGS =3D $(COMMON_CFLAGS)
+fshelp_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For fat.mod.
+fat_mod_SOURCES =3D fs/fat.c
+fat_mod_CFLAGS =3D $(COMMON_CFLAGS)
+fat_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For ufs.mod.
+ufs_mod_SOURCES =3D fs/ufs.c
+ufs_mod_CFLAGS =3D $(COMMON_CFLAGS)
+ufs_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For ext2.mod.
+ext2_mod_SOURCES =3D fs/ext2.c
+ext2_mod_CFLAGS =3D $(COMMON_CFLAGS)
+ext2_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For minix.mod.
+minix_mod_SOURCES =3D fs/minix.c
+minix_mod_CFLAGS =3D $(COMMON_CFLAGS)
+minix_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For hfs.mod.
+hfs_mod_SOURCES =3D fs/hfs.c
+hfs_mod_CFLAGS =3D $(COMMON_CFLAGS)
+hfs_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For jfs.mod.
+jfs_mod_SOURCES =3D fs/jfs.c
+jfs_mod_CFLAGS =3D $(COMMON_CFLAGS)
+jfs_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For iso9660.mod.
+iso9660_mod_SOURCES =3D fs/iso9660.c
+iso9660_mod_CFLAGS =3D $(COMMON_CFLAGS)
+iso9660_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For xfs.mod.
+xfs_mod_SOURCES =3D fs/xfs.c
+xfs_mod_CFLAGS =3D $(COMMON_CFLAGS)
+xfs_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For affs.mod.
+affs_mod_SOURCES =3D fs/affs.c
+affs_mod_CFLAGS =3D $(COMMON_CFLAGS)
+affs_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For sfs.mod.
+sfs_mod_SOURCES =3D fs/sfs.c
+sfs_mod_CFLAGS =3D $(COMMON_CFLAGS)
+sfs_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+=20
+
+# Partiton maps.
+pkgdata_MODULES +=3D amiga.mod apple.mod pc.mod sun.mod acorn.mod
+
+# For amiga.mod
+amiga_mod_SOURCES =3D partmap/amiga.c
+amiga_mod_CFLAGS =3D $(COMMON_CFLAGS)
+amiga_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For apple.mod
+apple_mod_SOURCES =3D partmap/apple.c
+apple_mod_CFLAGS =3D $(COMMON_CFLAGS)
+apple_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For pc.mod
+pc_mod_SOURCES =3D partmap/pc.c
+pc_mod_CFLAGS =3D $(COMMON_CFLAGS)
+pc_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For sun.mod
+sun_mod_SOURCES =3D partmap/sun.c
+sun_mod_CFLAGS =3D $(COMMON_CFLAGS)
+sun_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For acorn.mod
+acorn_mod_SOURCES =3D partmap/acorn.c
+acorn_mod_CFLAGS =3D $(COMMON_CFLAGS)
+acorn_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+
+# Commands.
+pkgdata_MODULES +=3D hello.mod boot.mod terminal.mod ls.mod	\
+	cmp.mod cat.mod help.mod font.mod search.mod		\
+	loopback.mod default.mod timeout.mod configfile.mod	\
+	terminfo.mod
+
+# For hello.mod.
+hello_mod_SOURCES =3D hello/hello.c
+hello_mod_CFLAGS =3D $(COMMON_CFLAGS)
+hello_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For boot.mod.
+boot_mod_SOURCES =3D commands/boot.c
+boot_mod_CFLAGS =3D $(COMMON_CFLAGS)
+boot_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For terminal.mod.
+terminal_mod_SOURCES =3D commands/terminal.c
+terminal_mod_CFLAGS =3D $(COMMON_CFLAGS)
+terminal_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For ls.mod.
+ls_mod_SOURCES =3D commands/ls.c
+ls_mod_CFLAGS =3D $(COMMON_CFLAGS)
+ls_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For cmp.mod.
+cmp_mod_SOURCES =3D commands/cmp.c
+cmp_mod_CFLAGS =3D $(COMMON_CFLAGS)
+cmp_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For cat.mod.
+cat_mod_SOURCES =3D commands/cat.c
+cat_mod_CFLAGS =3D $(COMMON_CFLAGS)
+cat_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For help.mod.
+help_mod_SOURCES =3D commands/help.c
+help_mod_CFLAGS =3D $(COMMON_CFLAGS)
+help_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For font.mod.
+font_mod_SOURCES =3D font/manager.c
+font_mod_CFLAGS =3D $(COMMON_CFLAGS)
+font_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For search.mod.
+search_mod_SOURCES =3D commands/search.c
+search_mod_CFLAGS =3D $(COMMON_CFLAGS)
+search_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For test.mod.
+test_mod_SOURCES =3D commands/test.c
+test_mod_CFLAGS =3D $(COMMON_CFLAGS)
+test_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For loopback.mod
+loopback_mod_SOURCES =3D disk/loopback.c
+loopback_mod_CFLAGS =3D $(COMMON_CFLAGS)
+loopback_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For default.mod
+default_mod_SOURCES =3D commands/default.c
+default_mod_CFLAGS =3D $(COMMON_CFLAGS)
+default_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For timeout.mod
+timeout_mod_SOURCES =3D commands/timeout.c
+timeout_mod_CFLAGS =3D $(COMMON_CFLAGS)
+timeout_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For configfile.mod
+configfile_mod_SOURCES =3D commands/configfile.c
+configfile_mod_CFLAGS =3D $(COMMON_CFLAGS)
+configfile_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For terminfo.mod.
+terminfo_mod_SOURCES =3D term/terminfo.c term/tparm.c
+terminfo_mod_CFLAGS =3D $(COMMON_CFLAGS)
+terminfo_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+
+# Misc.
+pkgdata_MODULES +=3D gzio.mod=20
+
+# For gzio.mod.
+gzio_mod_SOURCES =3D io/gzio.c
+gzio_mod_CFLAGS =3D $(COMMON_CFLAGS)
+gzio_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+
+
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x '*.rej' -x CVS grub2-genmk/conf/i386-pc.rmk grub2-split/conf/i386-=
pc.rmk
=2D-- grub2-genmk/conf/i386-pc.rmk	2005-11-13 21:04:24.000000000 +0000
+++ grub2-split/conf/i386-pc.rmk	2005-11-17 18:28:45.000000000 +0000
@@ -46,13 +46,6 @@ DEFSYMFILES +=3D kernel_syms.lst
 symlist.c: $(addprefix include/grub/,$(kernel_img_HEADERS)) gensymlist.sh
 	sh $(srcdir)/gensymlist.sh $(filter %.h,$^) > $@
=20
=2D# For the parser.
=2Dgrub_script.tab.c: normal/parser.y
=2D	$(YACC) -d -p grub_script_yy -b grub_script $(srcdir)/normal/parser.y
=2Dgrub_script.tab.h: normal/parser.y
=2D	$(YACC) -d -p grub_script_yy -b grub_script $(srcdir)/normal/parser.y
=2D
=2D
 kernel_syms.lst: $(addprefix include/grub/,$(kernel_img_HEADERS)) genkerns=
yms.sh
 	sh $(srcdir)/genkernsyms.sh $(filter %h,$^) > $@
=20
@@ -109,15 +102,6 @@ grub_emu_SOURCES =3D commands/boot.c comma
=20
 grub_emu_LDFLAGS =3D $(LIBCURSES)
=20
=2Dgrub_modules_init.lst: geninit.sh
=2D	(cd $(srcdir); grep -r --include=3D"*.c" GRUB_MOD_INIT *) > $@
=2D
=2Dgrub_modules_init.h: $(filter-out grub_emu_init.c,$(grub_emu_SOURCES)) g=
eninitheader.sh grub_modules_init.lst
=2D	sh $(srcdir)/geninitheader.sh > $@
=2D
=2Dgrub_emu_init.c: $(filter-out grub_emu_init.c,$(grub_emu_SOURCES)) genin=
it.sh grub_modules_init.lst grub_modules_init.h
=2D	sh $(srcdir)/geninit.sh $(filter %.c,$^) > $@
=2D
 # For genmoddep.
 genmoddep_SOURCES =3D util/genmoddep.c
=20
@@ -128,15 +112,9 @@ sbin_SCRIPTS =3D grub-install
 grub_install_SOURCES =3D util/i386/pc/grub-install.in
=20
 # Modules.
=2Dpkgdata_MODULES =3D _chain.mod _linux.mod linux.mod fat.mod ufs.mod	\
=2D	ext2.mod minix.mod hfs.mod jfs.mod normal.mod hello.mod vga.mod	\
=2D	font.mod _multiboot.mod ls.mod boot.mod cmp.mod cat.mod		\
=2D	terminal.mod fshelp.mod chain.mod multiboot.mod amiga.mod	\
=2D	apple.mod pc.mod sun.mod loopback.mod reboot.mod halt.mod	\
=2D	help.mod default.mod timeout.mod configfile.mod vbe.mod		\
=2D	vesafb.mod vbetest.mod vbeinfo.mod search.mod gzio.mod		\
=2D	terminfo.mod serial.mod xfs.mod affs.mod sfs.mod test.mod	\
=2D	acorn.mod
+pkgdata_MODULES =3D _chain.mod _linux.mod linux.mod normal.mod vga.mod	\
+	_multiboot.mod chain.mod multiboot.mod reboot.mod halt.mod	\
+	vbe.mod vesafb.mod vbetest.mod vbeinfo.mod
=20
 # For _chain.mod.
 _chain_mod_SOURCES =3D loader/i386/pc/chainloader.c
@@ -148,61 +126,6 @@ chain_mod_SOURCES =3D loader/i386/pc/chain
 chain_mod_CFLAGS =3D $(COMMON_CFLAGS)
 chain_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=20
=2D# For fshelp.mod.
=2Dfshelp_mod_SOURCES =3D fs/fshelp.c
=2Dfshelp_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dfshelp_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For fat.mod.
=2Dfat_mod_SOURCES =3D fs/fat.c
=2Dfat_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dfat_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For ext2.mod.
=2Dext2_mod_SOURCES =3D fs/ext2.c
=2Dext2_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dext2_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For ufs.mod.
=2Dufs_mod_SOURCES =3D fs/ufs.c
=2Dufs_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dufs_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For minix.mod.
=2Dminix_mod_SOURCES =3D fs/minix.c
=2Dminix_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dminix_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For hfs.mod.
=2Dhfs_mod_SOURCES =3D fs/hfs.c
=2Dhfs_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dhfs_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For jfs.mod.
=2Djfs_mod_SOURCES =3D fs/jfs.c
=2Djfs_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Djfs_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For iso9660.mod.
=2Diso9660_mod_SOURCES =3D fs/iso9660.c
=2Diso9660_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Diso9660_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For xfs.mod.
=2Dxfs_mod_SOURCES =3D fs/xfs.c
=2Dxfs_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dxfs_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For affs.mod.
=2Daffs_mod_SOURCES =3D fs/affs.c
=2Daffs_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Daffs_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For sfs.mod.
=2Dsfs_mod_SOURCES =3D fs/sfs.c
=2Dsfs_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dsfs_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
 # For _linux.mod.
 _linux_mod_SOURCES =3D loader/i386/pc/linux.c
 _linux_mod_CFLAGS =3D $(COMMON_CFLAGS)
@@ -223,41 +146,6 @@ normal_mod_CFLAGS =3D $(COMMON_CFLAGS)
 normal_mod_ASFLAGS =3D $(COMMON_ASFLAGS) -m32
 normal_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=20
=2D# For hello.mod.
=2Dhello_mod_SOURCES =3D hello/hello.c
=2Dhello_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dhello_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For boot.mod.
=2Dboot_mod_SOURCES =3D commands/boot.c
=2Dboot_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dboot_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For terminal.mod.
=2Dterminal_mod_SOURCES =3D commands/terminal.c
=2Dterminal_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dterminal_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For ls.mod.
=2Dls_mod_SOURCES =3D commands/ls.c
=2Dls_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dls_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For cmp.mod.
=2Dcmp_mod_SOURCES =3D commands/cmp.c
=2Dcmp_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dcmp_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For cat.mod.
=2Dcat_mod_SOURCES =3D commands/cat.c
=2Dcat_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dcat_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For help.mod.
=2Dhelp_mod_SOURCES =3D commands/help.c
=2Dhelp_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dhelp_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
 # For reboot.mod.
 reboot_mod_SOURCES =3D commands/i386/pc/reboot.c
 reboot_mod_CFLAGS =3D $(COMMON_CFLAGS)
@@ -273,16 +161,6 @@ vga_mod_SOURCES =3D term/i386/pc/vga.c
 vga_mod_CFLAGS =3D $(COMMON_CFLAGS)
 vga_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=20
=2D# For font.mod.
=2Dfont_mod_SOURCES =3D font/manager.c
=2Dfont_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dfont_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For terminfo.mod.
=2Dterminfo_mod_SOURCES =3D term/terminfo.c term/tparm.c
=2Dterminfo_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dterminfo_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
 # For serial.mod.
 serial_mod_SOURCES =3D term/i386/pc/serial.c
 serial_mod_CFLAGS =3D $(COMMON_CFLAGS)
@@ -298,51 +176,6 @@ multiboot_mod_SOURCES =3D loader/i386/pc/m
 multiboot_mod_CFLAGS =3D $(COMMON_CFLAGS)
 multiboot_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=20
=2D# For amiga.mod
=2Damiga_mod_SOURCES =3D partmap/amiga.c
=2Damiga_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Damiga_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For apple.mod
=2Dapple_mod_SOURCES =3D partmap/apple.c
=2Dapple_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dapple_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For pc.mod
=2Dpc_mod_SOURCES =3D partmap/pc.c
=2Dpc_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dpc_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For sun.mod
=2Dsun_mod_SOURCES =3D partmap/sun.c
=2Dsun_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dsun_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For acorn.mod
=2Dacorn_mod_SOURCES =3D partmap/acorn.c
=2Dacorn_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dacorn_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For loopback.mod
=2Dloopback_mod_SOURCES =3D disk/loopback.c
=2Dloopback_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dloopback_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For default.mod
=2Ddefault_mod_SOURCES =3D commands/default.c
=2Ddefault_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Ddefault_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For timeout.mod
=2Dtimeout_mod_SOURCES =3D commands/timeout.c
=2Dtimeout_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dtimeout_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For configfile.mod
=2Dconfigfile_mod_SOURCES =3D commands/configfile.c
=2Dconfigfile_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dconfigfile_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
 # For vbe.mod.
 vbe_mod_SOURCES =3D video/i386/pc/vbe.c
 vbe_mod_CFLAGS =3D $(COMMON_CFLAGS)
@@ -363,17 +196,4 @@ vbetest_mod_SOURCES =3D commands/i386/pc/v
 vbetest_mod_CFLAGS =3D $(COMMON_CFLAGS)
 vbetest_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=20
=2D# For search.mod.
=2Dsearch_mod_SOURCES =3D commands/search.c
=2Dsearch_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dsearch_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For gzio.mod.
=2Dgzio_mod_SOURCES =3D io/gzio.c
=2Dgzio_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dgzio_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=2D
=2D# For test.mod.
=2Dtest_mod_SOURCES =3D commands/test.c
=2Dtest_mod_CFLAGS =3D $(COMMON_CFLAGS)
=2Dtest_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+include $(srcdir)/conf/common.mk
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x '*.rej' -x CVS grub2-genmk/Makefile.in grub2-split/Makefile.in
=2D-- grub2-genmk/Makefile.in	2005-11-15 20:07:31.000000000 +0000
+++ grub2-split/Makefile.in	2005-11-17 19:12:30.000000000 +0000
@@ -71,7 +71,8 @@ LIBLZO =3D @LIBLZO@
=20
 ### General variables.
=20
=2DRMKFILES =3D $(addprefix conf/,i386-pc.rmk powerpc-ieee1275.rmk)
+RMKFILES =3D $(addprefix conf/,common.rmk i386-pc.rmk powerpc-ieee1275.rmk=
 \
+	sparc64-ieee1275.rmk)
 MKFILES =3D $(patsubst %.rmk,%.mk,$(RMKFILES))
=20
 DATA =3D $(pkgdata_IMAGES) $(pkgdata_MODULES) $(pkgdata_PROGRAMS) \

--Boundary-01=_vkNfDrgHknbQqFc--

--nextPart2205177.eHheWaRI7Z
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDfNk2jXSPyZ9/z+QRAs2WAKCNlNNLn6paEQ+5nSI417it8+5FpwCfVHp4
DZQQn6yIkqHINZUpVmgEZ1E=
=Lskk
-----END PGP SIGNATURE-----

--nextPart2205177.eHheWaRI7Z--


