Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMMBE-0006ne-NV
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 12:32:00 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38098)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMMB7-0006Wl-KA
	for grub-devel@gnu.org; Mon, 23 Apr 2012 12:31:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMMB1-0007Me-EJ
	for grub-devel@gnu.org; Mon, 23 Apr 2012 12:31:53 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:49796)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMMB1-0007MM-5J
	for grub-devel@gnu.org; Mon, 23 Apr 2012 12:31:47 -0400
Received: by werj55 with SMTP id j55so9831813wer.0
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 09:31:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=2/8YFyQeURztrSZZPHp2Xj2pzGObXp4eXGMvJH/y0L0=;
	b=MNU6EJ9AAcsrkG/ap4hddoNe2y/4zwMZ9hCbipnkDZmoPGK+zj3j5/m+jHnZr0GVpA
	Ybzg1oD2KX3SoKsvBvofWLXSpiqukv9ZdNbfQTH9E1eu4+YxCzfioTf61efoAw5tXwgX
	N6uWhmAKAzXopfLMkaOCHH1uTsLx1Qpxm7iG/k28fK0sZI8qhAAxEqKgsgbsdpp0Vsai
	L2P1H7UyF2SIuduLALdOHc9tnwkFsAYOAhtRysfLMBbJ1O0WEaWLyZ0leF9IP2R+WaOH
	3babUP4zUcCxJsFCgqt+Z+CNcVoYyC07+B1q6OQu9XzYl5S1tBjpGGouOdP7Ge1auIvT
	3bcQ==
Received: by 10.180.104.65 with SMTP id gc1mr22931259wib.13.1335198705072;
	Mon, 23 Apr 2012 09:31:45 -0700 (PDT)
Received: from debian.x201.phnet (1-234.197-178.cust.bluewin.ch.
	[178.197.234.1])
	by mx.google.com with ESMTPS id n20sm36583948wiw.5.2012.04.23.09.31.37
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 23 Apr 2012 09:31:38 -0700 (PDT)
Message-ID: <4F9583E7.8060500@gmail.com>
Date: Mon, 23 Apr 2012 18:31:35 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] bug fix for ntfs
References: <CAF-6-Q2=O+waSt9jaWvEzMHj5iHRBFP7TejncQ8n-S6X4Weuqw@mail.gmail.com>
	<4F956F96.6030502@gmail.com>
	<CAF-6-Q0BtFC6S0fdoUz+yRL=NGVzHBAduHcgE2OJfLBLEPJ-RA@mail.gmail.com>
	<4F957816.9030104@gmail.com>
	<CAF-6-Q0RSmZfx1hYShNjhi=eG_Dkn=8NBDB+FehEsnxv5Gj5_g@mail.gmail.com>
In-Reply-To: <CAF-6-Q0RSmZfx1hYShNjhi=eG_Dkn=8NBDB+FehEsnxv5Gj5_g@mail.gmail.com>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig5CE9676EEFC2CBCB3ECFDF52"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Mon, 23 Apr 2012 16:31:59 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig5CE9676EEFC2CBCB3ECFDF52
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 23.04.2012 18:03, Bean wrote:
> Hi,
>
> 2012/4/23 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com=
>:
>> Have you tried with ntfs-3g?
>> Also if the problem is with only one directory, it's better if it stay=
s
>> the way it is. The only quirk associated with false assumption about
>> case-sensitivity is the need to reference the name in correct case whi=
ch
>> should be done anyway. If you wrongly assume case insensitivity some
>> files may become inaccessible with is more serious.
>> OS may forbid some file names without it being FS limitation (converse=
ly
>> OS may fail to enforce FS limitation like an old trick with ".." in th=
e
>> root directory)
>>
> I did some testing and found more serious issue, it seems directories
> like Windows, Users has disappeared. I need more testing to find the
> problem.
"disappeared" as in "no longer visible in GRUB"? Do you have a way to
recreate. If so we could add it to (unreleased) FS tests.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig5CE9676EEFC2CBCB3ECFDF52
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF0EAREKAAYFAk+Vg+cACgkQNak7dOguQgmmdQEAj022ypji89+yW56VIxB42vTU
PyDpXqE4ooqEWGG8m0gA9RoyJYP7rXsXz8PrXRd0j162tEPk2aAdMHXSFyXcpmQ=
=g6s4
-----END PGP SIGNATURE-----

--------------enig5CE9676EEFC2CBCB3ECFDF52--

