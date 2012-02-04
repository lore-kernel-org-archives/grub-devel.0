Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RtnMW-0004PH-K0
	for mharc-grub-devel@gnu.org; Sat, 04 Feb 2012 16:41:36 -0500
Received: from eggs.gnu.org ([140.186.70.92]:54573)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RtnMT-0004PB-O1
	for grub-devel@gnu.org; Sat, 04 Feb 2012 16:41:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RtnMS-0005ZJ-EC
	for grub-devel@gnu.org; Sat, 04 Feb 2012 16:41:33 -0500
Received: from spam1.wiktel.com ([69.89.207.151]:50653)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RtnMS-0005Yw-0g
	for grub-devel@gnu.org; Sat, 04 Feb 2012 16:41:32 -0500
Received: from [172.16.0.253] (thief-pool2-121-14.mncable.net [24.225.121.14])
	(authenticated bits=0)
	by spam1.wiktel.com (8.13.5.20060308/8.13.5/Debian-3ubuntu1.1) with
	ESMTP id q14LfMho005030; Sat, 4 Feb 2012 15:41:23 -0600
Subject: Re: [MERGE] Add a --disable-zfs configure flag.
From: Richard Laager <rlaager@wiktel.com>
To: grub-devel@gnu.org
In-Reply-To: <4F2D9912.5040702@gentoo.org>
References: <4F2D8D69.8040101@gentoo.org> <4F2D8FD8.40604@gmail.com>
	<4F2D9912.5040702@gentoo.org>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-MVeDAs2vqHv2mllglYRY"
Date: Sat, 04 Feb 2012 15:41:22 -0600
Message-ID: <1328391682.5007.35.camel@watermelon.coderich.net>
Mime-Version: 1.0
X-Mailer: Evolution 2.32.2 
X-bounce-key: wiktel.com-1; rlaager@wiktel.com; 1328391683;
	afcAG0TodOpku1p1LRY9H5wgqrU; 
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 69.89.207.151
Cc: Mike Gilbert <floppym@gentoo.org>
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
X-List-Received-Date: Sat, 04 Feb 2012 21:41:34 -0000


--=-MVeDAs2vqHv2mllglYRY
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Additionally in the case of libzfs specifically:
 A) There have been compatibility breakages in the past and it's not
    versioned.
 B) GRUB has an alternate method of working with ZFS (using the
    command-line tools).

I support* the patch if modified to name the option --disable-libzfs
instead of --disable-zfs.

* Mike, to be clear, I'm not a GRUB developer. I have been doing stuff
  with GRUB and ZFS, which is what brought me to this list.

--=20
Richard

--=-MVeDAs2vqHv2mllglYRY
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iEYEABECAAYFAk8tpfoACgkQbfU6uV4fG85NcQCgjWMy90rLccz1bbM+pWx4ZXOo
JukAn0OgDFzOaduFmHc2PtCL4ih47Mv1
=JcPZ
-----END PGP SIGNATURE-----

--=-MVeDAs2vqHv2mllglYRY--


