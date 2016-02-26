Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZJBt-0005WM-LY
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2016 09:16:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49487)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aZJBr-0005Vt-6D
	for grub-devel@gnu.org; Fri, 26 Feb 2016 09:16:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aZJBq-0004kY-5b
	for grub-devel@gnu.org; Fri, 26 Feb 2016 09:16:19 -0500
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:36489)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aZJBp-0004jQ-Vh
	for grub-devel@gnu.org; Fri, 26 Feb 2016 09:16:18 -0500
Received: by mail-wm0-x231.google.com with SMTP id g62so74750768wme.1
	for <grub-devel@gnu.org>; Fri, 26 Feb 2016 06:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to; bh=zOeJQAKBPbqJdQbgsxXpWjK3zTESDVDZ1tN3Wc7kHd0=;
	b=uHyFhvMAOgfBuh1MJEoiLgWGxOz7h5lsKe9mO03qlkgmwCr1Qs+7vDKULRneHrAG8x
	SODWq8n/kvTMtVIy0h2OigQE4G0JiSxJaY7EVfYdR+ULD7EjOd/E9zJ98o80qZcD9+FF
	K/88enxmAhGj+eS8NYrWQx6KTzuwXQsb1DGeVOBTpyLMQ+4kXRp2zjr+I8mfg2zX/coP
	6YCHZ7+nZrYeMvIeQ0C/Zlzg+q6tcglF0jRdc/AlXxn1vriBHPjydQZ8pzw87KwxyNlb
	MffqTMGhNbMifiJLPHTVAKp6ul+NFBygmoKKuoGntibDmIPQwfbK2LrKTK9iIADYcyaq
	icvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to;
	bh=zOeJQAKBPbqJdQbgsxXpWjK3zTESDVDZ1tN3Wc7kHd0=;
	b=TQBwBEjhjTz8lpakAMq6+tS1HTR8CJSNAH+RgrAQk9ROA9qKyCb6Face2OAXvcz/+z
	G2jqMyZa+kmUzWh4bu9Vf9j8PbnoELGHxCnKjrohxiz6qMwva1/12sHxyEQbcjXfwkXl
	TbK7pqifhXp+98VWHV4iKLlNt5DN6YdPA3fY5l61BRBN+BTnFC63rukLEAB0QDIWOzal
	+DjiVFmArwNel0JKmIUdMMK35ODS2LxkjJDmRXijb9q4gPXL16ocmyR/aY/RoYn9SD4S
	z2BlgSXwiBcum/6+2WQuG5e0xh+oV1WOOueDrf/DNDE4OEAn7kqXj6uhvxU9JJTcSiNr
	FtYQ==
X-Gm-Message-State: AD7BkJIRbalhhhSyOZpln6DtS7MyRDbKD8HLzPq/Z4Y/YHRM1D9nNBii9GE07fpty8UU5g==
X-Received: by 10.194.3.110 with SMTP id b14mr1990330wjb.116.1456496177126;
	Fri, 26 Feb 2016 06:16:17 -0800 (PST)
Received: from ?IPv6:2620:0:105f:fd00:a2a8:cdff:fe64:b3b5?
	([2620:0:105f:fd00:a2a8:cdff:fe64:b3b5])
	by smtp.gmail.com with ESMTPSA id
	fv6sm12661246wjc.12.2016.02.26.06.16.15 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 26 Feb 2016 06:16:16 -0800 (PST)
Subject: Re: How to chainload grub on different platforms?
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <56CDE4F4.9070903@gmail.com>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Message-ID: <56D05E2A.8070203@gmail.com>
Date: Fri, 26 Feb 2016 15:16:10 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.6.0
MIME-Version: 1.0
In-Reply-To: <56CDE4F4.9070903@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="PMq2UCpIcOSqwSSoLEx17dP9G6kpcoHNk"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::231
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
X-List-Received-Date: Fri, 26 Feb 2016 14:16:20 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--PMq2UCpIcOSqwSSoLEx17dP9G6kpcoHNk
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 24.02.2016 18:14, Andrei Borzenkov wrote:
> On x86 we can use multiboot (on in exceptional case chainload boot bloc=
k).
>=20
> On EFI we can use chainloader to launch EFI binary.
>=20
> What can we do on PowerPC? SPARC? ARM? MIPS?
>=20
> I think we really need some generic platform-independent interface to
> load another grub binary.
>=20
Currently we have:
pc: multiboot
*-efi: chainloader
i386-multiboot: multiboot
*-coreboot: chainloader
*-xen: linux
mips-loongson: linux
arm-uboot: linux
Nothing:
*-ieee1275
mips(el)-arc

Nothing, flash-only targets:
i386-qemu
mips-qemu_mips


> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--PMq2UCpIcOSqwSSoLEx17dP9G6kpcoHNk
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF0EAREKAAYFAlbQXioACgkQmBXlbbo5nOugpwD4pB+rgXYOT5BGx+XNWgO62LPC
Q7TluaT/TkLCDEmSWwD/UTYi7XB7x4u/xsvZdfkU9GXBK4HM/NuA1diP/ZvTWA4=
=Ii9Q
-----END PGP SIGNATURE-----

--PMq2UCpIcOSqwSSoLEx17dP9G6kpcoHNk--

