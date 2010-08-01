Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OfbOT-00021o-QV
	for mharc-grub-devel@gnu.org; Sun, 01 Aug 2010 12:28:09 -0400
Received: from [140.186.70.92] (port=48668 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OfbOP-0001YH-2i
	for grub-devel@gnu.org; Sun, 01 Aug 2010 12:28:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Ofah2-0005yG-4I
	for grub-devel@gnu.org; Sun, 01 Aug 2010 11:43:17 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:39472)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Ofah1-0005xq-Ou
	for grub-devel@gnu.org; Sun, 01 Aug 2010 11:43:16 -0400
Received: by bwz9 with SMTP id 9so1781391bwz.0
	for <grub-devel@gnu.org>; Sun, 01 Aug 2010 08:43:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=TO4aPZ0Tbj2cN0d/h1tB/1/G5epUstVpsvRrRovDggg=;
	b=BYSn2qAkx0WF4EVD0eDFRjYVnihFtcSKygf+IXcFd3OOTK/47jodHY9UFsEsGIctKl
	4FElgzEkXjrGULkvshG1CX8nr3HNDYM/H9V3NRCb6HGi/VXDZzJGWG9yoJUU6gZtfDKa
	fXwvS2uZXxPVqswGuxZolLoLlBCfKojZnKHIA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=wwP6UppKYIz01Hg5YCbqMFgGTVcRF4wOw8EUbHl4U4GXPqOzKtVnW8KP+/WEpe8pQ4
	1JCwLxxzAliM1tB5xRUxtiZlIro1b3CsKIf4tdK648sp+yV1YG/KdRPa8OsAmaSAq9n8
	89bj+8X88SO/mOVoMa46RpwRU5YykRtyp4yms=
Received: by 10.204.163.133 with SMTP id a5mr3099125bky.6.1280677393470;
	Sun, 01 Aug 2010 08:43:13 -0700 (PDT)
Received: from debian.bg45.phnet (195-75.203-62.cust.bluewin.ch
	[62.203.75.195])
	by mx.google.com with ESMTPS id bq20sm3312698bkb.4.2010.08.01.08.43.11
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 01 Aug 2010 08:43:12 -0700 (PDT)
Message-ID: <4C5581C9.2000701@gmail.com>
Date: Sun, 01 Aug 2010 16:16:41 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.10) Gecko/20100620 Icedove/3.0.5
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTi=X75tPoo1-RFzQ+-c4YSh3S=vi-iY3okVXy+mp@mail.gmail.com>
In-Reply-To: <AANLkTi=X75tPoo1-RFzQ+-c4YSh3S=vi-iY3okVXy+mp@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig8A3366409854522E68CE9C9A"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ZFS root in 10_kfreebsd.in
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
X-List-Received-Date: Sun, 01 Aug 2010 16:28:07 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig8A3366409854522E68CE9C9A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 08/01/2010 02:29 AM, Robert Millan wrote:
> This adds support for ZFS root in 10_kfreebsd.in.  It works with
> current trunk if my grub-mkrelpath patch has been applied, and if
> ZFS from grub-extras has been built into GRUB.
>  =20
>  =20
Go ahead.

P.S. Please adjust your mailer not to use HTML unless necessary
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



--------------enig8A3366409854522E68CE9C9A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkxVgckACgkQNak7dOguQgkp/QD/e+ybRv+Mkeypz7s6M3m2kghg
htmfZtumyJqyK9jU2VEA/3Mp2KcKbJWQ0qS0QIbNTpLmy/aqLEndBjnMgRiFSnuN
=sAHk
-----END PGP SIGNATURE-----

--------------enig8A3366409854522E68CE9C9A--

