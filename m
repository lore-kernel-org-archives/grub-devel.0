Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7UPN-0000MH-L3
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2011 11:12:37 -0400
Received: from [140.186.70.92] (port=54927 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7UPL-0000L9-5S
	for grub-devel@gnu.org; Wed, 06 Apr 2011 11:12:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7UPJ-0000a0-RQ
	for grub-devel@gnu.org; Wed, 06 Apr 2011 11:12:34 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:34458)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7UPJ-0000Zo-MP
	for grub-devel@gnu.org; Wed, 06 Apr 2011 11:12:33 -0400
Received: by wwb39 with SMTP id 39so1610741wwb.30
	for <grub-devel@gnu.org>; Wed, 06 Apr 2011 08:12:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=9+7VwY3qsomDTocYHnpE+BoGZBT7WjLMQjFss1dDKVo=;
	b=TtV+60WeDS2Kf7/gTLeyys0eLLFv5WQYrKoAyUn07CD9w6jXlP5/N2T1wmybJLtg+m
	E1FG5XvWxQu5F+6OeGRqlYAafTvfIburLws1qtMoZh15AaW4C3u1wuKN56gcS7Eg6SmA
	FBIJIc0WQaSm/jMJSRT+AjUCW7ef3nPbFjMt0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=Y+ICxo5aXaWs49Ew61jJe9nSgLh2lbLU9g0jB4ufwIh8QD6NAUMnzTl0uy/Z6ZcsDX
	gzc6icx4wxuxcw+RfmdP7RKWA5P3nX9DfWAm39PA5eANFNMm6jWH6xGcO6Vtw8RNjQNP
	mlZ4J13wZaDAiMdBIro+yzBPGGIGJLaZHK3Es=
Received: by 10.227.57.83 with SMTP id b19mr1194641wbh.15.1302102752805;
	Wed, 06 Apr 2011 08:12:32 -0700 (PDT)
Received: from debian.x201.phnet (public-docking-hg-3-170.ethz.ch
	[129.132.246.170])
	by mx.google.com with ESMTPS id w25sm434502wbd.22.2011.04.06.08.12.31
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 06 Apr 2011 08:12:31 -0700 (PDT)
Message-ID: <4D9C82D9.8040305@gmail.com>
Date: Wed, 06 Apr 2011 17:12:25 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: Naresh Bhat <nareshgbhat@gmail.com>
References: <BANLkTiko0UDYzzxk0Og7Nja1CNgJ9iRQkg@mail.gmail.com>	<4D9C211E.3090002@gmail.com>	<BANLkTim_fjGLFEutgPX1cgnefaWDi5mQog@mail.gmail.com>	<4D9C5921.2080408@gmail.com>
	<BANLkTimCtxO-8kU-ODxDo4hqX6=o+eYcxA@mail.gmail.com>
In-Reply-To: <BANLkTimCtxO-8kU-ODxDo4hqX6=o+eYcxA@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig94C6CC411C82A4D7199D5148"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Wed, 06 Apr 2011 15:12:36 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig94C6CC411C82A4D7199D5148
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> Now, My problem is that When I create a menu entry for the above
> manual commands I can see the following message on the screen and
> system will hangs...The menu entry I have created as below
>
Is it latest bzr?
Can you try with debug=3Drelocator and compare the outputs?
> Now my questions are
> 1. Is there any size limitations for Kernel Image which is loaded from
> EFI shell ?
> 2. Is there any size limitations for ramdisk Image which is loaded
> from EFI shell ?
>
GRUB is limited only by memory map and allocations already done by other
subsystems. Linux itself might have further limits.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig94C6CC411C82A4D7199D5148
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2cgtkACgkQNak7dOguQgmkagEAjxTndemdYzq/12PtbMfbNXDj
UiVtd171B06sOSm2vMEA/3Fs7RygKOkv2Q3hIlRI1wGrU9oN7/xifhBnONhadtQI
=E8BH
-----END PGP SIGNATURE-----

--------------enig94C6CC411C82A4D7199D5148--

