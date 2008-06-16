Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8Cl1-0004dB-Va
	for mharc-grub-devel@gnu.org; Mon, 16 Jun 2008 07:20:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8Ckz-0004bq-NU
	for grub-devel@gnu.org; Mon, 16 Jun 2008 07:20:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8Ckx-0004bb-EV
	for grub-devel@gnu.org; Mon, 16 Jun 2008 07:20:16 -0400
Received: from [199.232.76.173] (port=47208 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8Ckx-0004bY-5e
	for grub-devel@gnu.org; Mon, 16 Jun 2008 07:20:15 -0400
Received: from an-out-0708.google.com ([209.85.132.250]:32731)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1K8Ckw-000138-Vj
	for grub-devel@gnu.org; Mon, 16 Jun 2008 07:20:15 -0400
Received: by an-out-0708.google.com with SMTP id c38so956730ana.84
	for <grub-devel@gnu.org>; Mon, 16 Jun 2008 04:20:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=vjiNFt5dJdWkMtxOpVgLu/y7cOa3EAZKxN7Yvreh+So=;
	b=F4gbZmFZsohQMRfZNd5yGiDoxH8HcD/pFW+oFJS/g2nCOfPzX18OcLZgTgqRH8EEu3
	n7zBXZMdPzlVmyoETeZv8eK4/3ts2elNSW8ITrtc4HcCfsRUpzSEzJhgYDL1YMtpsE3Q
	IcvvoiE/HYqvTbmhmQOiwmf0Ya71g6PPW8pz4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=UAhZVKGdg7OS0ufp0eZUbUzNryGGDZYJTUQbhNSMEx88pMQ05mbNA7G45RW4Os5ZzG
	im26iDhxcqXzi9rlP76swaA0GTp1ihkVxMGviNTDztQE1CERUH9WKVAXIXGLxCwNrkyw
	oJxw7/uxgJrGC2iTUc3vySxN2L061IiEA5M0I=
Received: by 10.100.208.6 with SMTP id f6mr8225763ang.126.1213615207169;
	Mon, 16 Jun 2008 04:20:07 -0700 (PDT)
Received: from ?192.168.1.101? ( [213.37.137.93])
	by mx.google.com with ESMTPS id b37sm9341893ana.33.2008.06.16.04.20.05
	(version=SSLv3 cipher=RC4-MD5); Mon, 16 Jun 2008 04:20:06 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806160403m3ac170b9u10df79138fdadb72@mail.gmail.com>
References: <20080615174819.GA3506@thorin> <1213576320.12833.3.camel@dv>
	<ca0f59980806152330l4345be3eu9ba33609e81c3e3b@mail.gmail.com>
	<20080616091535.GA17206@thorin>
	<ca0f59980806160403m3ac170b9u10df79138fdadb72@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-tl9Is1GIjvZZ6JWurEsl"
Date: Mon, 16 Jun 2008 13:20:27 +0200
Message-Id: <1213615227.6330.3.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [RFC] split floppy support off biosdisk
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
X-List-Received-Date: Mon, 16 Jun 2008 11:20:17 -0000


--=-tl9Is1GIjvZZ6JWurEsl
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El lun, 16-06-2008 a las 19:03 +0800, Bean escribi=C3=B3:
> In that case, I suggest more dramatic
> action, like replacing lzo with a strong compression algorithm, like
> lzma, which would save a few thousand bytes.
>=20
Hmm.. that could be done without too much fuss (except the part of
implementing the decompressor in assembly for each platform...), but
we'd probably need to test both the change of size in the decompressor
code and the gains in compression. Since lzma is quite complex, the
substitution might not pay off...

--=-tl9Is1GIjvZZ6JWurEsl
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASFZMe6Sl+Fbdeo72AQJJ7xAAh8gxp3FsZg01Pjbv0DFFfB571OQfYUbF
m872wga3MXlmtpMKBqBvUANSwduzPWYtoD4Jxuo3gs2FQQgouB1PVncrIFLGa9pP
A4JkS6fUwwGGiFwU9LKudT/zf/HoNWE4SU+ojTwRzu5J4dsmMqgNQ4bmKDPs5CV5
4gfLO5mNyhTlEBK+pfiTRoOA1OrxN0GAeupAKEm7Xe4yan5gF4HszzGGiuBGkThl
2DjcpCANLDvvrAyC1iemRi/jRJsIMX0RUmztgdvuODPoxa3vAcszEg2I2twfNsDv
CRSNdkc/3mzDh1Zevub65PcJNihFCNMPyIkAlgQrTiFZJQcztUB5ezRwKxCLj8by
i+7DyxpGxdq2cW0xGy0Yh2JqsqfqAlcL1jYnFFlzbpfkFRFvTnWBQ4ZJNAP2cOtC
mlcbsuuQ8bChLPksZXUC3H3wY474Lraa5gBPD5zWhZqr417wEnFfFFzYDqkD8Lmb
ZDfsWcwHt0eoiX8eYxppKzd+pRygC3be59q6GjfH6I4oxtT0cU1W+AhaeEr/G255
8MYAKYhuPiO5Ze5U8wXvQxnrouCt7p59/Bh7ke7/Nq1WI0KNUbN7sELZ7XiaP8yI
tN3IXMjeht0AOyowBM8oE+g8Z1PUaVjV+J0Atz8Hmr9A2Vl5XRdJGKvB0Iq97RaE
V6sGczepovk=
=d7zU
-----END PGP SIGNATURE-----

--=-tl9Is1GIjvZZ6JWurEsl--



