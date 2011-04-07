Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7nu9-0005Vh-Oj
	for mharc-grub-devel@gnu.org; Thu, 07 Apr 2011 08:01:41 -0400
Received: from [140.186.70.92] (port=53012 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7nu4-0005Sx-U1
	for grub-devel@gnu.org; Thu, 07 Apr 2011 08:01:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7nu3-0005Oj-Ea
	for grub-devel@gnu.org; Thu, 07 Apr 2011 08:01:36 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:64079)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7nu3-0005NU-3T
	for grub-devel@gnu.org; Thu, 07 Apr 2011 08:01:35 -0400
Received: by fxm18 with SMTP id 18so1997523fxm.0
	for <grub-devel@gnu.org>; Thu, 07 Apr 2011 05:01:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=4OHZBi50tuTiKAAQDTVRkPaXtjaSjXk9d8iLuPYsWT4=;
	b=rSe3Y6CmMjJzTlQI/57J0rG12SmBYN4EaIq8SJSM86+/gQDVj1HL52IPkDtHIlxtPF
	NLTux/wCvIDm8pG9AMx76EQum9sFsvsqiRJ16peG/RL4+bIYS4ERvXbbcGpnFfewF2sd
	W6RJG6q78k8gkUEqcl34CqLzKpcfgHx9XuDLA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=e/lC7V3G5WIiccZiDpC9XN1oK9JRbhd9yy7yBRETjVIA4zZiARemJEhL3HZfI5zhcT
	H1vH6wHM3OWVgZLT/W0BIrLsC3zjCZkncA1lLFPGvaw6UalXJKgEc+G1dj9to43uUHmS
	k1QOpqoKdfiD7mZXaVTQRqCewczDvuS1mm6FA=
Received: by 10.223.13.75 with SMTP id b11mr318025faa.49.1302177693875;
	Thu, 07 Apr 2011 05:01:33 -0700 (PDT)
Received: from debian.x201.phnet (gprs33.swisscom-mobile.ch [193.247.250.33])
	by mx.google.com with ESMTPS id c21sm463259fac.46.2011.04.07.05.01.32
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 07 Apr 2011 05:01:32 -0700 (PDT)
Message-ID: <4D9DA78B.5020502@gmail.com>
Date: Thu, 07 Apr 2011 14:01:15 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: Naresh Bhat <nareshgbhat@gmail.com>
References: <BANLkTiko0UDYzzxk0Og7Nja1CNgJ9iRQkg@mail.gmail.com>	<4D9C211E.3090002@gmail.com>	<BANLkTim_fjGLFEutgPX1cgnefaWDi5mQog@mail.gmail.com>	<4D9C5921.2080408@gmail.com>	<BANLkTimCtxO-8kU-ODxDo4hqX6=o+eYcxA@mail.gmail.com>	<4D9C82D9.8040305@gmail.com>
	<BANLkTik0Q2A0FWLhe6JDzA__NnzmQbYTrA@mail.gmail.com>
In-Reply-To: <BANLkTik0Q2A0FWLhe6JDzA__NnzmQbYTrA@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF47558E32CF23AE31104574D"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: With grub.cfg Linux Kernel boot hangs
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
X-List-Received-Date: Thu, 07 Apr 2011 12:01:40 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF47558E32CF23AE31104574D
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.04.2011 13:13, Naresh Bhat wrote:
> Hi Vladimir,
>
> 1. I have downloaded GRUB from ftp://alpha.gnu.org/gnu/grub/
> 2. No luck with debug=3Drelocator option. Same thing is repeated.
>
Could you try latest bzr? I've fixed a bug since the 1.99~rc1 which
could result in symptoms like yours.

>
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF47558E32CF23AE31104574D
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2dp5UACgkQNak7dOguQgnA/gEAjjWN1Qr+gkW7aivR19g8wqBb
2zqHGG/Na5DHQ4gqFIMBAKxrHxDrFZJs1hTzetHfPFOI34Zn7QsWlLnS1vRks+rh
=fA8q
-----END PGP SIGNATURE-----

--------------enigF47558E32CF23AE31104574D--

