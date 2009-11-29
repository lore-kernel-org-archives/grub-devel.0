Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NEmde-0004Le-KB
	for mharc-grub-devel@gnu.org; Sun, 29 Nov 2009 11:28:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NEmdb-0004J9-Pi
	for grub-devel@gnu.org; Sun, 29 Nov 2009 11:28:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NEmdX-0004FX-4C
	for grub-devel@gnu.org; Sun, 29 Nov 2009 11:28:39 -0500
Received: from [199.232.76.173] (port=60263 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NEmdW-0004Ez-R7
	for grub-devel@gnu.org; Sun, 29 Nov 2009 11:28:34 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215]:40887)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NEmdW-0006Z5-GC
	for grub-devel@gnu.org; Sun, 29 Nov 2009 11:28:34 -0500
Received: by bwz7 with SMTP id 7so1461040bwz.26
	for <grub-devel@gnu.org>; Sun, 29 Nov 2009 08:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=/TB37ABk7xe2EZ7FnXugNdmRFzFNezcsKNgI9fU6+ok=;
	b=fG1xg+BmnlveBPKwr5BRpVJQIxUlQbOlIeIzEWyQrFc+0I4g2ENopIq3JTt3/jA5tk
	Mt8sne+IPJGNMseR+uldCU7/XKju8u9HYWcelDwoIIydWXTU+zTM7uLUzD1T8qRYkuh+
	85dmTcx0H9CIQCIwCAHTezDi9u9uOj1Xf/kFA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=qc6wgd6U7j/RSWkyDdUpc9OAWUvuJJ3/4QN4HfY2kZ6gMdadb2ExJWAyYfmLXMsFU0
	5U1UK0PrJfbzJnIQy7oJrfkZlIbo8nE9COFqzxB+A6wtHfBhHJ9vv1CuuOHOwtR5GEEw
	PzWub8KYLMg33DBD+Cj7bNFakW2e3+trN6Q+Q=
Received: by 10.204.6.24 with SMTP id 24mr3498001bkx.25.1259512113080;
	Sun, 29 Nov 2009 08:28:33 -0800 (PST)
Received: from debian.bg45.phnet (130-55.76-83.cust.bluewin.ch [83.76.55.130])
	by mx.google.com with ESMTPS id 14sm906901bwz.9.2009.11.29.08.28.32
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 29 Nov 2009 08:28:32 -0800 (PST)
Message-ID: <4B12A128.5040208@gmail.com>
Date: Sun, 29 Nov 2009 17:28:24 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B12853E.70001@gmail.com>
	<2e59e6970911290824t7998880fl55e931668c9469@mail.gmail.com>
In-Reply-To: <2e59e6970911290824t7998880fl55e931668c9469@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig4CEBFFD13D8809CE0363E99A"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Faster glyph lookup by BMP index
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
X-List-Received-Date: Sun, 29 Nov 2009 16:28:40 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig4CEBFFD13D8809CE0363E99A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

richardvoigt@gmail.com wrote:
> Is this table stored in the file or built during font load? =20
This table is generated on file load
> 2009/11/29 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.co=
m>:
>  =20
>> Hello. Basic Multilingual Plane is range of Unicode characters in
>> 0-65535 and it contains most of the characters needed by most of the
>> languages of the world. By keeping an array with pointers to such
>> characters at the cost of 128KiB per font we can almost instantenously=

>> lookup characters which are likely to be used in grub. Available in
>> experimental
>>
>> --
>> Regards
>> Vladimir '=CF=86-coder/phcoder' Serbinenko
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>>    =20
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



--------------enig4CEBFFD13D8809CE0363E99A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksSoS8ACgkQNak7dOguQgl+pgEAotVGDSXvvW2KDz3E2Vi6P1uq
nPr2vXBH8KoXtsTd92QA/AiKAcEM/zKfQtvIEJIm1mP+tHkKatP9oOwHiPymKAyW
=oYhX
-----END PGP SIGNATURE-----

--------------enig4CEBFFD13D8809CE0363E99A--


