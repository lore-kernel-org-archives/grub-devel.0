Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rzhvm-00010m-8F
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 00:06:26 -0500
Received: from eggs.gnu.org ([140.186.70.92]:56634)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1Rzhvj-00010R-1E
	for grub-devel@gnu.org; Tue, 21 Feb 2012 00:06:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1Rzhvi-0003Cr-2r
	for grub-devel@gnu.org; Tue, 21 Feb 2012 00:06:23 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:40220)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1Rzhvh-0003Cj-Ui
	for grub-devel@gnu.org; Tue, 21 Feb 2012 00:06:22 -0500
Received: from [192.168.0.4] (d14-69-47-19.try.wideopenwest.com [69.14.19.47])
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 10B591B4019
	for <grub-devel@gnu.org>; Tue, 21 Feb 2012 05:06:18 +0000 (UTC)
Message-ID: <4F432645.6090200@gentoo.org>
Date: Tue, 21 Feb 2012 00:06:13 -0500
From: Mike Gilbert <floppym@gentoo.org>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.1) Gecko/20120213 Thunderbird/10.0.1
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Fix for pkgdatadir grub-mkconfig_lib in all util scripts and
	grub.d	scripts
References: <CAMPnHXxYkjvTmRnuT7AdzCOT-Urh5jEfz98F92OE_BnK05pAyA@mail.gmail.com>
	<4F42DDF4.5080204@gmail.com>
In-Reply-To: <4F42DDF4.5080204@gmail.com>
X-Enigmail-Version: 1.3.5
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="------------enig8855BE07523DA3BDDE0D3F2D"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 140.211.166.183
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
X-List-Received-Date: Tue, 21 Feb 2012 05:06:24 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig8855BE07523DA3BDDE0D3F2D
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 02/20/2012 06:57 PM, Gr=C3=A9goire Sutre wrote:
> On 02/20/2012 06:47 PM, Keshav P R wrote:
>> Hi,
>>      Attached patch fixes runtime error due to sed transform used in
>> pkgdatadir
>=20
> Maybe we should apply the sed transform to grub-mkconfig_lib's
> installation directory, i.e., install grub-mkconfig_lib alongside
> unicode.pf2 and friends?
>=20
> Gr=C3=A9goire
>=20

If you go that way, you also need to fix the files under util/grub.d.


--------------enig8855BE07523DA3BDDE0D3F2D
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (GNU/Linux)

iF4EAREIAAYFAk9DJkUACgkQC77qH+pIQ6QMcAEAnuJuPn0z+Cu39gqhIiEFcSdY
BvD5MSQudjVEi/9rcsQBAJLWMH6tMIy8EgMEmLrznp98bZAT/Iak8UICExcNWmk2
=pW54
-----END PGP SIGNATURE-----

--------------enig8855BE07523DA3BDDE0D3F2D--

