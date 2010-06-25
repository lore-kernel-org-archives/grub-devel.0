Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OSEqP-0004zt-Fz
	for mharc-grub-devel@gnu.org; Fri, 25 Jun 2010 15:45:45 -0400
Received: from [140.186.70.92] (port=44957 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OSEqJ-0004wO-UC
	for grub-devel@gnu.org; Fri, 25 Jun 2010 15:45:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OSEqI-0006OY-JV
	for grub-devel@gnu.org; Fri, 25 Jun 2010 15:45:39 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:57361)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OSEqI-0006OU-FE
	for grub-devel@gnu.org; Fri, 25 Jun 2010 15:45:38 -0400
Received: by fxm17 with SMTP id 17so244480fxm.0
	for <grub-devel@gnu.org>; Fri, 25 Jun 2010 12:45:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=VMgaMIIaLiyrMQl4wHDzsu3ypkRy+I8WjByG2zLg/MI=;
	b=SWZFXIR5ASRFXQezm0vU6d4u8KTLLVv9PmjYw0lJoRPWwjBD8isTHOZQopZS73oUrx
	FwF3WjxQW4IliE4AoDw05SLhuBD2kCBnIBXJZNniziGknGC/wB9oIp49qPPj+OQbTay5
	Rwhm8rW9B8y8OWSw9a5Wc2kJ9wqhWK0hYfXmo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=LgCfzFWARlIUoUZ1gfa8FUvCVNE1q8a/aeP24aN+55nqWj6fuhuU5iHk/+2Bq7RMnx
	QhkrX3PVEW0XGG8LAq5Q37HRkTwGzGNARgQ5Xk3mF0rEPBqX8+Wr5aGFHccoRki+aUxz
	epnQJaIYnZyO5I+xlGxhcLM6XgjTYbI7bw+g0=
Received: by 10.87.74.17 with SMTP id b17mr1831136fgl.59.1277495137542;
	Fri, 25 Jun 2010 12:45:37 -0700 (PDT)
Received: from debian.bg45.phnet ([81.62.156.217])
	by mx.google.com with ESMTPS id d8sm338370fga.18.2010.06.25.12.45.36
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 25 Jun 2010 12:45:37 -0700 (PDT)
Message-ID: <4C250757.9030207@gmail.com>
Date: Fri, 25 Jun 2010 21:45:27 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <1277025782.4952.6.camel@pracovna>
In-Reply-To: <1277025782.4952.6.camel@pracovna>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig924CC2BEF649759471BDDC7B"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [Patch] USB UHCI portstatus correction
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 25 Jun 2010 19:45:41 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig924CC2BEF649759471BDDC7B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06/20/2010 11:23 AM, Ale=C5=A1 Nesrsta wrote:
> Hi,
>
> I found some mistake in uhci.c in grub_uhci_portstatus when enable=3D0.=

> There is proposal of correction.
>
> Without correction portstatus reported false timeout when enable=3D0
> because it is waiting for reset to be done but none is performed...
>
>  =20
This patch seems to change much more that you say. In particular
enable=3D0 is a request to disable port and you seem to always enable it.=

This is likely to break other code.
> Best regards
> Ales
>  =20
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig924CC2BEF649759471BDDC7B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwlB1gACgkQNak7dOguQgm/JwEAiDq/R4TaY2IzjUNZ1+GOom0U
KqRO1a6waFRQEsAE/xgA/0MpCEpLXlEBulnNlbO1h/JmdmqVkz5pDSUxoAQLU/w4
=gRPH
-----END PGP SIGNATURE-----

--------------enig924CC2BEF649759471BDDC7B--

