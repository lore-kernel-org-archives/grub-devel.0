Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YqITB-0007cl-HI
	for mharc-grub-devel@gnu.org; Thu, 07 May 2015 05:51:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36522)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqIT9-0007cZ-De
	for grub-devel@gnu.org; Thu, 07 May 2015 05:51:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqIT8-0001IN-C8
	for grub-devel@gnu.org; Thu, 07 May 2015 05:51:51 -0400
Received: from mail-wi0-x231.google.com ([2a00:1450:400c:c05::231]:32773)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqIDH-0003Tv-UP
	for grub-devel@gnu.org; Thu, 07 May 2015 05:35:28 -0400
Received: by wief7 with SMTP id f7so9315891wie.0
	for <grub-devel@gnu.org>; Thu, 07 May 2015 02:35:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=pzV5Elpg/kIptkItfLO3+0oKWacJe5wNCzw7AXsBMyk=;
	b=oG4oIGX/E8/DaLQpKFLf5P80IW1y4DjGtECvAjioJ9iHE3RW9bjCMfw6yo1hZvIblk
	m/cZSQMA0C52Mwia2kg8cTvKEVhblOKvp9efNRHPfWjh/lkQEFJ0kvlC3gEjeyaUL1Dq
	MwBeIRbv2bYhmh2jE3zODi2JZjFL9SRmwMCUcHgZDHeFwFctkmDD87erjDfHTtOhxwMy
	+18hXpTjTpuyG83xa/qFT5XzMNRCr17fwqXgSFEcEvhXcdFI5lw+vMDjoGUM2mwmwkUY
	K4+xsGIQUelg0ffp10W+2WGHLQP5ebiMlTByEojIYf06fKMWf+WeeL5o49NSgVgCOGYB
	0WSA==
X-Received: by 10.194.85.116 with SMTP id g20mr5720812wjz.154.1430991327253;
	Thu, 07 May 2015 02:35:27 -0700 (PDT)
Received: from ?IPv6:2620:0:105f:fd00:863a:4bff:fe50:abc4?
	([2620:0:105f:fd00:863a:4bff:fe50:abc4])
	by mx.google.com with ESMTPSA id bg4sm2473523wjc.10.2015.05.07.02.35.26
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 07 May 2015 02:35:26 -0700 (PDT)
Message-ID: <554B31DD.1060807@gmail.com>
Date: Thu, 07 May 2015 11:35:25 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.6.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Future of installing GRUB to LVM volumes (and loop devices)
References: <5548F5AB.4080305@pipping.org>	<20150505203836.30e66cbc@opensuse.site>
	<554A0948.9050301@pipping.org>
In-Reply-To: <554A0948.9050301@pipping.org>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="LMKH6hthw9iIHhEp5R8igsu4Mb9SNaF0C"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::231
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
X-List-Received-Date: Thu, 07 May 2015 09:51:52 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--LMKH6hthw9iIHhEp5R8igsu4Mb9SNaF0C
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


> Nevertheless, let's get good old
>=20
>   grub-install --boot-directory=3D... /dev/...
>=20
> fixed, please.  It did work previously.  How do we proceed?
>=20
grub tools assume that notion of what's "physical" remains unchanged
between install and boot unless specified otherwise in device.map. This
assumption is important to find out how to access disks. Obviously it's
not true when using
>=20
> # grub-install --boot-directory=3D/mnt/loop-root/boot '(hd0)' ; echo $?=

> /usr/sbin/grub-probe: error: cannot find a GRUB drive for
> /dev/mapper/loop0p1.  Check your device.map.
Does this wotk with HEAD? It should as long as GRUB is compiled with
devmapper support


--LMKH6hthw9iIHhEp5R8igsu4Mb9SNaF0C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlVLMd0ACgkQmBXlbbo5nOu7IwEAmOIkuKngHipwG9gwZq9+/QmO
W/PfbiHVLzhokJ2wW5gA+wdCHltSd3Yhns4AC5/EyR1jV9mclXi45x+1mO4IPlbD
=33My
-----END PGP SIGNATURE-----

--LMKH6hthw9iIHhEp5R8igsu4Mb9SNaF0C--

