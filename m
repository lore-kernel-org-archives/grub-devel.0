Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LpU0V-0003Ke-Ql
	for mharc-grub-devel@gnu.org; Thu, 02 Apr 2009 16:59:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LpU0T-0003HV-LO
	for grub-devel@gnu.org; Thu, 02 Apr 2009 16:59:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LpU0O-00037y-J6
	for grub-devel@gnu.org; Thu, 02 Apr 2009 16:59:25 -0400
Received: from [199.232.76.173] (port=54427 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LpU0O-00037U-Bb
	for grub-devel@gnu.org; Thu, 02 Apr 2009 16:59:20 -0400
Received: from flatline.sindominio.net ([82.144.4.26]:47096)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1LpU0N-0002O6-QS
	for grub-devel@gnu.org; Thu, 02 Apr 2009 16:59:20 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 786F1A1E2A21
	for <grub-devel@gnu.org>; Thu,  2 Apr 2009 22:59:17 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id I9ZHVJpVmn80 for <grub-devel@gnu.org>;
	Thu,  2 Apr 2009 22:59:17 +0200 (CEST)
Received: from nubol.oskuro.net (unknown [85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id DE34BA1B3F3C
	for <grub-devel@gnu.org>; Thu,  2 Apr 2009 22:59:16 +0200 (CEST)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 0F7693B007F; Thu,  2 Apr 2009 22:59:16 +0200 (CEST)
Date: Thu, 2 Apr 2009 22:59:15 +0200
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20090402205915.GA21691@nubol.oskuro.net>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="n8g4imXOkfNTN/H1"
Content-Disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: PowerPC build is broken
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
X-List-Received-Date: Thu, 02 Apr 2009 20:59:25 -0000


--n8g4imXOkfNTN/H1
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

I'm trying to build today's SVN version on PowerPC.


cat kernel_syms.lst def-linux.lst def-normal.lst def-suspend.lst def-reboot=
=2Elst def-halt.lst def-multiboot.lst def-memdisk.lst def-lsmmap.lst def-fs=
help.lst def-fat.lst def-ufs.lst def-ext2.lst def-ntfs.lst def-ntfscomp.lst=
 def-minix.lst def-hfs.lst def-jfs.lst def-iso9660.lst def-xfs.lst def-affs=
=2Elst def-sfs.lst def-hfsplus.lst def-reiserfs.lst def-cpio.lst def-tar.ls=
t def-udf.lst def-afs.lst def-amiga.lst def-apple.lst def-pc.lst def-sun.ls=
t def-acorn.lst def-gpt.lst def-raid.lst def-raid5rec.lst def-raid6rec.lst =
def-mdraid.lst def-dm_nv.lst def-lvm.lst def-scsi.lst def-minicmd.lst def-e=
xtcmd.lst def-hello.lst def-handler.lst def-ls.lst def-cmp.lst def-cat.lst =
def-echo.lst def-help.lst def-search.lst def-test.lst def-loopback.lst def-=
fs_uuid.lst def-configfile.lst def-terminfo.lst def-blocklist.lst def-hexdu=
mp.lst def-read.lst def-sleep.lst def-loadenv.lst def-crc.lst def-video.lst=
 def-videotest.lst def-bitmap.lst def-tga.lst def-jpeg.lst def-png.lst def-=
font.lst def-gfxterm.lst def-elf.lst def-gzio.lst def-bufio.lst /dev/null \
	  | mawk -f /tmp/buildd/grub2-1.96+20090402/genmoddep.awk und-linux.lst un=
d-normal.lst und-suspend.lst und-reboot.lst und-halt.lst und-multiboot.lst =
und-memdisk.lst und-lsmmap.lst und-fshelp.lst und-fat.lst und-ufs.lst und-e=
xt2.lst und-ntfs.lst und-ntfscomp.lst und-minix.lst und-hfs.lst und-jfs.lst=
 und-iso9660.lst und-xfs.lst und-affs.lst und-sfs.lst und-hfsplus.lst und-r=
eiserfs.lst und-cpio.lst und-tar.lst und-udf.lst und-afs.lst und-amiga.lst =
und-apple.lst und-pc.lst und-sun.lst und-acorn.lst und-gpt.lst und-raid.lst=
 und-raid5rec.lst und-raid6rec.lst und-mdraid.lst und-dm_nv.lst und-lvm.lst=
 und-scsi.lst und-minicmd.lst und-extcmd.lst und-hello.lst und-handler.lst =
und-ls.lst und-cmp.lst und-cat.lst und-echo.lst und-help.lst und-search.lst=
 und-test.lst und-loopback.lst und-fs_uuid.lst und-configfile.lst und-termi=
nfo.lst und-blocklist.lst und-hexdump.lst und-read.lst und-sleep.lst und-lo=
adenv.lst und-crc.lst und-video.lst und-videotest.lst und-bitmap.lst und-tg=
a.lst und-jpeg.lst und-png.lst und-font.lst und-gfxterm.lst und-elf.lst und=
-gzio.lst und-bufio.lst > moddep.lst \
	  || (rm -f moddep.lst; exit 1)
grub_register_command_prio in linux is not defined
make: *** [moddep.lst] Error 1


I've looked here and there, and can't figure out what's missing. Can anyone
help? I strongly suspect this was caused by Bean's huge patch on 2009-03-21,
versions up to 2009-03-14 did build.

I hope someone can lend a hand here!

Jordi
--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/

--n8g4imXOkfNTN/H1
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAknVJyMACgkQJYSUupF6Il6t7ACgwmRxE1X/0XRlEulpB7ZeFjG0
OuoAnRossuJj+UkTA16yQdrh1bWtAiM6
=cHgb
-----END PGP SIGNATURE-----

--n8g4imXOkfNTN/H1--


