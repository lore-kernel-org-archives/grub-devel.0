Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VtkKR-0006Kg-O5
	for mharc-grub-devel@gnu.org; Thu, 19 Dec 2013 15:36:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45356)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VtkKK-0006Do-58
	for grub-devel@gnu.org; Thu, 19 Dec 2013 15:36:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VtkKE-00038X-4L
	for grub-devel@gnu.org; Thu, 19 Dec 2013 15:36:12 -0500
Received: from gmmr6.centrum.cz ([46.255.227.244]:54460)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VtkKD-00038F-TQ
	for grub-devel@gnu.org; Thu, 19 Dec 2013 15:36:06 -0500
Received: from gm-as2.cent (unknown [10.32.3.100])
	by gmmr6.centrum.cz (Postfix) with ESMTP id F0C491A00068F
	for <grub-devel@gnu.org>; Thu, 19 Dec 2013 21:36:01 +0100 (CET)
Received: by gm-as2.cent (Postfix, from userid 65534)
	id DC3B76006B74A; Thu, 19 Dec 2013 21:36:01 +0100 (CET)
X-Original-From: starous@volny.cz
X-Envelope-To: grub-devel@gnu.org
X-Original-IP: 193.86.90.90
Received: from [192.168.6.11] (unknown [193.86.90.90])
	by gm-smtp2.centrum.cz (Postfix) with ESMTPX id BA71BA4024
	for <grub-devel@gnu.org>; Thu, 19 Dec 2013 20:59:39 +0100 (CET)
Message-ID: <52B35030.7060303@volny.cz>
Date: Thu, 19 Dec 2013 20:59:44 +0100
From: =?UTF-8?B?QWxlxaEgTmVzcnN0YQ==?= <starous@volny.cz>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Thunderbird/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Important EHCI bugfix (Re: grub-2.02~beta1 happened)
References: <52B2513C.7070104@gmail.com>
In-Reply-To: <52B2513C.7070104@gmail.com>
X-Enigmail-Version: 1.6
OpenPGP: id=9AEF08D1
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="b6NCeeAHp9TqRSJajKbIx3fH7570vnsdk"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 46.255.227.244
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
X-List-Received-Date: Thu, 19 Dec 2013 20:36:18 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--b6NCeeAHp9TqRSJajKbIx3fH7570vnsdk
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Vladimir,

it would be fine if the bugfix, posted by me in ML thread "EHCI/USBMS
corrections" (12/16/2013), will be included in the final release. It
solves serious bug.

I tested it on four different PCs - it is working fine, I saw no
negative results, and it helps on PCs where the problem, described in
"flash drive timing out, can't boot vmlinuz/initrd (coreboot payload)",
appeared.

Would be nice if the initial reporter "The Gluglug" will do test of this
patch. Do you know him? Could you arrange such test with him? I don't
see any further reaction from his side in ML thread "flash drive timing
out, can't boot vmlinuz/initrd (coreboot payload)".

BR,
Ales

Dne 19.12.2013 02:51, Vladimir '=CF=86-coder/phcoder' Serbinenko napsal(a=
):
> Hello, all. I've just uploaded 2.02~beta1. This also means that we're
> now in freeze. I'm willing to consider exceptions on case-by-case basis=

> but it would be exceptions. The major points to do before release:
> - ARM64 loader.
> - Yeeloong 3A support needs some love.
> - XEN would probably need config adjustments.
> - XNU loader needs fixes.
> - NEWS needs contents.
> - Documentation.
> - Loads and loads of testing and some bugfixes.
> ...=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20


--b6NCeeAHp9TqRSJajKbIx3fH7570vnsdk
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)
Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/

iF4EAREIAAYFAlKzUDEACgkQT72HYprvCNHzUgD+M4s9MlRBLNw6Ch/xQ0/SUQse
VVYpEU+xxbGmhAvHNyUBAKfWewcYaiHyvxjCh7XGt/GTt0U+PtQxnzhvTkypNHYM
=B+zx
-----END PGP SIGNATURE-----

--b6NCeeAHp9TqRSJajKbIx3fH7570vnsdk--

