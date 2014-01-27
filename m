Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W7cNd-0006eg-V1
	for mharc-grub-devel@gnu.org; Sun, 26 Jan 2014 21:56:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51592)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W7cNX-0006U5-1J
	for grub-devel@gnu.org; Sun, 26 Jan 2014 21:56:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W7cNP-0004ML-V1
	for grub-devel@gnu.org; Sun, 26 Jan 2014 21:56:50 -0500
Received: from mail-ee0-x233.google.com ([2a00:1450:4013:c00::233]:55731)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W7cNP-0004LG-OL
	for grub-devel@gnu.org; Sun, 26 Jan 2014 21:56:43 -0500
Received: by mail-ee0-f51.google.com with SMTP id b57so1982101eek.10
	for <grub-devel@gnu.org>; Sun, 26 Jan 2014 18:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=d9zRkkamJjcWpHynADSc/ykam7WI5b0Z0jDEanHZrb0=;
	b=wHfRk6XRh3WK1TR3yJVSgGRSDIIRwoBuBeXMP55VX2FZjKD7fFrtY8Q7lBMrsScLwY
	63ylrXAzTS9zACYzU6rb38nIZZY6txLpLRIXTMjmslebEnvh9+v7K8/nbl4PpAbf/THD
	+tVaxG2DgaZIOjjqIY1UBiSxVZmhPzmIlorz5cl6SsBlnue+wP9jD1L9fbnxQ3cnuBV3
	fUeF/w9bHIhqSUgK5ctUfAHhXWcMgx0Y9WmOnXcZHUY/6Rd814DHHHKfd7PW9IdpEumG
	XByInzMOI0YG1QXV3mzTMcSxj0aijbknHdtPqq0oB14/o0U36aqj0VQgjuMSvH4NLNER
	14ew==
X-Received: by 10.14.69.200 with SMTP id n48mr22794670eed.54.1390791401792;
	Sun, 26 Jan 2014 18:56:41 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id u7sm36505311eep.11.2014.01.26.18.56.40
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 26 Jan 2014 18:56:40 -0800 (PST)
Message-ID: <52E5CAE8.8090103@gmail.com>
Date: Mon, 27 Jan 2014 03:56:40 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Add TARGET_CFLAGS to efiemu link format test
References: <20140126162900.1b2c2b86@crass-Ideapad-Z570>
In-Reply-To: <20140126162900.1b2c2b86@crass-Ideapad-Z570>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="a4AsdSfOOMIgJAC5xhkHPGQcQdKLcqKpu"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::233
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
X-List-Received-Date: Mon, 27 Jan 2014 02:56:56 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--a4AsdSfOOMIgJAC5xhkHPGQcQdKLcqKpu
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.01.2014 23:29, Glenn Washburn wrote:
> Its been a while since I've compiled grub using the latest git.  When I=

> just did, the build now fails in configure when evaluating the efiemu
> link format test (which was being automatically chosen by efiemu
> option being guessed to "yes"). The proximate issue was that the test
> program failed to compile due to a missing include directory (which may=

> be the result of a packaging issue on my machine).
>=20
> Whereas when compiling for the emu platform the efiemu allows for the
> CFLAGS to be affected by the TARGET_CFLAGS environment variable, there
> is no equivalent method to affect the CFLAGS of the test for i386
> platforms.  So I added TARGET_CFLAGS (and TARGET_LDFLAGS) for symmetry
> with the emu platform.
>=20
> The attached patch allowed me to successfully compile with efiemu
> (untested since I don't actually use efiemu).  Perhaps it will be of
> use to others.
>=20
efiemu is compiled in its own environment and using TARGET_CFLAGS on it
would break it in some cases. Please attach the logs of failed attempts.
> Glenn
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--a4AsdSfOOMIgJAC5xhkHPGQcQdKLcqKpu
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLlyugACgkQmBXlbbo5nOvpvwD/aWgaRbiS3xZPQf3hzqUlElt0
sM8SsYuy1pGhgVx0tREA/jrv+OUVU3hDTfbiQEEqOx6yXEkYSW7rKI+kZjJSg7B1
=m/Tf
-----END PGP SIGNATURE-----

--a4AsdSfOOMIgJAC5xhkHPGQcQdKLcqKpu--

