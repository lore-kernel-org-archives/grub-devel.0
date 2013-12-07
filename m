Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VpO9k-00068G-E8
	for mharc-grub-devel@gnu.org; Sat, 07 Dec 2013 15:07:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57772)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VpO9a-000646-Um
	for grub-devel@gnu.org; Sat, 07 Dec 2013 15:07:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VpO9Q-00065b-L8
	for grub-devel@gnu.org; Sat, 07 Dec 2013 15:07:06 -0500
Received: from mail-ea0-x22b.google.com ([2a00:1450:4013:c01::22b]:40191)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VpO9Q-00065V-Ej
	for grub-devel@gnu.org; Sat, 07 Dec 2013 15:06:56 -0500
Received: by mail-ea0-f171.google.com with SMTP id h10so867631eak.2
	for <grub-devel@gnu.org>; Sat, 07 Dec 2013 12:06:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=kKhMZyQ0neOrPjO7GGwsUQQhWqfMjlLPvHRaWGhaT54=;
	b=QOg8w5EnGgFZ6H1KqbKxPtx9NfKJA61KvKnBNs1M4DEbGfSjvJ10xB7zExLzMQ9dVR
	0OdT6EA7ZndJqqzwDrXkxnXkudwtlA25MiJaIpDhlLDoL6tBbEBlqybgZwUdDHH/kiB1
	OpdlS9iE2UjrLtkIMFefuqrkytRk7etpbSNu8zkNfX0GObxhLt1Xbpj7y0gA1UBqGcf2
	/9J6oyZgTIjVGrUHcKwkkWVfXxxdOvOtnzLKcI5i074k+53JAdZcqix8AtXojO6awIVu
	t6MJbykQgPwZI/vQlKtZtLtKNfPXBKZNZ6F5WA+t8mj5+XTJPC56w9CPinnnoL5mDwSZ
	BH2Q==
X-Received: by 10.14.215.199 with SMTP id e47mr670698eep.107.1386446815738;
	Sat, 07 Dec 2013 12:06:55 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id a51sm9742635eeh.8.2013.12.07.12.06.54
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 07 Dec 2013 12:06:54 -0800 (PST)
Message-ID: <52A37FDD.3040304@gmail.com>
Date: Sat, 07 Dec 2013 21:06:53 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] trivial fix for config_file without directory part
References: <1386445914-18069-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1386445914-18069-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="3tF6DdpwRPFDgqVnWS1pvoxL2oorO4401"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22b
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
X-List-Received-Date: Sat, 07 Dec 2013 20:07:15 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--3tF6DdpwRPFDgqVnWS1pvoxL2oorO4401
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.12.2013 20:51, Andrey Borzenkov wrote:
> May be it makes sense to generate full pathname (including device part)=

> so that interpretation of $config_directory does not depend on possible=

> change of $root.
Adding ($root) to config_file/config_directory if none present would be
good.


--3tF6DdpwRPFDgqVnWS1pvoxL2oorO4401
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKjf90ACgkQmBXlbbo5nOvMUQEAimhVPjfkVM4/WAGlTndCHy3B
0LLpsqskUoSN+5YFb+8BAIfA08VOasS3jKYtk8htp7xTcX82LEuXz+RYG/aAM8+1
=rtcm
-----END PGP SIGNATURE-----

--3tF6DdpwRPFDgqVnWS1pvoxL2oorO4401--

