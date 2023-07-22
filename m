Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qN9fk-00080f-5S
	for mharc-grub-devel@gnu.org; Sat, 22 Jul 2023 06:17:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qN9fi-00080W-A2
 for grub-devel@gnu.org; Sat, 22 Jul 2023 06:17:10 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qN9fe-0007Sv-S1
 for grub-devel@gnu.org; Sat, 22 Jul 2023 06:17:09 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qN9fI-002Xzy-OD; Sat, 22 Jul 2023 12:16:44 +0200
Received: from p57bd9184.dip0.t-ipconnect.de ([87.189.145.132]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1qN9fI-002qcH-Gv; Sat, 22 Jul 2023 12:16:44 +0200
Message-ID: <473c3635068d314941bdbd13f4577c19fc766935.camel@physik.fu-berlin.de>
Subject: grub FTBFS on ia64: awk: ./genmoddep.awk: line 106: function asorti
 never defined
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: debian-ia64 <debian-ia64@lists.debian.org>
Date: Sat, 22 Jul 2023 12:16:44 +0200
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.48.4 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 87.189.145.132
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, LONGWORDS=2.035,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 22 Jul 2023 10:17:10 -0000

Hi!

The current build of grub fails on ia64 with:

gcc -std=3Dgnu99 -fno-common -Os -Wall -W -Wshadow -Wpointer-arith -Wundef =
-Wchar-subscripts -Wcomment -Wdeprecated-declarations -Wdisabled-optimizati=
on -Wdiv-by-zero -Wfloat-equal -Wformat-extra-args -
Wformat-security -Wformat-y2k -Wimplicit -Wimplicit-function-declaration -W=
implicit-int -Wmain -Wmissing-braces -Wmissing-format-attribute -Wmultichar=
 -Wparentheses -Wreturn-type
 -Wsequence-point -Wshadow -Wsign-compare -Wswitch -Wtrigraphs -Wunknown-pr=
agmas -Wunused -Wunused-function -Wunused-label -Wunused-parameter -Wunused=
-value  -Wunused-variable -Wwrite-strings -
Wnested-externs -Wstrict-prototypes -g -Wredundant-decls -Wmissing-prototyp=
es -Wmissing-declarations -Wcast-align  -Wextra -Wattributes -Wendif-labels=
 -Winit-self -Wint-to-pointer-cast=20
-Winvalid-pch -Wmissing-field-initializers -Wnonnull -Woverflow -Wvla -Wpoi=
nter-to-int-cast -Wstrict-aliasing -Wvariadic-macros -Wvolatile-register-va=
r -Wpointer-sign -Wmissing-include-dirs -Wmissing-
prototypes -Wmissing-declarations -Wformat=3D2 -freg-struct-return -mno-inl=
ine-float-divide -mno-inline-sqrt -fno-dwarf2-cfi-asm -fno-asynchronous-unw=
ind-tables -fno-unwind-tables=20
-fno-ident -fno-stack-protector -Wtrampolines -Werror    -ffreestanding -Wn=
o-error -Wno-missing-field-initializers -Wno-redundant-decls -Wno-undef -fn=
o-builtin   -Wl,--build-id=3Dnone  -nostdlib -Wl,-N
-Wl,-r   -o gcry_whirlpool.module lib/libgcrypt-grub/cipher/gcry_whirlpool_=
module-whirlpool.o
gcc -std=3Dgnu99 -fno-common -Os -Wall -W -Wshadow -Wpointer-arith -Wundef =
-Wchar-subscripts -Wcomment -Wdeprecated-declarations -Wdisabled-optimizati=
on -Wdiv-by-zero -Wfloat-equal -Wformat-extra-args -
Wformat-security -Wformat-y2k -Wimplicit -Wimplicit-function-declaration -W=
implicit-int -Wmain -Wmissing-braces -Wmissing-format-attribute -Wmultichar=
 -Wparentheses -Wreturn-type
 -Wsequence-point -Wshadow -Wsign-compare -Wswitch -Wtrigraphs -Wunknown-pr=
agmas -Wunused -Wunused-function -Wunused-label -Wunused-parameter -Wunused=
-value  -Wunused-variable -Wwrite-strings -
Wnested-externs -Wstrict-prototypes -g -Wredundant-decls -Wmissing-prototyp=
es -Wmissing-declarations -Wcast-align  -Wextra -Wattributes -Wendif-labels=
 -Winit-self -Wint-to-pointer-cast=20
-Winvalid-pch -Wmissing-field-initializers -Wnonnull -Woverflow -Wvla -Wpoi=
nter-to-int-cast -Wstrict-aliasing -Wvariadic-macros -Wvolatile-register-va=
r -Wpointer-sign -Wmissing-include-dirs -Wmissing-
prototypes -Wmissing-declarations -Wformat=3D2 -freg-struct-return -mno-inl=
ine-float-divide -mno-inline-sqrt -fno-dwarf2-cfi-asm -fno-asynchronous-unw=
ind-tables -fno-unwind-tables=20
-fno-ident -fno-stack-protector -Wtrampolines -Werror    -ffreestanding -fs=
hort-wchar -fno-builtin -fpic -minline-int-divide-max-throughput   -Wl,--bu=
ild-id=3Dnone  -nostdlib -Wl,-N  -Wl,--
defsym=3Dmalloc=3Dgrub_malloc -Wl,--defsym=3Dfree=3Dgrub_free -Wl,-r   -o k=
ernel.exec disk/efi/kernel_exec-efidisk.o kern/kernel_exec-acpi.o kern/kern=
el_exec-buffer.o kern/kernel_exec-command.o kern/
kernel_exec-compiler-rt.o kern/kernel_exec-corecmd.o kern/kernel_exec-devic=
e.o kern/kernel_exec-disk.o kern/kernel_exec-dl.o kern/efi/kernel_exec-acpi=
.o kern/efi/kernel_exec-debug.o
kern/efi/kernel_exec-efi.o kern/efi/kernel_exec-init.o kern/efi/kernel_exec=
-mm.o kern/efi/kernel_exec-sb.o kern/kernel_exec-env.o kern/kernel_exec-err=
.o kern/kernel_exec-file.o kern/kernel_exec-fs
.o kern/generic/kernel_exec-millisleep.o kern/ia64/kernel_exec-cache.o kern=
/ia64/kernel_exec-dl.o kern/ia64/kernel_exec-dl_helper.o kern/ia64/efi/kern=
el_exec-init.o kern/ia64/efi/kernel_exec-startup.o
kern/kernel_exec-list.o kern/kernel_exec-lockdown.o kern/kernel_exec-main.o=
 kern/kernel_exec-misc.o kern/kernel_exec-mm.o kern/kernel_exec-parser.o ke=
rn/kernel_exec-partition.o=20
kern/kernel_exec-rescue_parser.o kern/kernel_exec-rescue_reader.o kern/kern=
el_exec-term.o kern/kernel_exec-time.o kern/kernel_exec-verifiers.o lib/ker=
nel_exec-division.o term/efi/kernel_exec-console.o
kernel_exec-symlist.o
if test x0 =3D x1; then   strip -S -x  -o kernel.img.bin kernel.exec;    -f=
 -nr:_grub_mod_init:grub_mod_init -nr:_grub_mod_fini:grub_mod_fini -ed2022 =
-ed2016 -wd1106 -nu -nd kernel.img.bin kernel.img;=20
rm -f kernel.img.bin;    elif test ! -z ''; then      strip  -R .rel.dyn -R=
 .reginfo -R .note -R .comment -R .drectve -R .note.gnu.gold-version -R .MI=
PS.abiflags -R .ARM.exidx -
-strip-unneeded -K start -R .note -R .comment -R .note.gnu.gold-version  -o=
 kernel.img.bin kernel.exec &&       kernel.img.bin kernel.img || (rm -f ke=
rnel.img; rm -f kernel.img.bin; exit 1);      rm -
f kernel.img.bin; else strip  -R .rel.dyn -R .reginfo -R .note -R .comment =
-R .drectve -R .note.gnu.gold-version -R .MIPS.abiflags -R .ARM.exidx --str=
ip-unneeded -K start -R .not
e -R .comment -R .note.gnu.gold-version  -o kernel.img kernel.exec; fi
mv -f lib/libgcrypt-grub/cipher/.deps-core/gcry_twofish_module-twofish.Tpo =
lib/libgcrypt-grub/cipher/.deps-core/gcry_twofish_module-twofish.Po
gcc -std=3Dgnu99 -fno-common -Os -Wall -W -Wshadow -Wpointer-arith -Wundef =
-Wchar-subscripts -Wcomment -Wdeprecated-declarations -Wdisabled-optimizati=
on -Wdiv-by-zero -Wfloat-equal -Wformat-extra-args -
Wformat-security -Wformat-y2k -Wimplicit -Wimplicit-function-declaration -W=
implicit-int -Wmain -Wmissing-braces -Wmissing-format-attribute -Wmultichar=
 -Wparentheses -Wreturn-type
 -Wsequence-point -Wshadow -Wsign-compare -Wswitch -Wtrigraphs -Wunknown-pr=
agmas -Wunused -Wunused-function -Wunused-label -Wunused-parameter -Wunused=
-value  -Wunused-variable -Wwrite-strings -
Wnested-externs -Wstrict-prototypes -g -Wredundant-decls -Wmissing-prototyp=
es -Wmissing-declarations -Wcast-align  -Wextra -Wattributes -Wendif-labels=
 -Winit-self -Wint-to-pointer-cast=20
-Winvalid-pch -Wmissing-field-initializers -Wnonnull -Woverflow -Wvla -Wpoi=
nter-to-int-cast -Wstrict-aliasing -Wvariadic-macros -Wvolatile-register-va=
r -Wpointer-sign -Wmissing-include-dirs -Wmissing-
prototypes -Wmissing-declarations -Wformat=3D2 -freg-struct-return -mno-inl=
ine-float-divide -mno-inline-sqrt -fno-dwarf2-cfi-asm -fno-asynchronous-unw=
ind-tables -fno-unwind-tables=20
-fno-ident -fno-stack-protector -Wtrampolines -Werror    -ffreestanding -Wn=
o-error -Wno-missing-field-initializers -Wno-redundant-decls -Wno-undef -fn=
o-builtin   -Wl,--build-id=3Dnone  -nostdlib -Wl,-N
-Wl,-r   -o gcry_twofish.module lib/libgcrypt-grub/cipher/gcry_twofish_modu=
le-twofish.o
cat kernel_syms.lst > syminfo.lst.new
for m in disk.module trig.module                                           =
                                                                           =
                              regexp.module    =20
acpi.module           lsacpi.module        lsefisystab.module        lssal.=
module        lsefimmap.module        lsefi.module        efifwsetup.module=
        efitextmode.module  =20
   blocklist.module            boot.module        cat.module cmp.module con=
figfile.module           date.module  echo.module eval.module       extcmd.=
module         gptsync.module              =20
halt.module                        reboot.module         hashsum.module pgp=
.module          help.module hexdump.module keystatus.module   loadenv.modu=
le ls.module lsmmap.module      =20
  memrw.module minicmd.module parttool.module password.module password_pbkd=
f2.module                      probe.module read.module search.module searc=
h_fs_file.module search_fs_uuid.module
search_label.module                 sleep.module      smbios.module        =
terminal.module test.module true.module          videoinfo.module videotest=
.module xnu_uuid.module dm_nv.module lo
opback.module cryptodisk.module plainmount.module json.module afsplitter.mo=
dule luks.module luks2.module geli.module lvm.module ldm.module mdraid09.mo=
dule mdraid09_be.module mdraid1x.module
diskfilter.module raid5rec.module raid6rec.module scsi.module memdisk.modul=
e                                                       font.module        =
procfs.module affs.module afs.module b
fs.module zstd.module btrfs.module archelp.module cbfs.module cpio.module c=
pio_be.module newc.module odc.module ext2.module fat.module exfat.module f2=
fs.module fshelp.module hfs.module hfsplus.module
hfspluscomp.module iso9660.module jfs.module minix.module minix2.module min=
ix3.module minix_be.module minix2_be.module minix3_be.module nilfs2.module =
ntfs.module ntfscomp.module=20
reiserfs.module romfs.module sfs.module squash4.module tar.module udf.modul=
e ufs1.module ufs1_be.module ufs2.module xfs.module zfs.module zfscrypt.mod=
ule zfsinfo.module macbless.module  gettext.module
gfxmenu.module hello.module gzio.module offsetio.module              bufio.=
module        elf.module crypto.module pbkdf2.module                       =
       datetime.module    =20
    setjmp.module                                                         l=
inux.module                         macho.module       chain.module        =
        mmap.module       normal.module
part_acorn.module part_amiga.module part_apple.module part_gpt.module part_=
msdos.module part_sun.module part_plan.module part_dvh.module part_bsd.modu=
le part_sunpc.module part_dfly.module=20
msdospart.module                     gfxterm.module        gfxterm_backgrou=
nd.module           serial.module             terminfo.module              =
                    functional_test.module
exfctest.module strtoull_test.module setjmp_test.module signature_test.modu=
le sleep_test.module xnu_uuid_test.module pbkdf2_test.module               =
            div_test.module mul_tes
t.module shift_test.module cmp_test.module ctz_test.module bswap_test.modul=
e videotest_checksum.module gfxterm_menu.module cmdline_cat_test.module bit=
map.module bitmap_scale.module   efi_gop.module =20
jpeg.module png.module tga.module               video_fb.module            =
         video.module        video_colors.module    datehook.module net.mod=
ule tftp.module http.module       efinet.module =20
syslinuxcfg.module test_blockarg.module xzio.module lzopio.module testload.=
module                  priority_queue.module time.module   adler32.module =
crc64.module mpi.module all_video.module     =20
testspeed.module   tpm.module      tr.module progress.module file.module   =
               bli.module      gcry_arcfour.module gcry_blowfish.module gcr=
y_camellia.module gcry_cast5.module
gcry_crc.module gcry_des.module gcry_dsa.module gcry_idea.module gcry_md4.m=
odule gcry_md5.module gcry_rfc2268.module gcry_rijndael.module gcry_rmd160.=
module gcry_rsa.module gcry_seed.module
gcry_serpent.module gcry_sha1.module gcry_sha256.module gcry_sha512.module =
gcry_tiger.module gcry_twofish.module gcry_whirlpool.module; do \
  sh gensyminfo.sh $m >> syminfo.lst.new || exit 1; \
done
mv syminfo.lst.new syminfo.lst
cat syminfo.lst | sort | mawk -f ./genmoddep.awk > moddep.lst || (rm -f mod=
dep.lst; exit 1)
mawk: ./genmoddep.awk: line 106: function asorti never defined
make[3]: *** [Makefile:51272: moddep.lst] Error 1
make[3]: Leaving directory '/root/grub/grub-core'
make[2]: *** [Makefile:28852: all] Error 2
make[2]: Leaving directory '/root/grub/grub-core'
make[1]: *** [Makefile:12126: all-recursive] Error 1
make[1]: Leaving directory '/root/grub'
make: *** [Makefile:3953: all] Error 2
root@electron:~/grub# make
make  all-recursive
make[1]: Entering directory '/root/grub'
Making all in grub-core/lib/gnulib
make[2]: Entering directory '/root/grub/grub-core/lib/gnulib'
make  all-recursive
make[3]: Entering directory '/root/grub/grub-core/lib/gnulib'
make[4]: Entering directory '/root/grub/grub-core/lib/gnulib'
make[4]: Nothing to be done for 'all-am'.
make[4]: Leaving directory '/root/grub/grub-core/lib/gnulib'
make[3]: Leaving directory '/root/grub/grub-core/lib/gnulib'
make[2]: Leaving directory '/root/grub/grub-core/lib/gnulib'
Making all in .
make[2]: Entering directory '/root/grub'
make[2]: Leaving directory '/root/grub'
Making all in grub-core
make[2]: Entering directory '/root/grub/grub-core'
make  all-am
make[3]: Entering directory '/root/grub/grub-core'
cat syminfo.lst | sort | mawk -f ./genmoddep.awk > moddep.lst || (rm -f mod=
dep.lst; exit 1)
mawk: ./genmoddep.awk: line 106: function asorti never defined
make[3]: *** [Makefile:51272: moddep.lst] Error 1
make[3]: Leaving directory '/root/grub/grub-core'
make[2]: *** [Makefile:28852: all] Error 2
make[2]: Leaving directory '/root/grub/grub-core'
make[1]: *** [Makefile:12126: all-recursive] Error 1
make[1]: Leaving directory '/root/grub'
make: *** [Makefile:3953: all] Error 2
root@electron:~/grub#

Any idea?

Adrian

--=20
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

