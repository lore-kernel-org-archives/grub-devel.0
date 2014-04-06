Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WWjs4-0001uW-7c
	for mharc-grub-devel@gnu.org; Sun, 06 Apr 2014 06:00:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59624)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WWjru-0001lG-KU
	for grub-devel@gnu.org; Sun, 06 Apr 2014 06:00:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WWjrp-0008HY-Rt
	for grub-devel@gnu.org; Sun, 06 Apr 2014 06:00:02 -0400
Received: from mail-wg0-x234.google.com ([2a00:1450:400c:c00::234]:56258)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WWjrp-0008HS-G8
	for grub-devel@gnu.org; Sun, 06 Apr 2014 05:59:57 -0400
Received: by mail-wg0-f52.google.com with SMTP id k14so5490762wgh.35
	for <grub-devel@gnu.org>; Sun, 06 Apr 2014 02:59:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=bjBp+DP/t9ocA5u4sY2KxY1tqx4JPTBh+/GtUQx1OgI=;
	b=IO0sGVjNF2ozpfvZoIc4T7cuWaExPYe4M7JXrxGy8Ak2VUhdku+UcOqvDtvETA1xAy
	sbxNq4jh073FdhHEQDFVn0D3x2Ya7dvAagiRH0fE0wSmP98mrOg3d9a/Ih+/Ao7Fk1yJ
	V21lVaQEKaBlgWLQvfOnEAGNZiacwZZC26XIDt33CjcOO3PBPZDaFJTsl6sY4IE9/QhJ
	WmtUz+4MChdQLtj28ZDe9AiBKUhd9CbGKVF96svqGGTQlB6OWxoZxP3Ttl/41B6zfxdI
	Ym9eYVJc40oLfmgsUQm+yuz2ALA3jUEgxBvVz0dP6wV9HKL8rrd//ICEPpCWChIm0Dd7
	CMiA==
X-Received: by 10.181.13.82 with SMTP id ew18mr17720247wid.22.1396778395895;
	Sun, 06 Apr 2014 02:59:55 -0700 (PDT)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id o4sm33300257eef.20.2014.04.06.02.59.54
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 06 Apr 2014 02:59:54 -0700 (PDT)
Message-ID: <53412598.8070801@gmail.com>
Date: Sun, 06 Apr 2014 11:59:52 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.3.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Unable to run grub-mkrescue powerpc ISO in QEMU
References: <20140406082457.5c46f78c@opensuse.site>
In-Reply-To: <20140406082457.5c46f78c@opensuse.site>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="nwv9fBJgtC2iwcAoqeaLNToSkqJUcGmFI"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::234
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
X-List-Received-Date: Sun, 06 Apr 2014 10:00:07 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--nwv9fBJgtC2iwcAoqeaLNToSkqJUcGmFI
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06.04.2014 06:24, Andrey Borzenkov wrote:
> Using "qemu-system-ppc -cdrom /tmp/grub2-ppc.iso -boot d
> -nographic" (-nographic just to capture output) I get
>=20
CNR with either upstream or phcoder/no-libgcc. Do you put anything in
grub.cfg?
>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>> OpenBIOS 1.1 [Jul 30 2013 21:44]
>>> Configuration device id QEMU version 1 machine id 2
>>> CPUs: 1
>>> Memory: 128M
>>> UUID: 00000000-0000-0000-0000-000000000000
>>> CPU type PowerPC,750
> Welcome to OpenBIOS v1.1 built on Jul 30 2013 21:44
> Trying cd:,\\:tbxi...
> call-method color!: exception -21=20
> call-method color!: exception -21=20
> call-method color!: exception -21=20
> call-method color!: exception -21=20
> call-method color!: exception -21=20
> call-method color!: exception -21=20
> call-method color!: exception -21=20
> call-method color!: exception -21=20
> Welcome to GRUB!
>=20
> call-method block-size: exception -21=20
> call-method block-size: exception -21=20
> call-method block-size: exception -21=20
> call-method block-size: exception -21=20
> call-method block-size: exception -21=20
> call-method block-size: exception -21=20
> call-method block-size: exception -21=20
> call-method block-size: exception -21=20
> call-method block-size: exception -21=20
> call-method block-size: exception -21=20
> call-method block-size: exception -21=20
>=20
>=20
> Using "qemu-system-ppc64 -M pseries -no-reboot
> -cdrom /tmp/grub2-ppc.iso -boot d -serial file:/dev/stdout -serial
> null" it goes as far as booting from CD, displays Welcome to GRUB and
> crashes:
>=20
>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>> OpenBIOS 1.1 [Jul 30 2013 21:44]
>>> Configuration device id QEMU version 1 machine id 2
>>> CPUs: 1
>>> Memory: 128M
>>> UUID: 00000000-0000-0000-0000-000000000000
>>> CPU type PowerPC,750
> bor@opensuse:~/src/linux> qemu-system-ppc64 -M pseries -no-reboot -cdro=
m /tmp/grub2-ppc.iso -boot d -serial file:/dev/stdout -serial null=20
> Warning: default mac address being used, creating potential for address=
 conflict
> Warning: Disabling some instructions which are not emulated by TCG (0x0=
, 0x6)
>=20
>=20
> SLOF ******************************************************************=
****
> QEMU Starting
>  Build Date =3D Apr 30 2013 14:04:00
>  FW Version =3D git-8cfdfc43f4c4c8c8
>  Press "s" to enter Open Firmware.
>=20
> Populating /vdevice methods
> Populating /vdevice/vty@71000000
> Populating /vdevice/vty@71000001
> Populating /vdevice/nvram@71000002
>=20
> NVRAM: size=3D65536, fetch=3D200E, store=3D200F
> Populating /vdevice/l-lan@71000003
> Populating /vdevice/v-scsi@71000004
> VSCSI: Initializing
> VSCSI: Looking for devices
>   8200000000000000 CD-ROM   : "QEMU     QEMU CD-ROM      1.6."
> Populating /pci@800000020000000
>  Adapters on 0800000020000000
>                      00 0000 (D) : 1234 1111    qemu vga
>                      00 0800 (D) : 106b 003f    serial bus [ usb-ohci ]=

> No NVRAM common partition, re-initializing...
> Installing QEMU fb
>  Scan USB...=20
>   USB Keyboard
>   USB Mouse
> No console specified using screen & keyboard
>     =20
>=20
>=20
>   Welcome to Open Firmware
>=20
>   Copyright (c) 2004, 2011 IBM Corporation All rights reserved.
>   This program and the accompanying materials are made available
>   under the terms of the BSD License available at
>   http://www.opensource.org/licenses/bsd-license.php
>=20
>=20
> Trying to load:  from: cdrom ...   Successfully loaded
> =20
>=20
> ( 700 ) Program Exception [ 0 ]
>=20
>=20
>     R0 .. R7           R8 .. R15         R16 .. R23         R24 .. R31
> 00000000000000b0   0000000000000000   0000000000000000   00000000000000=
00  =20
> 0000000005d32d50   0000000000000000   0000000000000000   00000000000000=
00  =20
> 0000000000000000   0000000000000001   0000000000000000   00000000000000=
00  =20
> 00000000001f4d30   0000000005d32f10   0000000000000000   00000000ffffff=
ff  =20
> 00000000001f4da0   0000000040022028   00000000001f4da0   00000000000000=
00  =20
> 0000000000000000   0000000000000000   0000000000000000   00000000000000=
00  =20
> 0000000000000000   0000000000000000   0000000000000000   00000000001f4d=
30  =20
> 000000000020f8f0   0000000000000000   0000000000000001   000000000020f8=
f0  =20
>=20
>     CR / XER           LR / CTR          SRR0 / SRR1        DAR / DSISR=

>         80022028   000000000016a5c8   0000000000169cd0   00000000000000=
00  =20
> 0000000020000000   0000000000204230   0000000000082000           000000=
00  =20
>=20
>=20
> 2 >=20
>=20
> bor@opensuse:~/src/linux> qemu-system-ppc --version
> QEMU emulator version 1.6.2, Copyright (c) 2003-2008 Fabrice Bellard
> bor@opensuse:~/src/linux>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--nwv9fBJgtC2iwcAoqeaLNToSkqJUcGmFI
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlNBJZgACgkQmBXlbbo5nOufEAD8CpAkScFGqxTGuC8AstNo/o9H
LzwUxzXGJ8k2zB5tmSgBAI+XoC41HOt/3NAkPPEglgwZwpzAIjhKg9R1DTSpvvA8
=teQW
-----END PGP SIGNATURE-----

--nwv9fBJgtC2iwcAoqeaLNToSkqJUcGmFI--

