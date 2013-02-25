Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UA5y2-0003bC-3T
	for mharc-grub-devel@gnu.org; Mon, 25 Feb 2013 16:52:14 -0500
Received: from eggs.gnu.org ([208.118.235.92]:34267)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UA5xy-0003ZQ-Vf
	for grub-devel@gnu.org; Mon, 25 Feb 2013 16:52:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UA5xx-0008Mx-Bb
	for grub-devel@gnu.org; Mon, 25 Feb 2013 16:52:10 -0500
Received: from mail-wi0-x22a.google.com ([2a00:1450:400c:c05::22a]:39740)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UA5xx-0008MY-5B
	for grub-devel@gnu.org; Mon, 25 Feb 2013 16:52:09 -0500
Received: by mail-wi0-f170.google.com with SMTP id hm11so5278763wib.5
	for <grub-devel@gnu.org>; Mon, 25 Feb 2013 13:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=H2pxZIjmGNxUs5cJZZ1fEGlOYuFusLyoUSU3Z1qQcSM=;
	b=RtzIUfVB6U8tg6cdSkR0gSJCqP8WS1rWny/5IRsMi+WzA+obVi+ZOBkUZeljqU6TmY
	qaunZpRCXdr45Nj/hatmtxI2ULzbJwfwr0gro4PTdLaakvAMGtr3pyJXcV7ljyA8l+E7
	lAdv9h/rb3/Tjej7tiuNxJHxYJDWWmUtAcAjO1VTCYH4FHBfKu1NRgbztDHS09xaJiZI
	azQkGdJL5/xAb2FEP71xWbzfBgMz+ce9AJh1B3Kg4/V8vxwZPdmae3YxazFVR8G1qT+7
	suaITzFuBwyL3xuGD4Fs4flzwcG5yDCTm5CwgIqGmtS8udnPzZGac0iD2CxMKq+OoG6a
	mICg==
X-Received: by 10.194.77.129 with SMTP id s1mr22268006wjw.17.1361829127774;
	Mon, 25 Feb 2013 13:52:07 -0800 (PST)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id ek4sm17568595wib.11.2013.02.25.13.52.06
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 25 Feb 2013 13:52:07 -0800 (PST)
Message-ID: <512BDD02.7020806@gmail.com>
Date: Mon, 25 Feb 2013 22:52:02 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [MERGE] * grub-core/Makefile.core.def: permit to build linux16
	for coreboot.
References: <20130217215209.24c80653@m4a785t-m.gnutoo.workgroup>
In-Reply-To: <20130217215209.24c80653@m4a785t-m.gnutoo.workgroup>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig465FBE2AAD65DCEA81866D0A"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22a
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
X-List-Received-Date: Mon, 25 Feb 2013 21:52:12 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig465FBE2AAD65DCEA81866D0A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 17.02.2013 21:52, Denis 'GNUtoo' Carikli wrote:

> Hi,
>=20
> Here's a small change for enabling the linux16 command(needed for ipxe)=

> with the coreboot target.
>=20
> As stated in the commit message linux16 doesn't work yet.
>=20

Do you know of any target supporting only linux16 protocol (i.a. no
multiboot, no linux32) which doesn't need BIOS calls?

> Denis.
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel




--------------enig465FBE2AAD65DCEA81866D0A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlEr3QIACgkQNak7dOguQgkuUgD+M5kqj81macsyBSuBDWNw0tHd
6b+jcz2BH1RODSSYA60A/j//ZG1+NtFyay3Wy1+JittP2PzDwbn+6SG72ZuStRo+
=ynT3
-----END PGP SIGNATURE-----

--------------enig465FBE2AAD65DCEA81866D0A--

