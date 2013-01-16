Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TvRxJ-0005mO-Rs
	for mharc-grub-devel@gnu.org; Wed, 16 Jan 2013 07:18:57 -0500
Received: from eggs.gnu.org ([208.118.235.92]:60694)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TvRxG-0005kf-Nl
	for grub-devel@gnu.org; Wed, 16 Jan 2013 07:18:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TvRxF-0007vg-Iz
	for grub-devel@gnu.org; Wed, 16 Jan 2013 07:18:54 -0500
Received: from mail-wg0-f45.google.com ([74.125.82.45]:65494)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TvRxF-0007vV-CR
	for grub-devel@gnu.org; Wed, 16 Jan 2013 07:18:53 -0500
Received: by mail-wg0-f45.google.com with SMTP id dq12so845963wgb.24
	for <grub-devel@gnu.org>; Wed, 16 Jan 2013 04:18:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	bh=zGyVxk/2JUup+MEDjijmo0xEDQkXraLX4aharuoEp7o=;
	b=VeyjCwrfn1PIvmBVQDpwPLIyYLkYQjWkgBLiP+7lSHYAx9oQo9wu/A3jWNiFDkbnvY
	Vwv8+NaCoKNje6ZGwAoRnfb3JSgyMQOLfk6CY0T793MamTGqDW4dM19vGsLtgygWQN/K
	+qACVbyuaAt/bOvOreUubR2kh+oRTu3SJ/nBxkuBxsqCJnfBHcp2+VhT3gk1V/2BMKyh
	5nEGvYtjg4hKLDhM3h1IdOoPbS/IZn08e/B7yba4XJsORf/PS/hWyD+9xuREziRiUpCn
	cSzBhx9LBRf4dhS7vHaAJ4t3qEqdi6guhCxHPw4qn/RMbsiWuvjuImib5LsoDsPeiLZR
	XPMw==
X-Received: by 10.180.93.41 with SMTP id cr9mr1785104wib.19.1358338732018;
	Wed, 16 Jan 2013 04:18:52 -0800 (PST)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id t17sm8807602wiv.6.2013.01.16.04.18.50
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 16 Jan 2013 04:18:51 -0800 (PST)
Message-ID: <50F69AA3.8050100@gmail.com>
Date: Wed, 16 Jan 2013 13:18:43 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.11) Gecko/20121122 Icedove/10.0.11
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Changelog rules relaxation. My activity
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7EF5B767B9B8551DF2B6BAC6"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.82.45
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
X-List-Received-Date: Wed, 16 Jan 2013 12:18:56 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7EF5B767B9B8551DF2B6BAC6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. I'll be intensively going through mail/bugs this weekend and
subsequent time. There is quite a lot of it. If your issue isn't
addressed by February, please send a reminder. Also a reminder for your
unanswered thread before this weekend is appreciated so I know which
threads are still active.
Also due to advance in VCS our current Changelog verbosity is way too
much and is something from another century. You still have to put a log
entry in Changelog for every commit but no need to mention all files
unless you need to add some notice (then it may be better to be a
comment in appropriate place) or if this mention is
copyright-significant (e.g. import from other project) in which case it
needs to be approved by a maintainer, mentioned in the appropriate
space, and, if technically reasonable, put it into a separate directory
under grub-core/lib.
--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig7EF5B767B9B8551DF2B6BAC6
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlD2mqMACgkQNak7dOguQgnE8wD8DYHZbE/IFDxT3TQ1ttkGEkXo
87QN6eS4jlUu4ZFhVlwA/jITZ60etYIHjpnJpNSiMMWlaLCrMIQwxNgujWdFGn6O
=z6KH
-----END PGP SIGNATURE-----

--------------enig7EF5B767B9B8551DF2B6BAC6--

