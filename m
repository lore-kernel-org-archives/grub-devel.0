Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NJwZr-0005P1-4U
	for mharc-grub-devel@gnu.org; Sun, 13 Dec 2009 17:06:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NJwZp-0005Om-Ji
	for grub-devel@gnu.org; Sun, 13 Dec 2009 17:06:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NJwZl-0005MW-83
	for grub-devel@gnu.org; Sun, 13 Dec 2009 17:06:05 -0500
Received: from [199.232.76.173] (port=52129 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NJwZl-0005MT-0U
	for grub-devel@gnu.org; Sun, 13 Dec 2009 17:06:01 -0500
Received: from mail-fx0-f213.google.com ([209.85.220.213]:49343)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NJwZk-0004L9-Gt
	for grub-devel@gnu.org; Sun, 13 Dec 2009 17:06:00 -0500
Received: by fxm5 with SMTP id 5so2694379fxm.8
	for <grub-devel@gnu.org>; Sun, 13 Dec 2009 14:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=Z8NSuxxqAStIraMZEKAvPjx2tG7HDjZk8J4m91GYp0Y=;
	b=f2Yfgrkdyi0eZqFu/qJrw/buHR2kZ0TBjyWkbvm/HvGF4Oogg4VRwVWNaay2SJcmAc
	PAbs0tJqagCFCjCqSUCVzgzyrQOGIx35D2cI5gJdtEcDQDSXhmQ/20oeXvxP1jD5mToS
	2qwbKZFWKA98IHw4NZ5BErW0f3E4qQqov+OZc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=bbWaRHn5J+ERRBrefbVFbIpz0ShVsx5sVJJLWtGqta/h6RpS9QUnaD0CpPLzK9XKjk
	ZsAO4NwM2IJZW7xCM27oy+bc6eOzufYKkKra3Y4XmocWRhrafIG2Fl82qxosWVtFLk4u
	VfoV+EVRsPKZOGYvaB911yhFMGm7bBYhEjMqw=
Received: by 10.223.13.214 with SMTP id d22mr4642765faa.53.1260741959566;
	Sun, 13 Dec 2009 14:05:59 -0800 (PST)
Received: from debian.bg45.phnet (vpn-global-dhcp1-223.ethz.ch
	[129.132.208.223])
	by mx.google.com with ESMTPS id 12sm6564907fks.39.2009.12.13.14.05.57
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 13 Dec 2009 14:05:58 -0800 (PST)
Message-ID: <4B25653E.7020100@gmail.com>
Date: Sun, 13 Dec 2009 23:05:50 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: Robert Millan <rmh@aybabtu.com>
References: <20091213210104.GA30191@thorin>
In-Reply-To: <20091213210104.GA30191@thorin>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig1AF7539988C24F7D94699A67"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] mips & gfxterm kludge
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 13 Dec 2009 22:06:05 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig1AF7539988C24F7D94699A67
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Robert Millan wrote:
> Possible approach to solving mips / gfxterm kludge.
>
> Comments?
>
>  =20
It's already done cleanly when using some changes from gfxmenu branch
(look at how it was solved in experimental)

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig1AF7539988C24F7D94699A67
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkslZUQACgkQNak7dOguQglLuQD/bnAJQMkceTBoLgMi0ldlU8aT
XQpFC8G6CyyTG/D4hWwBALj5xpHOayqMaGaP4PkvkTHPISDs2Duvh7qgjqKsXurN
=RIJZ
-----END PGP SIGNATURE-----

--------------enig1AF7539988C24F7D94699A67--


