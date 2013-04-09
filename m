Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UPWrO-0000DB-Ai
	for mharc-grub-devel@gnu.org; Tue, 09 Apr 2013 07:37:10 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36303)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UPWrK-0000BM-R8
	for grub-devel@gnu.org; Tue, 09 Apr 2013 07:37:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UPWrJ-0004qK-GA
	for grub-devel@gnu.org; Tue, 09 Apr 2013 07:37:06 -0400
Received: from mail-ea0-x231.google.com ([2a00:1450:4013:c01::231]:53444)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UPWrJ-0004q8-6O
	for grub-devel@gnu.org; Tue, 09 Apr 2013 07:37:05 -0400
Received: by mail-ea0-f177.google.com with SMTP id q14so2718837eaj.36
	for <grub-devel@gnu.org>; Tue, 09 Apr 2013 04:37:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=CtlKKDJ+faiWGfeU5ETTsfvtg0rKGhHIa8fMcynVz6c=;
	b=tzO7bq0ctIgfwVI8U7pONfa3TcRrEULTwyZsNfEWOklrBnUjR2cSMVACInkXeUD0Ck
	kLewdx8ENle7A4FW80dBIIhchEFyN8XhZFWfU/Wwu6z4mjIC51f1Trr//ikIpFoJ2QHd
	1PbUG5CgJutbDZGDwHMtPTYcF5S/m6tN3t1aPmUj1PLo7UDK3kqXOMzg/YKtCLJXkL9d
	EcUeQPvgK7jwgwWfNQjrpEIEkVGFUFAXCXCgz+7q8AV42zFgtq9Mo726IIFd5fc0kmsS
	9q2RfCdMvXH7DtX9ugP3x2kotc2BPVg0A47FSIdaG2WcckNouBwU5kmSKTlqOt3NeSWJ
	56Mw==
X-Received: by 10.15.35.193 with SMTP id g41mr14071698eev.45.1365507424086;
	Tue, 09 Apr 2013 04:37:04 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPS id u44sm37480012eel.7.2013.04.09.04.37.03
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 09 Apr 2013 04:37:03 -0700 (PDT)
Message-ID: <5163FD5E.10609@gmail.com>
Date: Tue, 09 Apr 2013 13:37:02 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 2/7] Initial support for ARMv7 architecture
References: <CAF7UmSxf2JAP9tGmCrbxii6953nXjGFswie=ybUUbUO1N+fN=A@mail.gmail.com>
	<51635278.5040700@gmail.com>
	<20130409103407.GV23069@rocoto.smurfnet.nu>
In-Reply-To: <20130409103407.GV23069@rocoto.smurfnet.nu>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC9210ADDBAE7F246719516F8"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::231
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
X-List-Received-Date: Tue, 09 Apr 2013 11:37:09 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC9210ADDBAE7F246719516F8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09.04.2013 12:34, Leif Lindholm wrote:

> On Tue, Apr 09, 2013 at 01:27:52AM +0200, Vladimir '??-coder/phcoder' S=
erbinenko wrote:
>> On 24.03.2013 18:01, Leif Lindholm wrote:
>>> =20
>>> +  arm =3D grub-core/kern/arm/dl.c;
>>> +
>>
>> Missed this one. It's wrong. All tools are exactly the same on all
>> platforms. The only thing that varies is tool availability but if the
>> tool is available on too platforms it has to do exactly the same thing=
=2E
>=20
> Yes, sorry, will fix in next rev.

Could you make a participation request on savannah, so we can use common
branch for it? I've fixed locally some of the problems.

>=20
> /
>     Leif
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20




--------------enigC9210ADDBAE7F246719516F8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFj/V4ACgkQNak7dOguQgnDjgEAhQeK8QLXbwY+0e2VVUQcsXkP
avQ3iX3e25sE6RiO5+gA/16xuB4MrO47UkKc4XvMTWBy0jSitXz+Aj3h8q3b5Jwt
=UMA/
-----END PGP SIGNATURE-----

--------------enigC9210ADDBAE7F246719516F8--

