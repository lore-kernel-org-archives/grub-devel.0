Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QDOvm-0005Lh-W0
	for mharc-grub-devel@gnu.org; Fri, 22 Apr 2011 18:34:31 -0400
Received: from eggs.gnu.org ([140.186.70.92]:39054)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QDOvk-0005Kx-9C
	for grub-devel@gnu.org; Fri, 22 Apr 2011 18:34:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QDOvj-0000t6-99
	for grub-devel@gnu.org; Fri, 22 Apr 2011 18:34:28 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:33241)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QDOvj-0000t1-36
	for grub-devel@gnu.org; Fri, 22 Apr 2011 18:34:27 -0400
Received: by wyf19 with SMTP id 19so814746wyf.0
	for <grub-devel@gnu.org>; Fri, 22 Apr 2011 15:34:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:cc
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=VhIAFnP+IYA09pXqdRLbyHCSTITVAKXB3VlbN392I2k=;
	b=hEXu3ycan4Npi3qjnWu480IzoIMp+Z9tWtXp/xk4B5nDWknjilJnY4WugeNUenclqy
	hk2ePV4ye+vPCedtN3+i8j0YMT/zNFdwvCLfHu84uCovYxgU9AvANuV1pvsBCsXWqAOi
	8Wl6GNtXMwrrt2Rs2koYtjydmYTS/2UAvx8vQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:cc:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=GownBebN4eKL0126KJkXbeBv75FRpxfv9Fu0a0vA3u+eQ66RV0AEHO1SwvJ9QGIJCq
	I/DBa8mx0aH+ye3iUQcHxjmO0JaYMnIvDEEtWo0LXpSApMArZUhebqf/WGMtwI45qK/S
	pHr+a8Z9WT4lyi1XSPSdfXorZWQDaH24XPoRE=
Received: by 10.216.64.139 with SMTP id c11mr1112077wed.46.1303511666175;
	Fri, 22 Apr 2011 15:34:26 -0700 (PDT)
Received: from debian.x201.phnet (84-89.203-62.cust.bluewin.ch [62.203.89.84])
	by mx.google.com with ESMTPS id
	h11sm1969307wbc.43.2011.04.22.15.34.24
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 22 Apr 2011 15:34:25 -0700 (PDT)
Message-ID: <4DB2026F.20309@gmail.com>
Date: Sat, 23 Apr 2011 00:34:23 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
CC: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Keyboard layouts (was Re: GRUB 1.99~rc2 released)
References: <239CEBDEE83EB949A48B6DB812AA19F602F8246E@ex2.zuv.uni-muenchen.de>
In-Reply-To: <239CEBDEE83EB949A48B6DB812AA19F602F8246E@ex2.zuv.uni-muenchen.de>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigBFEED298CA5EB08A149273DC"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Fri, 22 Apr 2011 22:34:29 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigBFEED298CA5EB08A149273DC
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> I have been really waiting for this, how do I use it?
>
 ckbcomp /usr/share/X11/xkb/symbols/ch | grub-mklayout -o /boot/ch.gkb
in grub.cfg:
keymap /boot/ch.gkb
terminal_input at_keyboard



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigBFEED298CA5EB08A149273DC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2yAm8ACgkQNak7dOguQgnq/wEAuIF3wi60fRV36SB4x3QZdNg9
ImpyxgEwVpodXm9akPwBALO4poN/Salqm26hAE5TYre/JUOfJ/BsIZ+3QkbR89iZ
=mh8J
-----END PGP SIGNATURE-----

--------------enigBFEED298CA5EB08A149273DC--

