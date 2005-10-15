Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EQuxe-0006TR-6q
	for mharc-grub-devel@gnu.org; Sat, 15 Oct 2005 18:57:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EQuxc-0006Sk-O4
	for grub-devel@gnu.org; Sat, 15 Oct 2005 18:57:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EQuxb-0006SJ-7m
	for grub-devel@gnu.org; Sat, 15 Oct 2005 18:57:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EQuxb-0006SE-4Q
	for grub-devel@gnu.org; Sat, 15 Oct 2005 18:57:03 -0400
Received: from [64.233.184.202] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EQuxb-00041I-8k
	for grub-devel@gnu.org; Sat, 15 Oct 2005 18:57:03 -0400
Received: by wproxy.gmail.com with SMTP id 71so336763wri
	for <grub-devel@gnu.org>; Sat, 15 Oct 2005 15:57:01 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=dn/GUSAX/ohwMkX/UTewfI3emlmprT4QinPvVDP6HTm2pwYe0EwJRN7GtXhnHldTOLguWW3Fk090X3ZC1XNy6QqorcifLe1nn1ELa+ppi6wfWe3aVSOoHK5Rh1HtgOe8qfQ6OREQ59GfpcWlKkVpeQ2AOSa4Rqs18g1Sc5ZzBlw=
Received: by 10.54.68.2 with SMTP id q2mr1349717wra;
	Sat, 15 Oct 2005 15:57:01 -0700 (PDT)
Received: by 10.54.102.16 with HTTP; Sat, 15 Oct 2005 15:57:01 -0700 (PDT)
Message-ID: <c7dddeaa0510151557q6286bbe2h765a3ddee01bc8d4@mail.gmail.com>
Date: Sun, 16 Oct 2005 00:57:01 +0200
From: Cyril Plisko <cyril.plisko@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200510152015.33096.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_15952_1346968.1129417021675"
References: <200510152015.33096.okuji@enbug.org>
Subject: [SFS breaks PPC build] Re: GRUB 1.91 is released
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
X-List-Received-Date: Sat, 15 Oct 2005 22:57:05 -0000

------=_Part_15952_1346968.1129417021675
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On 10/15/05, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> I'm happy to announce the release of GRUB 1.91. This is the second of
> our prereleases leading up to GRUB 2.0. We encourage you to try it, as
> we have done a significant amount of work towards GRUB 2. Note that this
> release is mainly for developers who are willing to contribute to our
> project. If you need a working solution immediately, you'd better to stic=
k to
> GRUB Legacy at the moment.
>
> The source distribution is available from <ftp://alpha.gnu.org/gnu/grub/>=
.
>
> Send any questions, ideas, bug reports to <grub-devel@gnu.org>.
>
> Here is the relevant NEWS:
>
> New in 1.91 - 2005-10-15:
>
> * Add support for LZO version 2.
>
> * Support completion in the entry editor.
>
> * Add VBE support.
>
> * New commands, "search", "vbetest" and "vbeinfo".
>
> * The option BOOT_IMAGE is passed to Linux.
>
> * Add support for automatic decompression for gzip.
>
> * Add support for terminfo and serial.
>
> * Add support for x86_64.
>
> * GRUB itself is a Multiboot-compliant kernel.
>
> * Add new filesystems: XFS, SFS, and AFFS.
>
> Thanks,
> Okuji
>

Hi,

apparently sfs addition breaks PPC build. The attached patch fixed it for m=
e,
but I am not sure I didn't miss something important.

Regards,
         Cyril

------=_Part_15952_1346968.1129417021675
Content-Type: text/x-patch; name=ppc-sfs.patch; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment; filename="ppc-sfs.patch"

Index: conf/powerpc-ieee1275.mk
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /cvsroot/grub/grub2/conf/powerpc-ieee1275.mk,v
retrieving revision 1.43
diff -u -r1.43 powerpc-ieee1275.mk
--- conf/powerpc-ieee1275.mk=098 Oct 2005 11:24:47 -0000=091.43
+++ conf/powerpc-ieee1275.mk=0915 Oct 2005 22:50:39 -0000
@@ -70,7 +70,7 @@
 =09commands/ieee1275/halt.c commands/ieee1275/reboot.c=09=09\
 =09disk/loopback.c=09=09=09=09=09=09=09\
 =09fs/affs.c fs/ext2.c fs/fat.c fs/fshelp.c fs/hfs.c fs/iso9660.c=09\
-=09fs/jfs.c fs/minix.c fs/ufs.c fs/xfs.c=09=09=09=09\
+=09fs/jfs.c fs/minix.c fs/sfs.c fs/ufs.c fs/xfs.c=09=09=09=09\
 =09io/gzio.c=09=09=09=09=09=09=09\
 =09kern/device.c kern/disk.c kern/dl.c kern/env.c kern/err.c =09\
 =09kern/file.c kern/fs.c kern/loader.c kern/main.c kern/misc.c=09\
@@ -82,10 +82,10 @@
 =09util/console.c util/grub-emu.c util/misc.c=09=09=09\
 =09util/i386/pc/biosdisk.c util/i386/pc/getroot.c=09=09=09\
 =09util/powerpc/ieee1275/misc.c
-CLEANFILES +=3D grub-emu grub_emu-commands_boot.o grub_emu-commands_cat.o =
grub_emu-commands_cmp.o grub_emu-commands_configfile.o grub_emu-commands_de=
fault.o grub_emu-commands_help.o grub_emu-commands_search.o grub_emu-comman=
ds_terminal.o grub_emu-commands_ls.o grub_emu-commands_timeout.o grub_emu-c=
ommands_ieee1275_halt.o grub_emu-commands_ieee1275_reboot.o grub_emu-disk_l=
oopback.o grub_emu-fs_affs.o grub_emu-fs_ext2.o grub_emu-fs_fat.o grub_emu-=
fs_fshelp.o grub_emu-fs_hfs.o grub_emu-fs_iso9660.o grub_emu-fs_jfs.o grub_=
emu-fs_minix.o grub_emu-fs_ufs.o grub_emu-fs_xfs.o grub_emu-io_gzio.o grub_=
emu-kern_device.o grub_emu-kern_disk.o grub_emu-kern_dl.o grub_emu-kern_env=
.o grub_emu-kern_err.o grub_emu-kern_file.o grub_emu-kern_fs.o grub_emu-ker=
n_loader.o grub_emu-kern_main.o grub_emu-kern_misc.o grub_emu-kern_partitio=
n.o grub_emu-kern_rescue.o grub_emu-kern_term.o grub_emu-normal_arg.o grub_=
emu-normal_cmdline.o grub_emu-normal_command.o grub_emu-normal_completion.o=
 grub_emu-normal_context.o grub_emu-normal_main.o grub_emu-normal_menu.o gr=
ub_emu-normal_menu_entry.o grub_emu-normal_misc.o grub_emu-partmap_amiga.o =
grub_emu-partmap_apple.o grub_emu-partmap_pc.o grub_emu-partmap_sun.o grub_=
emu-util_console.o grub_emu-util_grub_emu.o grub_emu-util_misc.o grub_emu-u=
til_i386_pc_biosdisk.o grub_emu-util_i386_pc_getroot.o grub_emu-util_powerp=
c_ieee1275_misc.o
-MOSTLYCLEANFILES +=3D grub_emu-commands_boot.d grub_emu-commands_cat.d gru=
b_emu-commands_cmp.d grub_emu-commands_configfile.d grub_emu-commands_defau=
lt.d grub_emu-commands_help.d grub_emu-commands_search.d grub_emu-commands_=
terminal.d grub_emu-commands_ls.d grub_emu-commands_timeout.d grub_emu-comm=
ands_ieee1275_halt.d grub_emu-commands_ieee1275_reboot.d grub_emu-disk_loop=
back.d grub_emu-fs_affs.d grub_emu-fs_ext2.d grub_emu-fs_fat.d grub_emu-fs_=
fshelp.d grub_emu-fs_hfs.d grub_emu-fs_iso9660.d grub_emu-fs_jfs.d grub_emu=
-fs_minix.d grub_emu-fs_ufs.d grub_emu-fs_xfs.d grub_emu-io_gzio.d grub_emu=
-kern_device.d grub_emu-kern_disk.d grub_emu-kern_dl.d grub_emu-kern_env.d =
grub_emu-kern_err.d grub_emu-kern_file.d grub_emu-kern_fs.d grub_emu-kern_l=
oader.d grub_emu-kern_main.d grub_emu-kern_misc.d grub_emu-kern_partition.d=
 grub_emu-kern_rescue.d grub_emu-kern_term.d grub_emu-normal_arg.d grub_emu=
-normal_cmdline.d grub_emu-normal_command.d grub_emu-normal_completion.d gr=
ub_emu-normal_context.d grub_emu-normal_main.d grub_emu-normal_menu.d grub_=
emu-normal_menu_entry.d grub_emu-normal_misc.d grub_emu-partmap_amiga.d gru=
b_emu-partmap_apple.d grub_emu-partmap_pc.d grub_emu-partmap_sun.d grub_emu=
-util_console.d grub_emu-util_grub_emu.d grub_emu-util_misc.d grub_emu-util=
_i386_pc_biosdisk.d grub_emu-util_i386_pc_getroot.d grub_emu-util_powerpc_i=
eee1275_misc.d
+CLEANFILES +=3D grub-emu grub_emu-commands_boot.o grub_emu-commands_cat.o =
grub_emu-commands_cmp.o grub_emu-commands_configfile.o grub_emu-commands_de=
fault.o grub_emu-commands_help.o grub_emu-commands_search.o grub_emu-comman=
ds_terminal.o grub_emu-commands_ls.o grub_emu-commands_timeout.o grub_emu-c=
ommands_ieee1275_halt.o grub_emu-commands_ieee1275_reboot.o grub_emu-disk_l=
oopback.o grub_emu-fs_affs.o grub_emu-fs_ext2.o grub_emu-fs_fat.o grub_emu-=
fs_fshelp.o grub_emu-fs_hfs.o grub_emu-fs_iso9660.o grub_emu-fs_jfs.o grub_=
emu-fs_minix.o grub_emu-fs_sfs.o grub_emu-fs_ufs.o grub_emu-fs_xfs.o grub_e=
mu-io_gzio.o grub_emu-kern_device.o grub_emu-kern_disk.o grub_emu-kern_dl.o=
 grub_emu-kern_env.o grub_emu-kern_err.o grub_emu-kern_file.o grub_emu-kern=
_fs.o grub_emu-kern_loader.o grub_emu-kern_main.o grub_emu-kern_misc.o grub=
_emu-kern_partition.o grub_emu-kern_rescue.o grub_emu-kern_term.o grub_emu-=
normal_arg.o grub_emu-normal_cmdline.o grub_emu-normal_command.o grub_emu-n=
ormal_completion.o grub_emu-normal_context.o grub_emu-normal_main.o grub_em=
u-normal_menu.o grub_emu-normal_menu_entry.o grub_emu-normal_misc.o grub_em=
u-partmap_amiga.o grub_emu-partmap_apple.o grub_emu-partmap_pc.o grub_emu-p=
artmap_sun.o grub_emu-util_console.o grub_emu-util_grub_emu.o grub_emu-util=
_misc.o grub_emu-util_i386_pc_biosdisk.o grub_emu-util_i386_pc_getroot.o gr=
ub_emu-util_powerpc_ieee1275_misc.o
+MOSTLYCLEANFILES +=3D grub_emu-commands_boot.d grub_emu-commands_cat.d gru=
b_emu-commands_cmp.d grub_emu-commands_configfile.d grub_emu-commands_defau=
lt.d grub_emu-commands_help.d grub_emu-commands_search.d grub_emu-commands_=
terminal.d grub_emu-commands_ls.d grub_emu-commands_timeout.d grub_emu-comm=
ands_ieee1275_halt.d grub_emu-commands_ieee1275_reboot.d grub_emu-disk_loop=
back.d grub_emu-fs_affs.d grub_emu-fs_ext2.d grub_emu-fs_fat.d grub_emu-fs_=
fshelp.d grub_emu-fs_hfs.d grub_emu-fs_iso9660.d grub_emu-fs_jfs.d grub_emu=
-fs_minix.d grub_emu-fs_sfs.d grub_emu-fs_ufs.d grub_emu-fs_xfs.d grub_emu-=
io_gzio.d grub_emu-kern_device.d grub_emu-kern_disk.d grub_emu-kern_dl.d gr=
ub_emu-kern_env.d grub_emu-kern_err.d grub_emu-kern_file.d grub_emu-kern_fs=
.d grub_emu-kern_loader.d grub_emu-kern_main.d grub_emu-kern_misc.d grub_em=
u-kern_partition.d grub_emu-kern_rescue.d grub_emu-kern_term.d grub_emu-nor=
mal_arg.d grub_emu-normal_cmdline.d grub_emu-normal_command.d grub_emu-norm=
al_completion.d grub_emu-normal_context.d grub_emu-normal_main.d grub_emu-n=
ormal_menu.d grub_emu-normal_menu_entry.d grub_emu-normal_misc.d grub_emu-p=
artmap_amiga.d grub_emu-partmap_apple.d grub_emu-partmap_pc.d grub_emu-part=
map_sun.d grub_emu-util_console.d grub_emu-util_grub_emu.d grub_emu-util_mi=
sc.d grub_emu-util_i386_pc_biosdisk.d grub_emu-util_i386_pc_getroot.d grub_=
emu-util_powerpc_ieee1275_misc.d
=20
-grub-emu: grub_emu-commands_boot.o grub_emu-commands_cat.o grub_emu-comman=
ds_cmp.o grub_emu-commands_configfile.o grub_emu-commands_default.o grub_em=
u-commands_help.o grub_emu-commands_search.o grub_emu-commands_terminal.o g=
rub_emu-commands_ls.o grub_emu-commands_timeout.o grub_emu-commands_ieee127=
5_halt.o grub_emu-commands_ieee1275_reboot.o grub_emu-disk_loopback.o grub_=
emu-fs_affs.o grub_emu-fs_ext2.o grub_emu-fs_fat.o grub_emu-fs_fshelp.o gru=
b_emu-fs_hfs.o grub_emu-fs_iso9660.o grub_emu-fs_jfs.o grub_emu-fs_minix.o =
grub_emu-fs_ufs.o grub_emu-fs_xfs.o grub_emu-io_gzio.o grub_emu-kern_device=
.o grub_emu-kern_disk.o grub_emu-kern_dl.o grub_emu-kern_env.o grub_emu-ker=
n_err.o grub_emu-kern_file.o grub_emu-kern_fs.o grub_emu-kern_loader.o grub=
_emu-kern_main.o grub_emu-kern_misc.o grub_emu-kern_partition.o grub_emu-ke=
rn_rescue.o grub_emu-kern_term.o grub_emu-normal_arg.o grub_emu-normal_cmdl=
ine.o grub_emu-normal_command.o grub_emu-normal_completion.o grub_emu-norma=
l_context.o grub_emu-normal_main.o grub_emu-normal_menu.o grub_emu-normal_m=
enu_entry.o grub_emu-normal_misc.o grub_emu-partmap_amiga.o grub_emu-partma=
p_apple.o grub_emu-partmap_pc.o grub_emu-partmap_sun.o grub_emu-util_consol=
e.o grub_emu-util_grub_emu.o grub_emu-util_misc.o grub_emu-util_i386_pc_bio=
sdisk.o grub_emu-util_i386_pc_getroot.o grub_emu-util_powerpc_ieee1275_misc=
.o
+grub-emu: grub_emu-commands_boot.o grub_emu-commands_cat.o grub_emu-comman=
ds_cmp.o grub_emu-commands_configfile.o grub_emu-commands_default.o grub_em=
u-commands_help.o grub_emu-commands_search.o grub_emu-commands_terminal.o g=
rub_emu-commands_ls.o grub_emu-commands_timeout.o grub_emu-commands_ieee127=
5_halt.o grub_emu-commands_ieee1275_reboot.o grub_emu-disk_loopback.o grub_=
emu-fs_affs.o grub_emu-fs_ext2.o grub_emu-fs_fat.o grub_emu-fs_fshelp.o gru=
b_emu-fs_hfs.o grub_emu-fs_iso9660.o grub_emu-fs_jfs.o grub_emu-fs_minix.o =
grub_emu-fs_sfs.o grub_emu-fs_ufs.o grub_emu-fs_xfs.o grub_emu-io_gzio.o gr=
ub_emu-kern_device.o grub_emu-kern_disk.o grub_emu-kern_dl.o grub_emu-kern_=
env.o grub_emu-kern_err.o grub_emu-kern_file.o grub_emu-kern_fs.o grub_emu-=
kern_loader.o grub_emu-kern_main.o grub_emu-kern_misc.o grub_emu-kern_parti=
tion.o grub_emu-kern_rescue.o grub_emu-kern_term.o grub_emu-normal_arg.o gr=
ub_emu-normal_cmdline.o grub_emu-normal_command.o grub_emu-normal_completio=
n.o grub_emu-normal_context.o grub_emu-normal_main.o grub_emu-normal_menu.o=
 grub_emu-normal_menu_entry.o grub_emu-normal_misc.o grub_emu-partmap_amiga=
.o grub_emu-partmap_apple.o grub_emu-partmap_pc.o grub_emu-partmap_sun.o gr=
ub_emu-util_console.o grub_emu-util_grub_emu.o grub_emu-util_misc.o grub_em=
u-util_i386_pc_biosdisk.o grub_emu-util_i386_pc_getroot.o grub_emu-util_pow=
erpc_ieee1275_misc.o
 =09$(BUILD_CC) -o $@ $^ $(BUILD_LDFLAGS) $(grub_emu_LDFLAGS)
=20
 grub_emu-commands_boot.o: commands/boot.c
@@ -255,6 +255,14 @@
 =09set -e; =09  $(BUILD_CC) -Ifs -I$(srcdir)/fs $(BUILD_CPPFLAGS) $(BUILD_=
CFLAGS) -DGRUB_UTIL=3D1 $(grub_emu_CFLAGS) -M $< =09  | sed 's,minix\.o[ :]=
*,grub_emu-fs_minix.o $@ : ,g' > $@; =09  [ -s $@ ] || rm -f $@
=20
 -include grub_emu-fs_minix.d
+
+grub_emu-fs_sfs.o: fs/sfs.c
+=09$(BUILD_CC) -Ifs -I$(srcdir)/fs $(BUILD_CPPFLAGS) $(BUILD_CFLAGS) -DGRU=
B_UTIL=3D1 $(grub_emu_CFLAGS) -c -o $@ $<
+
+grub_emu-fs_sfs.d: fs/sfs.c
+=09set -e; =09  $(BUILD_CC) -Ifs -I$(srcdir)/fs $(BUILD_CPPFLAGS) $(BUILD_=
CFLAGS) -DGRUB_UTIL=3D1 $(grub_emu_CFLAGS) -M $< =09  | sed 's,sfs\.o[ :]*,=
grub_emu-fs_sfs.o $@ : ,g' > $@; =09  [ -s $@ ] || rm -f $@
+
+-include grub_emu-fs_sfs.d
=20
 grub_emu-fs_ufs.o: fs/ufs.c
 =09$(BUILD_CC) -Ifs -I$(srcdir)/fs $(BUILD_CPPFLAGS) $(BUILD_CFLAGS) -DGRU=
B_UTIL=3D1 $(grub_emu_CFLAGS) -c -o $@ $<

------=_Part_15952_1346968.1129417021675--


