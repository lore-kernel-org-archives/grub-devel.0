Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RK5LH-0003SR-OQ
	for mharc-grub-devel@gnu.org; Sat, 29 Oct 2011 05:36:43 -0400
Received: from eggs.gnu.org ([140.186.70.92]:46130)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dvdkhlng@gmx.de>) id 1RK5LF-0003SI-PQ
	for grub-devel@gnu.org; Sat, 29 Oct 2011 05:36:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dvdkhlng@gmx.de>) id 1RK5LE-0004df-FR
	for grub-devel@gnu.org; Sat, 29 Oct 2011 05:36:41 -0400
Received: from mailout-de.gmx.net ([213.165.64.22]:37498)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <dvdkhlng@gmx.de>) id 1RK5LE-0004dX-2L
	for grub-devel@gnu.org; Sat, 29 Oct 2011 05:36:40 -0400
Received: (qmail invoked by alias); 29 Oct 2011 09:36:37 -0000
Received: from f052069096.adsl.alicedsl.de (EHLO snail.gmx.de) [78.52.69.96]
	by mail.gmx.net (mp072) with SMTP; 29 Oct 2011 11:36:37 +0200
X-Authenticated: #4121607
X-Provags-ID: V01U2FsdGVkX19B7cpgCItBJRQva84/mFzYk8Tg6S+Ifsj7LrY1OL
	XJFS/UidyuaBV3
From: David Kuehling <dvdkhlng@gmx.de>
To: grub-devel@gnu.org 
Subject: [bug] Wrong machtype argument passed for fuloong-2f
Date: Sat, 29 Oct 2011 11:36:32 +0200
Message-ID: <87y5w4f8bj.fsf@snail.Pool>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/23.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
X-Y-GMX-Trusted: 0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 213.165.64.22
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
X-List-Received-Date: Sat, 29 Oct 2011 09:36:42 -0000

--=-=-=
Content-Transfer-Encoding: quoted-printable

hi,

according to my /proc/cmdline grub passes
machtype=3Dlemote-fuloong-2f-unknown as first argument to the linux
kernel.

This is determined in linux.c:

http://bzr.savannah.gnu.org/lh/grub/trunk/grub/annotate/head:/grub-core/loa=
der/mips/linux.c

however, Linux only understands lemote-fuloong-2f-box, according to:

http://git.linux-mips.org/?p=3Dlinux.git;a=3Dblob;f=3Darch/mips/loongson/co=
mmon/machtype.c;h=3D2efd5d9dee27192f8a0da79698eb79b5c6e9828c;hb=3Dlinux-3.0=
-stable

cheers,

David
=2D-=20
GnuPG public key: http://dvdkhlng.users.sourceforge.net/dk.gpg
Fingerprint: B17A DC95 D293 657B 4205  D016 7DEF 5323 C174 7D40

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iEYEARECAAYFAk6rySEACgkQfe9TI8F0fUDRwQCeLG8MdNGBF9WgODEFua7/5vBq
4mEAnjJgmKk6SdjHswp+USysnVKRXqMs
=xuOw
-----END PGP SIGNATURE-----
--=-=-=--

