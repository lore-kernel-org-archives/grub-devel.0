Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TSWVy-0004rG-SI
	for mharc-grub-devel@gnu.org; Sun, 28 Oct 2012 13:19:10 -0400
Received: from eggs.gnu.org ([208.118.235.92]:48413)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TSWVw-0004ox-Bk
	for grub-devel@gnu.org; Sun, 28 Oct 2012 13:19:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TSWVv-0003u3-Cr
	for grub-devel@gnu.org; Sun, 28 Oct 2012 13:19:08 -0400
Received: from mail-ee0-f41.google.com ([74.125.83.41]:40186)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TSWVv-0003tK-65
	for grub-devel@gnu.org; Sun, 28 Oct 2012 13:19:07 -0400
Received: by mail-ee0-f41.google.com with SMTP id c4so2082006eek.0
	for <grub-devel@gnu.org>; Sun, 28 Oct 2012 10:19:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=375xf7e39EtLKwpYCAWHxRgbSOa36zPr9vxIB5Wqlo8=;
	b=g8vjHwyeQyGbF65634kXyGyj8ewZMqz2Lcn2TebWl3zEiHwIzCem33bITz1387Vnqn
	r/36XBS8N8jzVgcS6ByBkoJowF8MqrL3Bh5kB2F/dwbFVDObMoXzrQXS/J1qfnfYaZjm
	afj7c7n0GwiFvFFRFuzYi0cf5lZ6Ki4p4cjBO3oZyNAR0vvj9Jdmu3C2gjLgWVMMTaLb
	C9hyv7h8YBNeTLUBpOLOK3oE0UtQ+W8+wmokQjnu+C+2RoCPCvomlg3UniVqtBI5eT4w
	epWK5Zzkc54fp/T7FT6hsKzLdBzfhurIes9m57wYy67uqUzG2fdB9EX/VnBQXKU7IQ+f
	F3mg==
Received: by 10.14.221.194 with SMTP id r42mr52787174eep.25.1351444745900;
	Sun, 28 Oct 2012 10:19:05 -0700 (PDT)
Received: from debian.x201.phnet (12-77.62-81.cust.bluewin.ch. [81.62.77.12])
	by mx.google.com with ESMTPS id
	o49sm17185426eep.5.2012.10.28.10.19.04
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 28 Oct 2012 10:19:05 -0700 (PDT)
Message-ID: <508D6906.5000100@gmail.com>
Date: Sun, 28 Oct 2012 18:19:02 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.9) Gecko/20121014 Icedove/10.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
In-Reply-To: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF5E3A8E7EF065DE03A579925"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.83.41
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
X-List-Received-Date: Sun, 28 Oct 2012 17:19:09 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF5E3A8E7EF065DE03A579925
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> That didn't help either.  Teh automatically generated elf image works
> but without usb keyboard support, and the manually generated one
> doesn't work either as 2.0 didn't...

Is there a hub or is keyboard connected directly?

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigF5E3A8E7EF065DE03A579925
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlCNaQcACgkQNak7dOguQgmE/QEAwwntz5ZiY2LpJ2WHTvGOn8P2
bEtlxNjq9Qp02UDZqygBAKuLzO4Lugt6sRmBTz8Sns/TOdYtOwz7c6XWM6Ll/lx3
=JKVw
-----END PGP SIGNATURE-----

--------------enigF5E3A8E7EF065DE03A579925--

