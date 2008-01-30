Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKMKa-0003vW-IH
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 18:27:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKMKX-0003sb-IL
	for grub-devel@gnu.org; Wed, 30 Jan 2008 18:26:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKMKW-0003rt-Ml
	for grub-devel@gnu.org; Wed, 30 Jan 2008 18:26:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKMKW-0003rj-FD
	for grub-devel@gnu.org; Wed, 30 Jan 2008 18:26:56 -0500
Received: from flatline.sindominio.net ([82.144.4.26])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1JKMKV-0007dF-5F
	for grub-devel@gnu.org; Wed, 30 Jan 2008 18:26:56 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 336CAA0D2F99
	for <grub-devel@gnu.org>; Thu, 31 Jan 2008 00:26:50 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id Uz010fRrRFgl for <grub-devel@gnu.org>;
	Thu, 31 Jan 2008 00:26:50 +0100 (CET)
Received: from nubol.oskuro.net (17.pool85-52-167.static.orange.es
	[85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id BE807A0D2C60
	for <grub-devel@gnu.org>; Thu, 31 Jan 2008 00:26:48 +0100 (CET)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id B2E073AF11F; Thu, 31 Jan 2008 00:26:46 +0100 (CET)
Date: Thu, 31 Jan 2008 00:26:46 +0100
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20080130232646.GA25637@nubol.oskuro.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Mutt/1.5.17 (2007-12-11)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: powerpc fixes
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
X-List-Received-Date: Wed, 30 Jan 2008 23:26:57 -0000

The following patches fix the powerpc build for the latest Debian
package. Sorry for not diffing this against HEAD.

However, the resulting binaries don't work as expected:

18111:jordi@horta:/boot/grub$ sudo grub-install "(hd0)"
grub-probe: error: /dev/stdin:1: Bad device name
grub-probe: error: /dev/stdin:1: Bad device name
/boot/grub must be a mount point.

grub-mkdevicemap generated this when I called it by hand:
(/pci@f4000000/ata-6@d/disk@0)	/dev/hda

diff -Nuar grub2-1.95+20080128/conf/powerpc-ieee1275.mk buildd/grub2-1.95+2=
0080128/conf/powerpc-ieee1275.mk
--- grub2-1.95+20080128/conf/powerpc-ieee1275.mk	2008-01-27 22:44:02.000000=
000 +0000
+++ buildd/grub2-1.95+20080128/conf/powerpc-ieee1275.mk	2008-01-30 22:45:59=
=2E000000000 +0000
@@ -240,6 +240,7 @@
 # For grub-emu
 util/grub-emu.c_DEPENDENCIES =3D grub_emu_init.h
 normal/execute.c_DEPENDENCIES =3D grub_script.tab.h
+normal/command.c_DEPENDENCIES =3D grub_script.tab.h
 grub-emu_DEPENDENCIES =3D grub_script.tab.c
 grub_emu_SOURCES =3D commands/boot.c commands/cat.c commands/cmp.c 	\
 	commands/configfile.c commands/help.c				\
@@ -251,7 +252,7 @@
 	fs/affs.c fs/cpio.c fs/ext2.c fs/fat.c fs/hfs.c		\
 	fs/hfsplus.c fs/iso9660.c fs/jfs.c fs/minix.c		\
 	fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c		\
-	fs/ufs.c fs/xfs.c					\
+	fs/ufs.c fs/xfs.c fs/fshelp.c				\
 	\
 	io/gzio.c							\
 	kern/device.c kern/disk.c kern/dl.c kern/elf.c kern/env.c	\
@@ -268,11 +269,11 @@
 	util/console.c util/hostfs.c util/grub-emu.c util/misc.c	\
 	util/biosdisk.c util/getroot.c			\
 	util/powerpc/ieee1275/misc.c grub_script.tab.c grub_emu_init.c
-CLEANFILES +=3D grub-emu grub_emu-commands_boot.o grub_emu-commands_cat.o =
grub_emu-commands_cmp.o grub_emu-commands_configfile.o grub_emu-commands_he=
lp.o grub_emu-commands_search.o grub_emu-commands_terminal.o grub_emu-comma=
nds_test.o grub_emu-commands_ls.o grub_emu-commands_blocklist.o grub_emu-co=
mmands_hexdump.o grub_emu-commands_ieee1275_halt.o grub_emu-commands_ieee12=
75_reboot.o grub_emu-disk_loopback.o grub_emu-fs_affs.o grub_emu-fs_cpio.o =
grub_emu-fs_ext2.o grub_emu-fs_fat.o grub_emu-fs_hfs.o grub_emu-fs_hfsplus.=
o grub_emu-fs_iso9660.o grub_emu-fs_jfs.o grub_emu-fs_minix.o grub_emu-fs_n=
tfs.o grub_emu-fs_ntfscomp.o grub_emu-fs_reiserfs.o grub_emu-fs_sfs.o grub_=
emu-fs_ufs.o grub_emu-fs_xfs.o grub_emu-io_gzio.o grub_emu-kern_device.o gr=
ub_emu-kern_disk.o grub_emu-kern_dl.o grub_emu-kern_elf.o grub_emu-kern_env=
=2Eo grub_emu-kern_err.o grub_emu-kern_file.o grub_emu-kern_fs.o grub_emu-k=
ern_loader.o grub_emu-kern_main.o grub_emu-kern_misc.o grub_emu-kern_parser=
=2Eo grub_emu-kern_partition.o grub_emu-kern_rescue.o grub_emu-kern_term.o =
grub_emu-normal_arg.o grub_emu-normal_cmdline.o grub_emu-normal_command.o g=
rub_emu-normal_completion.o grub_emu-normal_execute.o grub_emu-normal_funct=
ion.o grub_emu-normal_lexer.o grub_emu-normal_main.o grub_emu-normal_menu.o=
 grub_emu-normal_menu_entry.o grub_emu-normal_misc.o grub_emu-normal_script=
=2Eo grub_emu-normal_color.o grub_emu-partmap_amiga.o grub_emu-partmap_appl=
e.o grub_emu-partmap_pc.o grub_emu-partmap_sun.o grub_emu-partmap_acorn.o g=
rub_emu-util_console.o grub_emu-util_hostfs.o grub_emu-util_grub_emu.o grub=
_emu-util_misc.o grub_emu-util_biosdisk.o grub_emu-util_getroot.o grub_emu-=
util_powerpc_ieee1275_misc.o grub_emu-grub_script_tab.o grub_emu-grub_emu_i=
nit.o
-MOSTLYCLEANFILES +=3D grub_emu-commands_boot.d grub_emu-commands_cat.d gru=
b_emu-commands_cmp.d grub_emu-commands_configfile.d grub_emu-commands_help.=
d grub_emu-commands_search.d grub_emu-commands_terminal.d grub_emu-commands=
_test.d grub_emu-commands_ls.d grub_emu-commands_blocklist.d grub_emu-comma=
nds_hexdump.d grub_emu-commands_ieee1275_halt.d grub_emu-commands_ieee1275_=
reboot.d grub_emu-disk_loopback.d grub_emu-fs_affs.d grub_emu-fs_cpio.d gru=
b_emu-fs_ext2.d grub_emu-fs_fat.d grub_emu-fs_hfs.d grub_emu-fs_hfsplus.d g=
rub_emu-fs_iso9660.d grub_emu-fs_jfs.d grub_emu-fs_minix.d grub_emu-fs_ntfs=
=2Ed grub_emu-fs_ntfscomp.d grub_emu-fs_reiserfs.d grub_emu-fs_sfs.d grub_e=
mu-fs_ufs.d grub_emu-fs_xfs.d grub_emu-io_gzio.d grub_emu-kern_device.d gru=
b_emu-kern_disk.d grub_emu-kern_dl.d grub_emu-kern_elf.d grub_emu-kern_env.=
d grub_emu-kern_err.d grub_emu-kern_file.d grub_emu-kern_fs.d grub_emu-kern=
_loader.d grub_emu-kern_main.d grub_emu-kern_misc.d grub_emu-kern_parser.d =
grub_emu-kern_partition.d grub_emu-kern_rescue.d grub_emu-kern_term.d grub_=
emu-normal_arg.d grub_emu-normal_cmdline.d grub_emu-normal_command.d grub_e=
mu-normal_completion.d grub_emu-normal_execute.d grub_emu-normal_function.d=
 grub_emu-normal_lexer.d grub_emu-normal_main.d grub_emu-normal_menu.d grub=
_emu-normal_menu_entry.d grub_emu-normal_misc.d grub_emu-normal_script.d gr=
ub_emu-normal_color.d grub_emu-partmap_amiga.d grub_emu-partmap_apple.d gru=
b_emu-partmap_pc.d grub_emu-partmap_sun.d grub_emu-partmap_acorn.d grub_emu=
-util_console.d grub_emu-util_hostfs.d grub_emu-util_grub_emu.d grub_emu-ut=
il_misc.d grub_emu-util_biosdisk.d grub_emu-util_getroot.d grub_emu-util_po=
werpc_ieee1275_misc.d grub_emu-grub_script_tab.d grub_emu-grub_emu_init.d
+CLEANFILES +=3D grub-emu grub_emu-commands_boot.o grub_emu-commands_cat.o =
grub_emu-commands_cmp.o grub_emu-commands_configfile.o grub_emu-commands_he=
lp.o grub_emu-commands_search.o grub_emu-commands_terminal.o grub_emu-comma=
nds_test.o grub_emu-commands_ls.o grub_emu-commands_blocklist.o grub_emu-co=
mmands_hexdump.o grub_emu-commands_ieee1275_halt.o grub_emu-commands_ieee12=
75_reboot.o grub_emu-disk_loopback.o grub_emu-fs_affs.o grub_emu-fs_cpio.o =
grub_emu-fs_ext2.o grub_emu-fs_fat.o grub_emu-fs_hfs.o grub_emu-fs_hfsplus.=
o grub_emu-fs_iso9660.o grub_emu-fs_jfs.o grub_emu-fs_minix.o grub_emu-fs_n=
tfs.o grub_emu-fs_ntfscomp.o grub_emu-fs_reiserfs.o grub_emu-fs_sfs.o grub_=
emu-fs_ufs.o grub_emu-fs_xfs.o grub_emu-fs_fshelp.o grub_emu-io_gzio.o grub=
_emu-kern_device.o grub_emu-kern_disk.o grub_emu-kern_dl.o grub_emu-kern_el=
f.o grub_emu-kern_env.o grub_emu-kern_err.o grub_emu-kern_file.o grub_emu-k=
ern_fs.o grub_emu-kern_loader.o grub_emu-kern_main.o grub_emu-kern_misc.o g=
rub_emu-kern_parser.o grub_emu-kern_partition.o grub_emu-kern_rescue.o grub=
_emu-kern_term.o grub_emu-normal_arg.o grub_emu-normal_cmdline.o grub_emu-n=
ormal_command.o grub_emu-normal_completion.o grub_emu-normal_execute.o grub=
_emu-normal_function.o grub_emu-normal_lexer.o grub_emu-normal_main.o grub_=
emu-normal_menu.o grub_emu-normal_menu_entry.o grub_emu-normal_misc.o grub_=
emu-normal_script.o grub_emu-normal_color.o grub_emu-partmap_amiga.o grub_e=
mu-partmap_apple.o grub_emu-partmap_pc.o grub_emu-partmap_sun.o grub_emu-pa=
rtmap_acorn.o grub_emu-util_console.o grub_emu-util_hostfs.o grub_emu-util_=
grub_emu.o grub_emu-util_misc.o grub_emu-util_biosdisk.o grub_emu-util_getr=
oot.o grub_emu-util_powerpc_ieee1275_misc.o grub_emu-grub_script_tab.o grub=
_emu-grub_emu_init.o
+MOSTLYCLEANFILES +=3D grub_emu-commands_boot.d grub_emu-commands_cat.d gru=
b_emu-commands_cmp.d grub_emu-commands_configfile.d grub_emu-commands_help.=
d grub_emu-commands_search.d grub_emu-commands_terminal.d grub_emu-commands=
_test.d grub_emu-commands_ls.d grub_emu-commands_blocklist.d grub_emu-comma=
nds_hexdump.d grub_emu-commands_ieee1275_halt.d grub_emu-commands_ieee1275_=
reboot.d grub_emu-disk_loopback.d grub_emu-fs_affs.d grub_emu-fs_cpio.d gru=
b_emu-fs_ext2.d grub_emu-fs_fat.d grub_emu-fs_hfs.d grub_emu-fs_hfsplus.d g=
rub_emu-fs_iso9660.d grub_emu-fs_jfs.d grub_emu-fs_minix.d grub_emu-fs_ntfs=
=2Ed grub_emu-fs_ntfscomp.d grub_emu-fs_reiserfs.d grub_emu-fs_sfs.d grub_e=
mu-fs_ufs.d grub_emu-fs_xfs.d grub_emu-fs_fshelp.d grub_emu-io_gzio.d grub_=
emu-kern_device.d grub_emu-kern_disk.d grub_emu-kern_dl.d grub_emu-kern_elf=
=2Ed grub_emu-kern_env.d grub_emu-kern_err.d grub_emu-kern_file.d grub_emu-=
kern_fs.d grub_emu-kern_loader.d grub_emu-kern_main.d grub_emu-kern_misc.d =
grub_emu-kern_parser.d grub_emu-kern_partition.d grub_emu-kern_rescue.d gru=
b_emu-kern_term.d grub_emu-normal_arg.d grub_emu-normal_cmdline.d grub_emu-=
normal_command.d grub_emu-normal_completion.d grub_emu-normal_execute.d gru=
b_emu-normal_function.d grub_emu-normal_lexer.d grub_emu-normal_main.d grub=
_emu-normal_menu.d grub_emu-normal_menu_entry.d grub_emu-normal_misc.d grub=
_emu-normal_script.d grub_emu-normal_color.d grub_emu-partmap_amiga.d grub_=
emu-partmap_apple.d grub_emu-partmap_pc.d grub_emu-partmap_sun.d grub_emu-p=
artmap_acorn.d grub_emu-util_console.d grub_emu-util_hostfs.d grub_emu-util=
_grub_emu.d grub_emu-util_misc.d grub_emu-util_biosdisk.d grub_emu-util_get=
root.d grub_emu-util_powerpc_ieee1275_misc.d grub_emu-grub_script_tab.d gru=
b_emu-grub_emu_init.d
=20
-grub-emu: $(grub_emu_DEPENDENCIES) grub_emu-commands_boot.o grub_emu-comma=
nds_cat.o grub_emu-commands_cmp.o grub_emu-commands_configfile.o grub_emu-c=
ommands_help.o grub_emu-commands_search.o grub_emu-commands_terminal.o grub=
_emu-commands_test.o grub_emu-commands_ls.o grub_emu-commands_blocklist.o g=
rub_emu-commands_hexdump.o grub_emu-commands_ieee1275_halt.o grub_emu-comma=
nds_ieee1275_reboot.o grub_emu-disk_loopback.o grub_emu-fs_affs.o grub_emu-=
fs_cpio.o grub_emu-fs_ext2.o grub_emu-fs_fat.o grub_emu-fs_hfs.o grub_emu-f=
s_hfsplus.o grub_emu-fs_iso9660.o grub_emu-fs_jfs.o grub_emu-fs_minix.o gru=
b_emu-fs_ntfs.o grub_emu-fs_ntfscomp.o grub_emu-fs_reiserfs.o grub_emu-fs_s=
fs.o grub_emu-fs_ufs.o grub_emu-fs_xfs.o grub_emu-io_gzio.o grub_emu-kern_d=
evice.o grub_emu-kern_disk.o grub_emu-kern_dl.o grub_emu-kern_elf.o grub_em=
u-kern_env.o grub_emu-kern_err.o grub_emu-kern_file.o grub_emu-kern_fs.o gr=
ub_emu-kern_loader.o grub_emu-kern_main.o grub_emu-kern_misc.o grub_emu-ker=
n_parser.o grub_emu-kern_partition.o grub_emu-kern_rescue.o grub_emu-kern_t=
erm.o grub_emu-normal_arg.o grub_emu-normal_cmdline.o grub_emu-normal_comma=
nd.o grub_emu-normal_completion.o grub_emu-normal_execute.o grub_emu-normal=
_function.o grub_emu-normal_lexer.o grub_emu-normal_main.o grub_emu-normal_=
menu.o grub_emu-normal_menu_entry.o grub_emu-normal_misc.o grub_emu-normal_=
script.o grub_emu-normal_color.o grub_emu-partmap_amiga.o grub_emu-partmap_=
apple.o grub_emu-partmap_pc.o grub_emu-partmap_sun.o grub_emu-partmap_acorn=
=2Eo grub_emu-util_console.o grub_emu-util_hostfs.o grub_emu-util_grub_emu.=
o grub_emu-util_misc.o grub_emu-util_biosdisk.o grub_emu-util_getroot.o gru=
b_emu-util_powerpc_ieee1275_misc.o grub_emu-grub_script_tab.o grub_emu-grub=
_emu_init.o
-	$(CC) -o $@ grub_emu-commands_boot.o grub_emu-commands_cat.o grub_emu-com=
mands_cmp.o grub_emu-commands_configfile.o grub_emu-commands_help.o grub_em=
u-commands_search.o grub_emu-commands_terminal.o grub_emu-commands_test.o g=
rub_emu-commands_ls.o grub_emu-commands_blocklist.o grub_emu-commands_hexdu=
mp.o grub_emu-commands_ieee1275_halt.o grub_emu-commands_ieee1275_reboot.o =
grub_emu-disk_loopback.o grub_emu-fs_affs.o grub_emu-fs_cpio.o grub_emu-fs_=
ext2.o grub_emu-fs_fat.o grub_emu-fs_hfs.o grub_emu-fs_hfsplus.o grub_emu-f=
s_iso9660.o grub_emu-fs_jfs.o grub_emu-fs_minix.o grub_emu-fs_ntfs.o grub_e=
mu-fs_ntfscomp.o grub_emu-fs_reiserfs.o grub_emu-fs_sfs.o grub_emu-fs_ufs.o=
 grub_emu-fs_xfs.o grub_emu-io_gzio.o grub_emu-kern_device.o grub_emu-kern_=
disk.o grub_emu-kern_dl.o grub_emu-kern_elf.o grub_emu-kern_env.o grub_emu-=
kern_err.o grub_emu-kern_file.o grub_emu-kern_fs.o grub_emu-kern_loader.o g=
rub_emu-kern_main.o grub_emu-kern_misc.o grub_emu-kern_parser.o grub_emu-ke=
rn_partition.o grub_emu-kern_rescue.o grub_emu-kern_term.o grub_emu-normal_=
arg.o grub_emu-normal_cmdline.o grub_emu-normal_command.o grub_emu-normal_c=
ompletion.o grub_emu-normal_execute.o grub_emu-normal_function.o grub_emu-n=
ormal_lexer.o grub_emu-normal_main.o grub_emu-normal_menu.o grub_emu-normal=
_menu_entry.o grub_emu-normal_misc.o grub_emu-normal_script.o grub_emu-norm=
al_color.o grub_emu-partmap_amiga.o grub_emu-partmap_apple.o grub_emu-partm=
ap_pc.o grub_emu-partmap_sun.o grub_emu-partmap_acorn.o grub_emu-util_conso=
le.o grub_emu-util_hostfs.o grub_emu-util_grub_emu.o grub_emu-util_misc.o g=
rub_emu-util_biosdisk.o grub_emu-util_getroot.o grub_emu-util_powerpc_ieee1=
275_misc.o grub_emu-grub_script_tab.o grub_emu-grub_emu_init.o $(LDFLAGS) $=
(grub_emu_LDFLAGS)
+grub-emu: $(grub_emu_DEPENDENCIES) grub_emu-commands_boot.o grub_emu-comma=
nds_cat.o grub_emu-commands_cmp.o grub_emu-commands_configfile.o grub_emu-c=
ommands_help.o grub_emu-commands_search.o grub_emu-commands_terminal.o grub=
_emu-commands_test.o grub_emu-commands_ls.o grub_emu-commands_blocklist.o g=
rub_emu-commands_hexdump.o grub_emu-commands_ieee1275_halt.o grub_emu-comma=
nds_ieee1275_reboot.o grub_emu-disk_loopback.o grub_emu-fs_affs.o grub_emu-=
fs_cpio.o grub_emu-fs_ext2.o grub_emu-fs_fat.o grub_emu-fs_hfs.o grub_emu-f=
s_hfsplus.o grub_emu-fs_iso9660.o grub_emu-fs_jfs.o grub_emu-fs_minix.o gru=
b_emu-fs_ntfs.o grub_emu-fs_ntfscomp.o grub_emu-fs_reiserfs.o grub_emu-fs_s=
fs.o grub_emu-fs_ufs.o grub_emu-fs_xfs.o grub_emu-fs_fshelp.o grub_emu-io_g=
zio.o grub_emu-kern_device.o grub_emu-kern_disk.o grub_emu-kern_dl.o grub_e=
mu-kern_elf.o grub_emu-kern_env.o grub_emu-kern_err.o grub_emu-kern_file.o =
grub_emu-kern_fs.o grub_emu-kern_loader.o grub_emu-kern_main.o grub_emu-ker=
n_misc.o grub_emu-kern_parser.o grub_emu-kern_partition.o grub_emu-kern_res=
cue.o grub_emu-kern_term.o grub_emu-normal_arg.o grub_emu-normal_cmdline.o =
grub_emu-normal_command.o grub_emu-normal_completion.o grub_emu-normal_exec=
ute.o grub_emu-normal_function.o grub_emu-normal_lexer.o grub_emu-normal_ma=
in.o grub_emu-normal_menu.o grub_emu-normal_menu_entry.o grub_emu-normal_mi=
sc.o grub_emu-normal_script.o grub_emu-normal_color.o grub_emu-partmap_amig=
a.o grub_emu-partmap_apple.o grub_emu-partmap_pc.o grub_emu-partmap_sun.o g=
rub_emu-partmap_acorn.o grub_emu-util_console.o grub_emu-util_hostfs.o grub=
_emu-util_grub_emu.o grub_emu-util_misc.o grub_emu-util_biosdisk.o grub_emu=
-util_getroot.o grub_emu-util_powerpc_ieee1275_misc.o grub_emu-grub_script_=
tab.o grub_emu-grub_emu_init.o
+	$(CC) -o $@ grub_emu-commands_boot.o grub_emu-commands_cat.o grub_emu-com=
mands_cmp.o grub_emu-commands_configfile.o grub_emu-commands_help.o grub_em=
u-commands_search.o grub_emu-commands_terminal.o grub_emu-commands_test.o g=
rub_emu-commands_ls.o grub_emu-commands_blocklist.o grub_emu-commands_hexdu=
mp.o grub_emu-commands_ieee1275_halt.o grub_emu-commands_ieee1275_reboot.o =
grub_emu-disk_loopback.o grub_emu-fs_affs.o grub_emu-fs_cpio.o grub_emu-fs_=
ext2.o grub_emu-fs_fat.o grub_emu-fs_hfs.o grub_emu-fs_hfsplus.o grub_emu-f=
s_iso9660.o grub_emu-fs_jfs.o grub_emu-fs_minix.o grub_emu-fs_ntfs.o grub_e=
mu-fs_ntfscomp.o grub_emu-fs_reiserfs.o grub_emu-fs_sfs.o grub_emu-fs_ufs.o=
 grub_emu-fs_xfs.o grub_emu-fs_fshelp.o grub_emu-io_gzio.o grub_emu-kern_de=
vice.o grub_emu-kern_disk.o grub_emu-kern_dl.o grub_emu-kern_elf.o grub_emu=
-kern_env.o grub_emu-kern_err.o grub_emu-kern_file.o grub_emu-kern_fs.o gru=
b_emu-kern_loader.o grub_emu-kern_main.o grub_emu-kern_misc.o grub_emu-kern=
_parser.o grub_emu-kern_partition.o grub_emu-kern_rescue.o grub_emu-kern_te=
rm.o grub_emu-normal_arg.o grub_emu-normal_cmdline.o grub_emu-normal_comman=
d.o grub_emu-normal_completion.o grub_emu-normal_execute.o grub_emu-normal_=
function.o grub_emu-normal_lexer.o grub_emu-normal_main.o grub_emu-normal_m=
enu.o grub_emu-normal_menu_entry.o grub_emu-normal_misc.o grub_emu-normal_s=
cript.o grub_emu-normal_color.o grub_emu-partmap_amiga.o grub_emu-partmap_a=
pple.o grub_emu-partmap_pc.o grub_emu-partmap_sun.o grub_emu-partmap_acorn.=
o grub_emu-util_console.o grub_emu-util_hostfs.o grub_emu-util_grub_emu.o g=
rub_emu-util_misc.o grub_emu-util_biosdisk.o grub_emu-util_getroot.o grub_e=
mu-util_powerpc_ieee1275_misc.o grub_emu-grub_script_tab.o grub_emu-grub_em=
u_init.o $(LDFLAGS) $(grub_emu_LDFLAGS)
=20
 grub_emu-commands_boot.o: commands/boot.c $(commands/boot.c_DEPENDENCIES)
 	$(CC) -Icommands -I$(srcdir)/commands $(CPPFLAGS) $(CFLAGS) -DGRUB_UTIL=
=3D1 $(grub_emu_CFLAGS) -MD -c -o $@ $<
@@ -390,6 +391,10 @@
 	$(CC) -Ifs -I$(srcdir)/fs $(CPPFLAGS) $(CFLAGS) -DGRUB_UTIL=3D1 $(grub_em=
u_CFLAGS) -MD -c -o $@ $<
 -include grub_emu-fs_xfs.d
=20
+grub_emu-fs_fshelp.o: fs/fshelp.c $(fs/fshelp.c_DEPENDENCIES)
+	$(CC) -Ifs -I$(srcdir)/fs $(CPPFLAGS) $(CFLAGS) -DGRUB_UTIL=3D1 $(grub_em=
u_CFLAGS) -MD -c -o $@ $<
+-include grub_emu-fs_fshelp.d
+
 grub_emu-io_gzio.o: io/gzio.c $(io/gzio.c_DEPENDENCIES)
 	$(CC) -Iio -I$(srcdir)/io $(CPPFLAGS) $(CFLAGS) -DGRUB_UTIL=3D1 $(grub_em=
u_CFLAGS) -MD -c -o $@ $<
 -include grub_emu-io_gzio.d
diff -Nuar grub2-1.95+20080128/conf/powerpc-ieee1275.rmk buildd/grub2-1.95+=
20080128/conf/powerpc-ieee1275.rmk
--- grub2-1.95+20080128/conf/powerpc-ieee1275.rmk	2008-01-27 22:44:02.00000=
0000 +0000
+++ buildd/grub2-1.95+20080128/conf/powerpc-ieee1275.rmk	2008-01-30 21:29:3=
1.000000000 +0000
@@ -58,6 +58,7 @@
 # For grub-emu
 util/grub-emu.c_DEPENDENCIES =3D grub_emu_init.h
 normal/execute.c_DEPENDENCIES =3D grub_script.tab.h
+normal/command.c_DEPENDENCIES =3D grub_script.tab.h
 grub-emu_DEPENDENCIES =3D grub_script.tab.c
 grub_emu_SOURCES =3D commands/boot.c commands/cat.c commands/cmp.c 	\
 	commands/configfile.c commands/help.c				\
@@ -69,7 +70,7 @@
 	fs/affs.c fs/cpio.c fs/ext2.c fs/fat.c fs/hfs.c		\
 	fs/hfsplus.c fs/iso9660.c fs/jfs.c fs/minix.c		\
 	fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c		\
-	fs/ufs.c fs/xfs.c					\
+	fs/ufs.c fs/xfs.c fs/fshelp.c				\
 	\
 	io/gzio.c							\
 	kern/device.c kern/disk.c kern/dl.c kern/elf.c kern/env.c	\
diff -Nuar grub2-1.95+20080128/include/grub/powerpc/libgcc.h buildd/grub2-1=
=2E95+20080128/include/grub/powerpc/libgcc.h
--- grub2-1.95+20080128/include/grub/powerpc/libgcc.h	2008-01-10 07:27:08.0=
00000000 +0000
+++ buildd/grub2-1.95+20080128/include/grub/powerpc/libgcc.h	2008-01-30 22:=
39:43.000000000 +0000
@@ -25,21 +25,14 @@
 void EXPORT_FUNC (__fixunsdfsi) (void);
 void EXPORT_FUNC (__floatsidf) (void);
 void EXPORT_FUNC (__floatsisf) (void);
+void EXPORT_FUNC (__floatundisf) (void);
 void EXPORT_FUNC (__lshrdi3) (void);
-void EXPORT_FUNC (__make_dp) (void);
-void EXPORT_FUNC (__make_fp) (void);
 void EXPORT_FUNC (__muldf3) (void);
 void EXPORT_FUNC (__mulsf3) (void);
-void EXPORT_FUNC (__pack_d) (void);
-void EXPORT_FUNC (__pack_f) (void);
 void EXPORT_FUNC (__subdf3) (void);
 void EXPORT_FUNC (__subsf3) (void);
-void EXPORT_FUNC (__thenan_df) (void);
-void EXPORT_FUNC (__thenan_sf) (void);
 void EXPORT_FUNC (__trampoline_setup) (void);
 void EXPORT_FUNC (__truncdfsf2) (void);
 void EXPORT_FUNC (__ucmpdi2) (void);
-void EXPORT_FUNC (__unpack_d) (void);
-void EXPORT_FUNC (__unpack_f) (void);
 void EXPORT_FUNC (__floatdisf) (void);
 void EXPORT_FUNC (__cmpdi2) (void);

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


