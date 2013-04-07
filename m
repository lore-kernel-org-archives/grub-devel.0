Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UOgq9-0001wX-Fp
	for mharc-grub-devel@gnu.org; Sun, 07 Apr 2013 00:04:25 -0400
Received: from eggs.gnu.org ([208.118.235.92]:54055)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1UOgq5-0001wN-Cb
	for grub-devel@gnu.org; Sun, 07 Apr 2013 00:04:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1UOgpz-0003qB-Bk
	for grub-devel@gnu.org; Sun, 07 Apr 2013 00:04:21 -0400
Received: from che.mayfirst.org ([209.234.253.108]:57831)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1UOgpz-0003nP-8V
	for grub-devel@gnu.org; Sun, 07 Apr 2013 00:04:15 -0400
Received: from fifthhorseman.net (lair.fifthhorseman.net [108.58.6.98])
	by che.mayfirst.org (Postfix) with ESMTPSA id E9922F979
	for <grub-devel@gnu.org>; Sun,  7 Apr 2013 00:04:11 -0400 (EDT)
Received: by fifthhorseman.net (Postfix, from userid 1000)
	id D9B782037D; Sun,  7 Apr 2013 00:04:11 -0400 (EDT)
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
To: Grub 2 Development List <grub-devel@gnu.org>
Subject: autogen.sh from bzr failed : configure.ac:382: error: expected source
	file, required through AC_LIBSOURCES, not found
User-Agent: Notmuch/0.15.2 (http://notmuchmail.org) Emacs/23.4.1
	(x86_64-pc-linux-gnu)
Date: Sun, 07 Apr 2013 00:04:08 -0400
Message-ID: <87vc7zuguf.fsf@alice.fifthhorseman.net>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha512; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 209.234.253.108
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
X-List-Received-Date: Sun, 07 Apr 2013 04:04:24 -0000

--=-=-=
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

hi grub folk--

I'm trying to build grub from the current bzr head on a powerpc64 debian
unstable system.  I'm afraid i'm getting stuck right at the beginning,
as i try to autogen:

0 dkg@reason:~/src/grub/grub$ ./autogen.sh=20
Importing unicode...
Importing libgcrypt...
Creating Makefile.tpl...
Running autogen...
Saving timestamps...
Running autoreconf...
autoreconf: Entering directory `.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal -I m4
missing file grub-core/gnulib/getopt1.c
configure.ac:382: error: expected source file, required through AC_LIBSOURC=
ES, not found
m4/gnulib-comp.m4:100: gl_INIT is expanded from...
configure.ac:382: the top level
autom4te: /usr/bin/m4 failed with exit status: 1
aclocal: /usr/bin/autom4te failed with exit status: 1
autoreconf: aclocal failed with exit status: 1
1 dkg@reason:~/src/grub/grub$=20

I don't know what this error means; i've got gnulib and the various
auto* packages installed:

0 dkg@reason:~/src/grub/grub$ dpkg -l 'auto*' gnulib
Desired=3DUnknown/Install/Remove/Purge/Hold
| Status=3DNot/Inst/Conf-files/Unpacked/halF-conf/Half-inst/trig-aWait/Trig=
-pend
|/ Err?=3D(none)/Reinst-required (Status,Err: uppercase=3Dbad)
||/ Name           Version      Architecture Description
+++-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D-=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D-=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
ii  autoconf       2.69-1       all          automatic configure script bui=
lde
un  autoconf-archi <none>                    (no description available)
un  autoconf-doc   <none>                    (no description available)
un  autoconf2.13   <none>                    (no description available)
un  autofs         <none>                    (no description available)
ii  autogen        1:5.17.2-1   powerpc      automated text file generator
ii  automake       1:1.12.6-2   all          Tool for generating GNU Standa=
rds
un  automake1.10-d <none>                    (no description available)
un  automake1.12   <none>                    (no description available)
un  automake1.5    <none>                    (no description available)
un  automake1.6    <none>                    (no description available)
un  automake1.9    <none>                    (no description available)
un  automaken      <none>                    (no description available)
ii  autopoint      0.18.1.1-10  all          The autopoint program from GNU=
 ge
ii  autotools-dev  20120608.1   all          Update infrastructure for conf=
ig.
ii  gnulib         20120404+sta all          GNU Portability Library
0 dkg@reason:~/src/grub/grub$=20

i've also tried it with automake 1:1.11.6-1 and autogen 1:5.12-0.1, and
i get the same error messages when doing ./autogen.sh from a clean copy.

what am i missing?

     --dkg

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)

iQJ8BAEBCgBmBQJRYPA4XxSAAAAAAC4AKGlzc3Vlci1mcHJAbm90YXRpb25zLm9w
ZW5wZ3AuZmlmdGhob3JzZW1hbi5uZXRFQjk2OTEyODdBN0FEREUzNzU3RDkxMUVB
NTI0MDFCMTFCRkRGQTVDAAoJEKUkAbEb/fpcWM4P/206/a3GIuDiRVITEM9YQrY9
d+sMiB8lEZL33mOlnUAJKc+sh1u2D4j1Z3lDGfs1B9N0bPpyHCb5XkVDxrA3RdEL
KBrcvOImMsLo39zEWybHj9NLBme3RWu0+gRSxnMfagiS7Iq1oB5kklUYCQhyKYGb
2cA6MyJOg4ydROXq0//uUzhmD/9zFgohOWZKG7aVizXKKFOJgBrSmwGzgSt1K5gy
QWLeKON0Uox/WPIO6FzJLZQQ/InmRkiM0V5y3QYuf34SDwxIXuxPd75Fik+MFWlg
19+O3RDF5STsIXH07JMdGmyf2RO2Z3ZIfxvwRSo897B1ZeOF+eLSkfJyOz+CxMil
J60yLsaBvfihy53ss4jmtTsMnim93rC4PCEHYfNdO9EizvYEU6DeW4FCqbUSWZR9
LBvFvyytdQS7l/h2hyZ1f4OEepA1Qy/Yna25oh53YQjT5GEF41PVz55XrD90eEsr
t8a9hh/ri4y0SSqN5W6lPrD75GqSvZzuo3LaQ/RLfG8KZbhqp88a8OQbaYwF2bl5
W4xQCiy/USkNjtgVKrjC2uCgZGm2dVIULLEuOmrU+Je8W7Eef3DYnZmR0jecojs7
lLbtL6LSrrYFefvDMS3ttM1j8n9YxXPpZUVAKpeTBOw6jKtRyAvQWvYJLX8ceHiH
p9bQIcoes5UW+D7ldhX+
=7iPj
-----END PGP SIGNATURE-----
--=-=-=--

