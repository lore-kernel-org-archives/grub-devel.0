Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R9CBe-0004qR-NA
	for mharc-grub-devel@gnu.org; Thu, 29 Sep 2011 04:41:46 -0400
Received: from eggs.gnu.org ([140.186.70.92]:44410)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R9CBX-0004mF-2K
	for grub-devel@gnu.org; Thu, 29 Sep 2011 04:41:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R9CBS-0000f8-No
	for grub-devel@gnu.org; Thu, 29 Sep 2011 04:41:38 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:52325)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R9CBS-0000f0-FY
	for grub-devel@gnu.org; Thu, 29 Sep 2011 04:41:34 -0400
Received: by wwp14 with SMTP id 14so469183wwp.30
	for <grub-devel@gnu.org>; Thu, 29 Sep 2011 01:41:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=JDA6LLQM8rBw4G7nfAwUw8wFjhZff6d3W0sTjmwuSzk=;
	b=tuVLwRWamYoz6LmBi+D5996WfydYyvWQqQ+IpAdg0vM8lvYKxQ3kqBaSdUO1v/26MF
	vCdXJ/x4GJ5MKqKaTajs4zvGguqpv3H5pKXieorMm1acnYtQ+ZrJHGAeFiut0eVl7b/y
	N0xcpYFO3uUag4o5SKAw/LDU3bIl4vwsAM67c=
Received: by 10.227.55.65 with SMTP id t1mr6677041wbg.112.1317285693580;
	Thu, 29 Sep 2011 01:41:33 -0700 (PDT)
Received: from debian.x201.phnet (public-docking-hg-6-254.ethz.ch.
	[129.132.216.254])
	by mx.google.com with ESMTPS id gd6sm1411604wbb.1.2011.09.29.01.41.31
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 29 Sep 2011 01:41:32 -0700 (PDT)
Message-ID: <4E842F3A.8070907@gmail.com>
Date: Thu, 29 Sep 2011 10:41:30 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.21) Gecko/20110831 Iceowl/1.0b2 Icedove/3.1.13
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH 1/2] Undefine GRUB_UTIL in grub-core/lib/crypto.c for
	MINGW32	as termios is not supported.
References: <4E7A574C.3090901@dell.com>
In-Reply-To: <4E7A574C.3090901@dell.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigFC8595F5B62413CF332626A6"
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
X-List-Received-Date: Thu, 29 Sep 2011 08:41:43 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigFC8595F5B62413CF332626A6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Rejected for the reasons already explained.
On 21.09.2011 23:29, Mario Limonciello wrote:
> =3D=3D=3D modified file 'ChangeLog'
> --- ChangeLog   2011-09-21 20:39:06 +0000
> +++ ChangeLog   2011-09-21 21:00:59 +0000
> @@ -4,6 +4,8 @@
>         * No realpath on mingw32.  Instead use _fullpath.
>         * Strip trailing slashes on PHYSICALDRIVE%d paths when making
>         Windows CreateFile calls.
> +       * Undefine GRUB_UTIL in grub-core/lib/crypto.c for MINGW32 as
> +       termios is not supported.
>
>  2011-09-17  Gr=C3=A9goire Sutre <gregoire.sutre@gmail.com>
>
>
> =3D=3D=3D modified file 'grub-core/lib/crypto.c'
> --- grub-core/lib/crypto.c      2011-04-24 15:15:55 +0000
> +++ grub-core/lib/crypto.c      2011-09-21 21:00:59 +0000
> @@ -23,6 +23,12 @@
>  #include <grub/term.h>
>  #include <grub/dl.h>
>
> +/* mingw32 does not support termios as required
> +   by GRUB_UTIL throughout this file*/
> +#ifdef __MINGW32__
> +#undef GRUB_UTIL
> +#endif
> +
>  #ifdef GRUB_UTIL
>  #include <termios.h>
>  #include <stdlib.h>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigFC8595F5B62413CF332626A6
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk6ELzoACgkQNak7dOguQgmoAQD/RWqvHP5G7Zck/0ckUlEHpweb
8esttAVkAB05HksIQIwA/jWIDgcd9wtGBXZ4Q8aeziEcxx0Gvtcx/VWkSW5bVh6A
=Nir7
-----END PGP SIGNATURE-----

--------------enigFC8595F5B62413CF332626A6--

