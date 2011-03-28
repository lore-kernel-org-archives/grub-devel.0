Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q40On-0006nl-De
	for mharc-grub-devel@gnu.org; Sun, 27 Mar 2011 20:33:37 -0400
Received: from [140.186.70.92] (port=52546 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q40Ok-0006nG-IK
	for grub-devel@gnu.org; Sun, 27 Mar 2011 20:33:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q40Oj-0001W9-HN
	for grub-devel@gnu.org; Sun, 27 Mar 2011 20:33:34 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:41796)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q40Oj-0001Vq-CU
	for grub-devel@gnu.org; Sun, 27 Mar 2011 20:33:33 -0400
Received: by wyf19 with SMTP id 19so2858918wyf.0
	for <grub-devel@gnu.org>; Sun, 27 Mar 2011 17:33:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:x-enigmail-version:content-type;
	bh=iGF/4nn9PagGrRdb+rmdhOGqpjk+qFvxj0JrxIrKzdY=;
	b=qFWNJ/Qmb8D2U2/AjCqfHp0M+QWZqtNk+Fcuy1XBi9qkY8EJXC/lyZFGoezBXVcXur
	8bM04pJyxTVFdjIlxdOiE/sLbSmKftzbTMoJXr9rd7YFfKQXLw1ukNljm016d7IAoEAt
	YmfiVA7o4J7Vm4o3Bse0KifHXBFoXl8w3fjWY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=QaWaOsKL33GnOq4OL/i89aYIjsurFzfkiVnnTKJTbSAH5AFysgwAf85pbkT/hkuLpV
	UGDCqYwGgyZiXKP1O77oGjIs23p9zRUgx9Q1zLI8M9D0muhhX/6b8xtDm/ebuiyKd07F
	uC2RdHWgCSuL1op3p3s6hDx/tivoUUgqlUbDQ=
Received: by 10.216.52.78 with SMTP id d56mr3198941wec.44.1301272412008;
	Sun, 27 Mar 2011 17:33:32 -0700 (PDT)
Received: from debian.x201.phnet (191-48.203-62.cust.bluewin.ch
	[62.203.48.191])
	by mx.google.com with ESMTPS id n2sm1284612wej.46.2011.03.27.17.33.30
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 27 Mar 2011 17:33:31 -0700 (PDT)
Message-ID: <4D8FD753.6020209@gmail.com>
Date: Mon, 28 Mar 2011 02:33:23 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20110303 Iceowl/1.0b1 Icedove/3.0.11
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7D72E9B22A4C1646E640547C"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
Subject: Not-upstream Debian tag
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 28 Mar 2011 00:33:35 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7D72E9B22A4C1646E640547C
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. Debian BTS is traditionally a good place to find relevant
bugreports to improve overall GRUB quality. I've setup a new usertag:
not-upstream. So now you can more easily identify the potentially
relevant bug reports:
http://bugs.debian.org/cgi-bin/pkgreport.cgi?src=3Dgrub2;exclude=3Dtags%3=
Afixed-upstream;exclude=3Dseverity%3Afixed;exclude=3Dnot-upstream;users=3D=
phcoder@gmail.com;exclude=3Dtags:wontfix

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig7D72E9B22A4C1646E640547C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2P11MACgkQNak7dOguQgkkTgEAw+v67hXPy1OI1227hGfmUFqD
rk0z8Yf+EWD29BZkF/IA/2ftdHciv0O3ARDYRb/Jkl5i1F4xSY4QmZnX0lHq4/0n
=5NKF
-----END PGP SIGNATURE-----

--------------enig7D72E9B22A4C1646E640547C--

