Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ONORh-0007Is-2K
	for mharc-grub-devel@gnu.org; Sat, 12 Jun 2010 07:00:13 -0400
Received: from [140.186.70.92] (port=46457 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ONORe-0006xt-25
	for grub-devel@gnu.org; Sat, 12 Jun 2010 07:00:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1ONOCL-0002so-Vs
	for grub-devel@gnu.org; Sat, 12 Jun 2010 06:44:22 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:49662)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1ONOCL-0002sb-PJ
	for grub-devel@gnu.org; Sat, 12 Jun 2010 06:44:21 -0400
Received: by fxm19 with SMTP id 19so1563625fxm.0
	for <grub-devel@gnu.org>; Sat, 12 Jun 2010 03:44:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=fnfrLJIN02OzmF49KdKF3UF+o5gxBWbxseRLQ3leqkE=;
	b=UsIBoabXO4jhISPnaAUs1Ee8nYP4tr9Du7eFPfC147NPkDSy50ivJ+gpG12S6PrH7r
	UX69xrfJtQPIdfmszKuykSx+5Os+IFdGzMdcKISXgc3TB8PNGYctvMW1OBWgnuOVjDyR
	IDNab3YmPb1ssmvHOOjYcE3DrEmJNAJnqLRYM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=Dm5VvUI5ZxY9KCJfkBq3cs0iinWxTLalR8Va2opLa+S0ZKsnqmGHlolChjUrzQvPiG
	C/32/XsaKlUmBV+n/nvz05icbbP/lFPXaexIafzirD3R18nRYcuxsezR/gQ+pq+98WjM
	Q40A7vy/pelm0yK0kgY5mSXJ/85c5GrOCR3jw=
Received: by 10.87.61.22 with SMTP id o22mr5159787fgk.50.1276339459961;
	Sat, 12 Jun 2010 03:44:19 -0700 (PDT)
Received: from debian.bg45.phnet (94-73.203-62.cust.bluewin.ch [62.203.73.94])
	by mx.google.com with ESMTPS id 12sm3566901fgg.29.2010.06.12.03.44.18
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 12 Jun 2010 03:44:18 -0700 (PDT)
Message-ID: <4C1364FA.40001@gmail.com>
Date: Sat, 12 Jun 2010 12:44:10 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTinB16dev8xXl2YKtD3p0WEBuRdg667VB8l7uYIC@mail.gmail.com>
In-Reply-To: <AANLkTinB16dev8xXl2YKtD3p0WEBuRdg667VB8l7uYIC@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig314EDB9467CB9612F9755282"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Add /boot/grub/custom.cfg file support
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
X-List-Received-Date: Sat, 12 Jun 2010 11:00:11 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig314EDB9467CB9612F9755282
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06/12/2010 11:35 AM, BVK Chaitanya wrote:
> Hi
>
>
> Attached patch adds support for /boot/grub/custom.cfg (or
> /grub/custom.cfg) file for user customizations.
>
>  =20
This patch is based on the file I provided on the ML some time ago. The
only reason it's not comitted yet is my lack of time which is hopefully
ended. In this particular case there is no problem because the base is
my file but in general you have to aknowledge if you patch is based on
someone else's submissin even if it's not copyright-significant.
Failure to do so can lead to disastrous consequences for the project.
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



--------------enig314EDB9467CB9612F9755282
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwTZQEACgkQNak7dOguQgnvWwEAtg1Dg3zcivbazVZGAFslLrz9
rtHjDbkTFAHzBQQKwy8BAKUVKNOdnJZls6rAsjvI7K/CkgzveqmzDctILgnSC05q
=qeic
-----END PGP SIGNATURE-----

--------------enig314EDB9467CB9612F9755282--

