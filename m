Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WXFaM-0005g3-Tf
	for mharc-grub-devel@gnu.org; Mon, 07 Apr 2014 15:52:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51415)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WXFaG-0005eY-80
	for grub-devel@gnu.org; Mon, 07 Apr 2014 15:52:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WXFaA-0002wh-QP
	for grub-devel@gnu.org; Mon, 07 Apr 2014 15:51:56 -0400
Received: from mail-wi0-x235.google.com ([2a00:1450:400c:c05::235]:34135)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WXFaA-0002vh-J0
	for grub-devel@gnu.org; Mon, 07 Apr 2014 15:51:50 -0400
Received: by mail-wi0-f181.google.com with SMTP id hm4so101226wib.8
	for <grub-devel@gnu.org>; Mon, 07 Apr 2014 12:51:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=KGIz1m5ge+qlJHJyi5VbNxYiExWjpyE9HbRsAb7MB00=;
	b=K7imyXRlEjk567Cf5RRWBk05YPoBx5FDpTYCTulbnXynSvsdbCEm+Sh9zivfNGHyQ5
	gAr4RY2nUUhO4owbu+D8GgDLt9xCU2YqcU/FtwXh8K8RUomS/oLCESLcVy26UoiQBx+i
	7k8di7Aq2I+dBOxXRiJW4+OYdiQzbRm0oocujDp9Kh+SN0adKSAqSqKhkIEPYM+W4TOx
	xlYTx3PprZTfHKu4nCFnnbe2vezHjGNeqvchkaxGoxlxGYsokGvS/BExuqMfyVldy3xE
	CJjPHVFYVHs4IkBrXWlj+oIUI3Yy2eLo+aX0dJW4AhrstZavbGT6T0Ogj1CnmLmgTWlL
	ZqBQ==
X-Received: by 10.180.74.203 with SMTP id w11mr17775903wiv.27.1396900308012;
	Mon, 07 Apr 2014 12:51:48 -0700 (PDT)
Received: from [192.168.42.200] (16-229.197-178.cust.bluewin.ch.
	[178.197.229.16]) by mx.google.com with ESMTPSA id
	z48sm43797472eel.27.2014.04.07.12.51.46 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 07 Apr 2014 12:51:46 -0700 (PDT)
Message-ID: <534301C7.9060306@gmail.com>
Date: Mon, 07 Apr 2014 21:51:35 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.3.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Patch to compile grub2 with Apple compiler
References: <6B5724B7-1255-40AA-8CA7-FF60CA96AB57@zetam.org>
In-Reply-To: <6B5724B7-1255-40AA-8CA7-FF60CA96AB57@zetam.org>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="6wtx1MPtMmnCMblqSNsWiNcOs3Gnp3u2Q"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::235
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
X-List-Received-Date: Mon, 07 Apr 2014 19:52:01 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--6wtx1MPtMmnCMblqSNsWiNcOs3Gnp3u2Q
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.04.2014 13:21, Yves Blusseau wrote:
> Hi,
>=20
> this is a patch to allow compilation of grub2 with Apple Compiler
>=20
>=20
Why do you need this patch? __bzero shouldn't need any special tratement
in GRUB_UTIL case.
>=20
>=20
>=20
> Regards,
> Yves Blusseau
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--6wtx1MPtMmnCMblqSNsWiNcOs3Gnp3u2Q
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlNDAc0ACgkQmBXlbbo5nOuakAD/Yq7XjHPK/gzxpR7pOP9+Us9p
WO2aN3LD6MV755Kb54gA/1cB9G8O9Z7qGBKjpxVb6czRcOns9TIpjvGS/el3e3nx
=Qylh
-----END PGP SIGNATURE-----

--6wtx1MPtMmnCMblqSNsWiNcOs3Gnp3u2Q--

