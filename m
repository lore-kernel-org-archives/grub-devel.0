Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RvvvV-0005bJ-QQ
	for mharc-grub-devel@gnu.org; Fri, 10 Feb 2012 14:14:33 -0500
Received: from eggs.gnu.org ([140.186.70.92]:35313)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvvvP-0005aU-Fe
	for grub-devel@gnu.org; Fri, 10 Feb 2012 14:14:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvvvK-0004d6-Vd
	for grub-devel@gnu.org; Fri, 10 Feb 2012 14:14:27 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:43597
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvvvK-0004cu-2S
	for grub-devel@gnu.org; Fri, 10 Feb 2012 14:14:22 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id D180E15A8; Fri, 10 Feb 2012 14:14:21 -0500 (EST)
Date: Fri, 10 Feb 2012 14:14:21 -0500
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120210191421.GJ27742@caffeine.csclub.uwaterloo.ca>
References: <20120209190204.GW27742@caffeine.csclub.uwaterloo.ca>
	<4F344FEE.3060809@gmail.com>
	<20120210154531.GA27742@caffeine.csclub.uwaterloo.ca>
	<4F353FA2.7070504@gmail.com>
	<20120210181523.GC27742@caffeine.csclub.uwaterloo.ca>
	<4F3568D1.5020304@gmail.com>
	<20120210190852.GH27742@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20120210190852.GH27742@caffeine.csclub.uwaterloo.ca>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 10 Feb 2012 19:14:32 -0000

On Fri, Feb 10, 2012 at 02:08:52PM -0500, Lennart Sorensen wrote:
> On Fri, Feb 10, 2012 at 07:58:25PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> > On 10.02.2012 19:15, Lennart Sorensen wrote:
> > >Where should grub_arch_dl_get_tramp_got_size come from?  The linker
> > >whines about it.
> > It's in grub-core/kern/powerpc/dl.c
> > I have no trouble to cross-compile ppc port on my amd64 machine.
>=20
> I will get the exact error again once I get the new code to stop whining
> so much. :)
>=20
> Or I can put the defined(__powerpc__) back in the older code and try
> that again.

OK I did that:

gcc-4.4 -Os -Wall -W -Wshadow -Wpointer-arith -Wmissing-prototypes -Wundef =
-Wstrict-prototypes -g -fno-dwarf2-cfi-asm -fno-asynchronous-unwind-tables =
-m32 -fno-stack-protector -DUSE_ASCII_FAILBACK=3D1 -DHAVE_UNIFONT_WIDTHSPEC=
=3D1         -ffreestanding -Wno-undef -Wno-sign-compare -Wno-unused -Wno-u=
nused-parameter   -m32 -Wl,--build-id=3Dnone   -nostdlib -Wl,-N -static-lib=
gcc -Wl,-r,-d   -o kernel.exec disk/kernel_exec-host.o gnulib/kernel_exec-p=
rogname.o gnulib/kernel_exec-error.o kern/emu/kernel_exec-cache_s.o kern/em=
u/kernel_exec-console.o kern/emu/kernel_exec-hostdisk.o kern/emu/kernel_exe=
c-hostfs.o kern/emu/kernel_exec-main.o kern/emu/kernel_exec-misc.o kern/emu=
/kernel_exec-mm.o kern/emu/kernel_exec-time.o kern/emu/kernel_exec-cache.o =
kern/kernel_exec-command.o kern/kernel_exec-corecmd.o kern/kernel_exec-devi=
ce.o kern/kernel_exec-disk.o kern/kernel_exec-dl.o kern/kernel_exec-env.o k=
ern/kernel_exec-err.o kern/kernel_exec-file.o kern/kernel_exec-fs.o kern/ke=
rnel_exec-list.o kern/kernel_exec-main.o kern/kernel_exec-misc.o kern/kerne=
l_exec-parser.o kern/kernel_exec-partition.o kern/kernel_exec-rescue_parser=
=2Eo kern/kernel_exec-rescue_reader.o kern/kernel_exec-term.o  -lgcc =20
cp kernel.exec kernel.img
gcc-4.4 -Os -Wall -W -Wshadow -Wpointer-arith -Wmissing-prototypes -Wundef =
-Wstrict-prototypes -g -fno-dwarf2-cfi-asm -fno-asynchronous-unwind-tables =
-m32 -fno-stack-protector -DUSE_ASCII_FAILBACK=3D1 -DHAVE_UNIFONT_WIDTHSPEC=
=3D1          -m32 -Wl,--build-id=3Dnone    -o grub-emu kern/emu/grub_emu-f=
ull.o grub_emu-grub_emu_init.o kernel.img trig.module                      =
                                                                           =
                                regexp.module                              =
     blocklist.module              boot.module            cat.module       =
       cmp.module              configfile.module                     date.m=
odule               echo.module              extcmd.module          gptsync=
=2Emodule              halt.module              reboot.module              =
hashsum.module                       help.module              hexdump.modul=
e              keystatus.module                loadenv.module              =
ls.module              lsmmap.module                      memrw.module     =
         minicmd.module              parttool.module              password.=
module              password_pbkdf2.module                     probe.module=
              read.module              search.module              search_fs=
_file.module              search_fs_uuid.module              search_label.m=
odule                      sleep.module                terminal.module     =
         test.module              true.module                      videoinf=
o.module              videotest.module              xnu_uuid.module        =
      dm_nv.module              loopback.module              cryptodisk.mod=
ule              luks.module              geli.module              lvm.modu=
le              ldm.module              mdraid09.module              mdraid=
1x.module              diskfilter.module              raid5rec.module      =
        raid6rec.module              scsi.module              memdisk.modul=
e                                                      font.module         =
   affs.module              afs.module              bfs.module             =
 btrfs.module              cpio.module              cpio_be.module         =
     newc.module              odc.module              ext2.module          =
    fat.module              exfat.module              fshelp.module        =
      hfs.module              hfsplus.module              iso9660.module   =
           jfs.module              minix.module              minix2.module =
             minix3.module              nilfs2.module              ntfs.mod=
ule              ntfscomp.module              reiserfs.module              =
romfs.module              sfs.module              squash4.module           =
   tar.module              udf.module              ufs1.module             =
 ufs2.module              xfs.module              zfs.module              z=
fscrypt.module              zfsinfo.module               gettext.module    =
          gfxmenu.module              hello.module              gzio.module=
              bufio.module            elf.module              crypto.module=
              pbkdf2.module                                      setjmp.mod=
ule                                                                        =
           normal.module              part_acorn.module              part_a=
miga.module              part_apple.module              part_gpt.module    =
          part_msdos.module              part_sun.module              part_=
plan.module              part_dvh.module              part_bsd.module      =
        part_sunpc.module              msdospart.module                    =
 gfxterm.module                    terminfo.module                         =
           functional_test.module              example_functional_test.modu=
le              bitmap.module            bitmap_scale.module               =
  jpeg.module              png.module              tga.module              =
   video_fb.module            video.module             sdl.module datehook.=
module              net.module              tftp.module              http.m=
odule                    emunet.module legacycfg.module  test_blockarg.modu=
le              xzio.module              lzopio.module              testloa=
d.module               keylayouts.module            priority_queue.module  =
            time.module                            adler32.module          =
    crc64.module              gcry_rmd160.module              gcry_sha1.mod=
ule              gcry_sha256.module              gcry_whirlpool.module     =
         gcry_tiger.module              gcry_twofish.module              gc=
ry_blowfish.module              gcry_crc.module              gcry_rfc2268.m=
odule              gcry_serpent.module              gcry_arcfour.module    =
          gcry_cast5.module              gcry_md4.module              gcry_=
camellia.module              gcry_des.module              gcry_seed.module =
             gcry_rijndael.module              gcry_md5.module             =
 gcry_sha512.module                -lncurses -lSDL   -ldevmapper    =20
kernel.img: In function `grub_dl_load_segments':
/root/grub2-1.99+20120203/build/grub-emu/grub-core/../../../grub-core/kern/=
dl.c:252: undefined reference to `grub_arch_dl_get_tramp_got_size'
collect2: ld returned 1 exit status

--=20
Len Sorensen

