Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Tdgij-0001Do-LX
	for mharc-grub-devel@gnu.org; Wed, 28 Nov 2012 07:26:29 -0500
Received: from eggs.gnu.org ([208.118.235.92]:38569)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Tdgih-0001C5-1i
	for grub-devel@gnu.org; Wed, 28 Nov 2012 07:26:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Tdgie-0000Yl-Bz
	for grub-devel@gnu.org; Wed, 28 Nov 2012 07:26:26 -0500
Received: from mail-wi0-f177.google.com ([209.85.212.177]:37140)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Tdgid-0000YN-Ql
	for grub-devel@gnu.org; Wed, 28 Nov 2012 07:26:24 -0500
Received: by mail-wi0-f177.google.com with SMTP id c10so3828923wiw.12
	for <grub-devel@gnu.org>; Wed, 28 Nov 2012 04:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=WHdmr7KIc7YRDKIJ3hKOjPsTadxj30vzBqQeTSL96ug=;
	b=XaEeiqk6YWh51f7YZdg260UPjB8hRFL7XzGn9TA3eYBBGcyQ9YPcMK07pLN9uqzC4L
	NpoylaSeIPuZ+YfuKrfm0m4+JMhQscmeW+9K3E5zaJKkAbHfb2OoBiy02EZR1HGw3hhb
	Sx/h+Go/lWt0FYSIi6qiOJhgmuRWUrGYAc6oSuQeWLUG3H7KsVUrLwdhNmixJkBndiMA
	9UQPNnP3agSzJ3Rki2IJhc1z58V677g5rZziM17AtzyHr0edFMlfNJoP4CN+nFJHqlIQ
	JsN68KzP6EA68kSJbUnOWzBgI8dol0Zze0mCcOuq8FO4NVc+TV3dRMroQqab55UyjbVv
	P9tA==
Received: by 10.216.218.151 with SMTP id k23mr2298001wep.193.1354105582443;
	Wed, 28 Nov 2012 04:26:22 -0800 (PST)
Received: from debian.x201.phnet (27-233.197-178.cust.bluewin.ch.
	[178.197.233.27])
	by mx.google.com with ESMTPS id ec3sm6801616wib.10.2012.11.28.04.26.20
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 28 Nov 2012 04:26:21 -0800 (PST)
Message-ID: <50B602E9.2010703@gmail.com>
Date: Wed, 28 Nov 2012 13:26:17 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.9) Gecko/20121014 Icedove/10.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH 0/5] Remove a handful of unused variables
References: <1354017954-17911-1-git-send-email-colin.king@canonical.com>
In-Reply-To: <1354017954-17911-1-git-send-email-colin.king@canonical.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig6BC1C92DB090303AAF884D22"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.212.177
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
X-List-Received-Date: Wed, 28 Nov 2012 12:26:28 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig6BC1C92DB090303AAF884D22
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 27.11.2012 13:05, Colin King wrote:

> From: Colin Ian King <colin.king@canonical.com>
>=20
> Just a small set of changes to tidy up the code by removing unused
> variables or variables that are set and never used.
>=20

It doesn't look like you use current bzr trunk

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig6BC1C92DB090303AAF884D22
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlC2AukACgkQNak7dOguQgm6igD8CUVSGpEL7wYz+U8tdQjefp74
PcCu0wSoWDjvCVdADEEBAKY2QpsEees/7E+aLKqCEPeoR7mB5CMJv11wi1JTXoUM
=blYs
-----END PGP SIGNATURE-----

--------------enig6BC1C92DB090303AAF884D22--

