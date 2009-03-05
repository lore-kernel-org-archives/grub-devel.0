Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LfE2C-0006Ty-Is
	for mharc-grub-devel@gnu.org; Thu, 05 Mar 2009 08:54:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LfE2A-0006Rk-AV
	for grub-devel@gnu.org; Thu, 05 Mar 2009 08:54:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LfE29-0006QF-CU
	for grub-devel@gnu.org; Thu, 05 Mar 2009 08:54:45 -0500
Received: from [199.232.76.173] (port=52272 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LfE29-0006Pv-5h
	for grub-devel@gnu.org; Thu, 05 Mar 2009 08:54:45 -0500
Received: from flatline.sindominio.net ([82.144.4.26]:36384)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1LfE28-0001uC-45
	for grub-devel@gnu.org; Thu, 05 Mar 2009 08:54:44 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 9592AA17D192
	for <grub-devel@gnu.org>; Thu,  5 Mar 2009 14:54:39 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 8IDiH0YiBJ7J for <grub-devel@gnu.org>;
	Thu,  5 Mar 2009 14:54:39 +0100 (CET)
Received: from nubol.oskuro.net (unknown [85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id A9F8AA1A939F
	for <grub-devel@gnu.org>; Thu,  5 Mar 2009 14:54:36 +0100 (CET)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 06E3F3AEE0C; Thu,  5 Mar 2009 14:55:27 +0100 (CET)
Date: Thu, 5 Mar 2009 14:55:27 +0100
From: Jordi Mallach <jordi@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090305135527.GA9077@nubol.oskuro.net>
References: <20090303.181527.200306325.davem@davemloft.net>
	<49AE6990.6090805@nic.fi>
	<20090304.034651.00675428.davem@davemloft.net>
	<49AE6AC1.1010500@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="rwEMma7ioTxnRzrJ"
Content-Disposition: inline
In-Reply-To: <49AE6AC1.1010500@gmail.com>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.26-1-686 i686)
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH 5/7]: Add sparc64 loader implementation.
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
X-List-Received-Date: Thu, 05 Mar 2009 13:54:46 -0000


--rwEMma7ioTxnRzrJ
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Mar 04, 2009 at 12:49:21PM +0100, phcoder wrote:
>> Sure, then powerpc needs the same.  I'll unify both sparc
>> and powerpc in this way after my patches are added, promise :-)
> If you need powerpc testing you can contact me. I can offer testing on =
=20
> iMac G3. But I'm not yet familiar with powerpc.

FWIW, I'm using GRUB to boot my PowerBook without manual intervention,
given a few tweaks to the generated grub.cfg, so I can also easily test
ppc-related changes if you wish.

It's scary though. I find it breaks at least on Apple quite easily. :)

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/

--rwEMma7ioTxnRzrJ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAkmv2c8ACgkQJYSUupF6Il7TLwCeKNf+o6JTcog0fx3BsSGRfUHo
vhAAnAimzsumrg5UEpCoJcKSZJlfoI5U
=2eGh
-----END PGP SIGNATURE-----

--rwEMma7ioTxnRzrJ--


