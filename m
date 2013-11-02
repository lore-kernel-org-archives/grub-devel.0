Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VceFZ-0006UT-H6
	for mharc-grub-devel@gnu.org; Sat, 02 Nov 2013 12:40:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59740)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VceFS-0006TM-Ol
	for grub-devel@gnu.org; Sat, 02 Nov 2013 12:40:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VceFI-0001rx-WF
	for grub-devel@gnu.org; Sat, 02 Nov 2013 12:40:30 -0400
Received: from mail-ee0-x230.google.com ([2a00:1450:4013:c00::230]:44145)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VceFI-0001rk-Ot
	for grub-devel@gnu.org; Sat, 02 Nov 2013 12:40:20 -0400
Received: by mail-ee0-f48.google.com with SMTP id d49so318635eek.35
	for <grub-devel@gnu.org>; Sat, 02 Nov 2013 09:40:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=dXuj88p5n4PNxLg3fDlaTVfIqK02u4VRFOWywtHiZLY=;
	b=x61o1wDN6/Smxv+hLZR5n+HRCEy6edSt3xgaH4a/TNjc7aVCgzRE8HJkP+ocJWAGAy
	2ikK5K5ctGkzb1hSmQ9Ww453qhy5KjYu+ChOADniuSRnEWvdDZMHUhfkF6BHuALGiPjl
	uQJi0V77h2STzO1y5l8sWEnDh+xQURHufLigpleqUwfJHRdn93NmTnZ+OVLchAAsWDs7
	ACeG1/VSLt04R8nTw53Q4Kva3xDr+qnqwSHwakEAK3kC2odXDNwxe1fmomKziTkmFMMm
	R7Ry9d2EZyz1yJwfwkW2qwXNxe/iIvrSQgMGwlJe6x9xexNeX3wZNAlz5gmwer39ekRa
	9S4Q==
X-Received: by 10.15.91.3 with SMTP id r3mr8433176eez.4.1383410419884;
	Sat, 02 Nov 2013 09:40:19 -0700 (PDT)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id m54sm22506349eex.2.2013.11.02.09.40.18
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 02 Nov 2013 09:40:18 -0700 (PDT)
Message-ID: <52752AF2.6090801@gmail.com>
Date: Sat, 02 Nov 2013 17:40:18 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: Rajasekhar Pulluru <pullururajasekhar@gmail.com>
Subject: Re: grub efi boot hangs
References: <CAGA5_H6ay5WEiadZm_T6ruQk9K1viGaMw0W9D1-sO1UqX5CoXA@mail.gmail.com>
	<5166D311.3060606@gmail.com>
	<CAGA5_H4puAjg4uSFio0NuXpifYg1+_tAFpSxRKU2+t+FFQcLYA@mail.gmail.com>
	<CAGA5_H4db1MXxHAj8SjHm9U1tDJoQCy5V7T48stsoGxCGmd92w@mail.gmail.com>
	<51682E73.70502@gmail.com>
	<CAGA5_H45OL2hZ2HG+T-AYbu87UtG9FFGzjeKUp3Cy+ey+hFzGg@mail.gmail.com>
	<51700C9C.7020909@gmail.com>
	<CAGA5_H496+Vnpy+JjMrzHrvyCoirnvL2zHsEe-LjFzPLgoRmTA@mail.gmail.com>
In-Reply-To: <CAGA5_H496+Vnpy+JjMrzHrvyCoirnvL2zHsEe-LjFzPLgoRmTA@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2DLGIEKMSMCGNAAKPVBRS"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::230
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Sat, 02 Nov 2013 16:40:36 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2DLGIEKMSMCGNAAKPVBRS
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 18.04.2013 17:23, Rajasekhar Pulluru wrote:
> Used below commands to install grub:
>=20
> 1)
> /usr/local/grub/sbin/grub-install --target=3Dx86_64-efi
> --efi-directory=3D/boot/efi --boot-directory=3D/boot/efi/EFI
>=20
> 2) As mentioned in https://wiki.archlinux.org/index.php/GRUB2 Section:
> Create GRUB2 Standalone UEFI Application:
> /usr/local/grub/bin/grub-mkstandalone
> --directory=3D"/usr/local/grub/lib/grub/x86_64-efi/"
> --format=3D"x86_64-efi"=20
> --output=3D"/boot/efi/EFI/grub/grubx64_standalone.efi" "grub.cfg"
>=20
> It would be helpful to know why netbsd partition is not readable though=

> its listed in ls.
>=20
Does ls -l shows its filesystem and UUID?


------enig2DLGIEKMSMCGNAAKPVBRS
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ1KvIACgkQNak7dOguQgnejwD9FuyyKXLI2sqMRHEdzXB3cM2Q
GTHCdO9lae4Me1gJuq4A/i8ERGPEtjnXaD6aXU0Eha4i3gP14IWFsTvlQr5yA9e9
=kNlZ
-----END PGP SIGNATURE-----

------enig2DLGIEKMSMCGNAAKPVBRS--

