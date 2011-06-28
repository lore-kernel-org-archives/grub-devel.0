Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QbUmD-0003Qi-2I
	for mharc-grub-devel@gnu.org; Tue, 28 Jun 2011 05:40:13 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33315)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QbUm9-0003Pn-Ld
	for grub-devel@gnu.org; Tue, 28 Jun 2011 05:40:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QbUm7-0002MQ-N3
	for grub-devel@gnu.org; Tue, 28 Jun 2011 05:40:09 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:56871)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QbUm7-0002Ks-9X
	for grub-devel@gnu.org; Tue, 28 Jun 2011 05:40:07 -0400
Received: by wwf22 with SMTP id 22so12644wwf.30
	for <grub-devel@gnu.org>; Tue, 28 Jun 2011 02:40:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=L4bVNpo446KrmJU/lRJs5Apn9hH0VcFFAGBHU9QHECk=;
	b=WDKvlX0Lld+364vVL1yUSeYlzTscez+61inqt9ISIDvzP2dhATQEmRDyCPqTwgxP8R
	R2qOkgTTgaYzeL72t9+Fo+IUkWXZ30RrYP4VLwcyINFlCnzOGswx9rvlFMkWIYZSHltC
	SbeCq6oZmng8Rso7yXM2Itth+Hk3tbffmQL8I=
Received: by 10.216.28.200 with SMTP id g50mr4000953wea.92.1309254005880;
	Tue, 28 Jun 2011 02:40:05 -0700 (PDT)
Received: from debian.x201.phnet (gprs15.swisscom-mobile.ch [193.247.250.15])
	by mx.google.com with ESMTPS id g4sm11156weg.12.2011.06.28.02.40.03
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 28 Jun 2011 02:40:04 -0700 (PDT)
Message-ID: <4E09A16D.9070403@gmail.com>
Date: Tue, 28 Jun 2011 11:39:57 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.18) Gecko/20110626 Iceowl/1.0b2 Icedove/3.1.11
MIME-Version: 1.0
To: Treutwein Bernhard <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>
Subject: Re: grub-mklayout - errors & unusable keyboard
References: <239CEBDEE83EB949A48B6DB812AA19F6036832D2@ex2.zuv.uni-muenchen.de>
In-Reply-To: <239CEBDEE83EB949A48B6DB812AA19F6036832D2@ex2.zuv.uni-muenchen.de>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig457F4CA507636C54AA90FA8B"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 28 Jun 2011 09:40:11 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig457F4CA507636C54AA90FA8B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 28.06.2011 11:04, Treutwein Bernhard wrote:
>>> [...]
>>>> use if you supply the pairs of symbolic names and codepoints.
>>> what do you mean by codepoints?
>>>
>> http://en.wikipedia.org/wiki/Codepoint
> hmm, there is nothing like a codepoint for funtion keys
>
For those it's GRUB_TERM_KEY_*
> regards
>
>    Bernhard
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig457F4CA507636C54AA90FA8B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4JoW0ACgkQNak7dOguQgmKyQEAsfiwLVhRlc7pHRZ3DHwhaP2I
tMhFj/KBW19Y6hYB9vEA/1laxAj/r88t5zFGD1N4WwEUhAXhC6/FLW9gXsj5rGU8
=2GYE
-----END PGP SIGNATURE-----

--------------enig457F4CA507636C54AA90FA8B--

