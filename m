Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VYJIU-0008Vz-AB
	for mharc-grub-devel@gnu.org; Mon, 21 Oct 2013 13:29:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54474)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VYJIK-0008Tq-7c
	for grub-devel@gnu.org; Mon, 21 Oct 2013 13:29:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VYJIB-0006Ck-Qg
	for grub-devel@gnu.org; Mon, 21 Oct 2013 13:29:32 -0400
Received: from mail-ee0-x230.google.com ([2a00:1450:4013:c00::230]:35393)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VYJIB-0006CH-JI
	for grub-devel@gnu.org; Mon, 21 Oct 2013 13:29:23 -0400
Received: by mail-ee0-f48.google.com with SMTP id e50so2317149eek.21
	for <grub-devel@gnu.org>; Mon, 21 Oct 2013 10:29:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=2SvDLb3wTu3GRzUeJg7iMnr/Qh37HIHhEREItKxrCrc=;
	b=pozi+n/QLorphVQTUo0YqyfAzGpwcE0ey5Jtk4yzpvwA1Sjsdf+RNaaVbxcwN3yRnK
	4HVTYDY5WEIuVWNHpNfQtzeOgUm0OY+mg5f9YEXUhQ5ZNS5EuWPVTB1uifnJdYVTw+oO
	/2kabfPId+S5KNRR6QP2AFk50hXussmItWsfc1tsCQ8EYYmsc1JOgq4KSYk7lyEoJtgd
	ETPz+i5qWV2o1m2ZwhK1AvqXk/Y2eRVD0/Sse3mGo589hLW2OG5lhXsas0vIbvQxxhhp
	AulhJAXe1hsrMtYafQ23lJerav00M6t3EvR4Z8rKkbz8C7CU83+Ou2DC65U6w51cl93g
	TnEA==
X-Received: by 10.15.94.201 with SMTP id bb49mr24056857eeb.23.1382376562270;
	Mon, 21 Oct 2013 10:29:22 -0700 (PDT)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	bn13sm46148973eeb.11.2013.10.21.10.29.21 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 21 Oct 2013 10:29:21 -0700 (PDT)
Message-ID: <52656470.20407@gmail.com>
Date: Mon, 21 Oct 2013 19:29:20 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Adding secure boot to the GRUB
References: <CACixeCg_=W2kwKFqzwj+8nNHA=nYw+MKVpWiqzc=ugBJWhFDqQ@mail.gmail.com>
In-Reply-To: <CACixeCg_=W2kwKFqzwj+8nNHA=nYw+MKVpWiqzc=ugBJWhFDqQ@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2XKGNEPAAKBCTIHHHNOBO"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::230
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
X-List-Received-Date: Mon, 21 Oct 2013 17:29:40 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2XKGNEPAAKBCTIHHHNOBO
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


On 21.10.2013 17:04, Vijayakumar Venganti wrote:
> Hi Friends,
>=20
> I want to add "secure boot" library to the GRUB boot loader to sign the=

> linux image.
>=20
> My secure boot code base is=20
>        Secure boot Directoty -> contains set of .C and .H file and a
> "Make file" which generates a BINARY under  /bin folder.=20
> When it is integrated with GRUB i want to pass the linux image to the
> secure boot binary to sign the Linux image.
>=20
I don' understand what you say but GRUB has its own signature
verification. Consult manual and ML discussions for more details.

> I will be grateful for the immediate response as i am blocked on this i=
ssue.
>=20
This isn't appropriate when you ask for free assistance. Other people
have different priorities than you.


------enig2XKGNEPAAKBCTIHHHNOBO
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJlZHAACgkQNak7dOguQgmGtAD9FA8EcLFPSZqYSE1Eel2PqM6V
RIneMXIxfba4CqtAQlsA/iCOb+1iDhTf3B11FQOsjZxapkApYX/x8ttoHRPfKCok
=JSxg
-----END PGP SIGNATURE-----

------enig2XKGNEPAAKBCTIHHHNOBO--

