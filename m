Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VCniN-0001ZH-4l
	for mharc-grub-devel@gnu.org; Fri, 23 Aug 2013 05:31:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47562)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VCniK-0001YA-Du
	for grub-devel@gnu.org; Fri, 23 Aug 2013 05:31:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VCniF-0000tE-P4
	for grub-devel@gnu.org; Fri, 23 Aug 2013 05:31:28 -0400
Received: from mail-ea0-x22e.google.com ([2a00:1450:4013:c01::22e]:34966)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VCniF-0000t3-IZ
	for grub-devel@gnu.org; Fri, 23 Aug 2013 05:31:23 -0400
Received: by mail-ea0-f174.google.com with SMTP id z15so181086ead.19
	for <grub-devel@gnu.org>; Fri, 23 Aug 2013 02:31:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=PHWjKUZh4xGeStZH96h6jpchyXkH8hMdyp7GBWKcDlA=;
	b=o7UjHfdU73qB3r9bTcW1SHvyi9PxyS31NEEGU/vumoNeFzsqpotn+ThWHFD/xVZr+v
	KxZp0cJCJRZCMHLRerOH173tpmGU5l7/URkgQRPtEVHmxu9WaJuZvaYOOlINqSDcJ8+U
	O/uv8bohujQSMLwkJoksXAXMjypiASBg7oJ2acYn5fCAMI6uaEs8WJC3ziZAzBEOFiSe
	Tp/2gzEO0te88Qb97r9wRxQsx/lTVk1UgbM6JCdN/wkr8cKw7xZEGF+FDlPj8wm+iB1u
	z4ywMycfS68FKCecSgCiZl4KzobMxVQAZx3Lw+k2M+fDSPp+tMqexZ3Y7FOKXpouCuz6
	uFVg==
X-Received: by 10.14.183.2 with SMTP id p2mr25083090eem.44.1377250282257;
	Fri, 23 Aug 2013 02:31:22 -0700 (PDT)
Received: from ?IPv6:2001:67c:10ec:3f42:8000::10ba?
	([2001:67c:10ec:3f42:8000::10ba])
	by mx.google.com with ESMTPSA id i1sm23494787eeg.0.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 23 Aug 2013 02:31:21 -0700 (PDT)
Message-ID: <52172BDA.4030409@gmail.com>
Date: Fri, 23 Aug 2013 11:31:06 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130630 Icedove/17.0.7
MIME-Version: 1.0
To: Ilya Bakulin <Ilya_Bakulin@genua.de>
Subject: Re: GRUB2 on OpenBSD 5.3-amd64: linking problem
References: <201308091537.37473.Ilya_Bakulin@genua.de>
	<52150FC5.3040109@gmail.com> <52165590.4050207@gmail.com>
	<201308231126.22583.Ilya_Bakulin@genua.de>
In-Reply-To: <201308231126.22583.Ilya_Bakulin@genua.de>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2GEARQPARVCVXFOLDJIOE"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22e
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 23 Aug 2013 09:31:29 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2GEARQPARVCVXFOLDJIOE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 23.08.2013 11:26, Ilya Bakulin wrote:
> On Thursday 22 August 2013 20:16:48 Vladimir '=CF=86-coder/phcoder' Ser=
binenko=20
> wrote:
>> On 21.08.2013 21:06, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:=

>>> Based on your work, current WIP patch. I've committed some parts of y=
our
>>> patch as well as my own fixes. Remainder is attached
>>> Current problems:
>>> -double/float is mostly a kludge
>>> -build-grub-mkfont
>>> -nm on OpenBSD doesn't accept same options as GNU one.
>>
>> Only the first problem still remains.
>=20
> I have just tested the compilation of the latest revision (5148) and co=
nfirm=20
> that it compiles OK!
> There is a warning about random generator not being secure in=20
> util/grub-mkpasswd-pbkdf2.c, which may be supressed by adding "&& ! def=
ined=20
> (__OpenBSD__)" to the defines list.
To do this we need a confirmation that reading from /dev/urandom is
indeed the right way to access PRNG on OpenBSD and that it gives us
cryptographically good random.


------enig2GEARQPARVCVXFOLDJIOE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlIXK98ACgkQNak7dOguQglfqQEAi/XyosomPFZkDzXhbWdgh3A2
en/eqqbvheQY4dHPamgA/3uI63oe7sbCkZJ/TK5r3kM9g1NluqbEyf0s/kYUlApI
=MUn4
-----END PGP SIGNATURE-----

------enig2GEARQPARVCVXFOLDJIOE--

