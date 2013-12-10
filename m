Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VqRcO-0003y7-UI
	for mharc-grub-devel@gnu.org; Tue, 10 Dec 2013 13:01:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42124)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqRcH-0003p5-Jm
	for grub-devel@gnu.org; Tue, 10 Dec 2013 13:01:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqRc9-0002dO-Ps
	for grub-devel@gnu.org; Tue, 10 Dec 2013 13:01:05 -0500
Received: from mail-ee0-x22d.google.com ([2a00:1450:4013:c00::22d]:40419)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqRc9-0002dH-IR
	for grub-devel@gnu.org; Tue, 10 Dec 2013 13:00:57 -0500
Received: by mail-ee0-f45.google.com with SMTP id d49so2415374eek.4
	for <grub-devel@gnu.org>; Tue, 10 Dec 2013 10:00:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=NZqBcB/B30xFH4LjtAEfdT0sh5u9kAl1mOUTxtQCIIw=;
	b=X9IKRaEc+B/nSi8Bu9yG3do2Xx5nlb0VoCS0VccI9efbeDTe7Q+p7H0UQmMxbfhVb4
	hNihDZu/7BfZ1oWfdEHbwqf5ISl/pej7m2GUAN1RiWk5GghcAd5scRY2WEN6w4tTqO30
	2CY7q4vEwm19Qlo3DSbC8DrI8bQrxyK9Ei+zKy+tfNkVrUlxpRvgnW0DEfdU7bZDnN85
	OsH47gB5ivLjtU2ZfkIGFqLm2aB2w5fx5JxUiCxd1AvKFDg0waVQ4qY1tByy+CRw8m68
	p3GZMZ3XwQQ2r4MJfk5Mh9iqk/AxfK4D4JMnNFgHbXePYawBlI/lPssO9GSVckVCHt2s
	UUKA==
X-Received: by 10.15.21.78 with SMTP id c54mr5380eeu.115.1386698456620;
	Tue, 10 Dec 2013 10:00:56 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id 1sm43872868eeg.4.2013.12.10.10.00.54
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 10 Dec 2013 10:00:55 -0800 (PST)
Message-ID: <52A756D5.6070908@gmail.com>
Date: Tue, 10 Dec 2013 19:00:53 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: kern/efi/mm.c - MAX_USABLE_ADDRESS
References: <20131209173036.GK24997@rocoto.smurfnet.nu>
	<52A61537.7030407@gmail.com>
	<20131209211720.GA22356@rocoto.smurfnet.nu>
	<20131210145940.GF22356@rocoto.smurfnet.nu>
	<52A73A9C.8090901@gmail.com>
	<20131210171501.GI22356@rocoto.smurfnet.nu>
In-Reply-To: <20131210171501.GI22356@rocoto.smurfnet.nu>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="7QIpkbBcLpPU9j2kB5dCa9EqXksS3oCEA"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22d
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
X-List-Received-Date: Tue, 10 Dec 2013 18:01:11 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--7QIpkbBcLpPU9j2kB5dCa9EqXksS3oCEA
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead.
On 10.12.2013 18:15, Leif Lindholm wrote:
> On Tue, Dec 10, 2013 at 05:00:28PM +0100, Vladimir '=CF=86-coder/phcode=
r' Serbinenko wrote:
>>> How about the attached?
>>>
>> You need to prefix define with GRUB_EFI_ as soon as it's a global defi=
ne
>> and not limited to one file. Otherwise patch looks good. Can you send
>> corrected version?
>=20
> Attached.
>=20
>>> Compile tested for arm/arm64/i386/x86_64, runtime tested on arm64.
>=20
> Same again.
>=20
> /
>     Leif
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--7QIpkbBcLpPU9j2kB5dCa9EqXksS3oCEA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKnVtUACgkQmBXlbbo5nOsk5QEAr2GQp8RN4+ptlkLojEEA0wVS
rCGANSa7EyydZIPFmbAA/0PkMzKzwPxJS4vlilo4yYGVTgVnP0FZY6jNIFIfyMva
=TQwi
-----END PGP SIGNATURE-----

--7QIpkbBcLpPU9j2kB5dCa9EqXksS3oCEA--

