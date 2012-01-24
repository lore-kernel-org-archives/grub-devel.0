Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RpaYj-0005M3-Mm
	for mharc-grub-devel@gnu.org; Tue, 24 Jan 2012 02:12:49 -0500
Received: from eggs.gnu.org ([140.186.70.92]:39545)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RpaYg-0005LK-AX
	for grub-devel@gnu.org; Tue, 24 Jan 2012 02:12:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RpaYe-0004Tx-GU
	for grub-devel@gnu.org; Tue, 24 Jan 2012 02:12:46 -0500
Received: from spam1.wiktel.com ([69.89.207.151]:60448)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RpaYe-0004Ta-9N
	for grub-devel@gnu.org; Tue, 24 Jan 2012 02:12:44 -0500
Received: from [172.16.0.253] (thief-pool2-121-14.mncable.net [24.225.121.14])
	(authenticated bits=0)
	by spam1.wiktel.com (8.13.5.20060308/8.13.5/Debian-3ubuntu1.1) with
	ESMTP id q0O7Ccsa001672; Tue, 24 Jan 2012 01:12:38 -0600
Subject: Re: [Patch] Robustly search for ZFS labels & uberblocks
From: Richard Laager <rlaager@wiktel.com>
To: Vladimir =?UTF-8?Q?=27=CF=86-coder/phcoder=27?= Serbinenko
	<phcoder@gmail.com>
In-Reply-To: <4F1C1ABD.1010303@gmail.com>
References: <A304D3F4-D71E-4B50-AF4C-3008327FE7A9@gmail.com>
	<4E838F85.6060001@gmail.com>
	<1326973014.6387.224.camel@watermelon.coderich.net>
	<4F1C1ABD.1010303@gmail.com>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-j/uFkUqVNF2oa2NNcJoQ"
Date: Tue, 24 Jan 2012 01:12:37 -0600
Message-ID: <1327389157.4089.109.camel@watermelon.coderich.net>
Mime-Version: 1.0
X-Mailer: Evolution 2.32.2 
X-bounce-key: wiktel.com-1; rlaager@wiktel.com; 1327389158;
	1EvF1K7OZ8wS19Dv9DHIQGzPxWQ; 
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 69.89.207.151
Cc: grub-devel@gnu.org, Zachary Bedell <pendorbound@gmail.com>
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
X-List-Received-Date: Tue, 24 Jan 2012 07:12:47 -0000


--=-j/uFkUqVNF2oa2NNcJoQ
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I tested in a virtual machine on a pool with ashift=3D12 set. It works!

--=20
Richard

--=-j/uFkUqVNF2oa2NNcJoQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iEYEABECAAYFAk8eWdgACgkQbfU6uV4fG87RGgCfa2PmFVktMUP1lkN6F3ZMIhNE
K2UAniOtwZEL6LXTCT214K+kkc7c3qjx
=ydGh
-----END PGP SIGNATURE-----

--=-j/uFkUqVNF2oa2NNcJoQ--


