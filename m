Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UkiI4-0003hx-8F
	for mharc-grub-devel@gnu.org; Thu, 06 Jun 2013 18:04:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36059)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1UkiHx-0003eL-1U
	for grub-devel@gnu.org; Thu, 06 Jun 2013 18:04:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1UkiHs-0005fA-SD
	for grub-devel@gnu.org; Thu, 06 Jun 2013 18:04:08 -0400
Received: from mail.gw90.de ([188.40.100.199]:59929)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1UkiHs-0005d4-DB
	for grub-devel@gnu.org; Thu, 06 Jun 2013 18:04:04 -0400
Received: from e178093228.adsl.alicedsl.de ([85.178.93.228]
	helo=[192.168.2.49])
	by mail.gw90.de with esmtpsa (TLS1.0:DHE_RSA_CAMELLIA_256_CBC_SHA1:256)
	(Exim 4.80) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1UkiHn-00056E-M6
	for grub-devel@gnu.org; Thu, 06 Jun 2013 22:04:00 +0000
Message-ID: <1370556226.4733.82.camel@mattotaupa>
Subject: Re: halt: reboot instead of power-off on ASRock E350M1 with coreboot
From: Paul Menzel <paulepanter@users.sourceforge.net>
To: grub-devel@gnu.org
Date: Fri, 07 Jun 2013 00:03:46 +0200
In-Reply-To: <1370164471.6910.9.camel@mattotaupa>
References: <1370164471.6910.9.camel@mattotaupa>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-39JIBAmbvN85F4YzN3jF"
X-Mailer: Evolution 3.4.4-3 
Mime-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 188.40.100.199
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
X-List-Received-Date: Thu, 06 Jun 2013 22:04:12 -0000


--=-39JIBAmbvN85F4YzN3jF
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Dear GRUB developers,


Am Sonntag, den 02.06.2013, 11:14 +0200 schrieb Paul Menzel:

> on the ASRock E350M1 with coreboot, running the GRUB 2 payload and
> loading the module `halt` and executing `halt`, the system reboots
> instead of halting. The GRUB 2 revision includes the latest DSDT parser
> fixes(?), as before `halt` returned that the machine is not supported.
>=20
>         grub> lsacpi =20
>         RSDPv1 signature:RSD PTR  chksum:6b (valid), OEM-ID: CORE   rev=
=3D0
>         RSDT=3Dc7fe2424
>         RSDT   64B rev=3D1 chksum=3D0x50 (valid) OEM=3DCORE   COREBOOT OE=
Mrev=3D00000000 CORE=20
>         00000000
>         FACP  244B rev=3D4 chksum=3D0x28 (valid) OEM=3DCORE   COREBOOT OE=
Mrev=3D00000000 CORE=20
>         00000000
>         HPET   56B rev=3D1 chksum=3D0x71 (valid) OEM=3DCORE   COREBOOT OE=
Mrev=3D00000000 CORE=20
>         00000000
>         APIC   92B rev=3D1 chksum=3D0x9c (valid) OEM=3DCORE   COREBOOT OE=
Mrev=3D00000000 CORE=20
>         00000000
>         Local APIC=3Dfee00000  Flags=3D00000001
>           LAPIC ACPI_ID=3D00 APIC_ID=3D00 Flags=3D00000001
>           LAPIC ACPI_ID=3D01 APIC_ID=3D01 Flags=3D00000001
>           IOAPIC ID=3D02 address=3Dfec00000 GSI=3D00000000
>           Int Override bus=3D0 src=3D0 GSI=3D00000002 Flags=3D0000
>           Int Override bus=3D0 src=3D9 GSI=3D00000009 Flags=3D000f
>         HEST   40B rev=3D1 chksum=3D0xb4 (valid) OEM=3DCORE   COREBOOT OE=
Mrev=3D00000000 CORE=20
>         00000000
>         SSDT 5774B rev=3D2 chksum=3D0x8a (valid) OEM=3DAMD    ALIB     OE=
Mrev=3D00000001 MSFT=20
>         04000000
>         SSDT  990B rev=3D1 chksum=3D0x96 (valid) OEM=3DAMD    POWERNOW OE=
Mrev=3D00000001 AMD =20
>         00000001
>         SSDT   69B rev=3D2 chksum=3D0xa1 (valid) OEM=3DCORE   COREBOOT OE=
Mrev=3D0000002a CORE=20
>         0000002a
>         No RSDPv2
>=20
> Please find the DSDT extracted with
>=20
>         $ sudo acpidump --table DSDT --output asrock-e350m1.dstd
>=20
> attached.

I paste the serial log with `set debug=3Dacpi`.

        grub> set
        ?=3D0
        color_highlight=3Dblack/white
        color_normal=3Dwhite/black
        debug=3Dacpi
        default=3D0
        feature_200_final=3Dy
        feature_all_video_module=3Dy
        feature_chainloader_bpb=3Dy
        feature_default_font_path=3Dy
        feature_menuentry_id=3Dy
        feature_menuentry_options=3Dy
        feature_nativedisk_cmd=3Dy
        feature_ntldr=3Dy
        feature_platform_search_hint=3Dy
        grub_cpu=3Di386
        grub_platform=3Dcoreboot
        lang=3D
        locale_dir=3D
        pager=3D
        prefix=3D(memdisk)/boot/grub
        root=3Dmemdisk
        secondary_locale_dir=3D
        grub> halt
        commands/i386/pc/acpi.c:56: Looking for RSDP. Scanning EBDA
        commands/i386/pc/acpi.c:70: Looking for RSDP. Scanning BIOS
        commands/i386/pc/acpi.c:29: Looking for RSDP. Scanning EBDA
        commands/i386/pc/acpi.c:40: Looking for RSDP. Scanning BIOS
        commands/acpihalt.c:345: rsdp1=3D0xf0800
        commands/acpihalt.c:365: PM1a port=3D804
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 24
        commands/acpihalt.c:105: data type =3D 0x0
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 2a
        commands/acpihalt.c:105: data type =3D 0x0
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 30
        commands/acpihalt.c:105: data type =3D 0x0
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 36
        commands/acpihalt.c:105: data type =3D 0xc
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 40
        commands/acpihalt.c:105: data type =3D 0xc
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 4a
        commands/acpihalt.c:105: data type =3D 0xa
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 51
        commands/acpihalt.c:105: data type =3D 0x0
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 57
        commands/acpihalt.c:105: data type =3D 0xa
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 5e
        commands/acpihalt.c:105: data type =3D 0x0
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 64
        commands/acpihalt.c:105: data type =3D 0xa
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 6b
        commands/acpihalt.c:105: data type =3D 0xa
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 72
        commands/acpihalt.c:105: data type =3D 0xa
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 79
        commands/acpihalt.c:105: data type =3D 0xa
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 80
        commands/acpihalt.c:105: data type =3D 0xa
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 87
        commands/acpihalt.c:105: data type =3D 0xa
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 8e
        commands/acpihalt.c:105: data type =3D 0xa
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 95
        commands/acpihalt.c:105: data type =3D 0xa
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 9c
        commands/acpihalt.c:105: data type =3D 0xff
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell a2
        commands/acpihalt.c:105: data type =3D 0x1
        commands/acpihalt.c:195: Opcode 0x10
        commands/acpihalt.c:196: Tell a8
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell ae
        commands/acpihalt.c:143: Extended opcode: 0x83
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell bb
        commands/acpihalt.c:143: Extended opcode: 0x83
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell c8
        commands/acpihalt.c:143: Extended opcode: 0x83
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell d5
        commands/acpihalt.c:143: Extended opcode: 0x83
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell e2
        commands/acpihalt.c:143: Extended opcode: 0x80
        commands/acpihalt.c:105: data type =3D 0xb
        commands/acpihalt.c:105: data type =3D 0xa
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell ee
        commands/acpihalt.c:143: Extended opcode: 0x81
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 100
        commands/acpihalt.c:143: Extended opcode: 0x86
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 134
        commands/acpihalt.c:143: Extended opcode: 0x80
        commands/acpihalt.c:105: data type =3D 0xb
        commands/acpihalt.c:105: data type =3D 0x1
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 13f
        commands/acpihalt.c:143: Extended opcode: 0x81
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 15b
        commands/acpihalt.c:143: Extended opcode: 0x80
        commands/acpihalt.c:105: data type =3D 0xb
        commands/acpihalt.c:105: data type =3D 0xa
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 167
        commands/acpihalt.c:143: Extended opcode: 0x81
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 18a
        commands/acpihalt.c:143: Extended opcode: 0x80
        commands/acpihalt.c:105: data type =3D 0xb
        commands/acpihalt.c:105: data type =3D 0x1
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 195
        commands/acpihalt.c:143: Extended opcode: 0x81
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 1c5
        commands/acpihalt.c:143: Extended opcode: 0x80
        commands/acpihalt.c:105: data type =3D 0xb
        commands/acpihalt.c:105: data type =3D 0x1
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 1d0
        commands/acpihalt.c:143: Extended opcode: 0x81
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 1df
        commands/acpihalt.c:143: Extended opcode: 0x80
        commands/acpihalt.c:105: data type =3D 0xb
        commands/acpihalt.c:105: data type =3D 0xa
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 1eb
        commands/acpihalt.c:143: Extended opcode: 0x81
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 1fd
        commands/acpihalt.c:143: Extended opcode: 0x80
        commands/acpihalt.c:105: data type =3D 0xb
        commands/acpihalt.c:105: data type =3D 0xa
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 209
        commands/acpihalt.c:143: Extended opcode: 0x81
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 21b
        commands/acpihalt.c:143: Extended opcode: 0x86
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 386
        commands/acpihalt.c:143: Extended opcode: 0x80
        commands/acpihalt.c:105: data type =3D 0x41
        commands/acpihalt.c:105: data type =3D 0xa
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 393
        commands/acpihalt.c:143: Extended opcode: 0x81
        commands/acpihalt.c:195: Opcode 0x10
        commands/acpihalt.c:196: Tell 3e8
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 3ef
        commands/acpihalt.c:143: Extended opcode: 0x80
        commands/acpihalt.c:105: data type =3D 0x50
        commands/acpihalt.c:105: data type =3D 0xc
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 3ff
        commands/acpihalt.c:143: Extended opcode: 0x81
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 46f
        commands/acpihalt.c:143: Extended opcode: 0x80
        commands/acpihalt.c:105: data type =3D 0x53
        commands/acpihalt.c:105: data type =3D 0xb
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 47d
        commands/acpihalt.c:143: Extended opcode: 0x81
        commands/acpihalt.c:195: Opcode 0x10
        commands/acpihalt.c:196: Tell 556
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 55d
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 89c
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell adf
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell b21
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell b41
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell b7b
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell bad
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell be7
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell c19
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell c53
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell c85
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell cbf
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell cf1
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell d2b
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell d5d
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell d97
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell dc9
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell e03
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell e35
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell e6f
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell ea1
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell edb
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell f0d
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell f47
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell f79
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell fb3
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell fe5
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0x10
        commands/acpihalt.c:196: Tell 1084
        commands/acpihalt.c:195: Opcode 0x14
        commands/acpihalt.c:196: Tell 108b
        commands/acpihalt.c:195: Opcode 0x14
        commands/acpihalt.c:196: Tell 10f4
        commands/acpihalt.c:195: Opcode 0x14
        commands/acpihalt.c:196: Tell 1108
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 113f
        commands/acpihalt.c:105: data type =3D 0x11
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 114e
        commands/acpihalt.c:105: data type =3D 0x11
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 115d
        commands/acpihalt.c:105: data type =3D 0x11
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 116c
        commands/acpihalt.c:143: Extended opcode: 0x82
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 11f1
        commands/acpihalt.c:143: Extended opcode: 0x82
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 1277
        commands/acpihalt.c:143: Extended opcode: 0x82
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 12fd
        commands/acpihalt.c:143: Extended opcode: 0x82
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 1383
        commands/acpihalt.c:143: Extended opcode: 0x82
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 1409
        commands/acpihalt.c:143: Extended opcode: 0x82
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 148f
        commands/acpihalt.c:143: Extended opcode: 0x82
        commands/acpihalt.c:195: Opcode 0x5b
        commands/acpihalt.c:196: Tell 1515
        commands/acpihalt.c:143: Extended opcode: 0x82
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 159b
        commands/acpihalt.c:105: data type =3D 0x12
        commands/acpihalt.c:195: Opcode 0xa0
        commands/acpihalt.c:196: Tell 15a7
        commands/acpihalt.c:195: Opcode 0xa0
        commands/acpihalt.c:196: Tell 15bb
        commands/acpihalt.c:195: Opcode 0xa0
        commands/acpihalt.c:196: Tell 15d2
        commands/acpihalt.c:195: Opcode 0xa0
        commands/acpihalt.c:196: Tell 15e9
        commands/acpihalt.c:195: Opcode 0x8
        commands/acpihalt.c:196: Tell 1600
        commands/acpihalt.c:222: S5 found
        commands/acpihalt.c:386: SLP_TYP =3D 5, port =3D 0x804

> Doing `halt -p` or `poweroff` from Debian Sid/unstable (Linux) works
> without problems. (Note that I was told, that just `halt` should
> actually not power off the system and that this is a SysV bug [1].)


Thanks,

Paul


> [1] http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D688985#22

--=-39JIBAmbvN85F4YzN3jF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)

iEYEABECAAYFAlGxB0IACgkQPX1aK2wOHVg29gCfcPZ3hJrONWHZgGsia/uDQZ4f
r3gAnibYE2Y4KlIQ2kpkBSzyHjXVI8fV
=C+IR
-----END PGP SIGNATURE-----

--=-39JIBAmbvN85F4YzN3jF--


