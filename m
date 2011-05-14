Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QLNXa-00048Q-HP
	for mharc-grub-devel@gnu.org; Sat, 14 May 2011 18:42:30 -0400
Received: from eggs.gnu.org ([140.186.70.92]:51169)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QLNXY-000482-7N
	for grub-devel@gnu.org; Sat, 14 May 2011 18:42:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QLNXW-0003sB-VC
	for grub-devel@gnu.org; Sat, 14 May 2011 18:42:28 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:57098)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QLNXW-0003rt-Qt
	for grub-devel@gnu.org; Sat, 14 May 2011 18:42:26 -0400
Received: by wwb39 with SMTP id 39so3282376wwb.30
	for <grub-devel@gnu.org>; Sat, 14 May 2011 15:42:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=P99M/l+w3yyNlxmG2/fcjIuYDgC1SYQrj/1XPypsf8w=;
	b=mfdbYaGAws/MBPtrv6pJJIn37uq6rmtzpjwO7ym/B0FZEsiYfIfRIUH+w5muvj5rER
	aemIGrP9fDUUhJPRfayNIm+OlAj4Eo3gdjT+LLmCC3bmngayIMcO0b20aNXiZ8BHOROh
	IGPvdrnOBlfPsCCZlMl0lkBFPTPdQq0NNGxrk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=jmcGsyRUnZv2velQI7SrkNnLCwDKH26n4ZN+OsmncKqGZ4+ugt1Il9OdunXfzmoaPe
	DdCg1UNwko6DAspF57e4iEdfZ+1zKqsgAZEVgmFpYH5ITvV0V0OCbjasfTxVic5oqq10
	B1AG2T/y9r7oY+qMLRsTj/capUuSbbUlO3UKs=
Received: by 10.216.79.11 with SMTP id h11mr2727999wee.77.1305412945462;
	Sat, 14 May 2011 15:42:25 -0700 (PDT)
Received: from debian.x201.phnet (195.102.202.62.cust.bluewin.ch
	[62.202.102.195])
	by mx.google.com with ESMTPS id m15sm782586weq.26.2011.05.14.15.42.23
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 14 May 2011 15:42:24 -0700 (PDT)
Message-ID: <4DCF054E.60506@gmail.com>
Date: Sun, 15 May 2011 00:42:22 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: GRUB 1.99 released
References: <4DCF04EA.7020309@gmail.com>
In-Reply-To: <4DCF04EA.7020309@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig8A1E930083C95D018DBCA0FB"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Sat, 14 May 2011 22:42:29 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig8A1E930083C95D018DBCA0FB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 15.05.2011 00:40, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> Hello, all
>
> I'm proud to announce the release of GNU GRUB version 1.99.
>
All patches that were approved as "post-1.99" are good to go.



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig8A1E930083C95D018DBCA0FB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk3PBU4ACgkQNak7dOguQgmEtAD/bLkZLKBYh9quD5+VKNoKUmTD
02Aut2GIO72SYb9z5yQA/A4hACH8jmWXP7krtIjgWRXeG5fDmQni+m0EtEDE1fs2
=uhbX
-----END PGP SIGNATURE-----

--------------enig8A1E930083C95D018DBCA0FB--

