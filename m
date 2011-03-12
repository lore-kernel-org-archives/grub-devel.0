Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PyL6W-0005D6-Pj
	for mharc-grub-devel@gnu.org; Sat, 12 Mar 2011 04:27:20 -0500
Received: from [140.186.70.92] (port=60359 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PyL6T-0005BX-3L
	for grub-devel@gnu.org; Sat, 12 Mar 2011 04:27:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PyL6Q-00064e-OB
	for grub-devel@gnu.org; Sat, 12 Mar 2011 04:27:15 -0500
Received: from mail-ww0-f41.google.com ([74.125.82.41]:36922)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PyL6Q-00064S-Ap
	for grub-devel@gnu.org; Sat, 12 Mar 2011 04:27:14 -0500
Received: by wwi18 with SMTP id 18so11162wwi.0
	for <grub-devel@gnu.org>; Sat, 12 Mar 2011 01:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=parFzdDdl9vHQFA+yEIL+Dvyjqnt3Hu9Gy77+INP5WU=;
	b=xv+7eQ/c1AWBnsSGyrPtoRWYMnWk1MRKepJtAPw+djlOEfwA7Wh1xM2TC4ZuHtx0za
	pp+70OiJc9LPlkON1xYR83Bq3+xN9HKu/jTlpUFpjF7LJ3Ya3VBBosG0RXbFk6q9wkl5
	qrST/OZvX4dtqv82/zjIgNQpmpFnP1kyXlNMw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=ElS5GQr+sWJhNGUMOmqKBzciEEM8I7yHsl0J/U4izbP8VMS/hZbUx2NDFD9qFObjkv
	XRf/8L1MFcXI+bn6Z6Dg7NPTOxlGm76KitTnk63/TFjiDuzyL1ZayOEgwHiZwtzFvKH6
	XTISBzpGPQ5KjM4IdAt8PjLWXgaA6VvdQqssM=
Received: by 10.227.197.83 with SMTP id ej19mr9177843wbb.105.1299922033415;
	Sat, 12 Mar 2011 01:27:13 -0800 (PST)
Received: from debian.x201.phnet (gprs39.swisscom-mobile.ch [193.247.250.39])
	by mx.google.com with ESMTPS id
	y29sm1452711wbd.10.2011.03.12.01.27.10
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 12 Mar 2011 01:27:11 -0800 (PST)
Message-ID: <4D7B3C60.5080309@gmail.com>
Date: Sat, 12 Mar 2011 10:26:56 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20110303 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTimHHeT60QS=KpUv-6Un=jCKeQjhzOxE6qbE8VnQ@mail.gmail.com>
In-Reply-To: <AANLkTimHHeT60QS=KpUv-6Un=jCKeQjhzOxE6qbE8VnQ@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig8DADD45F8D553B8143CD4103"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.41
Subject: Re: luks and grub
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
X-List-Received-Date: Sat, 12 Mar 2011 09:27:19 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig8DADD45F8D553B8143CD4103
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10.03.2011 06:16, Craig Sparks wrote:
> Iv been trying to work with micael gorvens luks patches. Has anyone
> had any experience with this? I got his bazaar version of luks3 to
> build but now Im stuck on how to actually install it. There is zero
> documentation provided inside the bazaar directory. Help please?
>
>  =20
LUKS isn't yet ready for production use (mainly because it breaks
servers and lack of grub-mkimage support). When it will be ready it will
be incorporated

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig8DADD45F8D553B8143CD4103
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk17PGoACgkQNak7dOguQgmedgD/TBiOxg65RQxZUJXf4ZwtVK3y
9uMWv+aIP9+4J3JSbKoA/jTb0c61JmflrYa4S9orpc4x+5YdmUuekqvRuS0Pl7U5
=Go9X
-----END PGP SIGNATURE-----

--------------enig8DADD45F8D553B8143CD4103--

