Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UPGao-0005BU-Fg
	for mharc-grub-devel@gnu.org; Mon, 08 Apr 2013 14:14:58 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50997)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UPGal-00059z-P9
	for grub-devel@gnu.org; Mon, 08 Apr 2013 14:14:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UPGak-0006HD-AF
	for grub-devel@gnu.org; Mon, 08 Apr 2013 14:14:55 -0400
Received: from mail-ee0-f46.google.com ([74.125.83.46]:39084)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UPGaj-0006GA-Ud
	for grub-devel@gnu.org; Mon, 08 Apr 2013 14:14:54 -0400
Received: by mail-ee0-f46.google.com with SMTP id d49so1522369eek.19
	for <grub-devel@gnu.org>; Mon, 08 Apr 2013 11:14:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=WgHL1h5kFh1H7kNvRTaJP5O9Y9KUX0Pc8yezWOnTtpI=;
	b=JlFIxq1SHsqOfeiysyw6D7aJrNXFB+fhSk5lEEmxcGo0UiEBxE4XVLiiuKy+p4UqtP
	2VEikpKHSD873ySB6m92rdCiNfNk4KxHkTxHQx06OcM7W5HcA5835kCWb9+0FSOmgijj
	FKpyceh/OZ7tytG1iG7c2R4fTjMK9JPN3gzGzlD6x29FHekNMNHs8UkxHu6oj6FF+n24
	crNZdiQUMOXGIclAQeV7v3MdkUh2QGcyejoFyeXse5n5S58Yi7s9grtKrbcn1f4DNa6K
	Lvn78B0cX68kiiovZ0HRFt3l29dyaArE6CzJFKUGeL30Lyg/wiYAV8J+cDZWvjlpTX6W
	Lb2w==
X-Received: by 10.15.36.135 with SMTP id i7mr51377512eev.34.1365444893097;
	Mon, 08 Apr 2013 11:14:53 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPS id bj2sm8742013eeb.1.2013.04.08.11.14.52
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 08 Apr 2013 11:14:52 -0700 (PDT)
Message-ID: <5163091B.20508@gmail.com>
Date: Mon, 08 Apr 2013 20:14:51 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 5/7] add imported "FDT" module for flattened device tree
	operations
References: <CAF7UmSz+Fz0ZNhK_UKGZefe=W0qJVEsK0SKrTJwqm_4-F8g5Tw@mail.gmail.com>
	<5158EDEC.1030606@gmail.com> <5159B905.9040601@gmail.com>
In-Reply-To: <5159B905.9040601@gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig62527E69D82A18291FC20298"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.46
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
X-List-Received-Date: Mon, 08 Apr 2013 18:14:57 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig62527E69D82A18291FC20298
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01.04.2013 18:42, Francesco Lavra wrote:

> On 04/01/2013 04:16 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko wrot=
e:
>> Could you put the library itself into a separate tar rather than patch=
?
>=20
> I recall you saying a few months ago that you'd prefer rather without
> libfdt. In fact, libfdt contains much more than what is needed by GRUB.=

> I rewrote the FDT-related functions needed by GRUB (using GRUB's naming=

> convention) and put them in the standalone files grub-core/lib/fdt.c an=
d
> include/grub/fdt.h. The .c file would need to be included in the linux
> loader module. I also changed loader/arm/linux.c to use the new functio=
ns.
> Attached are the needed files; the loader code already contains the
> changes which I proposed in my review of Leif's patch, but supports EFI=

> only, not U-Boot. Also, my code is not completely tested yet, I just
> wanted to send it out to get your feedback.
>=20

Very good. This solves a bunch of problems.

> Regards,
> Francesco
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel




--------------enig62527E69D82A18291FC20298
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFjCRsACgkQNak7dOguQgnvSQEAs51uNEG5fOHc/3bCHu2A0SXm
zp7GzjGdIdMpsQojogoBAKxabiXnDwgbtiGc4fkQg+tU4LchJoGCrtxM5hoSchWm
=9J3c
-----END PGP SIGNATURE-----

--------------enig62527E69D82A18291FC20298--

