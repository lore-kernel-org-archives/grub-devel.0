Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VrOmP-0007a8-SH
	for mharc-grub-devel@gnu.org; Fri, 13 Dec 2013 04:11:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48321)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VrOmF-0007Yf-EW
	for grub-devel@gnu.org; Fri, 13 Dec 2013 04:11:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VrOm6-00082v-Tg
	for grub-devel@gnu.org; Fri, 13 Dec 2013 04:11:19 -0500
Received: from gmmr1.centrum.cz ([2a00:da80:0:502::2]:42186)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VrOm6-00082m-MQ
	for grub-devel@gnu.org; Fri, 13 Dec 2013 04:11:10 -0500
Received: from gm-as1.cent (unknown [10.32.3.102])
	by gmmr1.centrum.cz (Postfix) with ESMTP id EA1598000A0B
	for <grub-devel@gnu.org>; Fri, 13 Dec 2013 10:11:09 +0100 (CET)
Received: by gm-as1.cent (Postfix, from userid 65534)
	id E15DA1BED7; Fri, 13 Dec 2013 10:11:09 +0100 (CET)
X-Original-From: starous@volny.cz
X-Envelope-To: grub-devel@gnu.org
X-Original-IP: 193.86.90.90
Received: from [192.168.6.11] (unknown [193.86.90.90])
	by gm-smtp1.centrum.cz (Postfix) with ESMTPX id 602FA60049965
	for <grub-devel@gnu.org>; Fri, 13 Dec 2013 10:11:09 +0100 (CET)
Message-ID: <52AACF2C.4070000@volny.cz>
Date: Fri, 13 Dec 2013 10:11:08 +0100
From: =?windows-1252?Q?Ale=9A_Nesrsta?= <starous@volny.cz>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Thunderbird/24.1.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: flash drive timing out,
	can't boot vmlinuz/initrd (coreboot payload)
References: <52A76D6C.6070608@gluglug.org.uk>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F95CEF3@corpappl747.corp.saab.se>
In-Reply-To: <BBCDB0B9B472124D9EED8CB900AA04CA1F95CEF3@corpappl747.corp.saab.se>
X-Enigmail-Version: 1.6
OpenPGP: id=9AEF08D1
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="907GA4O6QWNSsIgxmhwO7575ORreLGFLR"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:da80:0:502::2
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
X-List-Received-Date: Fri, 13 Dec 2013 09:11:27 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--907GA4O6QWNSsIgxmhwO7575ORreLGFLR
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable

Hi,
I probably found the reason of this bad behavior.
Try patch included in ML thread "[PATCH] EHCI/USBMS corrections".
BR,
Ales


--907GA4O6QWNSsIgxmhwO7575ORreLGFLR
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)
Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/

iF4EAREIAAYFAlKqzywACgkQT72HYprvCNHEfgD/bTJ4qbUI6U825VdMtjGPBg3X
34GFrr0Me67YfNVKIXUA/0BMx3spvk3eO+Ncg2G6aB6jYNKPq8emcR8rvIfQ2XPu
=xanJ
-----END PGP SIGNATURE-----

--907GA4O6QWNSsIgxmhwO7575ORreLGFLR--

