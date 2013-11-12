Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VgKC6-0006pb-MW
	for mharc-grub-devel@gnu.org; Tue, 12 Nov 2013 15:04:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53875)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VgKBz-0006ed-HS
	for grub-devel@gnu.org; Tue, 12 Nov 2013 15:04:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VgKBu-0003S1-7Q
	for grub-devel@gnu.org; Tue, 12 Nov 2013 15:04:07 -0500
Received: from mail-ee0-x232.google.com ([2a00:1450:4013:c00::232]:45264)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VgKBt-0003Rn-Vs
	for grub-devel@gnu.org; Tue, 12 Nov 2013 15:04:02 -0500
Received: by mail-ee0-f50.google.com with SMTP id b45so3406351eek.9
	for <grub-devel@gnu.org>; Tue, 12 Nov 2013 12:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=X3JyjzuwJfsFHmTW4FInKuvUemNbjZogKfLGEoYv1QY=;
	b=HslKKLQTEuXhHgwGG6yH5BVz4ER3dkUMYtVWwNsrmkmDNVSPt3sF92GMrCHlo70ztJ
	/oQeS3KvKs1yIzfqQLvE5nY9KFgDflCjKJH9x+0uIVxoSQ0O363OUJkHG++MBJyC0kKa
	ac3aGGPzQmgpXzY1uWVOpFWbFrg0AZTCug6rc1q7V4b7WphaAZR0dvSrXktsr47HIZSg
	42uTGF7UgI8+sJH2BEoeODqxPJVe92UPhWnUbCNvAL7U8HQXrgfgymBiFKj9ajTgRqCu
	3xiZlkx6kLIvdGkGas2uFD0isfiQmQGS1FUBPeg0+JnuXCAn0rGbb0OWNzy4ypS/qsnu
	86MA==
X-Received: by 10.15.100.198 with SMTP id bn46mr43264194eeb.11.1384286640251; 
	Tue, 12 Nov 2013 12:04:00 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id 1sm18678048eeg.4.2013.11.12.12.03.58
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 12 Nov 2013 12:03:59 -0800 (PST)
Message-ID: <528289A7.2010501@gmail.com>
Date: Tue, 12 Nov 2013 21:03:51 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] grub2 should not unzip Linux initramfs
References: <52820237.6090205@schwaighofer.name>
In-Reply-To: <52820237.6090205@schwaighofer.name>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2GNLFNFLPDHMRNXPPIVMS"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::232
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
X-List-Received-Date: Tue, 12 Nov 2013 20:04:13 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2GNLFNFLPDHMRNXPPIVMS
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Committed, thanks.
On 12.11.2013 11:25, Lukas Schwaighofer wrote:
> Hi,
>=20
> the initramfs protocol (see [1]) supports multiple concatenated archive=
s.
>=20
> Because of grub2's implicit unzipping of gz-compressed multiboot
> modules, a valid initramfs-file (e.g. in my case containing of two
> concatenated gz-files) may be rendered unbootable.
>=20
> I have attached the trivial patch adding --nounzip to the the
> appropriate module-directive when generating XEN boot entries. As this
> resembles the behavior when booting without XEN (using the grub2
> commands linux and initrd) more closely I don't expect any problems.
>=20
> I have reported this to the Debian bugtracker before [2] with no
> response, but I suppose this is the correct point to report this issue.=

>=20
> Thank you
> Lukas
>=20
>=20
> [1]
> https://www.kernel.org/doc/Documentation/early-userspace/buffer-format.=
txt
> [2] http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D700197
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2GNLFNFLPDHMRNXPPIVMS
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKCia4ACgkQmBXlbbo5nOtKWAEAiZ/es9dKFeUuKYWdjEmXQRoL
L1TJi+mihNmUH6fo3yQA/j80paITzATnm7yc37rRIxU1Xze+14u1jhZgToDRacBO
=Ytrc
-----END PGP SIGNATURE-----

------enig2GNLFNFLPDHMRNXPPIVMS--

