Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WF9mt-0001ff-K7
	for mharc-grub-devel@gnu.org; Sun, 16 Feb 2014 17:02:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37468)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WF9mm-0001fX-1X
	for grub-devel@gnu.org; Sun, 16 Feb 2014 17:02:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WF9mg-0003d6-7P
	for grub-devel@gnu.org; Sun, 16 Feb 2014 17:02:03 -0500
Received: from mail-ee0-x231.google.com ([2a00:1450:4013:c00::231]:39499)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WF9mg-0003cy-0U
	for grub-devel@gnu.org; Sun, 16 Feb 2014 17:01:58 -0500
Received: by mail-ee0-f49.google.com with SMTP id d17so6672183eek.22
	for <grub-devel@gnu.org>; Sun, 16 Feb 2014 14:01:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=DmoceLdc+wY+xtKxfKIcW49/KHFkjPJk56a/rQLmZCA=;
	b=GxeLLSOXsvT/vB0gn1NgRkv0T44myrxeVeykAnYn6br5oRybKHYYLsOoVjLeYV3Gdn
	32GzKtco8EcSucj+QsQiSAGnZsiLOAbSHNFj06uQXjqdd7y21n6yAvTGAMBdcLkUMp6M
	+U9D/2u+ZQDGdAAcXu2qWtuGIuRKHCInmy7nXGqDmLxSyxWYBcef63y5SG/CfwChFX3C
	mtkmiQD0ZM2G1w7oFIrNdJEP7Rn8FciMwlRbkfWWbbuOGU8QFX3ygNDLT2o2k9IdS+aK
	jHCwwG0oseOj1F8G7o1zSjjgI2SomEAMxzW/Qj9RIy+KLL0dRm7Zwi1eV1TiLvAdJebL
	4oIA==
X-Received: by 10.14.251.66 with SMTP id a42mr782655ees.108.1392588116993;
	Sun, 16 Feb 2014 14:01:56 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id v6sm49460142eef.2.2014.02.16.14.01.55
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 16 Feb 2014 14:01:55 -0800 (PST)
Message-ID: <53013553.8080705@gmail.com>
Date: Sun, 16 Feb 2014 23:01:55 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.3.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Help me please!
References: <CAP0tArCJ4HynAs-dstEFasE4AYZs2Om+WtdwEv4VkLDqG9xrSQ@mail.gmail.com>
In-Reply-To: <CAP0tArCJ4HynAs-dstEFasE4AYZs2Om+WtdwEv4VkLDqG9xrSQ@mail.gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="LKCddlqxLt6fcdV3E0FVvwQc8qTXc20FD"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::231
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
X-List-Received-Date: Sun, 16 Feb 2014 22:02:09 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--LKCddlqxLt6fcdV3E0FVvwQc8qTXc20FD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 15.02.2014 21:13, Juan David Alejandro Cadena Cedano wrote:
> Hi!
>=20
>=20
> I want to enable usb serial ... as it appears on the page:
> http://www.coreboot.org/GRUB2, but the terminal_output command print it=
:
>=20
>=20
> "Active output Terminals:
>=20
> vga_text
>=20
> Available output terminals:
>=20
> gfxterm spkmodem serial_ * mda_text cbmemc serial audio"
>=20
> =20
>=20
> then ls command print it:
>=20
> "(usb0) (memdisk)"
>=20
ls prints disks, not serials
> =20
>=20
> but when I write "serial --speed=3D115200 --word=3D8 --parity=3Dno --st=
op=3D1
> usb0" this print it:
>=20
> "serial port 'usb0' is not found"
>=20
what kind of dongle do you use? GRUB supports only very limited number
of dongles currently.
But I fail to understand your problem. It seems like you want to load
kernel and already have a console. Why not jsut type:
root=3Dusb0
linux /mykernel arguments
initrd /myinitrd
boot
?



--LKCddlqxLt6fcdV3E0FVvwQc8qTXc20FD
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlMBNVMACgkQmBXlbbo5nOuBvAEAkmpeRjcUiHNM+CA+eluC7K/R
y9L1knIf8Y69d1uuPFgA/j0smCZYJs98v4CQNqPsNyyUk1uzNIBMfpPQLNtx/3xr
=6kW5
-----END PGP SIGNATURE-----

--LKCddlqxLt6fcdV3E0FVvwQc8qTXc20FD--

