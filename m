Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ur8JS-0003F4-5W
	for mharc-grub-devel@gnu.org; Mon, 24 Jun 2013 11:04:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34450)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1Ur8JP-0003AV-0v
	for grub-devel@gnu.org; Mon, 24 Jun 2013 11:04:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1Ur8JN-0000kq-Px
	for grub-devel@gnu.org; Mon, 24 Jun 2013 11:04:10 -0400
Received: from che.mayfirst.org ([209.234.253.108]:48591)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1Ur8JN-0000kc-Lx
	for grub-devel@gnu.org; Mon, 24 Jun 2013 11:04:09 -0400
Received: from [192.168.23.229] (dsl254-070-154.nyc1.dsl.speakeasy.net
	[216.254.70.154])
	by che.mayfirst.org (Postfix) with ESMTPSA id 7C86EF97F;
	Mon, 24 Jun 2013 11:04:06 -0400 (EDT)
Message-ID: <51C85FE2.6030802@fifthhorseman.net>
Date: Mon, 24 Jun 2013 11:04:02 -0400
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130518 Icedove/17.0.5
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] Moving from Bazaar (bzr) to git
References: <1371924016.6521.24.camel@mattotaupa> <51C61C84.8000901@gmail.com>
	<51C81EF9.1020608@peda.net>
In-Reply-To: <51C81EF9.1020608@peda.net>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2AEDAWKLHXCUSOQTFCOOU"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 209.234.253.108
Cc: Mikko Rantalainen <mikko.rantalainen@peda.net>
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
X-List-Received-Date: Mon, 24 Jun 2013 15:04:13 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2AEDAWKLHXCUSOQTFCOOU
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06/24/2013 06:27 AM, Mikko Rantalainen wrote:
> I'd suggest trying to apply the workflow used by git development for
> grub, too.

While i don't expect my opinion to have any particular weight (i'm
mostly a bug reporter and tester in this community) i would also be
happy to see a switch from bzr to git if the upstream devs are OK with it=
=2E

> Make sure to have a mirror at github.com and if you don't want to use
> github's issue tracker, put a big disclaimer about that in github. As
> far as I know, you cannot disable public issue tracker in github
> repository's settings.

I have to disagree with the above.  Maintaining a mirror at github.com
is not at all a requirement, and the maintenance of such a mirror is
extra work (however small).  The extra mirror can potentially create
confusion if it isn't properly maintained, as can the github issue
tracker if it isn't the canonical issue tracker.  If you consider
switching to git, please don't spend any extra cycles worrying about
github.com integration unless you have a compelling reason to do so.

	--dkg


------enig2AEDAWKLHXCUSOQTFCOOU
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iQJ8BAEBCgBmBQJRyF/iXxSAAAAAAC4AKGlzc3Vlci1mcHJAbm90YXRpb25zLm9w
ZW5wZ3AuZmlmdGhob3JzZW1hbi5uZXRFQjk2OTEyODdBN0FEREUzNzU3RDkxMUVB
NTI0MDFCMTFCRkRGQTVDAAoJEKUkAbEb/fpc9i4P/ix+DPo46zKKocv2PdRpSyoI
mDHpUqOg6LRGjlXsAPFat8wWhlwoIoLR3hc/6AcVDPh1NJWWIEJEOGi0sBoMCYs+
q4kLosO5uOO2NrQUJPbZ0wNqtl2vrb5TXCKPSaYMux6LYezqEz8fC0Xzwi0YV9E4
WNbE36+NSVHhhg4y7/52rP8cy/Ij4WJ8qqlvCmsb8sA9DSM8/BpiWZUopjijm3gV
0Hz2ZuURPByorHZ9pTTuaEUSGXdVYkT2nI8KzVwqlVqIEp4FVKNm7Ps7RJN55iuf
80alH3bJmvtZYiYXJkaMGsutuxe5Y9Blt/OGcsKMG0uVnm1gwVmPbTMZtCKfbN+Q
2eEo2R2L51Fo+PvpaP9TVpZwLLp9tWmlKaBy0z/n4aY0Tw4AGu6l6gvON5Ul+UtX
EH5nI2DNMXu5EhzmwzH8wtJ7Zwqrql/XojlqmejY59O3ZO6QS9vyIziz28NUDPH3
IKUo8krLoRcVDT9nuEs0847EsY6C7Pizx4f16dBv6DN/AyAckPxbA8LvI+SXF0NW
hPUQtRJ+p/l1fHWhXCX1Lu5GLatDwW5zdFLHTkB8e2/iZXTfaD+vcECsPO/8vapw
Lkgc8KE+xN8jx47tQ1+G6tS7/mWKlGXwXQLa5b2oyQkBpbPoNLTI+Gv363l0b5k2
gWVm4SU43IU5xCByguy0
=N8Yt
-----END PGP SIGNATURE-----

------enig2AEDAWKLHXCUSOQTFCOOU--

