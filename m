Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WF9bW-0006Y2-Gi
	for mharc-grub-devel@gnu.org; Sun, 16 Feb 2014 16:50:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36001)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1WF9bO-0006Xu-72
	for grub-devel@gnu.org; Sun, 16 Feb 2014 16:50:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1WF9bG-0000jb-Tv
	for grub-devel@gnu.org; Sun, 16 Feb 2014 16:50:18 -0500
Received: from mailgw.hacom.cz ([217.170.96.19]:42683)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1WF9bG-0000ia-Mi
	for grub-devel@gnu.org; Sun, 16 Feb 2014 16:50:10 -0500
Received: from [192.168.6.11] (unknown [193.86.90.90])
	(using TLSv1 with cipher DHE-RSA-AES128-SHA (128/128 bits))
	(No client certificate requested)
	by mail.generalnet.cz (Postfix) with ESMTPS id 1E973A9B
	for <grub-devel@gnu.org>; Sun, 16 Feb 2014 22:50:07 +0100 (CET)
Message-ID: <5301328E.3020506@volny.cz>
Date: Sun, 16 Feb 2014 22:50:06 +0100
From: =?ISO-8859-2?Q?Ale=B9_Nesrsta?= <starous@volny.cz>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Thunderbird/24.3.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Help me please!
References: <CAP0tArCJ4HynAs-dstEFasE4AYZs2Om+WtdwEv4VkLDqG9xrSQ@mail.gmail.com>
In-Reply-To: <CAP0tArCJ4HynAs-dstEFasE4AYZs2Om+WtdwEv4VkLDqG9xrSQ@mail.gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="APQswUEj6gcnqrJ7RXpDQXLAjWR6DRgvn"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 217.170.96.19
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
X-List-Received-Date: Sun, 16 Feb 2014 21:50:25 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--APQswUEj6gcnqrJ7RXpDQXLAjWR6DRgvn
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable

Hi Juan,

I fully agree with Gregg Levine remarks.

But, for the first look, I maybe see your mistake in GRUB "serial"
command, so there is my first aid:

> but when I write "serial --speed=3D115200 --word=3D8 --parity=3Dno --st=
op=3D1 usb0"
> this print it:
>=20
> "serial port 'usb0' is not found"

Try "serial_usb0" instead of "usb0".

BR,
Ales



--APQswUEj6gcnqrJ7RXpDQXLAjWR6DRgvn
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)
Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/

iF4EAREIAAYFAlMBMo4ACgkQT72HYprvCNEaXwD8DPKnoLkKF6pvitTrsgRNigTt
HMdvh3RWG01CRCkm9F4A/3+zuPYlnW35dZqfw+vSq2urcXhzt/5q1Fweyg8vu6+h
=Xgl9
-----END PGP SIGNATURE-----

--APQswUEj6gcnqrJ7RXpDQXLAjWR6DRgvn--

