Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VYgd8-0000fZ-KN
	for mharc-grub-devel@gnu.org; Tue, 22 Oct 2013 14:24:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36863)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VYgcx-0000do-Fz
	for grub-devel@gnu.org; Tue, 22 Oct 2013 14:24:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VYgcp-00025M-28
	for grub-devel@gnu.org; Tue, 22 Oct 2013 14:24:23 -0400
Received: from mail-ee0-x22c.google.com ([2a00:1450:4013:c00::22c]:48044)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VYgco-000253-R9
	for grub-devel@gnu.org; Tue, 22 Oct 2013 14:24:14 -0400
Received: by mail-ee0-f44.google.com with SMTP id b47so4684265eek.31
	for <grub-devel@gnu.org>; Tue, 22 Oct 2013 11:24:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=g35wromCSLxB43A9h5o668duRzO5OHqiAc7UcXcYBC8=;
	b=weehUcdLrQaYKOVV7CzejfbBf2ZiEE05c5ZbuLptPwKn2Xg8nzcSOjM9oqB78hO+cS
	wK9Ym+c43TtGTT+NLjcUMZpgP2BynDYxESqy/JUphS89vnOZGnJzgq8CFe9DGJsaosz+
	iFrrZNOvwG+4XNTkE/uaEnWiEyy+ifcR88NgKRlE0C0EwtLlRkEU/HGlp8AvKUsFfOai
	OY0KPEvAYBudP5HY/r5rNUlkhQj8CNmQq3P589FTao9vU79WScW4A01/bsEiZEbLydA7
	dQc7da8nNMGTqvTUvz9n+CzBnILkqlJB4N5JfeB97yz8fPOkVfYCZT3BSZZryEabpqqm
	uG4g==
X-Received: by 10.14.180.73 with SMTP id i49mr10052172eem.55.1382466253223;
	Tue, 22 Oct 2013 11:24:13 -0700 (PDT)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id i1sm59864005eeg.0.2013.10.22.11.24.12
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 22 Oct 2013 11:24:12 -0700 (PDT)
Message-ID: <5266C2CB.3000202@gmail.com>
Date: Tue, 22 Oct 2013 20:24:11 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Experiments with git. Hold your commits for today
References: <5266467F.2060508@gmail.com>
In-Reply-To: <5266467F.2060508@gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2BCFMAMJIKKCJRQWWWEPC"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22c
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
X-List-Received-Date: Tue, 22 Oct 2013 18:24:32 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2BCFMAMJIKKCJRQWWWEPC
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 22.10.2013 11:33, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> As was discussed previously, move to git is generally considered
> positive with noone opposing it strongly. So I'll try to do the move.
> 5405 is the latest currect revision. I back up the whole bzr repo
> including personal branches. After this I'll attempt to do git.
> Depending on results I'll either move forward or rollback.
>=20
GIT repo is up and running now it's main repo. You can commit your
patches to it. Keep a copy of any patch you commit in case I have to
reimport repository.


------enig2BCFMAMJIKKCJRQWWWEPC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJmwssACgkQNak7dOguQglkyQEAn1YOZdb+efDI9GCHlOehp4RO
2tikbDxgmqAXbCH/n+gA/jEWgbdY0IRD0dMlsdiip5o3sH38E5fOyhcF5kCVggI/
=5D+j
-----END PGP SIGNATURE-----

------enig2BCFMAMJIKKCJRQWWWEPC--

