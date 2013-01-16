Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TvNup-00039x-2y
	for mharc-grub-devel@gnu.org; Wed, 16 Jan 2013 03:00:07 -0500
Received: from eggs.gnu.org ([208.118.235.92]:34634)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TvNui-00037A-UG
	for grub-devel@gnu.org; Wed, 16 Jan 2013 03:00:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TvNui-00029J-1z
	for grub-devel@gnu.org; Wed, 16 Jan 2013 03:00:00 -0500
Received: from mail-ee0-f51.google.com ([74.125.83.51]:45974)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TvNuh-00029C-Rr
	for grub-devel@gnu.org; Wed, 16 Jan 2013 02:59:59 -0500
Received: by mail-ee0-f51.google.com with SMTP id d17so466713eek.38
	for <grub-devel@gnu.org>; Tue, 15 Jan 2013 23:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=UpjF3I1GG9JHdwL0HAp1+RD4HL8xNwIoVf/VQ+FS1kA=;
	b=iRaSQo38PIKrs15yPMM8yeAQBveG9bovxVWbOMnaYJb8Pdc7GXGz/sDxrvXGd9PcqT
	gtox+LfYG0GX6BmoOsZcnKfLqbzi0WXxtg77qY8L0j90Ng+XupHnkX+2WG2IceUGMnjN
	gr54xdl91cwOTBiz2dd6rJAmMS4ZAlHc+6E+3xqEV1pz5wx4Tto5XLdhZj9rMFdEnkrf
	jfGA4+yZQRnwRBNMrg2Szg0lJnJU9se6AC5KbuPOmeraz+ZYs7NFgEVMDR0+Urqxd59s
	CfgRiMzpe3QthAF+1EFoUvF4ObRGDTKcoegNioT1uAZceXVFTCUsYW+okCJX1l77FehM
	3fAA==
X-Received: by 10.14.205.199 with SMTP id j47mr636543eeo.26.1358323198885;
	Tue, 15 Jan 2013 23:59:58 -0800 (PST)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id 46sm28413665eeg.4.2013.01.15.23.59.57
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 15 Jan 2013 23:59:57 -0800 (PST)
Message-ID: <50F65DF8.9030603@gmail.com>
Date: Wed, 16 Jan 2013 08:59:52 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.11) Gecko/20121122 Icedove/10.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Enabling DragonFly BSD disklabel64 read support
References: <CAG=dCO0h9+4hej27PGG-2nVTNud11e5K4HE1p_x00LnbmMgjqg@mail.gmail.com>
In-Reply-To: <CAG=dCO0h9+4hej27PGG-2nVTNud11e5K4HE1p_x00LnbmMgjqg@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig024EADBD42931E5BD578805A"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.51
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
X-List-Received-Date: Wed, 16 Jan 2013 08:00:06 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig024EADBD42931E5BD578805A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> - The source code includes some grub_dprintf diagnostics, but neither
> the tests nor running grub_shell shows any of this output. What's the
> proper way of enabling these diagnostic messages?

Setting debug variable.
E.g. debug=3Dall or debug=3Dusb

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig024EADBD42931E5BD578805A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlD2XfgACgkQNak7dOguQgk0RgD/WlS6c6WeAWCNJrOteOajHKN8
Jx3u/NfFvCTB7ndfvKwA/3w1Nx97LAbuFP8+Q1vHvIsLXAkhBdbI69GvvUVwpz8V
=3gnS
-----END PGP SIGNATURE-----

--------------enig024EADBD42931E5BD578805A--

