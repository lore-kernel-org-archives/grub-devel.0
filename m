Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VZHL2-0004hz-KK
	for mharc-grub-devel@gnu.org; Thu, 24 Oct 2013 05:36:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44426)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VZHKv-0004gx-SV
	for grub-devel@gnu.org; Thu, 24 Oct 2013 05:36:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VZHKu-0002ep-K5
	for grub-devel@gnu.org; Thu, 24 Oct 2013 05:36:13 -0400
Received: from mail-ea0-x230.google.com ([2a00:1450:4013:c01::230]:43562)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VZHKu-0002ej-DH
	for grub-devel@gnu.org; Thu, 24 Oct 2013 05:36:12 -0400
Received: by mail-ea0-f176.google.com with SMTP id q16so1055155ead.35
	for <grub-devel@gnu.org>; Thu, 24 Oct 2013 02:36:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=LOJOllco4ZMEBXHz9g/D7w5iTDXlapE6fVdfqV/e1yA=;
	b=CV5XR2HyvSng/zUu0ZYKAX7acEv/AcdVQ2PBMhaQI6HEAsmBFrWub+JjAxl14QS/26
	TJ2kFFdt3ROESGQ1oXMvFfURjYe7w4/9V3ubRongINAIibiFcpJhp41chhZ1QBomE8c4
	PjjuEadnPSsNEfmIP6vp0eD7mf/HUmTYuiL9zxbOZ5GJyqJwVcrxvkQCeUWvP0pO7OP2
	3hrwguZnxAe/xbbwhWm302fVqiYWa4taD5GBkQmmrvNAhg5JRrhwtuuwF5eYw96M+mCz
	OZcNKACZSGFXVHqcztASfb7WF8n6sbtcGtPj5MJPkOUO4Ya9WWxhwEIr6YOkq2xYugCJ
	kBwQ==
X-Received: by 10.14.184.132 with SMTP id s4mr1772771eem.13.1382607371512;
	Thu, 24 Oct 2013 02:36:11 -0700 (PDT)
Received: from ?IPv6:2001:67c:10ec:3e82:8000::10e6?
	([2001:67c:10ec:3e82:8000::10e6])
	by mx.google.com with ESMTPSA id e13sm2084728eeu.4.2013.10.24.02.36.10
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 24 Oct 2013 02:36:11 -0700 (PDT)
Message-ID: <5268EA0A.4090609@gmail.com>
Date: Thu, 24 Oct 2013 11:36:10 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: How to setup grub with /boot inside luks+vm ?
References: <20131024145809.488aeb3f@shiva.selfip.org>
In-Reply-To: <20131024145809.488aeb3f@shiva.selfip.org>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2XTUQVKTWWVHAXHKDCQJO"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::230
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
X-List-Received-Date: Thu, 24 Oct 2013 09:36:19 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2XTUQVKTWWVHAXHKDCQJO
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 24.10.2013 11:28, J B wrote:
> Hello list,
>=20
> I have the grub2 (1.99-27+deb7u2 ) working with luks+lvm but /boot not =
included in lvm...
> Can grub2 call /boot from luks+lvm ? If yes, can anyone please share th=
e configuration please ?
>=20
Not the version that you use.
> Thanks
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2XTUQVKTWWVHAXHKDCQJO
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJo6goACgkQNak7dOguQglGnAD7Bsi3/OkgPnXCT2BpJZumsfWr
y2hEY2n8RKip0dDThsYBAJ/WojA5WH7ACBvrE5JjmnZXPtIGn8yXPBISri0N4deP
=e7OI
-----END PGP SIGNATURE-----

------enig2XTUQVKTWWVHAXHKDCQJO--

