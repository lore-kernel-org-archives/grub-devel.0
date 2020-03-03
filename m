Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j97Uq-0006tz-QD
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2020 08:22:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:53932)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j97Un-0006tP-Og
 for grub-devel@gnu.org; Tue, 03 Mar 2020 08:22:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j97Um-0006jT-9J
 for grub-devel@gnu.org; Tue, 03 Mar 2020 08:22:01 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:44483)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j97Ul-0006ft-QY
 for grub-devel@gnu.org; Tue, 03 Mar 2020 08:22:00 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52786 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1944688AbgCCNVx (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 3 Mar 2020 14:21:53 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 3 Mar 2020 14:21:49 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Olaf Hering <olaf@aepfle.de>, grub-devel@gnu.org
Subject: Re: master fails to create moddep.lst, related to luks2 changes
Message-ID: <20200303132149.es4euk4c3iwx5rb7@tomti.i.net-space.pl>
References: <20200303094824.297e6f84.olaf@aepfle.de>
 <85a85a78-0d54-0c4c-b93f-cc56c7658eb9@molgen.mpg.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <85a85a78-0d54-0c4c-b93f-cc56c7658eb9@molgen.mpg.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 03 Mar 2020 13:22:03 -0000

On Tue, Mar 03, 2020 at 12:18:18PM +0100, Paul Menzel wrote:
> Dear Olaf,
>
> On 2020-03-03 09:48, Olaf Hering wrote:
> > After upgrade from 4e75b2ae313b13b5bfb54cc5e5c53368d6eb2a08..d5a32255de=
0e073881980fca0262000c865b30dd I get this compile error:
> >
> > env CFLAGS=3D-Wall CXXFLAGS=3D-Wall FFLAGS=3D-Wall ../grub2-src/configu=
re --target=3Di386-suse-linux --with-platform=3Dpc --prefix=3D/usr/lib64/gr=
ub2-chainloader --disable-boot-time --disable-cache-stats --disable-device-=
mapper --disable-efiemu --disable-grub-emu-pci --disable-grub-emu-sdl --dis=
able-grub-mkfont --disable-grub-mount --disable-grub-themes --disable-liblz=
ma --disable-libzfs --disable-mm-debug --disable-nls --disable-werror --ena=
ble-rpath --with-bootdir=3D/chainloader/grub2-chainloader --enable-grub-mkf=
ont --enable-grub-themes --with-grubdir=3Dgrub2
>
> Please share the commands, how you configured your system?

I would add "make distclean" here...

>     $ ./bootstrap
>     $ ./configure
>
> That builds fine in my environment.
>
> > ...
> > [  187s] cat kernel_syms.lst > syminfo.lst.new
> > [  187s] for m in disk.module trig.module cs5536.module        usb.modu=
le         usbserial_common.module         usbserial_pl2303.module         =
usbserial_ftdi.module         usbserial_usbdebug.module         uhci.module=
        ohci.module        ehci.module         pci.module    nativedisk.mod=
ule             cmostest.module         cmosdump.module         iorw.module=
       cbtable.module      cbtime.module       cbls.module       cbmemc.mod=
ule       regexp.module acpi.module          lsacpi.module                 =
                            blocklist.module  boot.module                 c=
at.module cmp.module configfile.module cpuid.module          date.module dr=
ivemap.module echo.module eval.module extcmd.module              gptsync.mo=
dule  halt.module                       reboot.module                      =
hashsum.module pgp.module verifiers.module  hdparm.module         help.modu=
le hexdump.module keystatus.module   loadenv.module ls.module lsmmap.module=
 lspci.module        memrw.module minicmd.module parttool.module password.m=
odule password_pbkdf2.module play.module       spkmodem.module       morse.=
module       probe.module read.module search.module search_fs_file.module s=
earch_fs_uuid.module search_label.module setpci.module        pcidump.modul=
e        sleep.module smbios.module            terminal.module test.module =
true.module usbtest.module         videoinfo.module videotest.module xnu_uu=
id.module dm_nv.module loopback.module cryptodisk.module json.module afspli=
tter.module luks.module luks2.module geli.module lvm.module ldm.module mdra=
id09.module mdraid09_be.module mdraid1x.module diskfilter.module raid5rec.m=
odule raid6rec.module scsi.module memdisk.module ata.module         ahci.mo=
dule        pata.module         biosdisk.module usbms.module          efiem=
u.module      font.module                   procfs.module affs.module afs.m=
odule bfs.module zstd.module btrfs.module archelp.module cbfs.module cpio.m=
odule cpio_be.module newc.module odc.module ext2.module fat.module exfat.mo=
dule f2fs.module fshelp.module hfs.module hfsplus.module hfspluscomp.module=
 iso9660.module jfs.module minix.module minix2.module minix3.module minix_b=
e.module minix2_be.module minix3_be.module nilfs2.module ntfs.module ntfsco=
mp.module reiserfs.module romfs.module sfs.module squash4.module tar.module=
 udf.module ufs1.module ufs1_be.module ufs2.module xfs.module zfs.module zf=
scrypt.module zfsinfo.module macbless.module pxe.module gettext.module gfxm=
enu.module hello.module gzio.module offsetio.module  bufio.module          =
         elf.module crypto.module pbkdf2.module relocator.module           =
   datetime.module                      setjmp.module aout.module       bsd=
=2Emodule       plan9.module linux16.module       ntldr.module truecrypt.mo=
dule freedos.module pxechain.module multiboot2.module           multiboot.m=
odule         linux.module                           xnu.module     random.=
module     macho.module   chain.module         mmap.module                n=
ormal.module part_acorn.module part_amiga.module part_apple.module part_gpt=
=2Emodule part_msdos.module part_sun.module part_plan.module part_dvh.modul=
e part_bsd.module part_sunpc.module part_dfly.module msdospart.module at_ke=
yboard.module        gfxterm.module                   gfxterm_background.mo=
dule serial.module                sendkey.module terminfo.module           =
 usb_keyboard.module         vga.module vga_text.module mda_text.module    =
video_cirrus.module       video_bochs.module       functional_test.module e=
xfctest.module strtoull_test.module setjmp_test.module signature_test.modul=
e sleep_test.module xnu_uuid_test.module pbkdf2_test.module  legacy_passwor=
d_test.module       div.module                 div_test.module mul_test.mod=
ule shift_test.module cmp_test.module ctz_test.module bswap_test.module vid=
eotest_checksum.module gfxterm_menu.module cmdline_cat_test.module bitmap.m=
odule bitmap_scale.module          jpeg.module png.module tga.module vbe.mo=
dule  video_fb.module                    video.module                   vid=
eo_colors.module   datehook.module net.module tftp.module http.module      =
       legacycfg.module      syslinuxcfg.module test_blockarg.module xzio.m=
odule lzopio.module testload.module backtrace.module          lsapm.module =
keylayouts.module       priority_queue.module time.module   adler32.module =
crc64.module mpi.module all_video.module gdb.module      testspeed.module  =
tr.module progress.module file.module rdmsr.module       wrmsr.module      =
 gcry_arcfour.module gcry_blowfish.module gcry_camellia.module gcry_cast5.m=
odule gcry_crc.module gcry_des.module gcry_dsa.module gcry_idea.module gcry=
_md4.module gcry_md5.module gcry_rfc2268.module gcry_rijndael.module gcry_r=
md160.module gcry_rsa.module gcry_seed.module gcry_serpent.module gcry_sha1=
=2Emodule gcry_sha256.module gcry_sha512.module gcry_tiger.module gcry_twof=
ish.module gcry_whirlpool.module; do \
> > [  187s]   sh gensyminfo.sh $m >> syminfo.lst.new || exit 1; \
> > [  187s] done
> > [  188s] mv syminfo.lst.new syminfo.lst
> > [  188s] cat syminfo.lst | sort | gawk -f ../../grub2-src/grub-core/gen=
moddep.awk > moddep.lst || (rm -f moddep.lst; exit 1)
> > [  188s] grub_debug_free in luks2 is not defined
> > [  188s] grub_debug_malloc in luks2 is not defined
> > [  188s] make[3]: *** [Makefile:47208: moddep.lst] Error 1
> > [  188s] make[3]: Leaving directory '/home/abuild/rpmbuild/BUILD/grub2-=
20200228T124129.d5a32255d/builddir-i386-pc/grub-core'
> >
> > Any idea what needs to be done to fix this?
> Please bisect the problem to found out the commit introducing the
> build regression in your environment.

If you do steps mentioned above then everything should work. If not just
clone clean GRUB git repo again.

Daniel

