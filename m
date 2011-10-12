Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RDzBT-0004XS-Fq
	for mharc-grub-devel@gnu.org; Wed, 12 Oct 2011 09:49:23 -0400
Received: from eggs.gnu.org ([140.186.70.92]:43612)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RDzBM-0004T8-PG
	for grub-devel@gnu.org; Wed, 12 Oct 2011 09:49:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RDzBL-0004lX-HM
	for grub-devel@gnu.org; Wed, 12 Oct 2011 09:49:16 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:48244)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RDzBL-0004l6-Co
	for grub-devel@gnu.org; Wed, 12 Oct 2011 09:49:15 -0400
Received: by wyi40 with SMTP id 40so840070wyi.0
	for <grub-devel@gnu.org>; Wed, 12 Oct 2011 06:49:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=SWq8NZZoFClMxV6Hjhq2slofUMm1d1l6U7I2oEYLfZI=;
	b=fLvv5eNGtqgloFeG5y8/+nTSGekj+wexyhC7ithGHdoqo+DHPk4Jh6vL6VW9Z2L7JJ
	SYrwPj0cy9yfx7PAJ5kEPYqjq6oY6UnA80ixaJkcJ5okSp2qqYyKtZGRCFgDz32kIaOS
	BLd/TSwYjgvKaH8Hr7sEzXEMLorFyR3uLyNX8=
Received: by 10.227.142.140 with SMTP id q12mr9655796wbu.18.1318427353846;
	Wed, 12 Oct 2011 06:49:13 -0700 (PDT)
Received: from debian.x201.phnet (gprs31.swisscom-mobile.ch. [193.247.250.31])
	by mx.google.com with ESMTPS id a12sm124539wbo.9.2011.10.12.06.49.10
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 12 Oct 2011 06:49:11 -0700 (PDT)
Message-ID: <4E959ACE.8010100@gmail.com>
Date: Wed, 12 Oct 2011 15:49:02 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111005 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Read Sectors
References: <7E907DA1EF69544ABFBAD2B96C02A5117B1DEE@radamantis.ve.sbp.com>
In-Reply-To: <7E907DA1EF69544ABFBAD2B96C02A5117B1DEE@radamantis.ve.sbp.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig4EA178061590BDE387300CF0"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Wed, 12 Oct 2011 13:49:21 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig4EA178061590BDE387300CF0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12.10.2011 05:03, Julio Alberto Cruz Barroso wrote:
>
> Dear all,
>
> =20
>
> I have a module to read some byte sectors from a OS partition to get a
> HASH and validate the OS.
>
> =20
>
> I try to use grub_file_open and grub_disk_open function without success=
=2E
>
And I'm telepath to know what exactly the code you're trying. And if you
code for anything have a look around for the use of the function in
question e.g. in ntldr.c
>
> =20
>
> My system have two (2) compact flash (hard disk). The system must boot
> with one CF or two CF (with priority setup).
>
> =20
>
> Thanks all,
>
> =20
>
> Julio
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig4EA178061590BDE387300CF0
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk6VmtUACgkQNak7dOguQgnMPAEAmGeYYZX6IUpQtgWO7dc08AbI
H2VnsHR6KonqQuFv7bQA/07ivhefLY0VcFdGIqfSogqjXwmKFzA8+mCC4C0mLJOA
=8UOc
-----END PGP SIGNATURE-----

--------------enig4EA178061590BDE387300CF0--

