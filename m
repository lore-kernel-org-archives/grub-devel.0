Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UkDmb-0000E9-KN
	for mharc-grub-devel@gnu.org; Wed, 05 Jun 2013 09:29:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52714)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UkDmU-0008TX-Iy
	for grub-devel@gnu.org; Wed, 05 Jun 2013 09:29:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UkDmR-00050C-7X
	for grub-devel@gnu.org; Wed, 05 Jun 2013 09:29:38 -0400
Received: from mail-ee0-x229.google.com ([2a00:1450:4013:c00::229]:59990)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UkDmR-000503-2F
	for grub-devel@gnu.org; Wed, 05 Jun 2013 09:29:35 -0400
Received: by mail-ee0-f41.google.com with SMTP id d4so472878eek.0
	for <grub-devel@gnu.org>; Wed, 05 Jun 2013 06:29:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=MZyJ7BfddZ359QddCLpb4K6jT/7TrYwY0oHpfE1WcvY=;
	b=kYuFEDkopIHkN+i3T4yjHDhWGkvHu2h3LkW4jw+7S155CV7wA2rwpoL9FkophN35vt
	Eo/Gr58iNY1/Co9I30wLJbK3T7wGhBV7ty9KGc/KJvGW6ZEVHsmvFfyXvQZnlsTfaAYl
	j+k7mEUAPtyzmYqnrxzymTfd9ovefq3eH+Xb+cTEi95i7g0R7RZGYHCxcWgw550FnM70
	lBOkMzdNfyCKKumFQe/ggqjeYvMo4QuPYzNy67XIWz9abnauZDGZNK7m/+d+8EdQEt75
	0Yb2UazjvmMt7dfcSOgKCgIFQIhEZNwaOi8TFERDQcDpdkO55QxU2K9RnDeMQBj9yh6E
	RK6g==
X-Received: by 10.14.178.134 with SMTP id f6mr2806255eem.91.1370438973809;
	Wed, 05 Jun 2013 06:29:33 -0700 (PDT)
Received: from ?IPv6:2001:67c:10ec:3e82:8000::101f?
	([2001:67c:10ec:3e82:8000::101f])
	by mx.google.com with ESMTPSA id 3sm12251861een.7.2013.06.05.06.29.32
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 05 Jun 2013 06:29:32 -0700 (PDT)
Message-ID: <51AF3D35.4010200@gmail.com>
Date: Wed, 05 Jun 2013 15:29:25 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130518 Icedove/17.0.5
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Grub2 designer's guide.
References: <3181593.Sj0CgDp6ml@icedphoenix> <51AE35EB.4070002@gmail.com>
	<D1A25FCE-2A3C-474A-A926-EE5E1348221B@oracle.com>
	<7139810.HNZBuFzd0a@icedphoenix>
In-Reply-To: <7139810.HNZBuFzd0a@icedphoenix>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2XFNSFMXQRIIGPVHMNXQU"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::229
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
X-List-Received-Date: Wed, 05 Jun 2013 13:29:43 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2XFNSFMXQRIIGPVHMNXQU
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 05.06.2013 12:24, Vladimir Testov wrote:
> Agree. I think it should be called "Grub2 designer's guide"
>=20
> Maybe I'll move the guide to the grub2 docs later (in English and in Ru=
ssian).
>=20
designer's guide would refer to design of internals which this document
clearly isn't.
> On Tuesday, June 04, 2013 11:50:37 AM Seth Goldberg wrote:
>> On Jun 4, 2013, at 11:46 AM, Bruce Dubbs <bruce.dubbs@gmail.com> wrote=
:
>>> Seth Goldberg wrote:
>>>> On Jun 4, 2013, at 1:59 AM, Vladimir Testov <vladimir.testov@rosalab=
=2Eru>=20
> wrote:
>>>>> I've completed the article I was working on.
>>>>>
>>>>> http://wiki.rosalab.ru/en/index.php/Grub2_theme_/_designer%27s_guid=
e
>>>>>
>>>>> Please, take a look.
>>>>
>>>> Looks great! Thanks so much for putting this together. This should b=
e
>>>> included in the grub2 docs (or linked explicitly),
>>>
>>> Do you mean like=20
>>> http://www.gnu.org/software/grub/grub-documentation.html?
>>
>>   Yup ;).
>>
>>   --S
>>
>>>  -- Bruce
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel



------enig2XFNSFMXQRIIGPVHMNXQU
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlGvPTsACgkQNak7dOguQgn3ggD/Ut36g5AORpK1AVSt7stbXanw
dCPuT4187d9cL9bu3vUA/10c5BIEfTUyQ6KpI8lMrVwsDx0CLsdp+MZdLoMhRa1+
=5A/I
-----END PGP SIGNATURE-----

------enig2XFNSFMXQRIIGPVHMNXQU--

