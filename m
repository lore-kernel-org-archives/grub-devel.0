Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vhlzi-0004h2-De
	for mharc-grub-devel@gnu.org; Sat, 16 Nov 2013 14:57:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39354)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vhlzc-0004g2-Ma
	for grub-devel@gnu.org; Sat, 16 Nov 2013 14:57:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhlzY-0005rm-3z
	for grub-devel@gnu.org; Sat, 16 Nov 2013 14:57:20 -0500
Received: from mail-ea0-x22f.google.com ([2a00:1450:4013:c01::22f]:51952)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhlzX-0005rg-Rv
	for grub-devel@gnu.org; Sat, 16 Nov 2013 14:57:16 -0500
Received: by mail-ea0-f175.google.com with SMTP id z16so1624116ead.34
	for <grub-devel@gnu.org>; Sat, 16 Nov 2013 11:57:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=N3QPD0P/AVTMaVz0e7U6mtqy3AsNJwelTYCtECz2+8o=;
	b=kEJKO8FaX13vzHAomfXGvms6V53dDlv65MtArUklh4PVj8ks3Jia1jTl8TGDpPUVbq
	hneqgj7Q1xk2uPRSTEjy0ukcb/P/xBqpsHIeM6jMT89D61UJj8jpTeNSoVEcOzk7EYYl
	JL8FvhW12J0kGNbUQVEXv2kPpyPErbDJzB+t4JJvhPdIk+CrKUHiTCez7MQ93VnDyTOL
	JMnViHv6QCxw4hb6qTmv64p20i5ATLe0qkw4K0bHpofWgmlcLgvLppfdnorbhmnqIQZ0
	SlpMcb73ZIzn3OStVPiw5CotQ/P+HzoAMcU3OpxeoI1OCtBqlV8zaYLh9wrVIH9+EZWT
	eMSg==
X-Received: by 10.14.223.3 with SMTP id u3mr119645eep.138.1384631834916;
	Sat, 16 Nov 2013 11:57:14 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id 1sm19794570eeg.4.2013.11.16.11.57.13
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 16 Nov 2013 11:57:14 -0800 (PST)
Message-ID: <5287CE19.3000909@gmail.com>
Date: Sat, 16 Nov 2013 20:57:13 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Install_c merge intention
References: <527E2FBD.6060501@gmail.com>
	<20131116235225.133d6fcf@opensuse.site>
In-Reply-To: <20131116235225.133d6fcf@opensuse.site>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2DPTDTAAJENEUUDKFQTHU"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22f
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
X-List-Received-Date: Sat, 16 Nov 2013 19:57:25 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2DPTDTAAJENEUUDKFQTHU
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 16.11.2013 20:52, Andrey Borzenkov wrote:
> =D0=92 Sat, 09 Nov 2013 13:51:09 +0100
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
>> Hello, all. install_c is feature complete and I intent to make it
>> upstream unless issues are raised until 16 Nov. It's available under
>> http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphcoder/install_c
>>
>=20
> Hmm ... I noticed that you set quite a number of options as
> OPTION_HIDDEN. That is fine, they are not meant for everyday use, but
> how should users become aware of them? Read the source is not really th=
e
> option here (oops, pun unintended). They are not documented in grub.inf=
o
> either.
>=20
> I hoped arpg provides some way to show them (--help-all or similar) but=

> apparently not.
>=20
> Those options were shown before so it can be considered regression.
>=20
> Any ideas how to handle this?
>=20
The removed options is because instead of using external tools grub-*
the C version simply links with appropriate C files and uses functions
directly and so gets away with trouble of locating binaries.
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2DPTDTAAJENEUUDKFQTHU
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKHzhkACgkQmBXlbbo5nOu7CgEAgfGJMo06vn/3bG9pUQNMG91i
hnLk53xR5HUADVVrYeYA/3S63nisgOEELNAvzt6V3+h575NPFXybr2xgtE2CDXGZ
=w4Pe
-----END PGP SIGNATURE-----

------enig2DPTDTAAJENEUUDKFQTHU--

