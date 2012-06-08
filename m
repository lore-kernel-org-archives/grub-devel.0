Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Sd17o-0003Aw-Mr
	for mharc-grub-devel@gnu.org; Fri, 08 Jun 2012 11:29:20 -0400
Received: from eggs.gnu.org ([208.118.235.92]:51534)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Sd17h-0003AV-Ot
	for grub-devel@gnu.org; Fri, 08 Jun 2012 11:29:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Sd17b-0004AA-Bw
	for grub-devel@gnu.org; Fri, 08 Jun 2012 11:29:13 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:39709)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Sd17a-00049T-Tq
	for grub-devel@gnu.org; Fri, 08 Jun 2012 11:29:07 -0400
Received: by wefh52 with SMTP id h52so874007wef.0
	for <grub-devel@gnu.org>; Fri, 08 Jun 2012 08:29:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=/n5VSYL1NejpT2/w6wjeaS9ya41nx+EOBSBeG1kf8LU=;
	b=CilTBTUXlQbq+89uohtweFa9LWE2aSQ3xbh1BViE1LrcDiNPTAdKMfZmPgLgkGSDqe
	MuBB4vXYsMhh+AQSmyb/ROYWntVSQVF460riH/mR9QaKPh1ZA3FRMF4cW7qYhrJev12j
	Y+h1NmED+IaB2jwMREsUUW7LkBL/viGepyKiXreKIdy3FO919JpiHiwgD8oMsUAoRtiH
	cQTHuyxLo8YArVaQgAzMJ7EOLjYNH08NaTJtfhSZSbSf9iRZ6MyKyQiNLcnmpI6LmBsA
	woCDSaNL4a65yHQDPqxd1DBDUWyhTDwnst+wMxXZh2Jc6i0bEJH/AIBkqu2FKayA5DKt
	IVQw==
Received: by 10.216.212.234 with SMTP id y84mr1538170weo.81.1339169344787;
	Fri, 08 Jun 2012 08:29:04 -0700 (PDT)
Received: from debian.x201.phnet (16-45.62-81.cust.bluewin.ch. [81.62.45.16])
	by mx.google.com with ESMTPS id d10sm3002605wiy.3.2012.06.08.08.29.03
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 08 Jun 2012 08:29:03 -0700 (PDT)
Message-ID: <4FD21A3E.7040901@gmail.com>
Date: Fri, 08 Jun 2012 17:29:02 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.4) Gecko/20120510 Icedove/10.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: FW: grub-efi with latest mac mini
References: <654DF80AD31A344E93DBCC6280BD6DEF4ADA4F37@NL0230MBX08N1.DIR.slb.com>
	<4FCC8675.5050905@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA70E5@NL0230MBX08N1.DIR.slb.com>
In-Reply-To: <654DF80AD31A344E93DBCC6280BD6DEF4ADA70E5@NL0230MBX08N1.DIR.slb.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC1F35CA40F9C9045A465F17A"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Fri, 08 Jun 2012 15:29:19 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC1F35CA40F9C9045A465F17A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> As per above, usb_keyboard was linked via grub-mkimage - the keyboard/m=
ouse do not work with/without any usb modules
> --------------------------------------
> I compiled grub from bzr a couple of days back.
>=20
> I didn't use grub-install as I'm nervous about writing to the mbr and n=
ot being able to boot the mac mini at all.

If you don't supply any direct argument and explicitly add
--target=3Dx86_64-efi then you can be sure it won't overwrite any MBR

>=20
> Anyway, I can still boot using both hfs+ partition /efi/grub/grub.efi a=
nd fat partition /EFI/BOOT/ BOOTX64.EFI, but the result is the same - no =
usb keyboard and no usb mouse.
>=20

Aa I said before: lack of USB keyboard/mouse in Linux can't be of any
GRUB wrongdoing since Linux uses its own USB driver.

> Note that I also do not get graphics, but it boots "blind" without prob=
lems.
>=20

Does videotest work?

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigC1F35CA40F9C9045A465F17A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk/SGj4ACgkQNak7dOguQgkIxQEAhfVYu/5foRsmio9iYufwBdZq
y8R0+fhfMmSJae4Bk5sA/3OZjBhTRjS91h/2rURIKj41H11x3X5EwId4HSgBeL/A
=p0+m
-----END PGP SIGNATURE-----

--------------enigC1F35CA40F9C9045A465F17A--

