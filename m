Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YF6E8-00074l-AF
	for mharc-grub-devel@gnu.org; Sat, 24 Jan 2015 14:18:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42753)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YF6E5-00074c-6h
	for grub-devel@gnu.org; Sat, 24 Jan 2015 14:18:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YF6E3-0002ki-HU
	for grub-devel@gnu.org; Sat, 24 Jan 2015 14:18:33 -0500
Received: from mail-wi0-x22e.google.com ([2a00:1450:400c:c05::22e]:63361)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YF6E3-0002kJ-9m
	for grub-devel@gnu.org; Sat, 24 Jan 2015 14:18:31 -0500
Received: by mail-wi0-f174.google.com with SMTP id n3so3134280wiv.1
	for <grub-devel@gnu.org>; Sat, 24 Jan 2015 11:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=dljjaMIb95RynsUcZot28BZlpCOhP4aEGtBBU1VQzjI=;
	b=EL4WzG+1SP2oN4ELhAYtNNmat60NgTBo5qWF7JZbz7LMo312ajknfinWAl/PwZ16UJ
	0468/wA31b2KCClGBfTvDJNeFQ4XzDLS1Kz5s8XqCrWRWEmkbwpQqJc2OVkuLjUw3bTf
	Njy7GlYe03rW+0E3QP8MaRjrW5JHKjT4WWgkF4RRHpwExXzat7oVFr9URT7QtLQsnCZU
	/TwE65nfO/CKcaeJHn/TbSzQjJwCkbIUxk4xGcI0yABfnHE2rjLJzq34WxTlJHyIjByI
	FJp9I7zAuQ1MNoaA3VX0sVAFDSuBxpZ4iGHmvGlWY6JUVon2TaELATwSHJTHz5Ro51Ds
	64Xw==
X-Received: by 10.180.91.107 with SMTP id cd11mr7304990wib.58.1422127110633;
	Sat, 24 Jan 2015 11:18:30 -0800 (PST)
Received: from ?IPv6:2a02:120b:c3d4:2030:c6e9:2fff:fe57:96ed?
	([2a02:120b:c3d4:2030:c6e9:2fff:fe57:96ed])
	by mx.google.com with ESMTPSA id u9sm7299894wjy.37.2015.01.24.11.18.29
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 24 Jan 2015 11:18:30 -0800 (PST)
Message-ID: <54C3F005.4030104@gmail.com>
Date: Sat, 24 Jan 2015 20:18:29 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.3.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: ChangeLog is generated from gitlog now.
References: <54C3C968.4040808@gmail.com>	<20150124213749.52165c07@opensuse.site>	<54C3EAA4.3010008@gmail.com>
	<20150124220725.21f6f0f3@opensuse.site>
In-Reply-To: <20150124220725.21f6f0f3@opensuse.site>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="IJ8DbMP6qGsnxHFeRl6xK1HebESjIslvp"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22e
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
X-List-Received-Date: Sat, 24 Jan 2015 19:18:34 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--IJ8DbMP6qGsnxHFeRl6xK1HebESjIslvp
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 24.01.2015 20:07, Andrei Borzenkov wrote:
> =D0=92 Sat, 24 Jan 2015 19:55:32 +0100
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
>> On 24.01.2015 19:37, Andrei Borzenkov wrote:
>>> =D0=92 Sat, 24 Jan 2015 17:33:44 +0100
>>> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=
=D0=B8=D1=88=D0=B5=D1=82:
>>>
>>>> It's generated only on creation of dist archive.
>>>> This also has implications to the git commit message format used.
>>>> Now git commit message follows standard git commit writing rules rat=
her
>>>> than one-off rules which resulted from CSV->SVN->BZR->Git transition=
s.
>>>>
>>>
>>>> +ChangeLog: FORCE
>>>> +       if test -d $(top_srcdir)/.git; then \
>>>> +               $(gitlog_to_changelog) --srcdir=3D$(top_srcdir) --si=
nce=3D$(changelog_start_date) > '$@.tmp'; \
>>>> +               rm -f '$@'; mv '$@.tmp' '$@'; \
>>>> +       fi
>>>> +
>>>> +EXTRA_DIST +=3D ChangeLog ChangeLog-2015
>>>
>>>
>>> This breaks make dist from git checkout, where repository is not
>>> available. May be empty ChangeLog should be created by autogen.sh.
>=20
> yes. Thank you!
>=20
committed, thanks.
>>>
>> Would this patch fix your issue?
>> diff --git a/Makefile.am b/Makefile.am
>> index df0a728..a9f5780 100644
>> --- a/Makefile.am
>> +++ b/Makefile.am
>> @@ -447,6 +447,8 @@ ChangeLog: FORCE
>>         if test -d $(top_srcdir)/.git; then \
>>                 $(gitlog_to_changelog) --srcdir=3D$(top_srcdir)
>> --since=3D$(changelog_start_date) > '$@.tmp'; \
>>                 rm -f '$@'; mv '$@.tmp' '$@'; \
>> +       else \
>> +               touch $@; \
>>         fi
>>
>>  EXTRA_DIST +=3D ChangeLog ChangeLog-2015
>>
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>>
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--IJ8DbMP6qGsnxHFeRl6xK1HebESjIslvp
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlTD8AUACgkQmBXlbbo5nOvRPgD+KrLxN4iHnGjTafOdI2DC7Rux
FIUQ2C01tGHvEvDhcpoBAJuImI1wmUTqQ2wlLSXyhIOHCGBA5+9erge8HBAbeA33
=zke2
-----END PGP SIGNATURE-----

--IJ8DbMP6qGsnxHFeRl6xK1HebESjIslvp--

