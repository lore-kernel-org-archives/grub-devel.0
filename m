Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RrBUN-0001Hx-At
	for mharc-grub-devel@gnu.org; Sat, 28 Jan 2012 11:50:55 -0500
Received: from eggs.gnu.org ([140.186.70.92]:36648)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RrBUK-0001Gl-Rd
	for grub-devel@gnu.org; Sat, 28 Jan 2012 11:50:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RrBUJ-0004rH-QP
	for grub-devel@gnu.org; Sat, 28 Jan 2012 11:50:52 -0500
Received: from spam1.wiktel.com ([69.89.207.151]:55040)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RrBUJ-0004qs-Cb
	for grub-devel@gnu.org; Sat, 28 Jan 2012 11:50:51 -0500
Received: from [172.16.0.253] (thief-pool2-121-14.mncable.net [24.225.121.14])
	(authenticated bits=0)
	by spam1.wiktel.com (8.13.5.20060308/8.13.5/Debian-3ubuntu1.1) with
	ESMTP id q0SGolXr010352; Sat, 28 Jan 2012 10:50:47 -0600
Subject: Re: [Patch] Robustly search for ZFS labels & uberblocks
From: Richard Laager <rlaager@wiktel.com>
To: Vladimir =?UTF-8?Q?=27=CF=86-coder/phcoder=27?= Serbinenko
	<phcoder@gmail.com>
In-Reply-To: <4F23EF3C.9050407@gmail.com>
References: <A304D3F4-D71E-4B50-AF4C-3008327FE7A9@gmail.com>
	<4E838F85.6060001@gmail.com>
	<1326973014.6387.224.camel@watermelon.coderich.net>
	<4F1C1ABD.1010303@gmail.com>
	<C2AFC8B8-54EC-4D2C-824D-C01B2070DBF6@gmail.com>
	<1327719035.9477.68.camel@watermelon.coderich.net>
	<4F23EF3C.9050407@gmail.com>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-PVwEXeXFq04Hal7vB0MQ"
Date: Sat, 28 Jan 2012 10:50:47 -0600
Message-ID: <1327769447.9477.126.camel@watermelon.coderich.net>
Mime-Version: 1.0
X-Mailer: Evolution 2.32.2 
X-bounce-key: wiktel.com-1; rlaager@wiktel.com; 1327769447;
	8qqZy+WIiUrhbccPut3BjXHrPfM; 
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 69.89.207.151
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Sat, 28 Jan 2012 16:50:53 -0000


--=-PVwEXeXFq04Hal7vB0MQ
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I tried to apply your patch to revision 3781 and got this:

util/grub-setup.c:541:12:
    error 'struct grub_fs' has no member named 'blocklist_install'

--=20
Richard

--=-PVwEXeXFq04Hal7vB0MQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iEYEABECAAYFAk8kJ1UACgkQbfU6uV4fG86Q2ACfSEuSEvMiCCfcFbpttcG+XlpY
ZwQAn3u3AV1XcxXLh5mt6vPF0B2EZdWP
=DY/P
-----END PGP SIGNATURE-----

--=-PVwEXeXFq04Hal7vB0MQ--


