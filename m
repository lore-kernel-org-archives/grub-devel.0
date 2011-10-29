Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RK5Oi-0004eu-S1
	for mharc-grub-devel@gnu.org; Sat, 29 Oct 2011 05:40:16 -0400
Received: from eggs.gnu.org ([140.186.70.92]:46820)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RK5Oh-0004eo-3R
	for grub-devel@gnu.org; Sat, 29 Oct 2011 05:40:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RK5Og-00054c-0z
	for grub-devel@gnu.org; Sat, 29 Oct 2011 05:40:15 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:34640)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RK5Of-0004un-RW
	for grub-devel@gnu.org; Sat, 29 Oct 2011 05:40:13 -0400
Received: by mail-ww0-f49.google.com with SMTP id 3so50637wwe.30
	for <grub-devel@gnu.org>; Sat, 29 Oct 2011 02:40:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=n+I5eBdTVuaHIqbJcgoDCqgCkObHtDZlu/bqOglh9Po=;
	b=TsTku7+kUYtOOeH0RSqB9GTyF7tEKHUG8mIRssw+eM1vrviLVgb0VVDGDbZQhM2G1z
	Vi3kVeX8uFP4yDe3CBELvNTbbSeVx1JWiditJNFk+XsRKcnuEDLaVC1nSvy32Iz7CPdx
	DJLhAkvFXZs13c30vudyWISJZHy4qxeXRIL1k=
Received: by 10.216.14.145 with SMTP id d17mr582486wed.85.1319881211659;
	Sat, 29 Oct 2011 02:40:11 -0700 (PDT)
Received: from debian.x201.phnet (gprs21.swisscom-mobile.ch. [193.247.250.21])
	by mx.google.com with ESMTPS id b5sm20279505wbh.4.2011.10.29.02.40.09
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 29 Oct 2011 02:40:10 -0700 (PDT)
Message-ID: <4EABC9F7.6080702@gmail.com>
Date: Sat, 29 Oct 2011 11:40:07 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111005 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: #Patch : additional suffix for initrd files.
References: <CAL0=0H3+hG05BGKnVZUMaqbC156exx5XqxN0DXp8ofS4nyDicw@mail.gmail.com>
In-Reply-To: <CAL0=0H3+hG05BGKnVZUMaqbC156exx5XqxN0DXp8ofS4nyDicw@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig5398E3AAC51EEFD698615749"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Sat, 29 Oct 2011 09:40:16 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig5398E3AAC51EEFD698615749
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 29.10.2011 08:33, crocket wrote:
> The patch is attached to this message and just modifies one line, so
> it can be applied manually.
> And it is against revision 3455.
Where are such suffixes used?
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig5398E3AAC51EEFD698615749
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk6ryfcACgkQNak7dOguQgmW2wD/ZnDVujk6RGRfF8OfuJIlcrTB
w96xZlnQqazFFQVn5mUA/iiA3Kf2Cwh6cEK/0j5TjS7ibL/wJqoVx4q4tLxoqVvW
=EFOi
-----END PGP SIGNATURE-----

--------------enig5398E3AAC51EEFD698615749--

