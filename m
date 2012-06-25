Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Sj5Lb-0003n0-TB
	for mharc-grub-devel@gnu.org; Mon, 25 Jun 2012 05:12:39 -0400
Received: from eggs.gnu.org ([208.118.235.92]:34977)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Sj5LU-0003Vp-2V
	for grub-devel@gnu.org; Mon, 25 Jun 2012 05:12:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Sj5LN-0005lN-UW
	for grub-devel@gnu.org; Mon, 25 Jun 2012 05:12:31 -0400
Received: from mail-ee0-f41.google.com ([74.125.83.41]:57450)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Sj5LN-0005kz-LU
	for grub-devel@gnu.org; Mon, 25 Jun 2012 05:12:25 -0400
Received: by eekb47 with SMTP id b47so1222316eek.0
	for <grub-devel@gnu.org>; Mon, 25 Jun 2012 02:12:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=28djnut7fwQqSwwIait9oWXmyhS10zNf5M3PWNfqOeg=;
	b=y3a11akSyMTbB3c12FqyHMeWV3cjplgNV1CoyYOc00ZVzrbmbq/olo8okDyYehhJ64
	vFbZe/5uUZsGLd7dKA/Vfqrpxnq6j0PhrR6Rd+WcgDGUQKZ0M9LOO08ycVBR+F7TnvV/
	g5cGjndY6rQO+9sYJRM+pJwN1v81JfMYjakkxZEZu4h4xP5fEHMJUkKjRGwk/dPirc0d
	Z1zP0Mmr/ki2yuG1PjCvKAUw0dgv7pB6cNHD0k2jJCNxOLWfHcLhHH4YjEj4+7hBDtgQ
	K5P+UmccVhsOtnN9FogX3HSpCoVIJffICtmhJX7LMEAMAn6TDndXB8zyg2UVJ5x5HOmT
	1BRQ==
Received: by 10.14.119.199 with SMTP id n47mr1239744eeh.159.1340615543093;
	Mon, 25 Jun 2012 02:12:23 -0700 (PDT)
Received: from debian.x201.phnet (55-102.62-81.cust.bluewin.ch. [81.62.102.55])
	by mx.google.com with ESMTPS id
	u16sm136633957eeb.16.2012.06.25.02.12.21
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 25 Jun 2012 02:12:21 -0700 (PDT)
Message-ID: <4FE82B6D.4010906@gmail.com>
Date: Mon, 25 Jun 2012 11:12:13 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.5) Gecko/20120624 Icedove/10.0.5
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: REG_EXTENDED (was Re: Release of 2.00~rc1)
References: <4FE62E30.7080608@gmail.com> <4FE6C1DF.9050000@comcast.net>
	<4FE75CDD.4090502@gmail.com>
In-Reply-To: <4FE75CDD.4090502@gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC7BFE27F17B9B8AB44B32009"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.83.41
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
X-List-Received-Date: Mon, 25 Jun 2012 09:12:37 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC7BFE27F17B9B8AB44B32009
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 24.06.2012 20:30, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:

> On 24.06.2012 09:29, Robert Mabee wrote:
>=20
>> On 06/23/2012 04:59 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko wro=
te:
>>> Hello, all. I'm proud to introduce 2.00~rc1 to you.
>>> It's available as
>>> ftp://alpha.gnu.org/gnu/grub/grub-2.00~rc1.tar.gz
>>> or
>>> ftp://alpha.gnu.org/gnu/grub/grub-2.00~rc1.tar.xz
>>> As far as I'm aware all issues have been either postponed or resolved=

>>> correctly, so I'll release 2.00 on Monday. Give ~rc1 a spin over the
>>> weekend and report any issues.
>>>
>> Missed this one, where the symbol belongs to some other interface,
>> but has a value close enough to require an insane test (a filename
>> containing a newline) to get incorrect results:
>>
>=20
> It wasn't presented as something that fixed any real issue but somethin=
g
> that would be just cleaner. Dangerous cleanups aren't appropriate for
> freeze time. Please be more precise about the real issues.
>=20

Please be more exact as to why this patch is needed.

>> =3D=3D=3D modified file 'grub-core/commands/wildcard.c'
>> --- old/grub-core/commands/wildcard.c 2012-06-08 20:54:21 +0000
>> +++ new/grub-core/commands/wildcard.c 2012-06-24 06:55:33 +0000
>> @@ -153,7 +153,7 @@
>> buffer[i] =3D '\0';
>> grub_dprintf ("expand", "Regexp is %s\n", buffer);
>>
>> - if (regcomp (regexp, buffer, RE_SYNTAX_GNU_AWK))
>> + if (regcomp (regexp, buffer, REG_EXTENDED))
>> {
>> grub_free (buffer);
>> return 1;
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
>=20



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigC7BFE27F17B9B8AB44B32009
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk/oK3QACgkQNak7dOguQgmc4QEAr7IoSrvAT/PMW96cyOd7Ed9X
WebQXKJmfbtZ+ugNNHMA/3CJ6sdyO8lyHCQbDX7c4ppuDvzXv4+xuB9c4rSKm7tV
=NJrS
-----END PGP SIGNATURE-----

--------------enigC7BFE27F17B9B8AB44B32009--

