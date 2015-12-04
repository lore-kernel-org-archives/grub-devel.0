Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a4tWv-0008EH-LZ
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2015 11:48:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41575)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lynxis@fe80.eu>) id 1a4tWr-0008BL-4m
	for grub-devel@gnu.org; Fri, 04 Dec 2015 11:48:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lynxis@fe80.eu>) id 1a4tWq-000808-3l
	for grub-devel@gnu.org; Fri, 04 Dec 2015 11:48:17 -0500
Received: from mail.base45.de ([2001:67c:2050:310::a:2]:60532)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lynxis@fe80.eu>) id 1a4tWp-0007za-Tj
	for grub-devel@gnu.org; Fri, 04 Dec 2015 11:48:16 -0500
Received: from [2001:1a80:2259:2b1a:6042:6096:1de7:42c6] (helo=lazus.yip)
	by mail.base45.de with esmtpsa (TLS1.2:RSA_AES_128_CBC_SHA1:128)
	(Exim 4.82) (envelope-from <lynxis@fe80.eu>) id 1a4tWm-0004g5-Vz
	for grub-devel@gnu.org; Fri, 04 Dec 2015 17:48:13 +0100
Date: Fri, 4 Dec 2015 17:48:02 +0100
From: Alexander Couzens <lynxis@fe80.eu>
To: grub-devel@gnu.org
Subject: Re: [PATCH 3/3] Makefile: use FIXED_TIMESTAMP for mkstandalone if set
Message-ID: <20151204174802.78bfc4f6@lazus.yip>
In-Reply-To: <1449245444-17579-4-git-send-email-lynxis@fe80.eu>
References: <1449245444-17579-1-git-send-email-lynxis@fe80.eu>
	<1449245444-17579-4-git-send-email-lynxis@fe80.eu>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	boundary="Sig_/t037TO+NFkBg.XiqcoQZ6Q=";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2001:67c:2050:310::a:2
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
X-List-Received-Date: Fri, 04 Dec 2015 16:48:21 -0000

--Sig_/t037TO+NFkBg.XiqcoQZ6Q=
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Fri,  4 Dec 2015 17:10:44 +0100
Alexander Couzens <lynxis@fe80.eu> wrote:

> mkstandalone sets timestamps for files which can be overriden by a
> fixed_timestamp. This makes it possible to build reproducible builds
> for coreboot.
>=20
> To build a reproducible build of grub for coreboot do:
> make default_payload.elf FIXED_TIMESTAMP=3D1134242

Please ignore this patch.

I'll send a v2.

--Sig_/t037TO+NFkBg.XiqcoQZ6Q=
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iQIcBAEBCAAGBQJWYcPCAAoJEMKenaag34YEYZ8QAN4VJqtzd2nPH7RuAK3Xkzxn
B71zD0jlDVhT/mxL9mjmt9MS0+Gen/fDeehcI9chPqf/BzS5fKrhG8Wr4Eh95Ekz
w2ftvJms8wjrAlpVoFOp9xFvdTPCrK/vso5STwnYBIHXkxPizw7n91W3DAg9lgXb
yivJa91dY8dMA3H2FCzIDeeD5YfL4hHXmQ1mWeI1Nrpn8XC6ZWJKN+uZxseTrFDP
c08On2pPLQENvKq7+HSllZ2l+2gX053VOb0hUV0ndNvFvuchOx63R9TeryvoCZFF
TUPtyHowdNSL4Huyl5DS2si/px41IkMGRjKz5oGtHVbhBarRh4aAT5vXOihvBxV+
nsnO5ZUW3X/p8rCInVraeDCwQlIn4xYNI8hccsU4z7I/WnlOeppbJA6zEHCH4yjU
bkrTc8EiyAFQmMhbaMJ83uTSjvR/zapYtDRKeNav4Ff0OUMg9rdWKrCth6G5wsHo
tXIj+thni99/lMW1Z1OMaxCnmuC23PW455mL+IMhACEgkbvdFi+Lh6ID0uU54H62
BVgu6AN4FN0+RORNDkC7ojEKLD17spRJESTOeyRZ+f79wnJxM76XZ1KrRlEHWO56
ozK4wcAhQgjZ8B1abh25JQ7KYxHPsfCgiddp2qQ6C1/eRszDoDyxqJFj6Ym8QZN9
BgLM1Lr1KVxDmIBMxZxc
=K/fw
-----END PGP SIGNATURE-----

--Sig_/t037TO+NFkBg.XiqcoQZ6Q=--

