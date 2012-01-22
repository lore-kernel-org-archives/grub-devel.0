Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rp44V-0004Fv-05
	for mharc-grub-devel@gnu.org; Sun, 22 Jan 2012 15:31:27 -0500
Received: from eggs.gnu.org ([140.186.70.92]:42113)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1Rp44S-0004Cq-4A
	for grub-devel@gnu.org; Sun, 22 Jan 2012 15:31:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1Rp44Q-0008Ig-Tv
	for grub-devel@gnu.org; Sun, 22 Jan 2012 15:31:24 -0500
Received: from spam1.wiktel.com ([69.89.207.151]:39770)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1Rp44Q-0008IY-LA
	for grub-devel@gnu.org; Sun, 22 Jan 2012 15:31:22 -0500
Received: from [172.16.0.253] (thief-pool2-121-14.mncable.net [24.225.121.14])
	(authenticated bits=0)
	by spam1.wiktel.com (8.13.5.20060308/8.13.5/Debian-3ubuntu1.1) with
	ESMTP id q0MKVHqn007567; Sun, 22 Jan 2012 14:31:17 -0600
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
	boundary="=-Z3hv0EnCLXK9cljcMKx9"
Date: Sun, 22 Jan 2012 14:31:16 -0600
Message-ID: <1327264276.6387.426.camel@watermelon.coderich.net>
Mime-Version: 1.0
X-Mailer: Evolution 2.32.2 
X-bounce-key: wiktel.com-1; rlaager@wiktel.com; 1327264277;
	ihfhhULqFEGbKtqHMn1Cxt8ppeI; 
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
X-List-Received-Date: Sun, 22 Jan 2012 20:31:25 -0000


--=-Z3hv0EnCLXK9cljcMKx9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 2012-01-22 at 15:18 +0100, Vladimir '=CF=86-coder/phcoder' Serbinen=
ko
wrote:
> I've cleaned this patch up (attached). Can you test it on these 4K FSes=
=20
> or tell me how to create one w/o really having such a disk?

I'll hopefully be able to do a test install today or tomorrow.

With ZFS on Linux, you can create one with:
 zpool create -o ashift=3D12 POOLNAME DEVICE

This page covers FreeBSD. Search for the "3. ZFS" header:
 http://ivoras.net/blog/tree/2011-01-01.freebsd-on-4k-sector-drives.html

--=20
Richard

--=-Z3hv0EnCLXK9cljcMKx9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iEYEABECAAYFAk8ccggACgkQbfU6uV4fG87K1QCfWwvg8OQu0WVzoacgAxh8w2Z4
4MgAn1oeDjc62w+XKm4ZN3MieFWlZqCZ
=Habi
-----END PGP SIGNATURE-----

--=-Z3hv0EnCLXK9cljcMKx9--


