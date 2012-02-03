Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RtG3k-0007g1-5Z
	for mharc-grub-devel@gnu.org; Fri, 03 Feb 2012 05:08:00 -0500
Received: from eggs.gnu.org ([140.186.70.92]:58162)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RtG3i-0007fs-Gf
	for grub-devel@gnu.org; Fri, 03 Feb 2012 05:07:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RtG3c-0002Ly-Nj
	for grub-devel@gnu.org; Fri, 03 Feb 2012 05:07:58 -0500
Received: from spam1.wiktel.com ([69.89.207.151]:38749)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RtG3c-0002Lu-J6
	for grub-devel@gnu.org; Fri, 03 Feb 2012 05:07:52 -0500
Received: from [172.16.0.253] (thief-pool2-121-14.mncable.net [24.225.121.14])
	(authenticated bits=0)
	by spam1.wiktel.com (8.13.5.20060308/8.13.5/Debian-3ubuntu1.1) with
	ESMTP id q13A7cSP014808; Fri, 3 Feb 2012 04:07:38 -0600
Subject: Re: [PATCH] Don't create grubenv on ZFS
From: Richard Laager <rlaager@wiktel.com>
To: Vladimir =?UTF-8?Q?=27=CF=86-coder/phcoder=27?= Serbinenko
	<phcoder@gmail.com>
In-Reply-To: <4F2BB14C.8040207@gmail.com>
References: <1328181390.3572.74.camel@watermelon.coderich.net>
	<4F2BB14C.8040207@gmail.com>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-rfgDV60euXD4w1W1kKWi"
Date: Fri, 03 Feb 2012 04:07:37 -0600
Message-ID: <1328263657.17279.16.camel@watermelon.coderich.net>
Mime-Version: 1.0
X-Mailer: Evolution 2.32.2 
X-bounce-key: wiktel.com-1; rlaager@wiktel.com; 1328263659;
	NYTrMadc+3rd+NawQL57DuQjExA; 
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
X-List-Received-Date: Fri, 03 Feb 2012 10:07:59 -0000


--=-rfgDV60euXD4w1W1kKWi
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2012-02-03 at 11:05 +0100, Vladimir '=CF=86-coder/phcoder' Serbinen=
ko
wrote:
> On 02.02.2012 12:16, Richard Laager wrote:
> > GRUB can't write to ZFS.  Creating a grubenv file leads to a misleading
> > "sparse file not allowed" error on boot.  The attached patch for
> > grub-install skips the creation of a grubenv file on ZFS.
> This isn't specific to ZFS. BtrFS, squash4, all variants of cpio, tar=20
> and romfs are affected by the same problem. Could you expand your patch=
=20
> to handle those?

I suspect that handling them by name is not the best way to do this. How
can I tell if a filesystem doesn't support writing?

--=20
Richard

--=-rfgDV60euXD4w1W1kKWi
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iEYEABECAAYFAk8rseQACgkQbfU6uV4fG84LpQCgqdNN8MLxPCnXsWckGtofucvk
9GsAoLzWah2OP2YYdGgB1+aBBdo7Z0Z9
=NDFP
-----END PGP SIGNATURE-----

--=-rfgDV60euXD4w1W1kKWi--


