Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UHqXM-00036M-R1
	for mharc-grub-devel@gnu.org; Tue, 19 Mar 2013 03:00:44 -0400
Received: from eggs.gnu.org ([208.118.235.92]:51087)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UHqXK-00036C-H0
	for grub-devel@gnu.org; Tue, 19 Mar 2013 03:00:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UHqXJ-00081L-7U
	for grub-devel@gnu.org; Tue, 19 Mar 2013 03:00:42 -0400
Received: from mail-ea0-x235.google.com ([2a00:1450:4013:c01::235]:47699)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UHqXJ-000816-0g
	for grub-devel@gnu.org; Tue, 19 Mar 2013 03:00:41 -0400
Received: by mail-ea0-f181.google.com with SMTP id z10so54733ead.26
	for <grub-devel@gnu.org>; Tue, 19 Mar 2013 00:00:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=EUiT+7VM/HOj5nwd/R+HltSwUyTCWds+XutuvzLkaqI=;
	b=VcRCO61qMvsvc5D11Vlpi1M0hQtpVR2VqLHrBxKnvov9lJ1YW+W0OBGz9JcV7GBXVr
	Eo9UUcedj3PX5vB6xR2hC6yzDw6hCk1cuq2OgOavoXOCEt/YQGSELXuXh8OI2ttA1mRF
	3Xi+1o9PNPSSS21ay1AqlyJmdwoc069zyAOz7W58LwRCRSpShPTyhdmwimPQvgeQ6XVV
	mqdqHshE072kd8AL4zjzDSeWcRe3vDzMP66O8eTIVdL9rLNcWhdC7fwhoLhzXRhYruDH
	lm1jMQlGUUoMAGIy0REH7kqronaQDvijoVEcG35GcaKKreme4MZ0h57PG4mEavuM1snG
	iH4w==
X-Received: by 10.14.219.129 with SMTP id m1mr57006088eep.16.1363676440184;
	Tue, 19 Mar 2013 00:00:40 -0700 (PDT)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id a1sm31248155eep.2.2013.03.19.00.00.39
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 19 Mar 2013 00:00:39 -0700 (PDT)
Message-ID: <51480D14.1030104@gmail.com>
Date: Tue, 19 Mar 2013 08:00:36 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [3/4] [PATCH] start angle (option of circular_progress) is
	measured in unusual quantities
References: <1777262.HjMq9z6GjJ@icedphoenix>
	<20130315205208.43080e84@opensuse.site>
In-Reply-To: <20130315205208.43080e84@opensuse.site>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF0927B5C9D1686C665EED632"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::235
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
X-List-Received-Date: Tue, 19 Mar 2013 07:00:43 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF0927B5C9D1686C665EED632
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 15.03.2013 17:52, Andrey Borzenkov wrote:

> =D0=92 Wed, 13 Mar 2013 14:52:13 +0400
> Vladimir Testov <vladimir.testov@rosalab.ru> =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:
>=20
>> In current state, start angle is measured in "parrots", where 1 "parro=
t" =3D 1 /=20
>> 256 of full circle.
>>
>> With simple patch we can set start angle in degrees (which makes no di=
fference=20
>> for the program, but makes configuration to be more user-friendly)
>>
>=20
> This has compatibility issue and probably cannot be done without
> introducing theme file format version.
>=20
> What about adding new parameter name instead (although start_angle_angl=
e
> looks rather silly)?
>=20

It would be better to have some kind of angle format. I think it would
be reasonable to use:
start_angle =3D 90=C2=B0;
The only problem is start =C2=B0 is a non-ASCII character and while GRUB
handles those fine, it is easily corrupted on transmission.

>>
>> theme.txt:
>>
>> before:
>>     start_angle =3D -64
>> after:
>>     start_angle =3D -90
>>
>> nothing else is affected
>>
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel




--------------enigF0927B5C9D1686C665EED632
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFIDRQACgkQNak7dOguQglrvgD/ZSetS8qGBzbBowZI0DjTnM5t
TmLRj/mf9cHRUoN7kzYA/3QGkbrOgv26cDBbM15kzVvPQ0VBR+Ei5EW1W8xt+wYL
=ew4H
-----END PGP SIGNATURE-----

--------------enigF0927B5C9D1686C665EED632--

