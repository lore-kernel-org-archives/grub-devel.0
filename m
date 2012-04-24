Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMpcU-00073A-1t
	for mharc-grub-devel@gnu.org; Tue, 24 Apr 2012 19:58:06 -0400
Received: from eggs.gnu.org ([208.118.235.92]:46490)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMpcR-000711-6Z
	for grub-devel@gnu.org; Tue, 24 Apr 2012 19:58:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMpcP-0005Ef-Ir
	for grub-devel@gnu.org; Tue, 24 Apr 2012 19:58:02 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:36356)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMpcP-0005EW-8X
	for grub-devel@gnu.org; Tue, 24 Apr 2012 19:58:01 -0400
Received: by werj55 with SMTP id j55so1012304wer.0
	for <grub-devel@gnu.org>; Tue, 24 Apr 2012 16:57:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=lEvke+9+BB7AYBHoyBh0LFZclnaT8zk37aslWZK+p5E=;
	b=wwkjRGw0Bl987ndT6zRqnjPkuEbPCmwg+3C6Df0OOV7IzDu4KETIZhGxRoJmB7biEd
	RtkoBrOIuE9jOfQNMZh93DfLD6QhcjReyiO5eO+8RqqJ10BTvD36j5hqH6BnagYeiNgU
	ADfRO4iOHlO4L5WKhz9JJf4cc40wU+s90L7oINmY3++DRhSoD6i1ErdOLzUcbgM9lu43
	NvU4wfJZWE4xzAYT2IUnUmTsooil8qm2bt1rWdJvJkUsC1BC4TjPF91iZaQVw04FJThb
	S58z1Hd6JuGQveb6hejh8Owqn6sAuSC/vcaIWt80qaciUQXScpyIM4RaG38kqpkYOy/K
	j9Qg==
Received: by 10.180.82.136 with SMTP id i8mr1142369wiy.19.1335311879162;
	Tue, 24 Apr 2012 16:57:59 -0700 (PDT)
Received: from debian.x201.phnet (97-233.197-178.cust.bluewin.ch.
	[178.197.233.97])
	by mx.google.com with ESMTPS id k6sm33283480wiy.7.2012.04.24.16.57.57
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 24 Apr 2012 16:57:58 -0700 (PDT)
Message-ID: <4F973E02.9020700@gmail.com>
Date: Wed, 25 Apr 2012 01:57:54 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH,HURD] Fix grub-probe with userland partition support
References: <20120423233423.GC4755@type.famille.thibault.fr>
	<4F966CAE.3080300@gmail.com>
	<20120424091915.GD4453@type.bordeaux.inria.fr>
	<4F967895.3010203@gmail.com>
	<20120424124220.GS4453@type.bordeaux.inria.fr>
	<4F96A85D.3040303@gmail.com>
	<20120424171358.GT4433@type.famille.thibault.fr>
	<4F9709A9.6090707@gmail.com>
	<20120424222110.GD29782@type.famille.thibault.fr>
	<4F9729BE.1060105@gmail.com>
	<20120424235202.GX29782@type.famille.thibault.fr>
In-Reply-To: <20120424235202.GX29782@type.famille.thibault.fr>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig9C715163B5CA3E57CAC66195"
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
X-List-Received-Date: Tue, 24 Apr 2012 23:58:04 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig9C715163B5CA3E57CAC66195
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 25.04.2012 01:52, Samuel Thibault wrote:
> +    grub_util_error (_("Could not open path `%s'"), path);
This one should be unified with other similar messages. It would also
have advantage of giving strerror. strerror should be given on all lib
errors.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig9C715163B5CA3E57CAC66195
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+XPgIACgkQNak7dOguQgnLrgD/UV7wXK3HimCpn5ageyks6Fqk
m3XSpvZCzn1wHGjuky4A/0Dn1Z4vyPmBYNWLe2hdpKgv5Jchpy4sbSHuXNUswhOz
=9iUV
-----END PGP SIGNATURE-----

--------------enig9C715163B5CA3E57CAC66195--

