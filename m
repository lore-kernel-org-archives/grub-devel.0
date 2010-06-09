Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OMR2g-0000Hw-2o
	for mharc-grub-devel@gnu.org; Wed, 09 Jun 2010 15:34:26 -0400
Received: from [140.186.70.92] (port=44819 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OMR2c-0000Hm-Oi
	for grub-devel@gnu.org; Wed, 09 Jun 2010 15:34:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OMR2b-0005bd-Qw
	for grub-devel@gnu.org; Wed, 09 Jun 2010 15:34:22 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:34448)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OMR2b-0005bR-LD
	for grub-devel@gnu.org; Wed, 09 Jun 2010 15:34:21 -0400
Received: by fxm14 with SMTP id 14so4423366fxm.0
	for <grub-devel@gnu.org>; Wed, 09 Jun 2010 12:34:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=VpzC3MdHiyiAM1T12CkZznNiBsjAXjXArOS2zpMr6fM=;
	b=wzsogfcQ56EdeDMphOA3oWHHsv8Cllo+EVNZHVSvV37qNLycWe/4flvg0jaAtSBYWu
	9u7FzT534YdO2fbB+v5qiu51A3NIXiyjt+h87I52JnO9F87+uhZw/nAUW9+jDQkk2zt4
	LumcgtOgO4/fwBE1aB4Neshh+3Vp2zyC1qcjk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=lxuhsjF9dfNYcXNdB5+Ge1jF4YmyZty5CkxOgfPzgysFLe66bXNwS1eFz2WOGiLn5c
	AalfY5r1ZMNr/aC0K7i3u3ZsNHoMa3idbXIBKH593pvlge4x/dBf+ii3Zr1MIIiWDPxj
	fHyeAqUUBAFBLNeW3GLnsT72KXrmhcsjgQR0Q=
Received: by 10.204.81.223 with SMTP id y31mr9068150bkk.87.1276112060250;
	Wed, 09 Jun 2010 12:34:20 -0700 (PDT)
Received: from debian.bg45.phnet (gprs41.swisscom-mobile.ch [193.247.250.41])
	by mx.google.com with ESMTPS id
	v3sm30862874bkz.22.2010.06.09.12.34.16
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 09 Jun 2010 12:34:19 -0700 (PDT)
Message-ID: <4C0FECA8.9050503@gmail.com>
Date: Wed, 09 Jun 2010 21:34:00 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20100608174656.GU21862@riva.ucam.org> <4C0E84E1.9040902@gmail.com>
In-Reply-To: <4C0E84E1.9040902@gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig59ACF89168BC9335439FAD42"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Improve man page headers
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
X-List-Received-Date: Wed, 09 Jun 2010 19:34:24 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig59ACF89168BC9335439FAD42
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06/08/2010 07:58 PM, Gr=C3=A9goire Sutre wrote:
> On 06/08/2010 19:46, Colin Watson wrote:
>
> In a recent message sent to the list [1], I proposed the following
> modification [2] to account for filename transformations in man pages:
>
> +    * Makefile.in (install-local): Use installed files on help2man
> command
> +    line to account for file name transformations.
>
>
> -      $(HELP2MAN) --section=3D1 -o $(DESTDIR)$(mandir)/man1/$$dest.1
> $(builddir)/$$file; \
> +      $(HELP2MAN) --section=3D1 -o $(DESTDIR)$(mandir)/man1/$$dest.1
> $(DESTDIR)$(bindir)/$$dest; \
>
>
> Could your approach also support filename transformations?
Please avoid reponding to random unrelated mail to post a new message.
This is very confusing and usually results in your e-mail being
unhandled when topic you posted is handled.
>
> Gr=C3=A9goire
>
> [1] http://lists.gnu.org/archive/html/grub-devel/2010-06/msg00017.html
>
> [2]
> http://lists.gnu.org/archive/html/grub-devel/2010-06/txt4Y87EGyb6H.txt
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig59ACF89168BC9335439FAD42
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwP7KgACgkQNak7dOguQgkdJAEAkiuuX6YpqbcyyT0PZc/aFpi5
XkZYRY5bi0jbPe8rKyMBAIo+9OuPF6WSI850wOzKmlVvya6bjra1LpkZiBwfmgbc
=WP5x
-----END PGP SIGNATURE-----

--------------enig59ACF89168BC9335439FAD42--

