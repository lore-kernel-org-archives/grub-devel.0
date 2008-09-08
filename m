Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kcn4f-0007NS-1g
	for mharc-grub-devel@gnu.org; Mon, 08 Sep 2008 16:11:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kcn4c-0007NA-Nv
	for grub-devel@gnu.org; Mon, 08 Sep 2008 16:10:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kcn4Y-0007Mm-5O
	for grub-devel@gnu.org; Mon, 08 Sep 2008 16:10:57 -0400
Received: from [199.232.76.173] (port=35061 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kcn4X-0007Mj-U4
	for grub-devel@gnu.org; Mon, 08 Sep 2008 16:10:53 -0400
Received: from ug-out-1314.google.com ([66.249.92.172]:39761)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1Kcn4X-0001FD-Ae
	for grub-devel@gnu.org; Mon, 08 Sep 2008 16:10:53 -0400
Received: by ug-out-1314.google.com with SMTP id k3so576568ugf.17
	for <grub-devel@gnu.org>; Mon, 08 Sep 2008 13:10:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=1Bjhvgrgp3yocI8KSejExnp/jZwL8GzBY8ukAmTPDtc=;
	b=vRyNezeb2tYu8eCkIA6whSvO9ewOEdxNs4EA55yuqAHPhN7oNEpAiklbURjv3HSEeK
	v7L6BvvrFgnChJ3vOtQwEFrumMv1NymWQCkIK1yqSRxOlePs0B3/MLKm8FX1IlOeO2cN
	KJDzFTX1ELQ1awZOsiGwSCe9YARgoqvJp2xaA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=LiP17q+fIP2DgbqfHNAZ52HrMlj2U11Ml6yx9NuoaNxJWuAKGIYG1wCTmipgk8YdyI
	Ap/3EG1H9FqSkNvqHJWVP5HqzdP3mP58SH/OQnp0NoNUkdYi+SQeCeb8rJ2FUqtJztU8
	41H8Ac06bAtkiCDCahgvjdRb4v7kRWr2LOYXc=
Received: by 10.210.113.16 with SMTP id l16mr19284924ebc.108.1220904648956;
	Mon, 08 Sep 2008 13:10:48 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id 3sm5060900eyj.3.2008.09.08.13.10.47
	(version=SSLv3 cipher=RC4-MD5); Mon, 08 Sep 2008 13:10:48 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <48C58175.1010102@nic.fi>
References: <48BD4C52.6040308@gmail.com>
	<1220367299.23879.15.camel@localhost>	<48BD62BE.7090507@gmail.com>
	<1220373059.23879.25.camel@localhost>	<48BD8847.9030502@gmail.com>
	<1220386216.23879.55.camel@localhost>	<48BDBC96.3010602@gmail.com>
	<1220398682.23879.70.camel@localhost>	<48BEC43A.1000309@nic.fi>
	<48BECDDD.5040502@gmail.com>	<48BECF2A.4080703@nic.fi>
	<1220566576.8537.5.camel@localhost> <48C15AAF.1090007@gmail.com>
	<48C58175.1010102@nic.fi>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-EmSjGzXnWsjwbEiu8hRa"
Date: Mon, 08 Sep 2008 22:11:33 +0200
Message-Id: <1220904693.13372.1.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Move kern/loader.c to boot.mod and add preboot_support
	(was Re: Sendkey patch)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 08 Sep 2008 20:10:59 -0000


--=-EmSjGzXnWsjwbEiu8hRa
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El lun, 08-09-2008 a las 22:48 +0300, Vesa J=C3=A4=C3=A4skel=C3=A4inen escr=
ibi=C3=B3:
> phcoder wrote:
> > Hello. As I said in another email there is no need for it. I send a
> > patch for it.
>=20
> Doesn't this break our rescue mode ?
How would it? As with other commands, there would be two versions of it,
one for rescue and one for normal. Besides, what is the point in having
the "boot" command in kernel -and thus always available- if you can't
load a kernel to boot?


--=-EmSjGzXnWsjwbEiu8hRa
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASMWG9aSl+Fbdeo72AQJiaQ//eZlqiQaa8l3j7ULdYMCr3mGTAeOPv/+S
nXbKlc59kB+qVJBvlq3hKPMt0fCVUCU+TKOdWKK+fOW/E8kLUWTRpncMmhiVZYiB
jET4Qx1/OupHV1Yl6GWhPTiKqfQG363Pyrp2VlIGyvwhGrheYYA+BQzPqS7atUqM
85SIsNL+sA1Ekp+1ez2TBswwreVRKn4urjzqK+CALYkdjV1HZ8E7Ue+ePB0EwTIR
W46M6fE6lEhgbNN+oJXNSsCCeheU7n2iM7dDEiKripZFpiPvxT+2i2yBqEXyyUqL
i4rRzXL0/zxtsQPIy8/q79scrGd2xV7LLvCCwwqf7j1g02GgAByH14Xl0K6jlbAS
KMXaT1+00pmHtrqyVR0D9eWLgDHr8n/acn0/BS2o6M6jTC0ZMNfFuhl9m4wB8Tga
spGwS2Xh8aIIr89U94giARC7BIhjInWSVt4bgxc13PI9wPuMm/yn9zBgKcDXHJP8
58fGhiPG1SbQHoGaz3o4kbBC8ASgNqk7+yUSILHdl/rAs3Jbuq7q+TvhrqGrxGQE
Pou9nN5LTgZ0plsDnPz3PPV7e0Txlyo8fiBSO7+M/i7RnGp/3cjV2d+tTIUjwLTR
N+L+RAE4MRCerzsk356RHKtjjD8w+TLPfVPml7+jURBDbo59PQCJzSqaPuDNNGcO
fbYiTtwjjw4=
=5bUQ
-----END PGP SIGNATURE-----

--=-EmSjGzXnWsjwbEiu8hRa--



