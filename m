Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RK5SU-0004zB-Vj
	for mharc-grub-devel@gnu.org; Sat, 29 Oct 2011 05:44:10 -0400
Received: from eggs.gnu.org ([140.186.70.92]:52850)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RK5SR-0004xS-Rp
	for grub-devel@gnu.org; Sat, 29 Oct 2011 05:44:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RK5SQ-0005QC-JS
	for grub-devel@gnu.org; Sat, 29 Oct 2011 05:44:07 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:35071)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RK5SQ-0005Q8-Di
	for grub-devel@gnu.org; Sat, 29 Oct 2011 05:44:06 -0400
Received: by wwe32 with SMTP id 32so3251776wwe.0
	for <grub-devel@gnu.org>; Sat, 29 Oct 2011 02:44:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	bh=9tmwBJtJwR1jV7hkTNCVjz7JXQpJBINaYMYlXVLnD0A=;
	b=uvuFVZdMB+hIxU+L3uR2HjFGd0Bqq5lGuIanrHnFMunvmSipXlRF1Eg/U7iezZHIhq
	2AyOmB5QM2j6TAl3CVuunTcEByUXucaKM9SqBdRBr1xtdw040DRNCY43o11tyPZ/D71l
	//DSiQH7PggyPB7crOTS4AkD23h669sDQfg0A=
Received: by 10.216.11.209 with SMTP id 59mr604752wex.58.1319881071094;
	Sat, 29 Oct 2011 02:37:51 -0700 (PDT)
Received: from debian.x201.phnet (gprs21.swisscom-mobile.ch. [193.247.250.21])
	by mx.google.com with ESMTPS id
	q30sm20234779wbn.17.2011.10.29.02.37.49
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 29 Oct 2011 02:37:50 -0700 (PDT)
Message-ID: <4EABC96A.70904@gmail.com>
Date: Sat, 29 Oct 2011 11:37:46 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111005 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: AFS and BFS removed. Unacceptable license.
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig992C47062F8EFBC803682609"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.41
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
X-List-Received-Date: Sat, 29 Oct 2011 09:44:08 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig992C47062F8EFBC803682609
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

An unfortunate discovery has been done: our AFS code is based on
fsys_afs.c and afs.h from Syllable GRUB Legacy. The files in question
are not under FSF copyright, not licence-compatible and it wasn't
announced what's the code based on when the patch was sent or committed.
While first one is a minor issue I could grant exception for, the 2
other ones are fatal. I remind to all of you that a license-incompatible
can put the whole project in jeopardy and the need of both announcing
where code came from (refer to your copyright assignment if you have
one) and proper acknowledgement and traceability. The later is very
important if the code can come from several possible sources. In this
case if the code has been based on Haiku's BFS it would have been fine,
unfortunately it wasn't, without proper traceability it's hard to
differentiate between such cases.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig992C47062F8EFBC803682609
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk6ryWoACgkQNak7dOguQgnjtAD/X65TI/XqQ0wHFMI0WkpI/MeI
qs9+i6AXPYcrwyWyRM4BAI6r9P1SMjCogyNjDbY5xmiNNY0rdQ0hywzDC+ED/ck6
=4Wlv
-----END PGP SIGNATURE-----

--------------enig992C47062F8EFBC803682609--

