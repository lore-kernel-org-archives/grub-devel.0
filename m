Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfaLE-0005Cs-3S
	for mharc-grub-devel@gnu.org; Sun, 10 Nov 2013 14:06:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50157)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfaL7-0005Bc-Ur
	for grub-devel@gnu.org; Sun, 10 Nov 2013 14:06:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfaL2-0000l4-Vq
	for grub-devel@gnu.org; Sun, 10 Nov 2013 14:06:29 -0500
Received: from mail-ee0-x22e.google.com ([2a00:1450:4013:c00::22e]:51230)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfaL2-0000kO-Oe
	for grub-devel@gnu.org; Sun, 10 Nov 2013 14:06:24 -0500
Received: by mail-ee0-f46.google.com with SMTP id b57so2014048eek.5
	for <grub-devel@gnu.org>; Sun, 10 Nov 2013 11:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=qMzUZi5l/dYndK2KfeL6K5Cv37IjmNvBFrILJM40hII=;
	b=bHuL89LUM2Rx9iNMg88xBeaHoRtJrQaPzlgERYl/FrKzz97I4e89f5LALn8UujQwbO
	M44cHJ2zc6IqFRx+WzKlIdkuW9cjeKSJENo7RUpuBzxZ+JamCMoJcgLKDK5UPtcZDojE
	gqbb9P5KmzT05jyyM497msLQ1KH+tH2s5PktrMWOwIFkfnz1NkwxtTaBduxQhrIt96kV
	jECCnfi1MjIRq51hRlcXgQy4V7UQfqqG4y98nHXsgQ/pyNrRBTMO5cmnSLh4V7FQ+mJj
	QDHjUk79cKSIrRIyS1o8j1LH1h//yWrj2PYIqqIimwrAIkEyggTkb52PYRoZh58YQhde
	D4cA==
X-Received: by 10.14.113.137 with SMTP id a9mr30223624eeh.3.1384110383827;
	Sun, 10 Nov 2013 11:06:23 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id e13sm52697848eeu.4.2013.11.10.11.06.22
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 10 Nov 2013 11:06:23 -0800 (PST)
Message-ID: <527FD92C.5040200@gmail.com>
Date: Sun, 10 Nov 2013 20:06:20 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: grub2 boot root-on-zfs errors
References: <CAPSTsksnEsjLfhjzT1+mXhFmwc4DpiAEQq4eg6Aiyxevfdua_A@mail.gmail.com>
In-Reply-To: <CAPSTsksnEsjLfhjzT1+mXhFmwc4DpiAEQq4eg6Aiyxevfdua_A@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2NKTWKLCACSAQEOSWMSNL"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22e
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
X-List-Received-Date: Sun, 10 Nov 2013 19:06:35 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2NKTWKLCACSAQEOSWMSNL
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10.11.2013 18:50, Beeblebrox wrote:
> @ Vladimir:
>>> This is not quite what I asked. Please attach your config.log
> Apologies, I did not see that request.
>=20
I meant the value of host_os in config.log.
> Anyway, I ran per your suggestion:
> $ ./autogen.sh --disable-werror --target i386-freebsd
autogen has no arguments.
> $ ./configure --disable-werror --target i386-freebsd
> $ gmake
>=20
> Compile completed cleanly, and no install errors. I forgot to set
> USE_GCC=3D4.6 in the gmake line, and grub was compiled with clang, as
> far as I could tell - thought you might find that interesting.
>=20
Shouldn't be a problem. I have successfully compiled GRUB with clang
(even though its size was significantly bigger).
Probably your problem was just missing autogen after update.
If you  recreate the problem please report back and tell if my patch
makes any difference.
> I am at commit 9612ebc00ef5f186e9084b60ceeb1606d34f1d23
> Date:   Sat Nov 9 21:29:11 2013 +0100
>=20
> Will advise results of testing.
>=20
> Thanks and Regards.
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2NKTWKLCACSAQEOSWMSNL
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ/2SwACgkQmBXlbbo5nOv9kQD/d3hwgLYr8Jv2djulPO8XSfhA
flBSeww9LLKzkF9KK9oA/ROe0gH6JDyqIduz+WJHDVgl8b2vIMvA6ZwHGwt+eEBp
=uiZL
-----END PGP SIGNATURE-----

------enig2NKTWKLCACSAQEOSWMSNL--

