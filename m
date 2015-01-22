Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YEOcB-0006nw-5E
	for mharc-grub-devel@gnu.org; Thu, 22 Jan 2015 15:44:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56004)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YEOc8-0006nO-NR
	for grub-devel@gnu.org; Thu, 22 Jan 2015 15:44:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YEOc7-0008Q1-Os
	for grub-devel@gnu.org; Thu, 22 Jan 2015 15:44:28 -0500
Received: from mail-wg0-x236.google.com ([2a00:1450:400c:c00::236]:64310)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YEOc7-0008Pw-J2
	for grub-devel@gnu.org; Thu, 22 Jan 2015 15:44:27 -0500
Received: by mail-wg0-f54.google.com with SMTP id b13so3915661wgh.13
	for <grub-devel@gnu.org>; Thu, 22 Jan 2015 12:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=IvUoU4RH1mR7L9/tvts7iAZWlboBCwGDyRkMrYLG+aQ=;
	b=cqP270A1fsuQj+lieVUOwfDrt+O/8QRPwZxvDEdV8hk+HuSVwJogQfGvaI2dt0nVTm
	56mBA1E0mhdIdAKtOG5uJsBzQjEXIbbxZ7CNhHJFqKbpz0LXfu/eyQLQLxDD9R7xef9W
	Kew0H38bcCPEoMFaBBe8jYxX/IHx6ZkgM59qrGKSn64mze5DK9ZfbOEXjXTiuVHNEP5T
	2CA/9Cs83M5a5tazRcAhIqnfHjk16pyrHDWCb0R0EXCEjoaZAqqOSvwp79EurzeA+Dk1
	j1bkaBrZDXNjHEb1a166pzbEk1AiRPjsBQa/Zurt6ob3GiskzwJCfrpkizBLpUibS2Tc
	acdg==
X-Received: by 10.180.76.133 with SMTP id k5mr46880485wiw.30.1421959466838;
	Thu, 22 Jan 2015 12:44:26 -0800 (PST)
Received: from ?IPv6:2a02:1205:501d:9210:c6e9:2fff:fe57:96ed?
	([2a02:1205:501d:9210:c6e9:2fff:fe57:96ed])
	by mx.google.com with ESMTPSA id vh8sm5445962wjc.12.2015.01.22.12.44.26
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 22 Jan 2015 12:44:26 -0800 (PST)
Message-ID: <54C16129.90101@gmail.com>
Date: Thu, 22 Jan 2015 21:44:25 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.3.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>, kris@pcbsd.org
Subject: Re: [PATCH] Add support for passing EFI framebuffer into FreeBSD
	10.1 and later
References: <544FFD67.9000102@pcbsd.org> <5455C4B1.4060806@pcbsd.org>
In-Reply-To: <5455C4B1.4060806@pcbsd.org>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="RgdmTqro5WUb5aO90dQowV7OwTFKhQisJ"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::236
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
X-List-Received-Date: Thu, 22 Jan 2015 20:44:29 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--RgdmTqro5WUb5aO90dQowV7OwTFKhQisJ
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 02.11.2014 06:44, Kris Moore wrote:
> On 10/28/2014 16:32, Kris Moore wrote:
>> Got another patch for review today.
>>
>> This patch adds support for FreeBSD's new VT console driver when booti=
ng
>> in EFI mode on FreeBSD 10.1 and later.
>>
>> Please let me know any comments, or things that need addressed to get
>> this merged in.
>>
>> Thanks!
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
> An updated version of this patch is now in the FreeBSD ports tree:
>=20
> https://svnweb.freebsd.org/ports/head/sysutils/grub2-efi/files/patch-gr=
ub-efi-framebuffer?revision=3D371769&view=3Dco
>=20
Sorry, we cannot accept patches if they're not sent to this ML.
> This updated version adds some ACPI detection / hints that the FreeBSD
> kernel requires to UEFI boot on most systems.
>=20
> Thanks!
>=20
> --=20
> Kris Moore
> PC-BSD Software
> iXsystems
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--RgdmTqro5WUb5aO90dQowV7OwTFKhQisJ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlTBYSkACgkQmBXlbbo5nOvlzwEAmMsFpI7Cx6zPs6evsBsF4d2S
l/xN4mWIq3Z8nDwUW7wBAJhx7h2C9dgwCYvlSeDukf5qSOibyBa2Q0Xl/Dl7vmKa
=UP56
-----END PGP SIGNATURE-----

--RgdmTqro5WUb5aO90dQowV7OwTFKhQisJ--

