Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WDihA-0002Uy-UI
	for mharc-grub-devel@gnu.org; Wed, 12 Feb 2014 17:54:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34181)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1WDih1-0002TL-6c
	for grub-devel@gnu.org; Wed, 12 Feb 2014 17:54:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1WDigt-0008Lu-SO
	for grub-devel@gnu.org; Wed, 12 Feb 2014 17:54:11 -0500
Received: from mail.gw90.de ([188.40.100.199]:55856)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1WDigt-0008Lp-M5
	for grub-devel@gnu.org; Wed, 12 Feb 2014 17:54:03 -0500
Received: from cable-86-56-105-116.cust.telecolumbus.net ([86.56.105.116]
	helo=[192.168.1.18])
	by mail.gw90.de with esmtpsa (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:128)
	(Exim 4.80) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1WDigu-0005hK-C1
	for grub-devel@gnu.org; Wed, 12 Feb 2014 22:54:04 +0000
Message-ID: <1392245636.4489.184.camel@mattotaupa>
Subject: Passing two arguments to `terminal_*` both fail to load if the
	first one fails
From: Paul Menzel <paulepanter@users.sourceforge.net>
To: grub-devel@gnu.org
Date: Wed, 12 Feb 2014 23:53:56 +0100
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-ii5LI4yC25mXE2YsnTdJ"
X-Mailer: Evolution 3.4.4-4+b1 
Mime-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 188.40.100.199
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
X-List-Received-Date: Wed, 12 Feb 2014 22:54:18 -0000


--=-ii5LI4yC25mXE2YsnTdJ
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Dear GRUB folks,


using coreboot with GRUB 2 as payload built with `make default_payload`
and putting `grub.cfg` into CBFS containg the lines below

        [=E2=80=A6]
        serial --unit=3D0 --speed=3D115200
        terminal_input console serial
        terminal_output console serial
        [=E2=80=A6]

I do not get any serial output from GRUB. Using

        terminal_output serial

serial works.

Can it be that `console` is not available in my GRUB and that results in
`serial` being lost? Is that by design?


Thanks,

Paul

--=-ii5LI4yC25mXE2YsnTdJ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iEYEABECAAYFAlL7+4QACgkQPX1aK2wOHVhX1QCffaD8kr1Jt8k7W5t5gm6d+yWs
BGgAn0ullTwSuGSrx9emLRkSeZqbMl8R
=L+OH
-----END PGP SIGNATURE-----

--=-ii5LI4yC25mXE2YsnTdJ--


