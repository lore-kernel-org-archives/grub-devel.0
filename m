Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P1Oxq-0005Rt-Do
	for mharc-grub-devel@gnu.org; Thu, 30 Sep 2010 15:38:46 -0400
Received: from [140.186.70.92] (port=40814 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P1OxH-00053x-1n
	for grub-devel@gnu.org; Thu, 30 Sep 2010 15:38:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1P1Owt-0000f8-Ri
	for grub-devel@gnu.org; Thu, 30 Sep 2010 15:37:48 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:47205)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1P1Owt-0000f2-ME
	for grub-devel@gnu.org; Thu, 30 Sep 2010 15:37:47 -0400
Received: by bwz10 with SMTP id 10so2302309bwz.0
	for <grub-devel@gnu.org>; Thu, 30 Sep 2010 12:37:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=Mi4XIvfbKHUDaog5tPO7GJ4LMm+29pBvAXjIFMVYGGo=;
	b=wRiNq8PDkWZAj9+PIZB8BPx2wZwD15kBqESFb7g8WaT5JQd/JBKUKKM7nVhbAUTmbj
	vDXfXsqAtb/xQICHDcojruBl86yvoYLtsWLK0FFgywMT+0IV6MlRgaWDdBNQT8b9oy4Q
	0xorAmy8gcDlP/EUg7kTqXVrxg6fkE3SZz7Q8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=P5wEK16Rn74bi8EtLswX3OBJek9iicw/6V5naAKV3TPaueHgsJ1okgNs7vhyZSuOtN
	Rpu6LsOOPgzFmzNnGcxDGyJyaQqtxxa2GysEgScOfr8CdNlKoo1retqeQgn/PSXYQ/ip
	4rx7k1N/HlUTkbFcS5N3wyyDaWIGOeqa+SCa8=
Received: by 10.204.8.10 with SMTP id f10mr3028168bkf.181.1285875465803;
	Thu, 30 Sep 2010 12:37:45 -0700 (PDT)
Received: from debian.bg45.phnet (gprs55.swisscom-mobile.ch [193.247.250.55])
	by mx.google.com with ESMTPS id y2sm243058bkx.8.2010.09.30.12.37.39
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 30 Sep 2010 12:37:41 -0700 (PDT)
Message-ID: <4CA4E6F8.5020404@gmail.com>
Date: Thu, 30 Sep 2010 21:37:28 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4C7519E8.90907@gmail.com>
	<20100826230527.GA26246@pina.cat>	<4C76F58D.6020304@gmail.com>
	<1282995082.14285.4.camel@pracovna>	<4C7AF2BB.2040606@gmail.com>
	<4C7AF7E1.7020204@gmail.com>	<1283551348.27688.89.camel@pracovna>	<1283621655.4824.25.camel@pracovna>	<1284312512.5714.83.camel@pracovna>	<1284378479.13334.53.camel@pracovna>	<1284401606.5929.3.camel@pracovna>
	<1284530296.6578.24.camel@pracovna>	<4C95F825.9050603@gmail.com>
	<1285100318.2112.13.camel@pracovna>
	<1285276406.4964.9.camel@pracovna>
In-Reply-To: <1285276406.4964.9.camel@pracovna>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigCC9EE0C7ED27E5566E53C4B6"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Trunk: boot problem - unaligned pointer 0x...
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
X-List-Received-Date: Thu, 30 Sep 2010 19:38:44 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigCC9EE0C7ED27E5566E53C4B6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> Unfortunately, I cannot simply debug this problem, because when I set
> for example "all" into debug variable, problem does not happen and boot=

> is processed normally... :-(
>
>  =20
It's a typical syndrom of memory corruption. I fixed few memory misusage
in trunk. Could you retest?
> Regards
> Ales
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigCC9EE0C7ED27E5566E53C4B6
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkyk5v8ACgkQNak7dOguQgkitgD/RoePR5nPDhhMkhALA4i+oHgH
VhHjsf4AhhO4NV9g+w8BAJGZSk7TEj4LJFM6IKxy6vyfOXyQlagoAR1ouaD5D4OJ
=1xZ1
-----END PGP SIGNATURE-----

--------------enigCC9EE0C7ED27E5566E53C4B6--

