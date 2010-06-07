Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OLk8m-0005Sk-MG
	for mharc-grub-devel@gnu.org; Mon, 07 Jun 2010 17:45:52 -0400
Received: from [140.186.70.92] (port=59562 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OLk8g-0005P1-2Y
	for grub-devel@gnu.org; Mon, 07 Jun 2010 17:45:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OLk8f-0005tU-4z
	for grub-devel@gnu.org; Mon, 07 Jun 2010 17:45:45 -0400
Received: from mail-ew0-f214.google.com ([209.85.219.214]:44597)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OLk8e-0005tP-Sz
	for grub-devel@gnu.org; Mon, 07 Jun 2010 17:45:45 -0400
Received: by ewy6 with SMTP id 6so2513755ewy.32
	for <grub-devel@gnu.org>; Mon, 07 Jun 2010 14:45:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=f2nu5mwEtMiBOS2wmnQMKUBo1HwXsaQgIC/tXfpIFKI=;
	b=KQJShYYJ6LSpACpHu2yyh+gqrrQQd6NEEollJOlfTU83aEUDXQR1E0+dpT79g13mK2
	SKgUSE6tRRnLTQ8z7Q0zTi/oo6xJSOB3qpUf4XICh5PQkuDe8RXTUm+bLO5xtk/Mc2PL
	Qkn+OeP1pOcM4JDVCQ8QxK5IxJFWo57aisDRc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=PIizKIR2E/v29FIuT78rwzdInFeu+reZz13pe6aIztfrXu5NYbMgtMtDhlrTSeF6T+
	QFcxawZFk5h/nJfsfx71mGX5qaEgnMH+5YR5HBwqPhTr6G9xTxb300Wm5SxC8ORbWw8O
	HEZvKcul29o4RHe0DD2bYgAgfWZ+UwDZ+pwSo=
Received: by 10.213.31.134 with SMTP id y6mr9825687ebc.61.1275947143949;
	Mon, 07 Jun 2010 14:45:43 -0700 (PDT)
Received: from debian.bg45.phnet (gprs27.swisscom-mobile.ch [193.247.250.27])
	by mx.google.com with ESMTPS id 16sm2906712ewy.3.2010.06.07.14.45.41
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 07 Jun 2010 14:45:42 -0700 (PDT)
Message-ID: <4C0D687D.4020208@gmail.com>
Date: Mon, 07 Jun 2010 23:45:33 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <x2od019d53c1004282137i8faf521fgf66d4f6b8ef4bdd3@mail.gmail.com>	<AANLkTilOWBlomuw8Wz7XxgjG7aHn-pHJ178crnWk_I8o@mail.gmail.com>	<AANLkTimWLHQfwLM2hqa8AP9p6eclVA4BDh8_8isu3SzZ@mail.gmail.com>	<AANLkTikp0bbxANbVttOC1OQn8NfLY0Vgnb57o7bANGQi@mail.gmail.com>
	<AANLkTik2ikhlxGYF5agcmohN1XFo_iUPSaK3f_VhXCn6@mail.gmail.com>
In-Reply-To: <AANLkTik2ikhlxGYF5agcmohN1XFo_iUPSaK3f_VhXCn6@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD13D19113B564E440F66A9F8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] grub-emu-lite tool instead of --enable-grub-emu-modules
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Jun 2010 21:45:51 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD13D19113B564E440F66A9F8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06/02/2010 11:29 AM, BVK Chaitanya wrote:
> Updated patch with review comments (on IRC) is attached.
>
>  =20
go ahead
>
>
>  =20
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigD13D19113B564E440F66A9F8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwNaH0ACgkQNak7dOguQglJ2QEAjakdMs7cypFfPRJHyiEQH/qb
DfND1Xzi0rtxoUJogAgA/3/iJG5wyDaDjjpg0sw6wGGyG/KvZFpl/zcG7cmC6yct
=llg6
-----END PGP SIGNATURE-----

--------------enigD13D19113B564E440F66A9F8--

