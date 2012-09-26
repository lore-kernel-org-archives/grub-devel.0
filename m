Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGl96-0007sj-4Q
	for mharc-grub-devel@gnu.org; Wed, 26 Sep 2012 02:30:56 -0400
Received: from eggs.gnu.org ([208.118.235.92]:60782)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGl94-0007sd-5A
	for grub-devel@gnu.org; Wed, 26 Sep 2012 02:30:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGl93-00023r-4D
	for grub-devel@gnu.org; Wed, 26 Sep 2012 02:30:54 -0400
Received: from mail-wi0-f177.google.com ([209.85.212.177]:64001)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGl92-00022x-OJ
	for grub-devel@gnu.org; Wed, 26 Sep 2012 02:30:52 -0400
Received: by wibhn17 with SMTP id hn17so200777wib.12
	for <grub-devel@gnu.org>; Tue, 25 Sep 2012 23:30:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=2zSywZ3Cr0XUb91XghJpY65W1EezI+JJ7fJc5TewqRw=;
	b=RhxSWcL8NLRO3X8CnbWFyWDf1s2kqOufw5RvBVUJCKcHXMD9dbwYuhsP51n3HqEoZ9
	wc3s1m4yLrnbRqCmxLBiGSWd3wJouwDRGujfYhDTFIHVwCFQykf9wbpopV95el+sQ3iS
	uqX8TOFNO04wmxATmXFGXfjOeLtfszMlaSXNlBX3mlE0+GWhXrKoaTfQynxrG+jHmUkY
	4xI2JMrxqh0yBX18MeAiCMXajJraYO97CTpOKmD2dtGU0vm4rapt6ptTjQJJQ/q9OVsp
	Sw8l+wB6uGmlZxuve8dDzMeRTb5dFC3QyY0WjsXMqeXWirSYznkTWQLiZvcc0+xqDxC4
	AIBA==
Received: by 10.180.83.66 with SMTP id o2mr26892137wiy.14.1348641051878;
	Tue, 25 Sep 2012 23:30:51 -0700 (PDT)
Received: from debian.x201.phnet (39-233.197-178.cust.bluewin.ch.
	[178.197.233.39])
	by mx.google.com with ESMTPS id h9sm23891043wiz.1.2012.09.25.23.30.50
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 25 Sep 2012 23:30:51 -0700 (PDT)
Message-ID: <5062A115.4000600@gmail.com>
Date: Wed, 26 Sep 2012 08:30:45 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.7) Gecko/20120922 Icedove/10.0.7
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: pxe failing on grub 2.00 for files larger than 50KiB
References: <876272dja0.fsf@pip.fifthhorseman.net>
	<alpine.GSO.2.00.1209251200280.1611@oretfbsg>
	<50627598.7000803@fifthhorseman.net>
In-Reply-To: <50627598.7000803@fifthhorseman.net>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig2EF78912BB3650885A6A0CD6"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.177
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
X-List-Received-Date: Wed, 26 Sep 2012 06:30:55 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig2EF78912BB3650885A6A0CD6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.09.2012 05:25, Daniel Kahn Gillmor wrote:

> On 09/25/2012 03:09 PM, Seth Goldberg wrote:
>>  Is it possible that debian mismerged some changes from 2.00? =20
>=20
> no, i don't think so.  the tarball that debian's 2.00-5 package i used
> has this sha1 sum:
>=20
> 274d91e96b56a5b9dd0a07accff69dbb6dfb596b  ../grub2_2.00.orig.tar.xz
>=20
> which is the same as the upstream tarball i find at
>=20
>  ftp://ftp.gnu.org/gnu/grub/grub-2.00.tar.xz


AFAIR it has an endianness bug in tftp code (which was mainly tested on
ppc). Please try bzr.

--=20

Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig2EF78912BB3650885A6A0CD6
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlBioRUACgkQNak7dOguQgn+fQD9Gt0sCjoOSEk2wXotKjhlkcMl
gs+WsHkdKAMGcX8wl2EA/iajfrjg2i8HxaL4rZ3KD6A55cw+oJPv6pHQBT+zRHKM
=0eI5
-----END PGP SIGNATURE-----

--------------enig2EF78912BB3650885A6A0CD6--

