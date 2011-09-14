Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R3tNT-00027q-QG
	for mharc-grub-devel@gnu.org; Wed, 14 Sep 2011 13:36:03 -0400
Received: from eggs.gnu.org ([140.186.70.92]:35531)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R3tNQ-00027i-FT
	for grub-devel@gnu.org; Wed, 14 Sep 2011 13:36:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R3tNP-0008Jq-8Z
	for grub-devel@gnu.org; Wed, 14 Sep 2011 13:36:00 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:37741)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R3tNP-0008Ix-2l
	for grub-devel@gnu.org; Wed, 14 Sep 2011 13:35:59 -0400
Received: by wyi11 with SMTP id 11so2025212wyi.0
	for <grub-devel@gnu.org>; Wed, 14 Sep 2011 10:35:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=m2Mho1OZdrOn3dCJRskOILp/wN8RXWfIZpTAj92BmbY=;
	b=GOocefT5ITVNi5tOF+sTUJgxq2z7ADE8qjmv+qSfvtnMFZkVBdEOeG72rfMi1f80/9
	4o068lVkgAl2R9W1soiI2e1r4OWbxlQC+Vjumy5tTstFXDetoJuG+drROX4Okx1oahIK
	mN25v1UepL0ainHy8Xhvm5PyCQcaeYQGsYBss=
Received: by 10.216.19.72 with SMTP id m50mr73142wem.114.1316021757270;
	Wed, 14 Sep 2011 10:35:57 -0700 (PDT)
Received: from debian.x201.phnet (gprs05.swisscom-mobile.ch. [193.247.250.5])
	by mx.google.com with ESMTPS id er8sm4849958wbb.0.2011.09.14.10.35.53
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 14 Sep 2011 10:35:54 -0700 (PDT)
Message-ID: <4E70E5F8.5050900@gmail.com>
Date: Wed, 14 Sep 2011 19:35:52 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.21) Gecko/20110831 Iceowl/1.0b2 Icedove/3.1.13
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Merge request: more-mingw32-support
References: <4E66CB26.5050900@dell.com>
In-Reply-To: <4E66CB26.5050900@dell.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig922BBB5D3EAF4002E7FD0133"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Wed, 14 Sep 2011 17:36:01 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig922BBB5D3EAF4002E7FD0133
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.09.2011 03:38, Mario Limonciello wrote:
> Hello,
>
> I've assembled a small collection of patches that get mingw support a
> little bit futher along, particularly for grub-setup.  With these
> patches i'm able to build a MinGW target by:
>
> # ./autogetn.sh
> # CC=3Di586-mingw32msvc-gcc ./configure --host=3Di586-mingw32msvc
> # make grub-setup.exe
>
> The collection is at this URL :
> https://code.launchpad.net/~superm1/grub/more-mingw32-support
> <https://code.launchpad.net/%7Esuperm1/grub/more-mingw32-support>
> And can be merged from lp:~superm1/grub/more-mingw32-support
>
> Specifically here are links for the individual patches:
> http://bazaar.launchpad.net/~superm1/grub/more-mingw32-support/revision=
/3423
> http://bazaar.launchpad.net/~superm1/grub/more-mingw32-support/revision=
/3424
> http://bazaar.launchpad.net/~superm1/grub/more-mingw32-support/revision=
/3425
> http://bazaar.launchpad.net/~superm1/grub/more-mingw32-support/revision=
/3426
> http://bazaar.launchpad.net/~superm1/grub/more-mingw32-support/revision=
/3427
>
> If requested, i'll be happy to resend all of these as individual
> patches to the mailing list as well.
>
Yes. We need to have the patches go through ML for the record. Some of
your patches are no-brain merge but others are no-brain reject (like
using #undef GRUB_UTIL which is wrong in idea (let's disable the code we
don't seem to use) (it will result in frequent breakage) and
implementation (undefing something completely unrelated)).
Please send one patch per mail
> Thanks,
>
> --=20
> *Mario Limonciello*
> Linux Engineer
> *Dell*| OS Engineering
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig922BBB5D3EAF4002E7FD0133
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk5w5fgACgkQNak7dOguQglwiQEAsQEArrVIIX6DX6G6fSs/Z9D1
HQPUlFP4SvBSrtFN8LMA/2SF3vOruSiZy3GJRwIGYGXg5KNN/M6lyZpaRh19mr4e
=DIRg
-----END PGP SIGNATURE-----

--------------enig922BBB5D3EAF4002E7FD0133--

