Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NiqUt-0000F6-JY
	for mharc-grub-devel@gnu.org; Sat, 20 Feb 2010 09:39:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NiqUr-0000Ey-Pc
	for grub-devel@gnu.org; Sat, 20 Feb 2010 09:39:53 -0500
Received: from [140.186.70.92] (port=39280 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NiqUq-0000Eq-12
	for grub-devel@gnu.org; Sat, 20 Feb 2010 09:39:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <kirkland@canonical.com>) id 1NiqUn-0005H7-Az
	for grub-devel@gnu.org; Sat, 20 Feb 2010 09:39:51 -0500
Received: from adelie.canonical.com ([91.189.90.139]:48911)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <kirkland@canonical.com>) id 1NiqUn-0005H2-4G
	for grub-devel@gnu.org; Sat, 20 Feb 2010 09:39:49 -0500
Received: from hutte.canonical.com ([91.189.90.181])
	by adelie.canonical.com with esmtp (Exim 4.69 #1 (Debian))
	id 1NiqUm-0006em-Ij; Sat, 20 Feb 2010 14:39:48 +0000
Received: from cpe-66-69-226-228.austin.res.rr.com ([66.69.226.228]
	helo=[192.168.1.50]) by hutte.canonical.com with esmtpsa
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.69)
	(envelope-from <kirkland@canonical.com>)
	id 1NiqUm-0006hY-7x; Sat, 20 Feb 2010 14:39:48 +0000
From: Dustin Kirkland <kirkland@canonical.com>
To: grub-devel@gnu.org
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-wwgX3t76o922oRRgDTDg"
Date: Sat, 20 Feb 2010 08:39:45 -0600
Message-ID: <1266676785.2348.47.camel@x200>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.2 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: kirkland@canonical.com
Subject: pointers to bzr location
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 20 Feb 2010 14:39:54 -0000


--=-wwgX3t76o922oRRgDTDg
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Howdy-

I was just developing a simple patch, looking for grub2's upstream
trunk.

http://www.gnu.org/software/grub/grub-2-download.en.html
led me to
http://savannah.gnu.org/bzr/?group=3Dgrub

which says:

  Anonymous read-only access
  bzr branch http://bzr.savannah.gnu.org/r/grub
  .
  Note: these paths are the default paths. Maybe the project is using a=20
  different layout.

Indeed, this did not work:

$ bzr branch http://bzr.savannah.gnu.org/r/grub
bzr: ERROR: Not a branch: "http://bzr.savannah.gnu.org/r/grub/.bzr/branch/"=
: location is a repository.   =20

Eventually, I found:

http://grub.enbug.org/ExperimentalBranch
which pointed me to
bzr checkout http://bzr.savannah.gnu.org/r/grub/branches/experimental=20

As a drive-by contributor, I thought I would mention that the first
couple of pointers to the upstream bzr trunk were dead ends.

Thanks,
:-Dustin

--=-wwgX3t76o922oRRgDTDg
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEABECAAYFAkt/9C4ACgkQs7pNXIOmEZRc9gCgk3xT77lnXK1ef/5obYyh8zQr
keMAoKfWGg+2x7sGBv1GMvMmNW72yox1
=oDbY
-----END PGP SIGNATURE-----

--=-wwgX3t76o922oRRgDTDg--



