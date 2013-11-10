Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfN6R-00076r-J4
	for mharc-grub-devel@gnu.org; Sat, 09 Nov 2013 23:58:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38381)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VfN6L-00075j-5B
	for grub-devel@gnu.org; Sat, 09 Nov 2013 23:58:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VfN6B-0003BX-Ag
	for grub-devel@gnu.org; Sat, 09 Nov 2013 23:58:21 -0500
Received: from mail-lb0-x22d.google.com ([2a00:1450:4010:c04::22d]:38995)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VfN6B-0003BO-1t
	for grub-devel@gnu.org; Sat, 09 Nov 2013 23:58:11 -0500
Received: by mail-lb0-f173.google.com with SMTP id w7so2535712lbi.32
	for <grub-devel@gnu.org>; Sat, 09 Nov 2013 20:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=O56SMtfMFbB6rL+oWTQX8csRdJOOsyn13Fh5w3NMC/Q=;
	b=flPetZHMoA9mGX4iWezWR+pTURNmD1hb7VDLL25MhKDRPaGGNUxxdbUe0/vAjjyqYl
	xosAj+nAYgbWKmp2rtAq/budeiNXlPq9oHzX1uMEh9bHPbPj3I8oyimLn4o+M1i56Jl/
	TOdW02jB4pRNNEtIkhNcg3tgdlKXvgm5PFKcaNUZoqgflWws8jwWtICGD3Dp1yZr01d0
	tfv6wY9QeYkXOY7RmdkN23+SCwUdOrmlNThqPMDkTsl1datZInyRdaZM3lQ2qxVtka4R
	hs1yv+47wvD5i1C5EWg0qm3bpaE0h7fmdAMRAdcu+TINc9m/wLWQiCad5zP+24epvdse
	QQ6w==
X-Received: by 10.112.200.170 with SMTP id jt10mr17131572lbc.10.1384059489846; 
	Sat, 09 Nov 2013 20:58:09 -0800 (PST)
Received: from opensuse.site (ppp91-76-174-89.pppoe.mtu-net.ru. [91.76.174.89])
	by mx.google.com with ESMTPSA id pg3sm10852861lbb.7.2013.11.09.20.58.09
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sat, 09 Nov 2013 20:58:09 -0800 (PST)
Date: Sun, 10 Nov 2013 08:58:08 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: Install_c merge intention
Message-ID: <20131110085808.261cc703@opensuse.site>
In-Reply-To: <527E2FBD.6060501@gmail.com>
References: <527E2FBD.6060501@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/J734OXm0bRq87wDX3zUM7ZR";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22d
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
X-List-Received-Date: Sun, 10 Nov 2013 04:58:26 -0000

--Sig_/J734OXm0bRq87wDX3zUM7ZR
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Sat, 09 Nov 2013 13:51:09 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> Hello, all. install_c is feature complete and I intent to make it
> upstream unless issues are raised until 16 Nov. It's available under
> http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphcoder/install_c
>=20

Does not build here

util/grub-mkimage.c:48:29: fatal error: grub/emu/config.h: =D0=9D=D0=B5=D1=
=82 =D1=82=D0=B0=D0=BA=D0=BE=D0=B3=D0=BE =D1=84=D0=B0=D0=B9=D0=BB=D0=B0 =D0=
=B8=D0=BB=D0=B8 =D0=BA=D0=B0=D1=82=D0=B0=D0=BB=D0=BE=D0=B3=D0=B0
compilation terminated.

HEAD is 1622e97606772a1a1c841ba15c67b8d5b419a027.

--Sig_/J734OXm0bRq87wDX3zUM7ZR
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlJ/EmAACgkQR6LMutpd94xQbACgqOXKJIk7mRpMNuhUGqAA7tuq
PCMAn1ciEP5Fytw1hiiwpKBh2nhYxiuY
=3WjP
-----END PGP SIGNATURE-----

--Sig_/J734OXm0bRq87wDX3zUM7ZR--

