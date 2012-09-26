Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGnfP-0007tQ-1N
	for mharc-grub-devel@gnu.org; Wed, 26 Sep 2012 05:12:27 -0400
Received: from eggs.gnu.org ([208.118.235.92]:57818)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGnfI-0007t2-8O
	for grub-devel@gnu.org; Wed, 26 Sep 2012 05:12:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGnfC-00020Q-A4
	for grub-devel@gnu.org; Wed, 26 Sep 2012 05:12:20 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:50860)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGnfC-00020M-3N
	for grub-devel@gnu.org; Wed, 26 Sep 2012 05:12:14 -0400
Received: by wgbdt14 with SMTP id dt14so218644wgb.30
	for <grub-devel@gnu.org>; Wed, 26 Sep 2012 02:12:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=7z0KV9VU/1l/FhpCnUJz7VfJ1ozBUNRkMSCsNoBf/5A=;
	b=Xo4wtSrmFkZeTGt815E/+2JYAU3NtTLnfW5aNSRORd0vl11M6nTs2PfmJlu8+MyGWQ
	iVNCChL79ebsz2lHAafvRu3P9MudzTa5T0odDZM8oY8vrJutjUZyW6e5K+u2XrVRbmld
	mmK50Dq1905bpWCg3Ny/4x3GYcXCB7hwBuSZc/wHGpND/geDkuJF0mEW3WJmI3pgrM/f
	GynbAM97zCyG/ZzkdxneG5KWQN6AHn/O01j9tZqq1Uyghn2dfTMJqun7ISa+E4Wx7Or3
	C79+uz25oDINGUo93Bszi7VYilQOIgOBaBfC4wq6cm1g53cDMFzxpKRksc8n7JVy3ybT
	POQw==
Received: by 10.180.91.169 with SMTP id cf9mr28134753wib.1.1348650733109;
	Wed, 26 Sep 2012 02:12:13 -0700 (PDT)
Received: from debian.x201.phnet (87-232.197-178.cust.bluewin.ch.
	[178.197.232.87])
	by mx.google.com with ESMTPS id bn7sm5664692wib.8.2012.09.26.02.12.11
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 26 Sep 2012 02:12:12 -0700 (PDT)
Message-ID: <5062C6E7.5050603@gmail.com>
Date: Wed, 26 Sep 2012 11:12:07 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.7) Gecko/20120922 Icedove/10.0.7
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [2.00] grub-install use on UEFI system?
References: <CAHCtW1j=H5WRXSvoCgst5mtYnAcXH_Pa-HWz==T5TCjoUXeTvQ@mail.gmail.com>
	<CAO3UsUSR_5jgFQ5wd_72rcQSZkaeQDVBHpv7gYMcu4Kpax5R5Q@mail.gmail.com>
	<CAHCtW1gR7bWUes-P-UoOtGuatff9Q5fh53PCnYEysKZWWq-7rg@mail.gmail.com>
	<2454CB9A-1CA0-4A60-95E8-10CF0A1975EB@colorremedies.com>
	<CAHCtW1goPzO4ZNhazGAi9WfO-gKsXTuXdz6X5U4DnsZHDeWzqw@mail.gmail.com>
	<50629EE1.1080000@gmail.com>
	<CAHCtW1i8RsBuEa3KVmxbxrSYY_BaxW-fQDoh_tQuWH4m1bvFFQ@mail.gmail.com>
In-Reply-To: <CAHCtW1i8RsBuEa3KVmxbxrSYY_BaxW-fQDoh_tQuWH4m1bvFFQ@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC4A9881B20E99413E159F856"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Wed, 26 Sep 2012 09:12:26 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC4A9881B20E99413E159F856
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.09.2012 10:07, yannubuntu@gmail.com wrote:

>=20
>     > 1) why does 'grub-install' (without any parameter) work for
>     Ubuntu12.04
>     > (grub1.99) ?
>=20
>     Probably because your kernel doesn't handle EFI properly so grub-in=
stall
>     wasn't able to detect it (/sys/firmware/efi was missing).
>=20
>=20
> Hi Vladimir
>=20
> - here is an example where /sys/firmware/efi is not missing:
> http://paste.ubuntu.com/1227221
>=20

Then recent grub-install will recognise EFI on this system and install
EFI flavour.

> =20
>=20
>     > 2) why does the command indicated by Aaron for 2.00 (grub-install=

>     > --target=3Dx86_64-efi --efi-directory=3D"<root efi directory, eg.=

>     > /boot/efi>") does not specify this sub-folder ?
>     >
>=20
>=20
>     Because this is not part of efi-directory
>=20
>=20
> Yes, exactly. This is why i don't understand Chris comment.
> =20
>=20
>     (and RTFM)
>=20
>=20
> AFAIK there is nothing about this subject (grub-install for UEFI) in
> GRUB 2.00 Manual:
> http://www.gnu.org/software/grub/manual/html_node/Invoking-grub_002dins=
tall.html#Invoking-grub_002dinstall
>=20
> Thanks in advance for any input. (GRUB with UEFI problems are more and
> more frequent on forums.)

grub-install --help

> Yann
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigC4A9881B20E99413E159F856
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlBixucACgkQNak7dOguQgnF2wD+M9TH+Kxg5Guf3PturKXF154K
fuGRApzozfx3U1oKl1oA/25HlWvSh7zcQvrIMztniWJ0Y+lSFodGk3cKzN5ji4qs
=wiwT
-----END PGP SIGNATURE-----

--------------enigC4A9881B20E99413E159F856--

