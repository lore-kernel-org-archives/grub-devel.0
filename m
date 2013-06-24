Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ur3zb-0002QI-Bw
	for mharc-grub-devel@gnu.org; Mon, 24 Jun 2013 06:27:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40667)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mikko.rantalainen@peda.net>) id 1Ur3zX-0002Ov-VX
	for grub-devel@gnu.org; Mon, 24 Jun 2013 06:27:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mikko.rantalainen@peda.net>) id 1Ur3zW-0000Y0-He
	for grub-devel@gnu.org; Mon, 24 Jun 2013 06:27:23 -0400
Received: from posti7.jyu.fi ([130.234.4.44]:45540)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mikko.rantalainen@peda.net>) id 1Ur3zW-0000Xj-6I
	for grub-devel@gnu.org; Mon, 24 Jun 2013 06:27:22 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by posti7.jyu.fi (8.13.8/8.13.8) with ESMTP id r5OARFkj023851;
	Mon, 24 Jun 2013 13:27:15 +0300
X-Virus-Scanned: amavisd-new at cc.jyu.fi
Received: from posti7.jyu.fi ([127.0.0.1])
	by localhost (posti7.jyu.fi [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id FqyToruuX9cH; Mon, 24 Jun 2013 13:27:09 +0300 (EEST)
Received: from [130.234.78.125] (semyol-329-b.ktl.jyu.fi [130.234.78.125])
	(authenticated bits=0)
	by posti7.jyu.fi (8.13.8/8.13.8) with ESMTP id r5OAR8mW023846
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Mon, 24 Jun 2013 13:27:09 +0300
Message-ID: <51C81EF9.1020608@peda.net>
Date: Mon, 24 Jun 2013 13:27:05 +0300
From: Mikko Rantalainen <mikko.rantalainen@peda.net>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130510 Thunderbird/17.0.6
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] Moving from Bazaar (bzr) to git
References: <1371924016.6521.24.camel@mattotaupa> <51C61C84.8000901@gmail.com>
In-Reply-To: <51C61C84.8000901@gmail.com>
X-Enigmail-Version: 1.4.6
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enig396C6EC3C31B2E6C58B9457C"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 130.234.4.44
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
X-List-Received-Date: Mon, 24 Jun 2013 10:27:26 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig396C6EC3C31B2E6C58B9457C
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable

Bruce Dubbs, 2013-06-23 00:52 (Europe/Helsinki):
> Paul Menzel wrote:
>> this is *not* the start of a flame war about what VCS is the best.
>>
>> Hopefully everyone will agree, that git is the most popular one in the=

>> FOSS world (Linux, freedesktop.org, GNOME, KDE, =85) and a lot of peop=
le
>> are now familiar with the basic git commands. So using Bazaar is one
>> more thing to deal with for new contributors before making a
>> contribution to GRUB. (I know there is git-bzr-ng, but it is still one=

>> more step.)
>=20
> Personally, I prefer subversion, but I'm not a GRUB developer.  The
> choice of version control can be similar emacs/vi or Bourne Shell/C
> Shell, so it really should be the choice of the primary developers.

I disagree. The choice of version control means a lot more than working
environment of a single developer (primary developer or not) because
that is the medium for sharing the source code. Even Linus himself uses
git over patches from email, even though the latter method is not bad
either for a single patch.

Once you master even a single DVCS system (e.g. Git, Mercurial, Bazaar),
the limitations caused by subversion or any other centralized version
control system start to look much greater than before.

I'd suggest trying to apply the workflow used by git development for
grub, too.

Make sure to have a mirror at github.com and if you don't want to use
github's issue tracker, put a big disclaimer about that in github. As
far as I know, you cannot disable public issue tracker in github
repository's settings.

--=20
Mikko



--------------enig396C6EC3C31B2E6C58B9457C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with undefined - http://www.enigmail.net/

iEYEARECAAYFAlHIHvkACgkQFNzRB1YxaOvXfgCgi5LyS/1oCmojdI7bqMIHYS50
oSsAn0hAKEzDs4h61yXohEDcm1OyKeBb
=ZqDW
-----END PGP SIGNATURE-----

--------------enig396C6EC3C31B2E6C58B9457C--

