Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VaUp3-0001PA-Mf
	for mharc-grub-devel@gnu.org; Sun, 27 Oct 2013 14:12:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47265)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VaUow-0001OI-IL
	for grub-devel@gnu.org; Sun, 27 Oct 2013 14:12:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VaUor-0008Ep-6M
	for grub-devel@gnu.org; Sun, 27 Oct 2013 14:12:14 -0400
Received: from mail-ea0-x232.google.com ([2a00:1450:4013:c01::232]:53494)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VaUoq-0008Ei-VQ
	for grub-devel@gnu.org; Sun, 27 Oct 2013 14:12:09 -0400
Received: by mail-ea0-f178.google.com with SMTP id a15so1734028eae.37
	for <grub-devel@gnu.org>; Sun, 27 Oct 2013 11:12:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=axtREhurDDYboH9YgTKUveFIKZvtW+8gh4CpzvDIrnw=;
	b=zRC5HLindlqNiiaDO5Lnv2fNaE0oxl1VPPMsm/SDMAM0fsziRFqtjHubDG+NR3/JNV
	DbGPKlKE/PPh38WIAH9QlzZzFYhEAF+1FtfD3QqIJgnpDlB6yL9W2LaR4jUbToW5m+4u
	ImHq9aolSNBajuZMLo6Ady4fba3kcNIzy5O7vB35o+lHJoyESNxvlYt08rRcyUpNE2ug
	oithRNUgn5PGpq3IKRyB0TwIJH6LWwQJnsavoAIhwurXBTyq75tyuxtNcKtXB98FHa2v
	TzKwdyZYd8gvL2aJE+65UCAbxGezGdU9KBwfR37hhENYxPxmBZrI775ewGdEykeAzYIH
	wALw==
X-Received: by 10.14.201.9 with SMTP id a9mr18032911eeo.28.1382897528182;
	Sun, 27 Oct 2013 11:12:08 -0700 (PDT)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id j7sm46875877eeo.15.2013.10.27.11.12.07
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 27 Oct 2013 11:12:07 -0700 (PDT)
Message-ID: <526D5777.6070803@gmail.com>
Date: Sun, 27 Oct 2013 19:12:07 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: grub-mkfont/pf2 fonts and licensing question
References: <BLU173-W25520B1BAE3C6CEC45BF79FD0F0@phx.gbl>
In-Reply-To: <BLU173-W25520B1BAE3C6CEC45BF79FD0F0@phx.gbl>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2DGCEMWVOUVDBLAKTWRNA"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::232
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
X-List-Received-Date: Sun, 27 Oct 2013 18:12:20 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2DGCEMWVOUVDBLAKTWRNA
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 27.10.2013 16:01, Gerard Butler wrote:
> If I use grub-mkfont on a font to generate a pf2 font file, does it
> retain the same license and distribution rules as the TrueType version
> of it?
>=20
Yes, such format conversions preserve the license.
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2DGCEMWVOUVDBLAKTWRNA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJtV3cACgkQNak7dOguQgldKgEApqEv8/cQ6tWpmPwDVbjjA9S4
L2NYjZqUuI2N0r+cYA8A/2r9PKhQYmKJcOPz54goAq9ros/0s6UXzScV8VVJQ8Aa
=tuQB
-----END PGP SIGNATURE-----

------enig2DGCEMWVOUVDBLAKTWRNA--

