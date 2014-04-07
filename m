Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WXFbS-0005ym-DQ
	for mharc-grub-devel@gnu.org; Mon, 07 Apr 2014 15:53:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51650)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WXFbL-0005vl-UY
	for grub-devel@gnu.org; Mon, 07 Apr 2014 15:53:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WXFbH-0003Pk-98
	for grub-devel@gnu.org; Mon, 07 Apr 2014 15:53:03 -0400
Received: from mail-we0-x22f.google.com ([2a00:1450:400c:c03::22f]:50066)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WXFbH-0003Pb-23
	for grub-devel@gnu.org; Mon, 07 Apr 2014 15:52:59 -0400
Received: by mail-we0-f175.google.com with SMTP id q58so7304868wes.34
	for <grub-devel@gnu.org>; Mon, 07 Apr 2014 12:52:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=J5lp3TKAnIY8U0JinFHdy1gfs3YLQFgBCSlZ0wQ6CSg=;
	b=XhXEN0SwoVwzEiwV5E+FHZbqMSjIz8u9W6mgpxsWHhjQAL9+F2mrQY+OGlQ9hGHkcx
	PSd7WVN8NbtHtEXBphUzHA4JRdMeeAUP2GrhuCxwTWI9HMEqxqRGCINRNjivXtg+JrRr
	lY/Fgu/2WRQqYWUoo4WYU/sPvdX6zUvlsh3PMq6WFVNcNXFd+26PSnFb+qwm0CmkD/xF
	j6Oai8gicTlIu5Yf3Zl+XZPqpQjrSK/fQpLDI4HV+p1drcZfo8EGm0Psax8F0z69knW5
	Ic0E3we6XLb+eV6WDypEBz0jt3MPJrQnBTY+mxv8/u+/qs9LnbadAbww49VKuwOirGJP
	i0MA==
X-Received: by 10.194.243.3 with SMTP id wu3mr44169769wjc.29.1396900378077;
	Mon, 07 Apr 2014 12:52:58 -0700 (PDT)
Received: from [192.168.42.200] (16-229.197-178.cust.bluewin.ch.
	[178.197.229.16]) by mx.google.com with ESMTPSA id
	z48sm43804207eel.27.2014.04.07.12.52.56 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 07 Apr 2014 12:52:57 -0700 (PDT)
Message-ID: <53430217.5090801@gmail.com>
Date: Mon, 07 Apr 2014 21:52:55 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.3.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Patch to compile grub2 with Apple compiler
References: <6B5724B7-1255-40AA-8CA7-FF60CA96AB57@zetam.org>
	<CAKCeAn_9z27qCE3e6_BFNcYPDv5Jnrrz7hXKUE2bfPQGfMhB0A@mail.gmail.com>
In-Reply-To: <CAKCeAn_9z27qCE3e6_BFNcYPDv5Jnrrz7hXKUE2bfPQGfMhB0A@mail.gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="BtakQTKjmQauHQ08RDlGKHcqGXmVepNsh"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22f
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
X-List-Received-Date: Mon, 07 Apr 2014 19:53:08 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--BtakQTKjmQauHQ08RDlGKHcqGXmVepNsh
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.04.2014 17:04, SevenBits wrote:
> On Monday, April 7, 2014, Yves Blusseau <blusseau@zetam.org
> <mailto:blusseau@zetam.org>> wrote:
>=20
>     Hi,
>=20
>     this is a patch to allow compilation of grub2 with Apple Compiler
>=20
>=20
> Haven't looked at it yet, but if it works, I'd be major.
GRUB was compileable under Apple compiler since quite a long time. But
nobody cared about it and nobody reported problems so it broke again. If
you care about Apple, then report problems, prefereably with patch
> Currently I
> have to build GRUB on Linux when my current development machine is a
> Mac. This will be a big development, at least for me.
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--BtakQTKjmQauHQ08RDlGKHcqGXmVepNsh
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlNDAhcACgkQmBXlbbo5nOvvWwEAqL38BFMiVFyrHJzBfgtN47pW
md9eHRel4D7II2SAKigA/izAY5cHJbmsR0yIgvTN3zzd4Osh8qzE6SEkGv7Y610q
=hzsM
-----END PGP SIGNATURE-----

--BtakQTKjmQauHQ08RDlGKHcqGXmVepNsh--

