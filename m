Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S5jkH-0004X5-Ck
	for mharc-grub-devel@gnu.org; Thu, 08 Mar 2012 15:15:29 -0500
Received: from eggs.gnu.org ([208.118.235.92]:36012)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S5jk6-0004WF-5J
	for grub-devel@gnu.org; Thu, 08 Mar 2012 15:15:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S5jjw-000700-AL
	for grub-devel@gnu.org; Thu, 08 Mar 2012 15:15:17 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:45179)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S5jjw-0006yx-0e
	for grub-devel@gnu.org; Thu, 08 Mar 2012 15:15:08 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 537B112C5; Thu,  8 Mar 2012 15:15:06 -0500 (EST)
Date: Thu, 8 Mar 2012 15:15:06 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-probe seems to be having problems
Message-ID: <20120308201506.GU14853@caffeine.csclub.uwaterloo.ca>
References: <20120301194758.GE22241@caffeine.csclub.uwaterloo.ca>
	<4F52947C.3010500@gmail.com>
	<20120305200729.GE14853@caffeine.csclub.uwaterloo.ca>
	<4F58F082.1090504@gmail.com>
	<20120308190102.GT14853@caffeine.csclub.uwaterloo.ca>
	<4F590500.3040101@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <4F590500.3040101@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Thu, 08 Mar 2012 20:15:27 -0000

On Thu, Mar 08, 2012 at 08:14:08PM +0100, Vladimir '=CF=86-coder/phcoder' S=
erbinenko wrote:
> It is.

That helped some at least.

Still not perfect.

For example:

# grub-install /dev/sda1
+ prefix=3D/usr
+ exec_prefix=3D/usr
+ datarootdir=3D/usr/share
+ sbindir=3D/usr/sbin
+ bindir=3D/usr/bin
+ libdir=3D/usr/lib
+ sysconfdir=3D/etc
+ PACKAGE_NAME=3DGRUB
+ PACKAGE_TARNAME=3Dgrub
+ PACKAGE_VERSION=3D1.99+20120308-0.1
+ export TEXTDOMAIN=3Dgrub
+ export TEXTDOMAINDIR=3D/usr/share/locale
+ host_os=3Dlinux-gnu
+ source_dir=3D
+ target=3D
+ datadir=3D/usr/share
+ [ x =3D x ]
+ pkgdatadir=3D/usr/share/grub
+ localedir=3D/usr/share/locale
+ basename /usr/sbin/grub-install
+ self=3Dgrub-install
+ echo grub-mkimage
+ sed s,x,x,
+ grub_mkimage=3D/usr/bin/grub-mkimage
+ echo grub-probe
+ sed s,x,x,
+ grub_probe=3D/usr/sbin/grub-probe
+ echo grub-editenv
+ sed s,x,x,
+ grub_editenv=3D/usr/bin/grub-editenv
+ echo grub-mkrelpath
+ sed s,x,x,
+ grub_mkrelpath=3D/usr/bin/grub-mkrelpath
+ rootdir=3D
+ bootdir=3D
+ echo /boot/grub
+ sed s,//*,/,g
+ grubdir=3D/boot/grub
+ modules=3D
+ install_device=3D
+ force_lba=3D
+ recheck=3Dno
+ debug=3Dno
+ debug_image=3D
+ update_nvram=3Dyes
+ removable=3Dno
+ efi_quiet=3D
+ test -f /etc/default/grub
+ . /etc/default/grub
+ GRUB_DEFAULT=3D0
+ GRUB_TIMEOUT=3D5
+ lsb_release -i -s
+ GRUB_DISTRIBUTOR=3DDebian
+ GRUB_CMDLINE_LINUX_DEFAULT=3Dquiet
+ GRUB_CMDLINE_LINUX=3D
+ echo Debian
+ tr A-Z a-z
+ cut -d  -f1
+ bootloader_id=3Ddebian
+ test -z debian
+ disk_module=3Dunspecified
+ . /usr/share/grub/grub-mkconfig_lib
+ transform=3Ds,x,x,
+ prefix=3D/usr
+ exec_prefix=3D/usr
+ datarootdir=3D/usr/share
+ datadir=3D/usr/share
+ bindir=3D/usr/bin
+ sbindir=3D/usr/sbin
+ pkgdatadir=3D/usr/share/grub
+ test x/usr/sbin/grub-probe =3D x
+ test x/usr/bin/grub-mkrelpath =3D x
+ which gettext
+ :
+ allow_floppy=3D
+ force_file_id=3D
+ test 1 -gt 0
+ option=3D/dev/sda1
+ shift
+ test x !=3D x
+ install_device=3D/dev/sda1
+ test 0 -gt 0
+ [ x =3D x ]
+ [ x =3D x ]
+ uname -m
+ target=3Dpowerpc-ieee1275
+ source_dir=3D/usr/lib/grub/powerpc-ieee1275
+ [ -d /usr/lib/grub/powerpc-ieee1275 ]
+ . /usr/lib/grub/powerpc-ieee1275/modinfo.sh
+ grub_modinfo_target_cpu=3Dpowerpc
+ grub_modinfo_platform=3Dieee1275
+ [ powerpc-ieee1275 =3D i386-pc ]
+ [ ieee1275 =3D ieee1275 ]
+ disk_module=3D
+ test x =3D x
+ [ powerpc-ieee1275 =3D i386-pc ]
+ test x =3D x
+ [ powerpc-ieee1275 =3D sparc64-ieee1275 ]
+ test x/dev/sda1 =3D x
+ [ powerpc-ieee1275 =3D i386-pc ]
+ [ powerpc-ieee1275 =3D sparc64-ieee1275 ]
+ [ powerpc-ieee1275 =3D powerpc-ieee1275 ]
+ setup_verbose=3D
+ test xno =3D xyes
+ [ -z  ]
+ bootdir=3D/boot
+ [ -n  ]
+ echo /boot/grub
+ sed s,//*,/,g
+ grubdir=3D/boot/grub
+ device_map=3D/boot/grub/device.map
+ [ powerpc-ieee1275 =3D i386-pc ]
+ [ powerpc-ieee1275 =3D sparc64-ieee1275 ]
+ set /usr/bin/grub-mkimage dummy
+ test -f /usr/bin/grub-mkimage
+ :
+ [ xieee1275 =3D xefi ]
+ mkdir -p /boot/grub
+ mkdir -p /boot/grub/powerpc-ieee1275
+ test no =3D yes
+ test -f /boot/grub/device.map
+ device_map=3D
+ test -f /boot/grub/*.mod
+ test -f /boot/grub/*.lst
+ test -f /boot/grub/*.img
+ test -f /boot/grub/efiemu??.o
+ test -f /boot/grub/powerpc-ieee1275/adler32.mod
+ basename /boot/grub/powerpc-ieee1275/adler32.mod
+ [ adler32.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/adler32.mod
+ test -f /boot/grub/powerpc-ieee1275/affs.mod
+ basename /boot/grub/powerpc-ieee1275/affs.mod
+ [ affs.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/affs.mod
+ test -f /boot/grub/powerpc-ieee1275/afs.mod
+ basename /boot/grub/powerpc-ieee1275/afs.mod
+ [ afs.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/afs.mod
+ test -f /boot/grub/powerpc-ieee1275/all_video.mod
+ basename /boot/grub/powerpc-ieee1275/all_video.mod
+ [ all_video.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/all_video.mod
+ test -f /boot/grub/powerpc-ieee1275/bfs.mod
+ basename /boot/grub/powerpc-ieee1275/bfs.mod
+ [ bfs.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/bfs.mod
+ test -f /boot/grub/powerpc-ieee1275/bitmap.mod
+ basename /boot/grub/powerpc-ieee1275/bitmap.mod
+ [ bitmap.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/bitmap.mod
+ test -f /boot/grub/powerpc-ieee1275/bitmap_scale.mod
+ basename /boot/grub/powerpc-ieee1275/bitmap_scale.mod
+ [ bitmap_scale.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/bitmap_scale.mod
+ test -f /boot/grub/powerpc-ieee1275/blocklist.mod
+ basename /boot/grub/powerpc-ieee1275/blocklist.mod
+ [ blocklist.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/blocklist.mod
+ test -f /boot/grub/powerpc-ieee1275/boot.mod
+ basename /boot/grub/powerpc-ieee1275/boot.mod
+ [ boot.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/boot.mod
+ test -f /boot/grub/powerpc-ieee1275/btrfs.mod
+ basename /boot/grub/powerpc-ieee1275/btrfs.mod
+ [ btrfs.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/btrfs.mod
+ test -f /boot/grub/powerpc-ieee1275/bufio.mod
+ basename /boot/grub/powerpc-ieee1275/bufio.mod
+ [ bufio.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/bufio.mod
+ test -f /boot/grub/powerpc-ieee1275/cat.mod
+ basename /boot/grub/powerpc-ieee1275/cat.mod
+ [ cat.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/cat.mod
+ test -f /boot/grub/powerpc-ieee1275/cmostest.mod
+ basename /boot/grub/powerpc-ieee1275/cmostest.mod
+ [ cmostest.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/cmostest.mod
+ test -f /boot/grub/powerpc-ieee1275/cmp.mod
+ basename /boot/grub/powerpc-ieee1275/cmp.mod
+ [ cmp.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/cmp.mod
+ test -f /boot/grub/powerpc-ieee1275/configfile.mod
+ basename /boot/grub/powerpc-ieee1275/configfile.mod
+ [ configfile.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/configfile.mod
+ test -f /boot/grub/powerpc-ieee1275/cpio.mod
+ basename /boot/grub/powerpc-ieee1275/cpio.mod
+ [ cpio.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/cpio.mod
+ test -f /boot/grub/powerpc-ieee1275/cpio_be.mod
+ basename /boot/grub/powerpc-ieee1275/cpio_be.mod
+ [ cpio_be.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/cpio_be.mod
+ test -f /boot/grub/powerpc-ieee1275/crc64.mod
+ basename /boot/grub/powerpc-ieee1275/crc64.mod
+ [ crc64.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/crc64.mod
+ test -f /boot/grub/powerpc-ieee1275/crypto.mod
+ basename /boot/grub/powerpc-ieee1275/crypto.mod
+ [ crypto.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/crypto.mod
+ test -f /boot/grub/powerpc-ieee1275/cryptodisk.mod
+ basename /boot/grub/powerpc-ieee1275/cryptodisk.mod
+ [ cryptodisk.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/cryptodisk.mod
+ test -f /boot/grub/powerpc-ieee1275/date.mod
+ basename /boot/grub/powerpc-ieee1275/date.mod
+ [ date.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/date.mod
+ test -f /boot/grub/powerpc-ieee1275/datehook.mod
+ basename /boot/grub/powerpc-ieee1275/datehook.mod
+ [ datehook.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/datehook.mod
+ test -f /boot/grub/powerpc-ieee1275/datetime.mod
+ basename /boot/grub/powerpc-ieee1275/datetime.mod
+ [ datetime.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/datetime.mod
+ test -f /boot/grub/powerpc-ieee1275/diskfilter.mod
+ basename /boot/grub/powerpc-ieee1275/diskfilter.mod
+ [ diskfilter.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/diskfilter.mod
+ test -f /boot/grub/powerpc-ieee1275/dm_nv.mod
+ basename /boot/grub/powerpc-ieee1275/dm_nv.mod
+ [ dm_nv.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/dm_nv.mod
+ test -f /boot/grub/powerpc-ieee1275/echo.mod
+ basename /boot/grub/powerpc-ieee1275/echo.mod
+ [ echo.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/echo.mod
+ test -f /boot/grub/powerpc-ieee1275/elf.mod
+ basename /boot/grub/powerpc-ieee1275/elf.mod
+ [ elf.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/elf.mod
+ test -f /boot/grub/powerpc-ieee1275/example_functional_test.mod
+ basename /boot/grub/powerpc-ieee1275/example_functional_test.mod
+ [ example_functional_test.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/example_functional_test.mod
+ test -f /boot/grub/powerpc-ieee1275/exfat.mod
+ basename /boot/grub/powerpc-ieee1275/exfat.mod
+ [ exfat.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/exfat.mod
+ test -f /boot/grub/powerpc-ieee1275/ext2.mod
+ basename /boot/grub/powerpc-ieee1275/ext2.mod
+ [ ext2.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/ext2.mod
+ test -f /boot/grub/powerpc-ieee1275/fat.mod
+ basename /boot/grub/powerpc-ieee1275/fat.mod
+ [ fat.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/fat.mod
+ test -f /boot/grub/powerpc-ieee1275/font.mod
+ basename /boot/grub/powerpc-ieee1275/font.mod
+ [ font.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/font.mod
+ test -f /boot/grub/powerpc-ieee1275/fshelp.mod
+ basename /boot/grub/powerpc-ieee1275/fshelp.mod
+ [ fshelp.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/fshelp.mod
+ test -f /boot/grub/powerpc-ieee1275/functional_test.mod
+ basename /boot/grub/powerpc-ieee1275/functional_test.mod
+ [ functional_test.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/functional_test.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_arcfour.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_arcfour.mod
+ [ gcry_arcfour.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_arcfour.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_blowfish.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_blowfish.mod
+ [ gcry_blowfish.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_blowfish.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_camellia.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_camellia.mod
+ [ gcry_camellia.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_camellia.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_cast5.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_cast5.mod
+ [ gcry_cast5.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_cast5.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_crc.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_crc.mod
+ [ gcry_crc.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_crc.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_des.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_des.mod
+ [ gcry_des.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_des.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_md4.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_md4.mod
+ [ gcry_md4.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_md4.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_md5.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_md5.mod
+ [ gcry_md5.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_md5.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_rfc2268.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_rfc2268.mod
+ [ gcry_rfc2268.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_rfc2268.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_rijndael.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_rijndael.mod
+ [ gcry_rijndael.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_rijndael.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_rmd160.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_rmd160.mod
+ [ gcry_rmd160.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_rmd160.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_seed.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_seed.mod
+ [ gcry_seed.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_seed.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_serpent.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_serpent.mod
+ [ gcry_serpent.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_serpent.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_sha1.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_sha1.mod
+ [ gcry_sha1.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_sha1.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_sha256.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_sha256.mod
+ [ gcry_sha256.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_sha256.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_sha512.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_sha512.mod
+ [ gcry_sha512.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_sha512.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_tiger.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_tiger.mod
+ [ gcry_tiger.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_tiger.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_twofish.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_twofish.mod
+ [ gcry_twofish.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_twofish.mod
+ test -f /boot/grub/powerpc-ieee1275/gcry_whirlpool.mod
+ basename /boot/grub/powerpc-ieee1275/gcry_whirlpool.mod
+ [ gcry_whirlpool.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gcry_whirlpool.mod
+ test -f /boot/grub/powerpc-ieee1275/geli.mod
+ basename /boot/grub/powerpc-ieee1275/geli.mod
+ [ geli.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/geli.mod
+ test -f /boot/grub/powerpc-ieee1275/gettext.mod
+ basename /boot/grub/powerpc-ieee1275/gettext.mod
+ [ gettext.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gettext.mod
+ test -f /boot/grub/powerpc-ieee1275/gfxmenu.mod
+ basename /boot/grub/powerpc-ieee1275/gfxmenu.mod
+ [ gfxmenu.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gfxmenu.mod
+ test -f /boot/grub/powerpc-ieee1275/gfxterm.mod
+ basename /boot/grub/powerpc-ieee1275/gfxterm.mod
+ [ gfxterm.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gfxterm.mod
+ test -f /boot/grub/powerpc-ieee1275/gptsync.mod
+ basename /boot/grub/powerpc-ieee1275/gptsync.mod
+ [ gptsync.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gptsync.mod
+ test -f /boot/grub/powerpc-ieee1275/gzio.mod
+ basename /boot/grub/powerpc-ieee1275/gzio.mod
+ [ gzio.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/gzio.mod
+ test -f /boot/grub/powerpc-ieee1275/halt.mod
+ basename /boot/grub/powerpc-ieee1275/halt.mod
+ [ halt.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/halt.mod
+ test -f /boot/grub/powerpc-ieee1275/hashsum.mod
+ basename /boot/grub/powerpc-ieee1275/hashsum.mod
+ [ hashsum.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/hashsum.mod
+ test -f /boot/grub/powerpc-ieee1275/hello.mod
+ basename /boot/grub/powerpc-ieee1275/hello.mod
+ [ hello.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/hello.mod
+ test -f /boot/grub/powerpc-ieee1275/help.mod
+ basename /boot/grub/powerpc-ieee1275/help.mod
+ [ help.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/help.mod
+ test -f /boot/grub/powerpc-ieee1275/hexdump.mod
+ basename /boot/grub/powerpc-ieee1275/hexdump.mod
+ [ hexdump.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/hexdump.mod
+ test -f /boot/grub/powerpc-ieee1275/hfs.mod
+ basename /boot/grub/powerpc-ieee1275/hfs.mod
+ [ hfs.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/hfs.mod
+ test -f /boot/grub/powerpc-ieee1275/hfsplus.mod
+ basename /boot/grub/powerpc-ieee1275/hfsplus.mod
+ [ hfsplus.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/hfsplus.mod
+ test -f /boot/grub/powerpc-ieee1275/http.mod
+ basename /boot/grub/powerpc-ieee1275/http.mod
+ [ http.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/http.mod
+ test -f /boot/grub/powerpc-ieee1275/ieee1275_fb.mod
+ basename /boot/grub/powerpc-ieee1275/ieee1275_fb.mod
+ [ ieee1275_fb.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/ieee1275_fb.mod
+ test -f /boot/grub/powerpc-ieee1275/iso9660.mod
+ basename /boot/grub/powerpc-ieee1275/iso9660.mod
+ [ iso9660.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/iso9660.mod
+ test -f /boot/grub/powerpc-ieee1275/jfs.mod
+ basename /boot/grub/powerpc-ieee1275/jfs.mod
+ [ jfs.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/jfs.mod
+ test -f /boot/grub/powerpc-ieee1275/jpeg.mod
+ basename /boot/grub/powerpc-ieee1275/jpeg.mod
+ [ jpeg.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/jpeg.mod
+ test -f /boot/grub/powerpc-ieee1275/keylayouts.mod
+ basename /boot/grub/powerpc-ieee1275/keylayouts.mod
+ [ keylayouts.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/keylayouts.mod
+ test -f /boot/grub/powerpc-ieee1275/keystatus.mod
+ basename /boot/grub/powerpc-ieee1275/keystatus.mod
+ [ keystatus.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/keystatus.mod
+ test -f /boot/grub/powerpc-ieee1275/ldm.mod
+ basename /boot/grub/powerpc-ieee1275/ldm.mod
+ [ ldm.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/ldm.mod
+ test -f /boot/grub/powerpc-ieee1275/linux.mod
+ basename /boot/grub/powerpc-ieee1275/linux.mod
+ [ linux.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/linux.mod
+ test -f /boot/grub/powerpc-ieee1275/loadenv.mod
+ basename /boot/grub/powerpc-ieee1275/loadenv.mod
+ [ loadenv.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/loadenv.mod
+ test -f /boot/grub/powerpc-ieee1275/loopback.mod
+ basename /boot/grub/powerpc-ieee1275/loopback.mod
+ [ loopback.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/loopback.mod
+ test -f /boot/grub/powerpc-ieee1275/ls.mod
+ basename /boot/grub/powerpc-ieee1275/ls.mod
+ [ ls.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/ls.mod
+ test -f /boot/grub/powerpc-ieee1275/lsmmap.mod
+ basename /boot/grub/powerpc-ieee1275/lsmmap.mod
+ [ lsmmap.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/lsmmap.mod
+ test -f /boot/grub/powerpc-ieee1275/luks.mod
+ basename /boot/grub/powerpc-ieee1275/luks.mod
+ [ luks.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/luks.mod
+ test -f /boot/grub/powerpc-ieee1275/lvm.mod
+ basename /boot/grub/powerpc-ieee1275/lvm.mod
+ [ lvm.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/lvm.mod
+ test -f /boot/grub/powerpc-ieee1275/lzopio.mod
+ basename /boot/grub/powerpc-ieee1275/lzopio.mod
+ [ lzopio.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/lzopio.mod
+ test -f /boot/grub/powerpc-ieee1275/mdraid09.mod
+ basename /boot/grub/powerpc-ieee1275/mdraid09.mod
+ [ mdraid09.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/mdraid09.mod
+ test -f /boot/grub/powerpc-ieee1275/mdraid1x.mod
+ basename /boot/grub/powerpc-ieee1275/mdraid1x.mod
+ [ mdraid1x.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/mdraid1x.mod
+ test -f /boot/grub/powerpc-ieee1275/memdisk.mod
+ basename /boot/grub/powerpc-ieee1275/memdisk.mod
+ [ memdisk.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/memdisk.mod
+ test -f /boot/grub/powerpc-ieee1275/memrw.mod
+ basename /boot/grub/powerpc-ieee1275/memrw.mod
+ [ memrw.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/memrw.mod
+ test -f /boot/grub/powerpc-ieee1275/minicmd.mod
+ basename /boot/grub/powerpc-ieee1275/minicmd.mod
+ [ minicmd.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/minicmd.mod
+ test -f /boot/grub/powerpc-ieee1275/minix.mod
+ basename /boot/grub/powerpc-ieee1275/minix.mod
+ [ minix.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/minix.mod
+ test -f /boot/grub/powerpc-ieee1275/minix2.mod
+ basename /boot/grub/powerpc-ieee1275/minix2.mod
+ [ minix2.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/minix2.mod
+ test -f /boot/grub/powerpc-ieee1275/minix3.mod
+ basename /boot/grub/powerpc-ieee1275/minix3.mod
+ [ minix3.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/minix3.mod
+ test -f /boot/grub/powerpc-ieee1275/msdospart.mod
+ basename /boot/grub/powerpc-ieee1275/msdospart.mod
+ [ msdospart.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/msdospart.mod
+ test -f /boot/grub/powerpc-ieee1275/net.mod
+ basename /boot/grub/powerpc-ieee1275/net.mod
+ [ net.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/net.mod
+ test -f /boot/grub/powerpc-ieee1275/newc.mod
+ basename /boot/grub/powerpc-ieee1275/newc.mod
+ [ newc.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/newc.mod
+ test -f /boot/grub/powerpc-ieee1275/nilfs2.mod
+ basename /boot/grub/powerpc-ieee1275/nilfs2.mod
+ [ nilfs2.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/nilfs2.mod
+ test -f /boot/grub/powerpc-ieee1275/normal.mod
+ basename /boot/grub/powerpc-ieee1275/normal.mod
+ [ normal.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/normal.mod
+ test -f /boot/grub/powerpc-ieee1275/ntfs.mod
+ basename /boot/grub/powerpc-ieee1275/ntfs.mod
+ [ ntfs.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/ntfs.mod
+ test -f /boot/grub/powerpc-ieee1275/ntfscomp.mod
+ basename /boot/grub/powerpc-ieee1275/ntfscomp.mod
+ [ ntfscomp.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/ntfscomp.mod
+ test -f /boot/grub/powerpc-ieee1275/odc.mod
+ basename /boot/grub/powerpc-ieee1275/odc.mod
+ [ odc.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/odc.mod
+ test -f /boot/grub/powerpc-ieee1275/ofnet.mod
+ basename /boot/grub/powerpc-ieee1275/ofnet.mod
+ [ ofnet.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/ofnet.mod
+ test -f /boot/grub/powerpc-ieee1275/part_acorn.mod
+ basename /boot/grub/powerpc-ieee1275/part_acorn.mod
+ [ part_acorn.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/part_acorn.mod
+ test -f /boot/grub/powerpc-ieee1275/part_amiga.mod
+ basename /boot/grub/powerpc-ieee1275/part_amiga.mod
+ [ part_amiga.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/part_amiga.mod
+ test -f /boot/grub/powerpc-ieee1275/part_apple.mod
+ basename /boot/grub/powerpc-ieee1275/part_apple.mod
+ [ part_apple.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/part_apple.mod
+ test -f /boot/grub/powerpc-ieee1275/part_bsd.mod
+ basename /boot/grub/powerpc-ieee1275/part_bsd.mod
+ [ part_bsd.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/part_bsd.mod
+ test -f /boot/grub/powerpc-ieee1275/part_dvh.mod
+ basename /boot/grub/powerpc-ieee1275/part_dvh.mod
+ [ part_dvh.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/part_dvh.mod
+ test -f /boot/grub/powerpc-ieee1275/part_gpt.mod
+ basename /boot/grub/powerpc-ieee1275/part_gpt.mod
+ [ part_gpt.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/part_gpt.mod
+ test -f /boot/grub/powerpc-ieee1275/part_msdos.mod
+ basename /boot/grub/powerpc-ieee1275/part_msdos.mod
+ [ part_msdos.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/part_msdos.mod
+ test -f /boot/grub/powerpc-ieee1275/part_plan.mod
+ basename /boot/grub/powerpc-ieee1275/part_plan.mod
+ [ part_plan.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/part_plan.mod
+ test -f /boot/grub/powerpc-ieee1275/part_sun.mod
+ basename /boot/grub/powerpc-ieee1275/part_sun.mod
+ [ part_sun.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/part_sun.mod
+ test -f /boot/grub/powerpc-ieee1275/part_sunpc.mod
+ basename /boot/grub/powerpc-ieee1275/part_sunpc.mod
+ [ part_sunpc.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/part_sunpc.mod
+ test -f /boot/grub/powerpc-ieee1275/parttool.mod
+ basename /boot/grub/powerpc-ieee1275/parttool.mod
+ [ parttool.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/parttool.mod
+ test -f /boot/grub/powerpc-ieee1275/password.mod
+ basename /boot/grub/powerpc-ieee1275/password.mod
+ [ password.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/password.mod
+ test -f /boot/grub/powerpc-ieee1275/password_pbkdf2.mod
+ basename /boot/grub/powerpc-ieee1275/password_pbkdf2.mod
+ [ password_pbkdf2.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/password_pbkdf2.mod
+ test -f /boot/grub/powerpc-ieee1275/pbkdf2.mod
+ basename /boot/grub/powerpc-ieee1275/pbkdf2.mod
+ [ pbkdf2.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/pbkdf2.mod
+ test -f /boot/grub/powerpc-ieee1275/png.mod
+ basename /boot/grub/powerpc-ieee1275/png.mod
+ [ png.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/png.mod
+ test -f /boot/grub/powerpc-ieee1275/priority_queue.mod
+ basename /boot/grub/powerpc-ieee1275/priority_queue.mod
+ [ priority_queue.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/priority_queue.mod
+ test -f /boot/grub/powerpc-ieee1275/probe.mod
+ basename /boot/grub/powerpc-ieee1275/probe.mod
+ [ probe.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/probe.mod
+ test -f /boot/grub/powerpc-ieee1275/raid5rec.mod
+ basename /boot/grub/powerpc-ieee1275/raid5rec.mod
+ [ raid5rec.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/raid5rec.mod
+ test -f /boot/grub/powerpc-ieee1275/raid6rec.mod
+ basename /boot/grub/powerpc-ieee1275/raid6rec.mod
+ [ raid6rec.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/raid6rec.mod
+ test -f /boot/grub/powerpc-ieee1275/read.mod
+ basename /boot/grub/powerpc-ieee1275/read.mod
+ [ read.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/read.mod
+ test -f /boot/grub/powerpc-ieee1275/reboot.mod
+ basename /boot/grub/powerpc-ieee1275/reboot.mod
+ [ reboot.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/reboot.mod
+ test -f /boot/grub/powerpc-ieee1275/regexp.mod
+ basename /boot/grub/powerpc-ieee1275/regexp.mod
+ [ regexp.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/regexp.mod
+ test -f /boot/grub/powerpc-ieee1275/reiserfs.mod
+ basename /boot/grub/powerpc-ieee1275/reiserfs.mod
+ [ reiserfs.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/reiserfs.mod
+ test -f /boot/grub/powerpc-ieee1275/relocator.mod
+ basename /boot/grub/powerpc-ieee1275/relocator.mod
+ [ relocator.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/relocator.mod
+ test -f /boot/grub/powerpc-ieee1275/romfs.mod
+ basename /boot/grub/powerpc-ieee1275/romfs.mod
+ [ romfs.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/romfs.mod
+ test -f /boot/grub/powerpc-ieee1275/scsi.mod
+ basename /boot/grub/powerpc-ieee1275/scsi.mod
+ [ scsi.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/scsi.mod
+ test -f /boot/grub/powerpc-ieee1275/search.mod
+ basename /boot/grub/powerpc-ieee1275/search.mod
+ [ search.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/search.mod
+ test -f /boot/grub/powerpc-ieee1275/search_fs_file.mod
+ basename /boot/grub/powerpc-ieee1275/search_fs_file.mod
+ [ search_fs_file.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/search_fs_file.mod
+ test -f /boot/grub/powerpc-ieee1275/search_fs_uuid.mod
+ basename /boot/grub/powerpc-ieee1275/search_fs_uuid.mod
+ [ search_fs_uuid.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/search_fs_uuid.mod
+ test -f /boot/grub/powerpc-ieee1275/search_label.mod
+ basename /boot/grub/powerpc-ieee1275/search_label.mod
+ [ search_label.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/search_label.mod
+ test -f /boot/grub/powerpc-ieee1275/serial.mod
+ basename /boot/grub/powerpc-ieee1275/serial.mod
+ [ serial.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/serial.mod
+ test -f /boot/grub/powerpc-ieee1275/setjmp.mod
+ basename /boot/grub/powerpc-ieee1275/setjmp.mod
+ [ setjmp.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/setjmp.mod
+ test -f /boot/grub/powerpc-ieee1275/sfs.mod
+ basename /boot/grub/powerpc-ieee1275/sfs.mod
+ [ sfs.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/sfs.mod
+ test -f /boot/grub/powerpc-ieee1275/sleep.mod
+ basename /boot/grub/powerpc-ieee1275/sleep.mod
+ [ sleep.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/sleep.mod
+ test -f /boot/grub/powerpc-ieee1275/squash4.mod
+ basename /boot/grub/powerpc-ieee1275/squash4.mod
+ [ squash4.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/squash4.mod
+ test -f /boot/grub/powerpc-ieee1275/suspend.mod
+ basename /boot/grub/powerpc-ieee1275/suspend.mod
+ [ suspend.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/suspend.mod
+ test -f /boot/grub/powerpc-ieee1275/tar.mod
+ basename /boot/grub/powerpc-ieee1275/tar.mod
+ [ tar.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/tar.mod
+ test -f /boot/grub/powerpc-ieee1275/terminal.mod
+ basename /boot/grub/powerpc-ieee1275/terminal.mod
+ [ terminal.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/terminal.mod
+ test -f /boot/grub/powerpc-ieee1275/test.mod
+ basename /boot/grub/powerpc-ieee1275/test.mod
+ [ test.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/test.mod
+ test -f /boot/grub/powerpc-ieee1275/test_blockarg.mod
+ basename /boot/grub/powerpc-ieee1275/test_blockarg.mod
+ [ test_blockarg.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/test_blockarg.mod
+ test -f /boot/grub/powerpc-ieee1275/testload.mod
+ basename /boot/grub/powerpc-ieee1275/testload.mod
+ [ testload.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/testload.mod
+ test -f /boot/grub/powerpc-ieee1275/tftp.mod
+ basename /boot/grub/powerpc-ieee1275/tftp.mod
+ [ tftp.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/tftp.mod
+ test -f /boot/grub/powerpc-ieee1275/tga.mod
+ basename /boot/grub/powerpc-ieee1275/tga.mod
+ [ tga.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/tga.mod
+ test -f /boot/grub/powerpc-ieee1275/time.mod
+ basename /boot/grub/powerpc-ieee1275/time.mod
+ [ time.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/time.mod
+ test -f /boot/grub/powerpc-ieee1275/trig.mod
+ basename /boot/grub/powerpc-ieee1275/trig.mod
+ [ trig.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/trig.mod
+ test -f /boot/grub/powerpc-ieee1275/true.mod
+ basename /boot/grub/powerpc-ieee1275/true.mod
+ [ true.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/true.mod
+ test -f /boot/grub/powerpc-ieee1275/udf.mod
+ basename /boot/grub/powerpc-ieee1275/udf.mod
+ [ udf.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/udf.mod
+ test -f /boot/grub/powerpc-ieee1275/ufs1.mod
+ basename /boot/grub/powerpc-ieee1275/ufs1.mod
+ [ ufs1.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/ufs1.mod
+ test -f /boot/grub/powerpc-ieee1275/ufs2.mod
+ basename /boot/grub/powerpc-ieee1275/ufs2.mod
+ [ ufs2.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/ufs2.mod
+ test -f /boot/grub/powerpc-ieee1275/video.mod
+ basename /boot/grub/powerpc-ieee1275/video.mod
+ [ video.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/video.mod
+ test -f /boot/grub/powerpc-ieee1275/video_fb.mod
+ basename /boot/grub/powerpc-ieee1275/video_fb.mod
+ [ video_fb.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/video_fb.mod
+ test -f /boot/grub/powerpc-ieee1275/videoinfo.mod
+ basename /boot/grub/powerpc-ieee1275/videoinfo.mod
+ [ videoinfo.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/videoinfo.mod
+ test -f /boot/grub/powerpc-ieee1275/videotest.mod
+ basename /boot/grub/powerpc-ieee1275/videotest.mod
+ [ videotest.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/videotest.mod
+ test -f /boot/grub/powerpc-ieee1275/xfs.mod
+ basename /boot/grub/powerpc-ieee1275/xfs.mod
+ [ xfs.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/xfs.mod
+ test -f /boot/grub/powerpc-ieee1275/xnu_uuid.mod
+ basename /boot/grub/powerpc-ieee1275/xnu_uuid.mod
+ [ xnu_uuid.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/xnu_uuid.mod
+ test -f /boot/grub/powerpc-ieee1275/xzio.mod
+ basename /boot/grub/powerpc-ieee1275/xzio.mod
+ [ xzio.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/xzio.mod
+ test -f /boot/grub/powerpc-ieee1275/zfs.mod
+ basename /boot/grub/powerpc-ieee1275/zfs.mod
+ [ zfs.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/zfs.mod
+ test -f /boot/grub/powerpc-ieee1275/zfscrypt.mod
+ basename /boot/grub/powerpc-ieee1275/zfscrypt.mod
+ [ zfscrypt.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/zfscrypt.mod
+ test -f /boot/grub/powerpc-ieee1275/zfsinfo.mod
+ basename /boot/grub/powerpc-ieee1275/zfsinfo.mod
+ [ zfsinfo.mod !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/zfsinfo.mod
+ test -f /boot/grub/powerpc-ieee1275/command.lst
+ basename /boot/grub/powerpc-ieee1275/command.lst
+ [ command.lst !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/command.lst
+ test -f /boot/grub/powerpc-ieee1275/crypto.lst
+ basename /boot/grub/powerpc-ieee1275/crypto.lst
+ [ crypto.lst !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/crypto.lst
+ test -f /boot/grub/powerpc-ieee1275/fs.lst
+ basename /boot/grub/powerpc-ieee1275/fs.lst
+ [ fs.lst !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/fs.lst
+ test -f /boot/grub/powerpc-ieee1275/moddep.lst
+ basename /boot/grub/powerpc-ieee1275/moddep.lst
+ [ moddep.lst !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/moddep.lst
+ test -f /boot/grub/powerpc-ieee1275/partmap.lst
+ basename /boot/grub/powerpc-ieee1275/partmap.lst
+ [ partmap.lst !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/partmap.lst
+ test -f /boot/grub/powerpc-ieee1275/parttool.lst
+ basename /boot/grub/powerpc-ieee1275/parttool.lst
+ [ parttool.lst !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/parttool.lst
+ test -f /boot/grub/powerpc-ieee1275/terminal.lst
+ basename /boot/grub/powerpc-ieee1275/terminal.lst
+ [ terminal.lst !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/terminal.lst
+ test -f /boot/grub/powerpc-ieee1275/video.lst
+ basename /boot/grub/powerpc-ieee1275/video.lst
+ [ video.lst !=3D menu.lst ]
+ rm -f /boot/grub/powerpc-ieee1275/video.lst
+ test -f /boot/grub/powerpc-ieee1275/*.img
+ test -f /boot/grub/powerpc-ieee1275/efiemu??.o
+ cp -f /usr/lib/grub/powerpc-ieee1275/adler32.mod /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/affs.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/afs.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/all_video.mod /boot/grub/powerpc-iee=
e1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/bfs.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/bitmap.mod /boot/grub/powerpc-ieee12=
75
+ cp -f /usr/lib/grub/powerpc-ieee1275/bitmap_scale.mod /boot/grub/powerpc-=
ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/blocklist.mod /boot/grub/powerpc-iee=
e1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/boot.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/btrfs.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/bufio.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/cat.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/cmostest.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/cmp.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/configfile.mod /boot/grub/powerpc-ie=
ee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/cpio.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/cpio_be.mod /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/crc64.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/crypto.mod /boot/grub/powerpc-ieee12=
75
+ cp -f /usr/lib/grub/powerpc-ieee1275/cryptodisk.mod /boot/grub/powerpc-ie=
ee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/date.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/datehook.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/datetime.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/diskfilter.mod /boot/grub/powerpc-ie=
ee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/dm_nv.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/echo.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/elf.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/example_functional_test.mod /boot/gr=
ub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/exfat.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/ext2.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/fat.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/font.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/fshelp.mod /boot/grub/powerpc-ieee12=
75
+ cp -f /usr/lib/grub/powerpc-ieee1275/functional_test.mod /boot/grub/power=
pc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_arcfour.mod /boot/grub/powerpc-=
ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_blowfish.mod /boot/grub/powerpc=
-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_camellia.mod /boot/grub/powerpc=
-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_cast5.mod /boot/grub/powerpc-ie=
ee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_crc.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_des.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_md4.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_md5.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_rfc2268.mod /boot/grub/powerpc-=
ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_rijndael.mod /boot/grub/powerpc=
-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_rmd160.mod /boot/grub/powerpc-i=
eee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_seed.mod /boot/grub/powerpc-iee=
e1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_serpent.mod /boot/grub/powerpc-=
ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_sha1.mod /boot/grub/powerpc-iee=
e1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_sha256.mod /boot/grub/powerpc-i=
eee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_sha512.mod /boot/grub/powerpc-i=
eee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_tiger.mod /boot/grub/powerpc-ie=
ee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_twofish.mod /boot/grub/powerpc-=
ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gcry_whirlpool.mod /boot/grub/powerp=
c-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/geli.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gettext.mod /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gfxmenu.mod /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gfxterm.mod /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gptsync.mod /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/gzio.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/halt.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/hashsum.mod /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/hello.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/help.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/hexdump.mod /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/hfs.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/hfsplus.mod /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/http.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/ieee1275_fb.mod /boot/grub/powerpc-i=
eee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/iso9660.mod /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/jfs.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/jpeg.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/keylayouts.mod /boot/grub/powerpc-ie=
ee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/keystatus.mod /boot/grub/powerpc-iee=
e1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/ldm.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/linux.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/loadenv.mod /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/loopback.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/ls.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/lsmmap.mod /boot/grub/powerpc-ieee12=
75
+ cp -f /usr/lib/grub/powerpc-ieee1275/luks.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/lvm.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/lzopio.mod /boot/grub/powerpc-ieee12=
75
+ cp -f /usr/lib/grub/powerpc-ieee1275/mdraid09.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/mdraid1x.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/memdisk.mod /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/memrw.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/minicmd.mod /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/minix.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/minix2.mod /boot/grub/powerpc-ieee12=
75
+ cp -f /usr/lib/grub/powerpc-ieee1275/minix3.mod /boot/grub/powerpc-ieee12=
75
+ cp -f /usr/lib/grub/powerpc-ieee1275/msdospart.mod /boot/grub/powerpc-iee=
e1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/net.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/newc.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/nilfs2.mod /boot/grub/powerpc-ieee12=
75
+ cp -f /usr/lib/grub/powerpc-ieee1275/normal.mod /boot/grub/powerpc-ieee12=
75
+ cp -f /usr/lib/grub/powerpc-ieee1275/ntfs.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/ntfscomp.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/odc.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/ofnet.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/part_acorn.mod /boot/grub/powerpc-ie=
ee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/part_amiga.mod /boot/grub/powerpc-ie=
ee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/part_apple.mod /boot/grub/powerpc-ie=
ee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/part_bsd.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/part_dvh.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/part_gpt.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/part_msdos.mod /boot/grub/powerpc-ie=
ee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/part_plan.mod /boot/grub/powerpc-iee=
e1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/part_sun.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/part_sunpc.mod /boot/grub/powerpc-ie=
ee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/parttool.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/password.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/password_pbkdf2.mod /boot/grub/power=
pc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/pbkdf2.mod /boot/grub/powerpc-ieee12=
75
+ cp -f /usr/lib/grub/powerpc-ieee1275/png.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/priority_queue.mod /boot/grub/powerp=
c-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/probe.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/raid5rec.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/raid6rec.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/read.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/reboot.mod /boot/grub/powerpc-ieee12=
75
+ cp -f /usr/lib/grub/powerpc-ieee1275/regexp.mod /boot/grub/powerpc-ieee12=
75
+ cp -f /usr/lib/grub/powerpc-ieee1275/reiserfs.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/relocator.mod /boot/grub/powerpc-iee=
e1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/romfs.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/scsi.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/search.mod /boot/grub/powerpc-ieee12=
75
+ cp -f /usr/lib/grub/powerpc-ieee1275/search_fs_file.mod /boot/grub/powerp=
c-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/search_fs_uuid.mod /boot/grub/powerp=
c-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/search_label.mod /boot/grub/powerpc-=
ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/serial.mod /boot/grub/powerpc-ieee12=
75
+ cp -f /usr/lib/grub/powerpc-ieee1275/setjmp.mod /boot/grub/powerpc-ieee12=
75
+ cp -f /usr/lib/grub/powerpc-ieee1275/sfs.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/sleep.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/squash4.mod /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/suspend.mod /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/tar.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/terminal.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/test.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/test_blockarg.mod /boot/grub/powerpc=
-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/testload.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/tftp.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/tga.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/time.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/trig.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/true.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/udf.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/ufs1.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/ufs2.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/video.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/video_fb.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/videoinfo.mod /boot/grub/powerpc-iee=
e1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/videotest.mod /boot/grub/powerpc-iee=
e1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/xfs.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/xnu_uuid.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/xzio.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/zfs.mod /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/zfscrypt.mod /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/zfsinfo.mod /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/command.lst /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/crypto.lst /boot/grub/powerpc-ieee12=
75
+ cp -f /usr/lib/grub/powerpc-ieee1275/fs.lst /boot/grub/powerpc-ieee1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/moddep.lst /boot/grub/powerpc-ieee12=
75
+ cp -f /usr/lib/grub/powerpc-ieee1275/partmap.lst /boot/grub/powerpc-ieee1=
275
+ cp -f /usr/lib/grub/powerpc-ieee1275/parttool.lst /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/terminal.lst /boot/grub/powerpc-ieee=
1275
+ cp -f /usr/lib/grub/powerpc-ieee1275/video.lst /boot/grub/powerpc-ieee1275
+ [ powerpc-ieee1275 =3D i386-pc ]
+ [ powerpc-ieee1275 =3D sparc64-ieee1275 ]
+ mkdir -p /boot/grub/locale/
+ test -f /usr/share/locale/af/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/am/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ang/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ar/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ara/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/as/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ast/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/az/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/az_IR/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/bal/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/be/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/be@latin/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/bg/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/bn/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/bn_IN/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/br/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/bs/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/byn/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ca/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ca@valencia/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/crh/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/cs/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/csb/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/cy/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/da/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/de/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/de_AT/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/dz/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/el/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/en/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/en@boldquot/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/en@quot/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/en@shaw/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/en_AU/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/en_CA/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/en_GB/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/en_NZ/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/en_US/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/eo/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/es/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/et/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/et_EE/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/eu/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/fa/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/fi/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/fo/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/fr/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/fur/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ga/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/gez/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/gl/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/gu/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/haw/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/he/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/hi/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/hr/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/hu/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/hy/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ia/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/id/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/io/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/is/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/it/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ja/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ka/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/kk/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/km/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/kn/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ko/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/kok/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ku/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ky/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/lg/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/li/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/locale.alias/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/lt/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/lv/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/mai/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/mg/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/mi/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/mk/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ml/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/mn/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/mr/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ms/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/mt/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/my/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/nb/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/nds/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ne/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/nl/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/nn/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/no/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/nso/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/oc/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/or/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/pa/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/pl/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ps/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/pt/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/pt_BR/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/qu/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ro/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ru/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/rw/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/si/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/sk/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/sl/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/so/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/sq/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/sr/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/sr@ije/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/sr@latin/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/sv/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/sw/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ta/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/te/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/th/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ti/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/tig/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/tk/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/tl/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/tr/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/tt/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ug/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/uk/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ur/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/urd/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/uz/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/uz@cyrillic/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/ve/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/vi/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/wa/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/wal/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/wo/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/xh/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/yi/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/zh_CN/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/zh_HK/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/zh_TW/LC_MESSAGES/grub.mo
+ test -f /usr/share/locale/zu/LC_MESSAGES/grub.mo
+ test -d /usr/share/grub/themes/starfield
+ mkdir -p /boot/grub/themes/starfield
+ cp /usr/share/grub/themes/starfield/COPYING.CC-BY-SA-3.0 /usr/share/grub/=
themes/starfield/README /usr/share/grub/themes/starfield/blob_w.png /usr/sh=
are/grub/themes/starfield/boot_menu_c.png /usr/share/grub/themes/starfield/=
boot_menu_e.png /usr/share/grub/themes/starfield/boot_menu_n.png /usr/share=
/grub/themes/starfield/boot_menu_ne.png /usr/share/grub/themes/starfield/bo=
ot_menu_nw.png /usr/share/grub/themes/starfield/boot_menu_s.png /usr/share/=
grub/themes/starfield/boot_menu_se.png /usr/share/grub/themes/starfield/boo=
t_menu_sw.png /usr/share/grub/themes/starfield/boot_menu_w.png /usr/share/g=
rub/themes/starfield/dejavu.pf2 /usr/share/grub/themes/starfield/slider_c.p=
ng /usr/share/grub/themes/starfield/slider_n.png /usr/share/grub/themes/sta=
rfield/slider_s.png /usr/share/grub/themes/starfield/starfield.png /usr/sha=
re/grub/themes/starfield/terminal_box_c.png /usr/share/grub/themes/starfiel=
d/terminal_box_e.png /usr/share/grub/themes/starfield/terminal_box_n.png /u=
sr/share/grub/themes/starfield/terminal_box_ne.png /usr/share/grub/themes/s=
tarfield/terminal_box_nw.png /usr/share/grub/themes/starfield/terminal_box_=
s.png /usr/share/grub/themes/starfield/terminal_box_se.png /usr/share/grub/=
themes/starfield/terminal_box_sw.png /usr/share/grub/themes/starfield/termi=
nal_box_w.png /usr/share/grub/themes/starfield/theme.txt /boot/grub/themes/=
starfield
+ test -f /usr/share/grub/unicode.pf2
+ mkdir -p /boot/grub/fonts
+ cp /usr/share/grub/unicode.pf2 /boot/grub/fonts
+ is_path_readable_by_grub /boot/grub/powerpc-ieee1275
+ path=3D/boot/grub/powerpc-ieee1275
+ test -e /boot/grub/powerpc-ieee1275
+ :
+ /usr/sbin/grub-probe -t fs /boot/grub/powerpc-ieee1275
+ :
+ /usr/sbin/grub-probe -t abstraction /boot/grub/powerpc-ieee1275
/usr/sbin/grub-probe: error: Couldn't find physical volume `(null)'. Check =
your device.map.
+ abstractions=3D
+ return 1
+ echo /boot/grub not readable
/boot/grub not readable
+ exit 1
+ /usr/sbin/grub-probe --device-map=3D --target=3Ddevice /boot/grub
+ grub_device=3D/dev/md0
+ test -f /boot/grub/grubenv
+ echo /dev/md0
+ xargs /usr/sbin/grub-probe --device-map=3D --target=3Dfs --device
+ fs_module=3Dext2
+ test xext2 =3D x
+ partmap_module=3D
+ echo /dev/md0
+ xargs /usr/sbin/grub-probe --device-map=3D --target=3Dpartmap --device
+ echo /dev/md0
+ xargs /usr/sbin/grub-probe --device-map=3D --target=3Dabstraction --device
/usr/sbin/grub-probe: error: Couldn't find physical volume `(null)'. Check =
your device.map.
+ devabstraction_module=3D
+ [ x =3D xata ]
+ [ x =3D xnative ]
+ modules=3D=20
+ modules=3D  ext2 =20
+ /usr/bin/grub-mkrelpath /boot/grub
+ relative_grubdir=3D/grub
+ [ x/grub =3D x ]
+ prefix_drive=3D
+ config_opt=3D
+ rm -f /boot/grub/powerpc-ieee1275/load.cfg
+ [ x !=3D x ]
+ [ x =3D x ]
+ [ x/dev/sda1 !=3D x ]
+ echo /dev/sda1
+ grep -qx (.*)
+ /usr/sbin/grub-probe --device-map=3D --target=3Ddrive --device /dev/sda1
+ install_drive=3D(hostdisk//dev/sda,msdos1)
+ echo (hostdisk//dev/sda,msdos1)
+ sed -e s/^(\(\([^,\\]\|\\\\\|\\,\)*\)\(\(,[a-zA-Z0-9]*\)*\))$/\1/
+ install_drive=3Dhostdisk//dev/sda
+ echo /dev/md0
+ xargs /usr/sbin/grub-probe --device-map=3D --target=3Ddrive --device
+ grub_drive=3D(mduuid/88d43dc82888fece34c1486f49caa398)
+ echo (mduuid/88d43dc82888fece34c1486f49caa398)
+ sed -e s/^(\(\([^,\\]\|\\\\\|\\,\)*\)\(\(,[a-zA-Z0-9]*\)*\))$/\3/
+ grub_partition=3D
+ echo (mduuid/88d43dc82888fece34c1486f49caa398)
+ sed -e s/^(\(\([^,\\]\|\\\\\|\\,\)*\)\(\(,[a-zA-Z0-9]*\)*\))$/\1/
+ grub_drive=3Dmduuid/88d43dc82888fece34c1486f49caa398
+ [ x !=3D x ]
+ [ xmduuid/88d43dc82888fece34c1486f49caa398 !=3D xhostdisk//dev/sda ]
+ uuid=3D
+ [ x !=3D xy ]
+ echo /dev/md0
+ xargs /usr/sbin/grub-probe --device-map=3D --target=3Dfs_uuid --device
+ uuid=3D0b0e82ba-12c4-4c96-b9db-deb31d84254c
+ [ x !=3D x ]
+ [ xieee1275 =3D xpc ]
+ [ xieee1275 =3D xefi ]
+ [ xieee1275 =3D xieee1275 ]
+ echo /dev/md0
+ xargs /usr/sbin/grub-probe --device-map=3D --target=3Dieee1275_hints --de=
vice
+ hints=3Dmduuid/88d43dc82888fece34c1486f49caa398=20
+ [ x0b0e82ba-12c4-4c96-b9db-deb31d84254c !=3D x ]
+ echo search.fs_uuid 0b0e82ba-12c4-4c96-b9db-deb31d84254c root mduuid/88d4=
3dc82888fece34c1486f49caa398 =20
+ search_module=3Dsearch_fs_uuid
+ echo set prefix=3D($root)/grub
+ config_opt=3D-c /boot/grub/powerpc-ieee1275/load.cfg=20
+ modules=3D  ext2   search_fs_uuid
+ mkimage_target=3Dpowerpc-ieee1275
+ imgext=3Delf
+ /usr/bin/grub-mkimage -c /boot/grub/powerpc-ieee1275/load.cfg -d /usr/lib=
/grub/powerpc-ieee1275 -O powerpc-ieee1275 --output=3D/boot/grub/powerpc-ie=
ee1275/core.elf --prefix=3D/grub ext2 search_fs_uuid
+ [ powerpc-ieee1275 =3D mipsel-loongson ]
+ [ powerpc-ieee1275 =3D i386-ieee1275 ]
+ [ powerpc-ieee1275 =3D powerpc-ieee1275 ]
+ cp /boot/grub/powerpc-ieee1275/core.elf /boot/grub/grub
+ [ powerpc-ieee1275 =3D i386-pc ]
+ [ powerpc-ieee1275 =3D sparc64-ieee1275 ]
+ [ powerpc-ieee1275 =3D i386-ieee1275 ]
+ [ powerpc-ieee1275 =3D powerpc-ieee1275 ]
+ [ xyes =3D xyes ]
+ which ofpathname
+ ofpathname=3D/usr/sbin/ofpathname
+ which nvsetenv
+ nvsetenv=3D/sbin/nvsetenv
+ set /usr/sbin/ofpathname dummy
+ test -f /usr/sbin/ofpathname
+ :
+ set /sbin/nvsetenv dummy
+ test -f /sbin/nvsetenv
+ :
+ echo /dev/sda1
+ sed -e s/\/dev\/// -e s/[0-9]\+//
+ dev=3Dsda
+ echo /dev/sda1
+ sed -e s/.*[^0-9]\([0-9]\+\)$/\1/
+ partno=3D1
+ /usr/sbin/ofpathname sda
+ ofpath=3D/pci@80000002000000a/pci1014,0339@0/sas/disk@0
+ /usr/bin/grub-mkrelpath /boot/grub/powerpc-ieee1275/core.elf
+ sed s,/,\\,g
+ boot_device=3D/pci@80000002000000a/pci1014,0339@0/sas/disk@0:1,\grub\powe=
rpc-ieee1275\core.elf
+ [ powerpc-ieee1275 =3D powerpc-ieee1275 ]
+ [ -n /dev/sda1 ]
+ /usr/sbin/grub-probe -m  -d /dev/sda1 -t msdos_parttype
+ [ 41 !=3D 41 ]
+ file -s /dev/sda1 -b
+ awk { print $1 }
+ [ ELF =3D ELF ]
+ boot_device=3D/pci@80000002000000a/pci1014,0339@0/sas/disk@0
+ dd if=3D/boot/grub/powerpc-ieee1275/core.elf of=3D/dev/sda1 status=3Dnoxf=
er
187+1 records in
187+1 records out
+ /sbin/nvsetenv boot-device /pci@80000002000000a/pci1014,0339@0/sas/disk@0
+ gettext Installation finished. No error reported.
Installation finished. No error reported.+ echo

+ exit 0

So for some reason, it left out msdos partitin support, most likely
because it still doesn't clue in to the fact that md/0 and md/1 are on
sd[abc]1 and sd[abc]2 respectively.

/usr/sbin/grub-probe --device-map=3D --target=3Dabstraction --device /dev/m=
d0
still fails.

But it does seem able to find the filesystem of md/0 and md/1 now.

--=20
Len Sorensen

