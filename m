Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Y4SZ4-0006Df-5K
	for mharc-grub-devel@gnu.org; Fri, 26 Dec 2014 05:56:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60817)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1Y4SZ2-0006DW-HK
	for grub-devel@gnu.org; Fri, 26 Dec 2014 05:56:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1Y4SYz-0005OP-CH
	for grub-devel@gnu.org; Fri, 26 Dec 2014 05:56:12 -0500
Received: from mail.gw90.de ([2a01:4f8:100:7463::3]:43673)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1Y4SYz-0005OL-5S
	for grub-devel@gnu.org; Fri, 26 Dec 2014 05:56:09 -0500
Received: from [37.120.60.217] (helo=mattotaupa)
	by mail.gw90.de with esmtpsa (TLS1.2:RSA_AES_128_CBC_SHA1:128)
	(Exim 4.80) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1Y4S3a-0003j1-IQ
	for grub-devel@gnu.org; Fri, 26 Dec 2014 10:23:42 +0000
Message-ID: <1419589404.4038.1.camel@users.sourceforge.net>
Subject: Building GRUB fails with `In function `do_setkey' undefined
	reference to `fips_mode'`
From: Paul Menzel <paulepanter@users.sourceforge.net>
To: grub-devel@gnu.org
Date: Fri, 26 Dec 2014 11:23:24 +0100
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-Uy72N6VfO4MZyAISnhQX"
X-Mailer: Evolution 3.12.9-1 
Mime-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a01:4f8:100:7463::3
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
X-List-Received-Date: Fri, 26 Dec 2014 10:56:13 -0000


--=-Uy72N6VfO4MZyAISnhQX
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Dear GRUB folks,


with latest master

        $ git describe
        grub-2.02-beta2-137-gbac5d1a

building GRUB as a coreboot payload fails on Debian Sid/unstable.

        $ make clean
        $ ./configure --with-platform=3Dcoreboot
        $ make
        [=E2=80=A6]
        mv -f .deps-util/grub_fstest-grub_fstest_init.Tpo .deps-util/grub_f=
stest-grub_fstest_init.Po
        gcc -Wall -W -Wshadow -Wpointer-arith -Wundef -Wchar-subscripts -Wc=
omment -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -W
        float-equal -Wformat-extra-args -Wformat-security -Wformat-y2k -Wim=
plicit -Wimplicit-function-declaration -Wimplicit-int -Wmain -Wmissing-br
        aces -Wmissing-format-attribute -Wmultichar -Wparentheses -Wreturn-=
type -Wsequence-point -Wshadow -Wsign-compare -Wswitch -Wtrigraphs -Wunkn
        own-pragmas -Wunused -Wunused-function -Wunused-label -Wunused-para=
meter -Wunused-value  -Wunused-variable -Wwrite-strings -Wnested-externs
        -Wstrict-prototypes -Wcast-align  -Wextra -Wattributes -Wendif-labe=
ls -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wmissing-field-initia
        lizers -Wnonnull -Woverflow -Wvla -Wpointer-to-int-cast -Wstrict-al=
iasing -Wvariadic-macros -Wvolatile-register-var -Wpointer-sign -Wmissing
        -include-dirs -Wmissing-prototypes -Wmissing-declarations -Wformat=
=3D2 -Werror -Wno-undef -Wno-sign-compare -Wno-unused -Wno-unused-parameter
        -Wno-redundant-decls -Wno-unreachable-code -Wno-conversion       -o=
 grub-fstest util/grub_fstest-grub-fstest.o grub-core/kern/emu/grub_fstes
        t-hostfs.o grub-core/disk/grub_fstest-host.o grub-core/osdep/grub_f=
stest-init.o grub_fstest-grub_fstest_init.o libgrubmods.a libgrubgcry.a l
        ibgrubkern.a grub-core/gnulib/libgnu.a
        libgrubgcry.a(libgrubgcry_a-rijndael.o): In function `do_setkey':
        rijndael.c:(.text+0x51): undefined reference to `fips_mode'
        libgrubgcry.a(libgrubgcry_a-des.o): In function `des_setkey':
        des.c:(.text+0x542): undefined reference to `fips_mode'
        libgrubgcry.a(libgrubgcry_a-des.o): In function `tripledes_set3keys=
':
        des.c:(.text+0x1410): undefined reference to `fips_mode'
        collect2: error: ld returned 1 exit status
        Makefile:4962: recipe for target 'grub-fstest' failed
        make[2]: *** [grub-fstest] Error 1
        make[2]: Leaving directory '/home/paul/src/grub'
        Makefile:11522: recipe for target 'all-recursive' failed
        make[1]: *** [all-recursive] Error 1
        make[1]: Leaving directory '/home/paul/src/grub'
        Makefile:3936: recipe for target 'all' failed
        make: *** [all] Error 2


Thanks,

Paul



--=-Uy72N6VfO4MZyAISnhQX
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iEYEABECAAYFAlSdNykACgkQPX1aK2wOHVj9lgCfX20OHZCLM0QPl9QJyXRkYOg/
07cAnjQ13LgLoWmkOzga0VhrfYpbv9Ep
=zsYr
-----END PGP SIGNATURE-----

--=-Uy72N6VfO4MZyAISnhQX--


