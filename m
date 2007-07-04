Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I6ApP-0001Y0-SJ
	for mharc-grub-devel@gnu.org; Wed, 04 Jul 2007 15:47:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I6ApO-0001X6-3o
	for grub-devel@gnu.org; Wed, 04 Jul 2007 15:47:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I6ApM-0001WH-N6
	for grub-devel@gnu.org; Wed, 04 Jul 2007 15:47:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I6ApM-0001W9-E8
	for grub-devel@gnu.org; Wed, 04 Jul 2007 15:47:52 -0400
Received: from wp050.webpack.hosteurope.de ([80.237.132.57])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <uwe@hermann-uwe.de>) id 1I6ApL-0002e6-MX
	for grub-devel@gnu.org; Wed, 04 Jul 2007 15:47:52 -0400
Received: from dslb-084-056-034-025.pools.arcor-ip.net ([84.56.34.25]
	helo=greenwood); authenticated
	by wp050.webpack.hosteurope.de running ExIM using esmtpsa
	(TLSv1:DES-CBC3-SHA:168)
	id 1I6ApI-0000SM-KB; Wed, 04 Jul 2007 21:47:48 +0200
Date: Wed, 4 Jul 2007 21:47:52 +0200
From: Uwe Hermann <uwe@hermann-uwe.de>
Sender: Uwe Hermann <uwe@hermann-uwe.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070704194752.GP17746@greenwood>
References: <8c0c43de0706261836j84bdc88q59d166036741e3f5@mail.gmail.com>
	<8c0c43de0706280704v2481f636kcec12debeafbbf55@mail.gmail.com>
	<8c0c43de0707032014k645ccb3ftfe9ab40637798481@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="aTCJOP0qgkSGqHWA"
Content-Disposition: inline
In-Reply-To: <8c0c43de0707032014k645ccb3ftfe9ab40637798481@mail.gmail.com>
User-Agent: Mutt/1.5.16 (2007-06-11)
X-bounce-key: webpack.hosteurope.de;uwe@hermann-uwe.de;1183578471;b05a070d;
X-detected-kernel: Linux 2.6 (newer, 1)
Subject: Re: CD-ROM booting staus update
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
X-List-Received-Date: Wed, 04 Jul 2007 19:47:54 -0000


--aTCJOP0qgkSGqHWA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Jul 03, 2007 at 11:14:40PM -0400, Alex Roman wrote:
> On 28/06/07, Alex Roman <alex.roman@gmail.com> wrote:
>> That being said, I will clean up the code I have so far and send it as
>> a patch for review ASAP (tonight or tomorrow latest)...
>
> I've cleaned up the code and created a patch which will enable allow
> booting from the first CD-ROM on a system. This is my first patch so I
> checked my code many times... hopefully it won't cause unwanted side
> effects, and hopefully my patch is in the correct format.
>
> This patch adds support for CD-ROM devices in biosdisk.c (cd0, cd1,
> etc). It also adds 2 new files, eltorito.c and .h which implement a
> command which will boot from the first CD-ROM device, cd0.

Quick question:

Does the code require a BIOS to work, i.e., do you rely on BIOS
callbacks in the CDROM code? It would be great if you would _not_ do
that, but instead use/write a small CDROM driver which directly accesses the
hardware. This would make it possible to use grub2 with modern firmware
implementations such as LinuxBIOS (www.linuxbios.org), which do not
provide the legacy BIOS callbacks. Let the BIOS die it's well-deserved deat=
h.


Thanks for considering, Uwe.
--=20
http://www.hermann-uwe.de  | http://www.holsham-traders.de
http://www.crazy-hacks.org | http://www.unmaintained-free-software.org

--aTCJOP0qgkSGqHWA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQFGi/loXdVoV3jWIbQRAmW9AJ9STqG8WIglAHVh5qz9wbWLVf/zLwCeN+B7
1AVED0nEiXwJtAyK4ef9P1w=
=8R9q
-----END PGP SIGNATURE-----

--aTCJOP0qgkSGqHWA--


