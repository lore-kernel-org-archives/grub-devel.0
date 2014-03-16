Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WPJPS-0006pQ-20
	for mharc-grub-devel@gnu.org; Sun, 16 Mar 2014 18:19:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48516)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WPJPI-0006mO-MF
	for grub-devel@gnu.org; Sun, 16 Mar 2014 18:19:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WPJPA-0006DF-5z
	for grub-devel@gnu.org; Sun, 16 Mar 2014 18:19:48 -0400
Received: from mail-ee0-x22b.google.com ([2a00:1450:4013:c00::22b]:39346)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WPJP9-0006CG-UO
	for grub-devel@gnu.org; Sun, 16 Mar 2014 18:19:40 -0400
Received: by mail-ee0-f43.google.com with SMTP id e53so3501632eek.30
	for <grub-devel@gnu.org>; Sun, 16 Mar 2014 15:19:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=UBD3uGVTB+9EZqYKqhHlOFGu6gqhdZDRg4HWvBm3ToI=;
	b=MZWnDhycSzl0ITeBeNKsL23ydUcosrhRFJvLLs7tZksbzB5Q56lYZ66QJ0j0JJ2SpE
	P7Brly7/h5s8MuePm6NPt+KcUmuniukVAIuYv37uaJEo1Ffs47ibPSZEFMUogCtFfp1I
	Eqjft8YIWcKSg+/fXJ9IdMgkSg6RvhWaLl6XJNXxBjfupaLCdUoYnimEAPkBTRxHXDyh
	bYHKTQ9gv5YLwmK2brHzTG97kVVBwhi+TDHO93g29ciD47cna5GxI5dVWSXXewzyZPfh
	lS3wabhNVKAP7G51DZzZpbIHEcTt+EorQZnKrN02BzAteVR1DqnZufhr6v523G7hcabU
	+9YA==
X-Received: by 10.15.32.7 with SMTP id z7mr139413eeu.81.1395008378888;
	Sun, 16 Mar 2014 15:19:38 -0700 (PDT)
Received: from [192.168.1.66] (124-169-156-185.dyn.iinet.net.au.
	[124.169.156.185])
	by mx.google.com with ESMTPSA id p8sm22840174eef.26.2014.03.16.15.19.36
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 16 Mar 2014 15:19:37 -0700 (PDT)
Message-ID: <53262375.7050507@gmail.com>
Date: Mon, 17 Mar 2014 09:19:33 +1100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.3.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: How to deal with fatal device seeks?
References: <53253618.6070702@gmail.com>	<5325CBE1.5090302@gmail.com>	<20140316204341.46f20ebb@opensuse.site>	<5325DC63.3070405@gmail.com>
	<5325E7D1.5020100@gmail.com>
In-Reply-To: <5325E7D1.5020100@gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="u3p6C4SI4W9UMdNWamtlQJxTPthhD7uAT"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22b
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
X-List-Received-Date: Sun, 16 Mar 2014 22:19:57 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--u3p6C4SI4W9UMdNWamtlQJxTPthhD7uAT
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 17.03.2014 05:05, adrian15 wrote:
> El 16/03/14 18:16, adrian15 escribi=C3=B3:
>> If I try:
>>
>> ls (hd2,msdos5)/
>>
>> from a 2.00-15 system mkrescue image (Super Grub2 Disk 2.00s1-beta6) I=

>> get:
>>
>> error: unknown filesystem.
>>
>> So, it's ok, because it is not a fatal error.
>> It would seem that somewhere between 2.00-15 and 2.02~beta2-7 (Debian
>> version) the bug arises.
>>
>> Or maybe the error was before because grub did actually to arise a FAT=
AL
>> error and it didn't.
>=20
> 2.00-22 does not have the error.
>=20
> So it narrows the search between 2.00-22 and 2.02~beta2-7.
>=20
Use git bisect to find exact commit please.
> adrian15
>=20
>> Thank you for any indication on how to make more tests.
>>
>> adrian15
>=20



--u3p6C4SI4W9UMdNWamtlQJxTPthhD7uAT
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlMmI3UACgkQmBXlbbo5nOt0oQEAizIIF+QijXwvinxfSobjNUd2
KLqh1Hgbz8gGkZhRVscA/1cfUu/fK0NhSSEnM4xLEmxDVRmyd5DDEuIcwhuBND8h
=HNW+
-----END PGP SIGNATURE-----

--u3p6C4SI4W9UMdNWamtlQJxTPthhD7uAT--

