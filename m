Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GrF4U-0003hz-35
	for mharc-grub-devel@gnu.org; Mon, 04 Dec 2006 09:45:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GrF4T-0003hi-37
	for grub-devel@gnu.org; Mon, 04 Dec 2006 09:45:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GrF4R-0003h5-AF
	for grub-devel@gnu.org; Mon, 04 Dec 2006 09:45:28 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GrF4R-0003h2-76
	for grub-devel@gnu.org; Mon, 04 Dec 2006 09:45:27 -0500
Received: from [62.65.128.28] (helo=schottelius.org)
	by monty-python.gnu.org with smtp (Exim 4.52) id 1GrF4Q-0007Rq-8U
	for grub-devel@gnu.org; Mon, 04 Dec 2006 09:45:26 -0500
Received: (qmail 8561 invoked by uid 1000); 4 Dec 2006 14:45:20 -0000
Date: Mon, 4 Dec 2006 15:45:20 +0100
From: Nico -telmich- Schottelius <nico-linux-grub@schottelius.org>
To: grub-devel@gnu.org
Message-ID: <20061204144520.GL3690@schottelius.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="/jkxxxtAhYIHVDuh"
Content-Disposition: inline
User-Agent: Mutt/1.5.13 (2006-08-11)
Subject: GRUB2 - testing report, hppa support?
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
X-List-Received-Date: Mon, 04 Dec 2006 14:45:29 -0000


--/jkxxxtAhYIHVDuh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello!

I am testing grub2 on Soerkis net4801 (x86, geode, serial only, booting
=66rom flash).

The documentation is pretty bad and grub-install is half broken
(will perhaps fix it, when I've time).

grub-setup's --help is confusing, it does not tell the user that
the images will be changed.=20

Serial console works at 38400 (others untested).

Though, reprinting the screen / drawing characters is pretty slow,
backspace does not work (using picocom).

You can find my log at
   http://home.schottelius.org/~nico/linux/debug/grub2/grub2-zwerg

Oh, btw, it's HIGHLY confusing that disks start at 0, partitions at
1. Could you please fix it and make it consequently? either hd1,1
or hd0,0, but not hd0,1 or hd1,0.

And I would be interested, whether there's some effort to port
grub2 to hppa? I don't like palo very much I must confess.

Sincerly

Nico

--=20
``...if there's one thing about Linux users, they're do-ers, not whiners.''
(A quotation of Andy Patrizio I completely agree with)

--/jkxxxtAhYIHVDuh
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.5 (GNU/Linux)

iD8DBQFFdDSAuL75KpiFGIwRAsipAJ9v+I/YA9dVqfX06iQyFq6OiBoonwCfYAFs
LKiatw8PdUIIOHhQzdOpybc=
=uWdC
-----END PGP SIGNATURE-----

--/jkxxxtAhYIHVDuh--


