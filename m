Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Tv4wq-00033m-15
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2013 06:44:56 -0500
Received: from eggs.gnu.org ([208.118.235.92]:34793)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Tv4wn-00032Q-TC
	for grub-devel@gnu.org; Tue, 15 Jan 2013 06:44:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Tv4wm-0000dM-SM
	for grub-devel@gnu.org; Tue, 15 Jan 2013 06:44:53 -0500
Received: from mail-wi0-f181.google.com ([209.85.212.181]:52918)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Tv4wm-0000dD-LR
	for grub-devel@gnu.org; Tue, 15 Jan 2013 06:44:52 -0500
Received: by mail-wi0-f181.google.com with SMTP id hq4so2200576wib.14
	for <grub-devel@gnu.org>; Tue, 15 Jan 2013 03:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=v0IhfBQ3q3X3kDzun6TKTEwm+Pnjn19L9oKXSPG3YYQ=;
	b=EOe8OKa3SpXWKNhDb61Lt091G8olKDtvpqv9cICS2pneTkrhhSepeTIp5NmLioT8kU
	xupeYVaBYtiVprF/pNAVi7qlDnNtNQwtJtGDRmM2PXq2ZGk1U/KqG2+I2wZ4rmtAoXG8
	LtAjPLfCWPKLwlHXRHTHXOGmzq96/XGXnoDm7gexcBIV1YW4IFf4TLg79y0zR3G93o6n
	SxHtpVoFC0ZEZaU+AFkTXuVVHjNLTWXWb00Ja1/jgKcYPRZg2oLpi06BR+q6mMvkyI/b
	SUtdAYMir8CmivRF43oi317tZR6eHHd5Dqx84QNnen3CefZp8FksN1inchY/QItN4XHl
	qOOA==
X-Received: by 10.194.240.129 with SMTP id wa1mr48433093wjc.21.1358250290107; 
	Tue, 15 Jan 2013 03:44:50 -0800 (PST)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id w5sm3072446wif.11.2013.01.15.03.44.48
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 15 Jan 2013 03:44:49 -0800 (PST)
Message-ID: <50F5412E.7040604@gmail.com>
Date: Tue, 15 Jan 2013 12:44:46 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.11) Gecko/20121122 Icedove/10.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Remove nested functions from script reading and parsing
References: <20130115105634.GA29740@riva.dynamic.greenend.org.uk>
In-Reply-To: <20130115105634.GA29740@riva.dynamic.greenend.org.uk>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig76E522F94FD7A68697ECB57E"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.212.181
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
X-List-Received-Date: Tue, 15 Jan 2013 11:44:54 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig76E522F94FD7A68697ECB57E
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 15.01.2013 11:56, Colin Watson wrote:

> Part three of my nested functions patch set.  Size changes:

Go ahead for parts 2 and 3.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig76E522F94FD7A68697ECB57E
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlD1QS4ACgkQNak7dOguQgn+RwD7B8NX7T6bGnka0MERavedhahI
CQNUb1iQPVf1c7ObcnUA/2pwfQdxO17DCIfga4oFNoIBZfPs/iQPOWKRRAjiXD/a
=3Ta+
-----END PGP SIGNATURE-----

--------------enig76E522F94FD7A68697ECB57E--

