Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GuU6w-0007MQ-48
	for mharc-grub-devel@gnu.org; Wed, 13 Dec 2006 08:25:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GuU6v-0007LI-5x
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:25:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GuU6u-0007K1-Dn
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:25:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GuU6t-0007JX-VM
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:25:24 -0500
Received: from [199.232.76.164] (helo=fencepost.gnu.org)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GuU6t-000812-Le
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:25:23 -0500
Received: from tschwinge by fencepost.gnu.org with local (Exim 4.52)
	id 1GuU6t-0007tG-0B
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:25:23 -0500
Date: Wed, 13 Dec 2006 14:25:22 +0100
From: Thomas Schwinge <tschwinge@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061213132522.GG19641@fencepost>
References: <457D964F.9070101@lockie.ca> <87vekgymkh.fsf@xs4all.nl>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="qVHblb/y9DPlgkHs"
Content-Disposition: inline
In-Reply-To: <87vekgymkh.fsf@xs4all.nl>
X-Homepage: http://nic-nac-project.de/~schwinge/
User-Agent: Mutt/1.5.9i
Subject: Re: AMD64 configure error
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
X-List-Received-Date: Wed, 13 Dec 2006 13:25:25 -0000


--qVHblb/y9DPlgkHs
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello!

On Wed, Dec 13, 2006 at 02:03:58PM +0100, Marco Gerards wrote:
> James Lockie <bjlockie@lockie.ca> writes:
> > checking if start is defined by the compiler... no
> > checking if _start is defined by the compiler... no
> > configure: error: neither start nor _start is defined
>=20
> The reason this happens is that the 64 bits compiler is used to test
> these things, while we do not need this 64 bits compiler.  This is
> *VERY* annoying.
>=20
> Does someone know how we can fix this properly?

If I could get (shell) access to such a 64-bit system, I could have a
look.


Regards,
 Thomas

--qVHblb/y9DPlgkHs
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFFf/9Cgfzh735dTTURAnqXAJ9pqOX6dNKmp1T1XI+rsfY9Sx+jUQCeI5mf
htiU3a4ybMkgIYFMAFl5f7g=
=VPjv
-----END PGP SIGNATURE-----

--qVHblb/y9DPlgkHs--


