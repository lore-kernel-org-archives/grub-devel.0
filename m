Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZFPYu-00036Y-S4
	for mharc-grub-devel@gnu.org; Wed, 15 Jul 2015 12:29:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43024)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZFPYs-00035S-Bg
	for grub-devel@gnu.org; Wed, 15 Jul 2015 12:29:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZFPYm-0004ZN-3K
	for grub-devel@gnu.org; Wed, 15 Jul 2015 12:29:34 -0400
Received: from mail-wi0-x22c.google.com ([2a00:1450:400c:c05::22c]:37139)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZFPYl-0004YE-SZ
	for grub-devel@gnu.org; Wed, 15 Jul 2015 12:29:28 -0400
Received: by wibud3 with SMTP id ud3so2847459wib.0
	for <grub-devel@gnu.org>; Wed, 15 Jul 2015 09:29:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=AKGsGwZa7srYO/lLyPlM3asP8wmVBEPIePdY4f1C4HE=;
	b=QViEjbJ+BlcEAtZ3eyhQnd88Q/oQ4EzmWtPep2nEXJ0+dLnwQuNwA+maX7O4YWfFMi
	zDFrD65kILNsquCRpCJ+ZKq0SC8B6ngI2+DroqyyB1NGi4kC473MlOIzK71riaQEqC9B
	nRiYYEpvGItbuKm1y+PSneauMgxioYSlA8FLaFGiFDRcnx3xlMzl5GC5kl7j7v/EULZ4
	zNC66/DlOnva2wV4ofr+52fkACKxVP0mxGI8Gb8MbH5b6jwR6TpG5aQePwksqy/YPC6U
	sOhA7ygXMrZZwJe7DTBJbtCHssO0QJzNijpiDrTpX+x8RPHPa6mmDCH4Y8nKI7XVzB9A
	NBPg==
X-Received: by 10.194.123.4 with SMTP id lw4mr9894193wjb.94.1436977767189;
	Wed, 15 Jul 2015 09:29:27 -0700 (PDT)
Received: from ?IPv6:2620:0:105f:fd00:863a:4bff:fe50:abc4?
	([2620:0:105f:fd00:863a:4bff:fe50:abc4])
	by smtp.gmail.com with ESMTPSA id q9sm695968wiz.23.2015.07.15.09.29.26
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 15 Jul 2015 09:29:26 -0700 (PDT)
Message-ID: <55A68A65.5000608@gmail.com>
Date: Wed, 15 Jul 2015 18:29:25 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.7.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: CentOS 7 - gfxterm does not work during Kernel boot
References: <559550FA.9030209@ezono.com>
In-Reply-To: <559550FA.9030209@ezono.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="dKuBqSw3bSth3HTl1s249kaju8tgM6Id3"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22c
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
X-List-Received-Date: Wed, 15 Jul 2015 16:29:35 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--dKuBqSw3bSth3HTl1s249kaju8tgM6Id3
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 02.07.2015 16:55, Abdelghani Ouchabane wrote:
> Hallo,
>   my system is installed with CentOS 7 (7.1.1503), and it has:
>=20
> 1. grub2-2.02-0.16.el7.centos.x86_64
> 2. kernel-3.10.0-229.1.2.el7.x86_64
> 3. xorg-x11-drv-catalyst-14.4-1.eldel7.2.3r.1.x86_64
>=20
> I want to configure grub2 to use GRUB graphical terminal for both grub
> and kernel boot. For grub gfxterm works fine but during kernel boot it
> does not work, the system switches to console mode.
>=20
kernel never uses GRUB's gfxterm. It uses own graphical terminal and
it's outside of scope of this ML
> I do not see ""loading kernel.." message + background image during
> kernel boot
>=20
> I used to have gfxterm works fine for both grub and kernel boot with
> fedora 19 which has:
>=20
> grub2-2.00-15.fc18.i686
> kernel-3.10.0-123.13.1.fc18.i686
>=20
> Please check :  http://bugs.centos.org/view.php?id=3D8924
>=20
> Thanks
> Ghani
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--dKuBqSw3bSth3HTl1s249kaju8tgM6Id3
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlWmimUACgkQmBXlbbo5nOtKhQEAnfIOcC19XzzkeRaQdgvK9LwX
yEsZRK+IKwKYjcKh0mcA/2H4bIWvs/SCP05MqfHcGqWtUhKW6sNGiiYK9UC1ANG3
=647K
-----END PGP SIGNATURE-----

--dKuBqSw3bSth3HTl1s249kaju8tgM6Id3--

