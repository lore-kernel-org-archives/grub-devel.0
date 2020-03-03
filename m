Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j93ER-0001kn-3Z
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2020 03:48:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:41057)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1j93EM-0001kZ-HJ
 for grub-devel@gnu.org; Tue, 03 Mar 2020 03:48:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1j93EK-0001Mz-Re
 for grub-devel@gnu.org; Tue, 03 Mar 2020 03:48:46 -0500
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::6]:24323)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1j93EK-0001JY-69
 for grub-devel@gnu.org; Tue, 03 Mar 2020 03:48:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1583225319;
 s=strato-dkim-0002; d=aepfle.de;
 h=Message-ID:Subject:To:From:Date:X-RZG-CLASS-ID:X-RZG-AUTH:From:
 Subject:Sender;
 bh=1MJr21eaAgho/kMQGeZ8jVv9GmtRTTKOdPP1KsSI1qE=;
 b=lDfc/dovzjCW+uJao8+s5a4Rny0d17bGjkg2MZY17UwAxB06Wc0PTzPT+0MbusKM1O
 8dra5NNcQehpAmTogZib2yIN2rF2lLtTx1oLxDrIzBSr0b4VoStd6+Z7KjAqRNlO8FTh
 IAeCGMvqxmEs0F1eoESQ2A/5EF3cY4OCMS4f41D9FE2z+J4gAuCZW3CoLgjbtOxiRK5s
 zgQlqxCc7SI+THp0bO7MSyorA5G1ajBh+RN+Ltkx6rXTtnzZZtxPfpNaaiAsVPtkb+6f
 UXUWK4uGDewTv5Ra6axPaFpZKe+7jw5n88CQzFW8Ihy2T1qjoh3E+tc6NAq1Ums00O+e
 xCiQ==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4kV1cX92EW4mFvNjTRB"
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.0 AUTH)
 with ESMTPSA id u021a0w238mdCrD
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate) for <grub-devel@gnu.org>;
 Tue, 3 Mar 2020 09:48:39 +0100 (CET)
Date: Tue, 3 Mar 2020 09:48:24 +0100
From: Olaf Hering <olaf@aepfle.de>
To: grub-devel@gnu.org
Subject: master fails to create moddep.lst, related to luks2 changes
Message-ID: <20200303094824.297e6f84.olaf@aepfle.de>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_/pVHiytTyveNJn2Xw3lmCORL"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::6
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
X-List-Received-Date: Tue, 03 Mar 2020 08:48:49 -0000

--Sig_/pVHiytTyveNJn2Xw3lmCORL
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

After upgrade from 4e75b2ae313b13b5bfb54cc5e5c53368d6eb2a08..d5a32255de0e07=
3881980fca0262000c865b30dd I get this compile error:

env CFLAGS=3D-Wall CXXFLAGS=3D-Wall FFLAGS=3D-Wall ../grub2-src/configure -=
-target=3Di386-suse-linux --with-platform=3Dpc --prefix=3D/usr/lib64/grub2-=
chainloader --disable-boot-time --disable-cache-stats --disable-device-mapp=
er --disable-efiemu --disable-grub-emu-pci --disable-grub-emu-sdl --disable=
-grub-mkfont --disable-grub-mount --disable-grub-themes --disable-liblzma -=
-disable-libzfs --disable-mm-debug --disable-nls --disable-werror --enable-=
rpath --with-bootdir=3D/chainloader/grub2-chainloader --enable-grub-mkfont =
--enable-grub-themes --with-grubdir=3Dgrub2
...
[  187s] cat kernel_syms.lst > syminfo.lst.new
[  187s] for m in disk.module trig.module cs5536.module        usb.module  =
       usbserial_common.module         usbserial_pl2303.module         usbs=
erial_ftdi.module         usbserial_usbdebug.module         uhci.module    =
    ohci.module        ehci.module         pci.module    nativedisk.module =
            cmostest.module         cmosdump.module         iorw.module    =
   cbtable.module      cbtime.module       cbls.module       cbmemc.module =
      regexp.module acpi.module          lsacpi.module                     =
                        blocklist.module  boot.module                 cat.m=
odule cmp.module configfile.module cpuid.module          date.module drivem=
ap.module echo.module eval.module extcmd.module              gptsync.module=
  halt.module                       reboot.module                      hash=
sum.module pgp.module verifiers.module  hdparm.module         help.module h=
exdump.module keystatus.module   loadenv.module ls.module lsmmap.module lsp=
ci.module        memrw.module minicmd.module parttool.module password.modul=
e password_pbkdf2.module play.module       spkmodem.module       morse.modu=
le       probe.module read.module search.module search_fs_file.module searc=
h_fs_uuid.module search_label.module setpci.module        pcidump.module   =
     sleep.module smbios.module            terminal.module test.module true=
.module usbtest.module         videoinfo.module videotest.module xnu_uuid.m=
odule dm_nv.module loopback.module cryptodisk.module json.module afsplitter=
.module luks.module luks2.module geli.module lvm.module ldm.module mdraid09=
.module mdraid09_be.module mdraid1x.module diskfilter.module raid5rec.modul=
e raid6rec.module scsi.module memdisk.module ata.module         ahci.module=
        pata.module         biosdisk.module usbms.module          efiemu.mo=
dule      font.module                   procfs.module affs.module afs.modul=
e bfs.module zstd.module btrfs.module archelp.module cbfs.module cpio.modul=
e cpio_be.module newc.module odc.module ext2.module fat.module exfat.module=
 f2fs.module fshelp.module hfs.module hfsplus.module hfspluscomp.module iso=
9660.module jfs.module minix.module minix2.module minix3.module minix_be.mo=
dule minix2_be.module minix3_be.module nilfs2.module ntfs.module ntfscomp.m=
odule reiserfs.module romfs.module sfs.module squash4.module tar.module udf=
.module ufs1.module ufs1_be.module ufs2.module xfs.module zfs.module zfscry=
pt.module zfsinfo.module macbless.module pxe.module gettext.module gfxmenu.=
module hello.module gzio.module offsetio.module  bufio.module              =
     elf.module crypto.module pbkdf2.module relocator.module              d=
atetime.module                      setjmp.module aout.module       bsd.mod=
ule       plan9.module linux16.module       ntldr.module truecrypt.module f=
reedos.module pxechain.module multiboot2.module           multiboot.module =
        linux.module                           xnu.module     random.module=
     macho.module   chain.module         mmap.module                normal.=
module part_acorn.module part_amiga.module part_apple.module part_gpt.modul=
e part_msdos.module part_sun.module part_plan.module part_dvh.module part_b=
sd.module part_sunpc.module part_dfly.module msdospart.module at_keyboard.m=
odule        gfxterm.module                   gfxterm_background.module ser=
ial.module                sendkey.module terminfo.module            usb_key=
board.module         vga.module vga_text.module mda_text.module    video_ci=
rrus.module       video_bochs.module       functional_test.module exfctest.=
module strtoull_test.module setjmp_test.module signature_test.module sleep_=
test.module xnu_uuid_test.module pbkdf2_test.module  legacy_password_test.m=
odule       div.module                 div_test.module mul_test.module shif=
t_test.module cmp_test.module ctz_test.module bswap_test.module videotest_c=
hecksum.module gfxterm_menu.module cmdline_cat_test.module bitmap.module bi=
tmap_scale.module          jpeg.module png.module tga.module vbe.module  vi=
deo_fb.module                    video.module                   video_color=
s.module   datehook.module net.module tftp.module http.module             l=
egacycfg.module      syslinuxcfg.module test_blockarg.module xzio.module lz=
opio.module testload.module backtrace.module          lsapm.module keylayou=
ts.module       priority_queue.module time.module   adler32.module crc64.mo=
dule mpi.module all_video.module gdb.module      testspeed.module  tr.modul=
e progress.module file.module rdmsr.module       wrmsr.module       gcry_ar=
cfour.module gcry_blowfish.module gcry_camellia.module gcry_cast5.module gc=
ry_crc.module gcry_des.module gcry_dsa.module gcry_idea.module gcry_md4.mod=
ule gcry_md5.module gcry_rfc2268.module gcry_rijndael.module gcry_rmd160.mo=
dule gcry_rsa.module gcry_seed.module gcry_serpent.module gcry_sha1.module =
gcry_sha256.module gcry_sha512.module gcry_tiger.module gcry_twofish.module=
 gcry_whirlpool.module; do \
[  187s]   sh gensyminfo.sh $m >> syminfo.lst.new || exit 1; \
[  187s] done
[  188s] mv syminfo.lst.new syminfo.lst
[  188s] cat syminfo.lst | sort | gawk -f ../../grub2-src/grub-core/genmodd=
ep.awk > moddep.lst || (rm -f moddep.lst; exit 1)
[  188s] grub_debug_free in luks2 is not defined
[  188s] grub_debug_malloc in luks2 is not defined
[  188s] make[3]: *** [Makefile:47208: moddep.lst] Error 1
[  188s] make[3]: Leaving directory '/home/abuild/rpmbuild/BUILD/grub2-2020=
0228T124129.d5a32255d/builddir-i386-pc/grub-core'

Any idea what needs to be done to fix this?

Olaf

--Sig_/pVHiytTyveNJn2Xw3lmCORL
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl5eGdgACgkQ86SN7mm1
DoAlKQ/+N/8LbNuR8t+GGrnEtFkXLT/qqAF7KcM74PdyhwvEHksGa6nnMYuxGaFN
FiIrQhtjsRI+tRSZ9kUHNuVH6/K0ALvIGS6sWMVyJ8UMk3yXJMEwCxmI5qUGFL4W
lz5bokJmPQaOLz00r2y+y8/sN9fRh27WmHsDiYgclENCC1QP5jr705lYkSNjaqaC
pny07NxqvD+IqXeYsOpOKcDchgEVVQ0jCyXMGS3FTG/4I2tWq+1UneWEtFFlgHMV
f3tCNKLJnKAKMH2BLaQpcjbb9qjsIegXtxuA8a/WEjh2zgTDrMP/K4RMlvGj34C3
tRL2W2dqUmhOlWIVYrAwMHXtYzOXMKBQNrp2vtlv/4UrW3EIDW9OUhDu8uhmfQoJ
yXW3DEzuy4UyuXQgm5x9nlA0iLXAh/0/lWWkGzTOcG68r6O8y3LPqRSxdlo3U2em
W/PaTJGNPLqBiukRObLqVx6ISbCHFggn8NjbiznhVqzwSuQYg/eyAqjLXswnrXn4
l3qXzIgoKvi3uskp1HdrkGCzGV8UfeOtspVfMHqYTOF8UR7B7y1V8tcmkrilHofA
yvQtc2w82bckeCv1t5urtsmD4hJpkMKo2boZ9sW+91Eb+M9ak7HF5uLJjiCU0MCa
tyJZ6+XNh7OhgG8zbcz/sEdi1Xfsh+0XBZBgNoT1KKkpcFa/oe0=
=/30+
-----END PGP SIGNATURE-----

--Sig_/pVHiytTyveNJn2Xw3lmCORL--

