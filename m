Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QjKqM-0005tv-6b
	for mharc-grub-devel@gnu.org; Tue, 19 Jul 2011 20:40:54 -0400
Received: from eggs.gnu.org ([140.186.70.92]:44606)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QjKqI-0005tP-JQ
	for grub-devel@gnu.org; Tue, 19 Jul 2011 20:40:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QjKqG-0000vK-0i
	for grub-devel@gnu.org; Tue, 19 Jul 2011 20:40:50 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:52059)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QjKqF-0000uy-Hn
	for grub-devel@gnu.org; Tue, 19 Jul 2011 20:40:47 -0400
Received: by wwf22 with SMTP id 22so3712358wwf.30
	for <grub-devel@gnu.org>; Tue, 19 Jul 2011 17:40:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=g0T2kgd2CwWBm98tdb3bDI7+O+ecljgod+uZGdG7noc=;
	b=ahwUp5UdO+fCp4W/lk0eUjWBAhNwe7ZTozBu0usYxju9wLu5NugTGyCYPE9Cp0I0jP
	tuiHDJVapHmjGeiIShn2Z+NjK0SbJWtGzIidjDrMAqgIAvbjw49gQ/xErimZeQJ9coZv
	wkw1RR87mTH+IAIXuaCLqXJeJ/ioFlu53EZq4=
Received: by 10.216.8.204 with SMTP id 54mr6739711wer.92.1311122444579;
	Tue, 19 Jul 2011 17:40:44 -0700 (PDT)
Received: from debian.x201.phnet (119-70.62-81.cust.bluewin.ch [81.62.70.119])
	by mx.google.com with ESMTPS id r48sm3374936weq.2.2011.07.19.17.40.42
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 19 Jul 2011 17:40:43 -0700 (PDT)
Message-ID: <4E262409.7020703@gmail.com>
Date: Wed, 20 Jul 2011 02:40:41 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.18) Gecko/20110626 Iceowl/1.0b2 Icedove/3.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Alternative booting method for grub2
References: <20070608040212.GA2257@ws3.vdp.com> <4E2565C3.6010901@gmail.com>
In-Reply-To: <4E2565C3.6010901@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig3BE17854B7DD91A61713CF56"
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
X-List-Received-Date: Wed, 20 Jul 2011 00:40:52 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig3BE17854B7DD91A61713CF56
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 19.07.2011 13:08, =EA=B9=80=EB=AF=BC=EC=A4=80 wrote:
> If I command
> grub-mkimage -d . -o core.img pc fat ntfs
>
Just use grub-install
> The result is
>
> Target format not specified (use the -O option).=20
> Try `grub-mkimage --help' for more information
>
> How can I create a kernel?
>
> Thanks.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig3BE17854B7DD91A61713CF56
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4mJAkACgkQNak7dOguQgnUSAD/cMUiQNPOoXmdJGoLMxQKAzWO
FudnF411iiHpacVvpgcBAKpU3Ba10Irlvy4qaKf5zZzncqkMN4NEzUVUKLCZ+Q5p
=cCUL
-----END PGP SIGNATURE-----

--------------enig3BE17854B7DD91A61713CF56--

