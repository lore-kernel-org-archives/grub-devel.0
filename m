Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RNaQY-0007kK-4N
	for mharc-grub-devel@gnu.org; Mon, 07 Nov 2011 20:24:38 -0500
Received: from eggs.gnu.org ([140.186.70.92]:60471)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RNaQV-0007kE-MW
	for grub-devel@gnu.org; Mon, 07 Nov 2011 20:24:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RNaQU-00043g-Dd
	for grub-devel@gnu.org; Mon, 07 Nov 2011 20:24:35 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:56521)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RNaQU-00043X-2U
	for grub-devel@gnu.org; Mon, 07 Nov 2011 20:24:34 -0500
Received: by faaq16 with SMTP id q16so16641faa.0
	for <grub-devel@gnu.org>; Mon, 07 Nov 2011 17:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=iaHk6Saud75JmB3ma4RCmDBDkGkod42mCiwIY1I0Neg=;
	b=oo7x5ceEcfWIdv/AW6erq0rj/lgJEEh/eqLTneZRZlAOIXlx8Vo5OVzcdF9WUqa89C
	8sH6AhA1F5vlqHZH/2VF1J+o2rz8w5VNrw338ymH3KGoAKXtkIV39bviLqoT/Z6j1Sjn
	UIBiHjhWK+FV0Sy5n6stVtyB6JU/2lEdbzi8Y=
Received: by 10.223.17.23 with SMTP id q23mr50823936faa.11.1320715473344;
	Mon, 07 Nov 2011 17:24:33 -0800 (PST)
Received: from debian.x201.phnet (gprs37.swisscom-mobile.ch. [193.247.250.37])
	by mx.google.com with ESMTPS id e17sm46949faf.4.2011.11.07.17.24.31
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 07 Nov 2011 17:24:32 -0800 (PST)
Message-ID: <4EB884CD.2050106@gmail.com>
Date: Tue, 08 Nov 2011 02:24:29 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111010 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>, 
	developer@lists.illumos.org, oi-dev@openindiana.org
Subject: Re: [PATCH] Support OpenIndiana in GRUB2
References: <4EB8839C.2000701@gmail.com>
In-Reply-To: <4EB8839C.2000701@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig6C12E035D1C0A711EBEC8F60"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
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
X-List-Received-Date: Tue, 08 Nov 2011 01:24:36 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig6C12E035D1C0A711EBEC8F60
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Resending because of wrong oi-dev address at first try which caused it
to be rejected from other 2 lists as well
On 08.11.2011 02:19, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> With this patch on top of trunk I was able to compile (using GCC+GAS+GN=
U
> LD), install, generate config and boot OpenIndiana. Some areas are grey=

> to me. As like:
> 1) Is it better to determine zfs-bootfs parameter on boot or on config.=

> GRUB-Legacy does former but it has the problem that rpool may be
> inaccessible to GRUB (it may be that only /boot/grub is accessible to i=
t)
> 2) What's the best way to handle "local" keyword?
> 3) Does Illumos support* multiple kernels?
> 4) Does Illumos support* snapshot or subvolume booting
>
> *=3Dsupport=3Dkernel is capable of handling it, we can do whatever we w=
ant
> on bootloader level.
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig6C12E035D1C0A711EBEC8F60
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk64hM0ACgkQNak7dOguQgk7owD/VSpvWksymY38j45r1S90raeZ
6AX9icNBMrPMXZTcGjYBAMHJmVYO8aKaZIJoVY0SUX2F/1Y2ilEzIYmzDYacg+3t
=i1rb
-----END PGP SIGNATURE-----

--------------enig6C12E035D1C0A711EBEC8F60--

