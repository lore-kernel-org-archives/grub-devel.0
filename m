Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vl0oc-0007KC-IW
	for mharc-grub-devel@gnu.org; Mon, 25 Nov 2013 13:23:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39492)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vl0oV-0007I5-TO
	for grub-devel@gnu.org; Mon, 25 Nov 2013 13:23:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vl0oQ-0004vd-IG
	for grub-devel@gnu.org; Mon, 25 Nov 2013 13:23:15 -0500
Received: from mail-ea0-x229.google.com ([2a00:1450:4013:c01::229]:55801)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vl0oQ-0004vU-Ai
	for grub-devel@gnu.org; Mon, 25 Nov 2013 13:23:10 -0500
Received: by mail-ea0-f169.google.com with SMTP id l9so2776843eaj.0
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 10:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=8EoXbg8/wheJuNJ1Q1ZsYdnX6dxkcZrF+cA9qqAheeE=;
	b=ASSfg8BE1b+1J5+BKHW/7MEh7ENLFI9CoQyHZJuP7+643otXN+xq+yZ9vGx2+D3zd4
	Cpz7s5gUlyEQxIdEnkiIB5AUQlft5hR/JaJJHy0jzODdOp/grBa9+Z3qe5yLFVxh4oJd
	LZniCokR/ddWcpbTFEYYY7+pMMkTApvpOfvWTGtKXaCmK88gBb0PPZLsH5/FdH0zxEEx
	EHUHdcIy6820vucWWe4BwYmBCq0hJj9mB0hszo8tESPSeZizCtzeek2/ufecPtsRKues
	7T6ZCJnykf/tQHHhhIdf/VCXPnURTm0VhENSaEBG+bkco3pRM8Qcs72hYj4BV5v1pW9A
	SWjg==
X-Received: by 10.14.215.199 with SMTP id e47mr7193eep.107.1385403789496;
	Mon, 25 Nov 2013 10:23:09 -0800 (PST)
Received: from [192.168.1.121] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id v45sm1303458eef.11.2013.11.25.10.23.07
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 25 Nov 2013 10:23:08 -0800 (PST)
Message-ID: <5293958A.3090703@gmail.com>
Date: Mon, 25 Nov 2013 19:23:06 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: 2.02 Release roadmap
References: <52938FB1.3000108@gmail.com>
	<CAKCeAn--L46t=OSFx3KrOmuckGHrfYHXCHcDr6S+yXfKAX4ENw@mail.gmail.com>
In-Reply-To: <CAKCeAn--L46t=OSFx3KrOmuckGHrfYHXCHcDr6S+yXfKAX4ENw@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2MMFXDRUOITFRCNVNGKOO"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::229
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
X-List-Received-Date: Mon, 25 Nov 2013 18:23:21 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2MMFXDRUOITFRCNVNGKOO
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 25.11.2013 19:14, SevenBits wrote:
> It is too late, then, to submit a patch adding a new command to GRUB?
> I've been meaning to submit it but have been busy... it's already done
> and everything, just want to see if I can get upstream. :)
>=20
It's not frozen yet (see the date). Then, of course, it depends on how
big and intrusive the code is.
>=20
> On Mon, Nov 25, 2013 at 12:58 PM, Vladimir '=CF=86-coder/phcoder' Serbi=
nenko
> <phcoder@gmail.com <mailto:phcoder@gmail.com>> wrote:
>=20
>     Hello, all. It's time to start gearing towards 2.02 release
>     - 2.01 number will be skipped in order to follow odd/even conventio=
n for
>     release/git.
>     On 17th December will be the feature freeze, after it only bugfixes=
 and
>     documentation will be committed.
>     Release will be when we're confifent enough in absence of major bug=
s.
>     Features I expect to go in before freeze:
>     - Leif Lindholm's arm64 port: it's pretty complete from what I saw.=

>     - multiboot2 extension to skip teminating boot services
>     - mac HFS+ install
>     - yeeloong 3A support (almost done)
>     - grub-file
>     - truecrypt
>     - Andrey's inline inode patch
>=20
>     In case anyone has unreviewed patches please inform me as soon as
>     possible (mail could have been lost or I might have forgotten some
>     of them)
>=20
>=20
>     _______________________________________________
>     Grub-devel mailing list
>     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2MMFXDRUOITFRCNVNGKOO
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKTlYsACgkQmBXlbbo5nOscsgD9HD2myMlJYGrmaovBvyTbndr0
Po5WR9ZlZSqUlGp2xXkA/3gEHLyiHE/rVkhEuk2zM7exd7KJYYGiglOHa7E2NAiQ
=Uu94
-----END PGP SIGNATURE-----

------enig2MMFXDRUOITFRCNVNGKOO--

