Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VS1dx-0007Am-D9
	for mharc-grub-devel@gnu.org; Fri, 04 Oct 2013 05:25:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33381)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1VS1do-0007A4-BA
	for grub-devel@gnu.org; Fri, 04 Oct 2013 05:25:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1VS1dh-0005os-0R
	for grub-devel@gnu.org; Fri, 04 Oct 2013 05:25:44 -0400
Received: from mail.gw90.de ([188.40.100.199]:55476)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1VS1dg-0005oJ-MA
	for grub-devel@gnu.org; Fri, 04 Oct 2013 05:25:36 -0400
Received: from cable-86-56-58-104.cust.telecolumbus.net ([86.56.58.104]
	helo=[192.168.1.14])
	by mail.gw90.de with esmtpsa (TLS1.0:DHE_RSA_CAMELLIA_256_CBC_SHA1:256)
	(Exim 4.80) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1VS1db-0001Lc-0t
	for grub-devel@gnu.org; Fri, 04 Oct 2013 09:25:31 +0000
Message-ID: <1380878718.4652.2.camel@mattotaupa>
Subject: Re: trouble (very slow reads -- disk or controller resets?) with
	Marvell 88SE92xx PCIe card
From: Paul Menzel <paulepanter@users.sourceforge.net>
To: grub-devel@gnu.org
Date: Fri, 04 Oct 2013 11:25:18 +0200
In-Reply-To: <524E3AAA.501@fifthhorseman.net>
References: <524E3AAA.501@fifthhorseman.net>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-MrQKHpjscbED18fun9CC"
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
X-List-Received-Date: Fri, 04 Oct 2013 09:25:52 -0000


--=-MrQKHpjscbED18fun9CC
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Dear Daniel,


Am Donnerstag, den 03.10.2013, 23:48 -0400 schrieb Daniel Kahn Gillmor:

[=E2=80=A6]

> Is this something i can debug better somehow?

you could use a serial console for debugging and increase the debugging
level.

Additionally you should GRUB built from the Bazaar repository to find
out if it has been fixed already. GRUB 2.00 is over a year old and a lot
has happened upstream.

[=E2=80=A6]


Thanks,

Paul

--=-MrQKHpjscbED18fun9CC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)

iEYEABECAAYFAlJOiX4ACgkQPX1aK2wOHVjDxgCfZOSILNYVfPlQ8JDh5YlNkRfs
CoUAn0lsCNLKguGnKNpA47M3bGKDz/kI
=x+VA
-----END PGP SIGNATURE-----

--=-MrQKHpjscbED18fun9CC--


