Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NfsG9-0001VP-Ug
	for mharc-grub-devel@gnu.org; Fri, 12 Feb 2010 04:56:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NfsG6-0001UX-P2
	for grub-devel@gnu.org; Fri, 12 Feb 2010 04:56:22 -0500
Received: from [140.186.70.92] (port=46116 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NfsDT-0001Cw-VP
	for grub-devel@gnu.org; Fri, 12 Feb 2010 04:56:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NfsAX-00047Y-1e
	for grub-devel@gnu.org; Fri, 12 Feb 2010 04:50:37 -0500
Received: from mail-ew0-f228.google.com ([209.85.219.228]:58584)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NfsAW-00047O-Ti
	for grub-devel@gnu.org; Fri, 12 Feb 2010 04:50:37 -0500
Received: by ewy28 with SMTP id 28so929878ewy.8
	for <grub-devel@gnu.org>; Fri, 12 Feb 2010 01:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=gXu0lA0ud8tTbYEsoehJOs7371sbNpdBpZLqq29ini4=;
	b=JTo8RUbesykWHEA8v0+qw5q3dVajcCOSLuhhz5IUbfax/5lhra9T24JIaVNugvOvBY
	uzbLa5rlYOOvMZHK+Dkfl7kbScR1Iyga+LxrsJjNZIbph7agsQzqT4CCwUh6RCi5ok/S
	KSChOrOCqB571yqgY7HJVz3ZUIfWWfNGJG4j8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=LRbhQ1zNrYvH0KI3iG+xuq43jX82NJ8hCeuauTcBQzu+za0NYsUJxRLDPEji0akeNm
	Dn+jHXJeKpVLxkThfRAhP9fLC1MjFDDoUCqqW7HslTe3sOeRln82fyxox/0UvVysZHrm
	I7BrYfTAHSoJ4AKsslyzsRmod/w4DwfRvvXf0=
Received: by 10.213.96.198 with SMTP id i6mr837235ebn.45.1265968234286;
	Fri, 12 Feb 2010 01:50:34 -0800 (PST)
Received: from debian.bg45.phnet (78.99.63.81.cust.bluewin.ch [81.63.99.78])
	by mx.google.com with ESMTPS id 15sm2195985ewy.4.2010.02.12.01.50.31
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 12 Feb 2010 01:50:32 -0800 (PST)
Message-ID: <4B752460.6040007@gmail.com>
Date: Fri, 12 Feb 2010 10:50:24 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: Evgeny Kolesnikov <evgenyz@gmail.com>
References: <dd80fa511001210519t1a866220v7eb909868ae0cda7@mail.gmail.com>	
	<4B585690.8090602@gmail.com> <1264160815.29881.61.camel@EK>	
	<4B5EB1A5.5040200@gmail.com> <1264500247.3195.22.camel@EK>	
	<4B737247.3090804@gmail.com> <1265957146.2292.11.camel@EK>
In-Reply-To: <1265957146.2292.11.camel@EK>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig36D1B1CE54617E1286DE5AF7"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Antialiased fonts patch.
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
X-List-Received-Date: Fri, 12 Feb 2010 09:56:23 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig36D1B1CE54617E1286DE5AF7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Evgeny Kolesnikov wrote:
>> I would prefer to make new version magic PFF3  and add a flag field in=

>> version =3D 3 and GRUB_FONT_8_BIT would be the first flag. This allows=

>> further expandability by orthogonality.
>>    =20
>
> I used PFF3 magic for 8-bit and PFF4 for 24-bit (sub-pixel).
>
>  =20
Please use PFF3 and feature bitfield




--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig36D1B1CE54617E1286DE5AF7
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkt1JGYACgkQNak7dOguQgnKeQD/dXrXDWpNmc+rzbgNkc4fOqwB
wdUL1c+B8oot/ZAfo1wA/0uNNWNGzeqlEqPJtlYPvdhFLaZ92/U+DnCFHXFy+hK1
=0h48
-----END PGP SIGNATURE-----

--------------enig36D1B1CE54617E1286DE5AF7--


