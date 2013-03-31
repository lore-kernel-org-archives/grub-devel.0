Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UMITV-0005su-IL
	for mharc-grub-devel@gnu.org; Sun, 31 Mar 2013 09:39:09 -0400
Received: from eggs.gnu.org ([208.118.235.92]:39089)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UMITR-0005rm-1L
	for grub-devel@gnu.org; Sun, 31 Mar 2013 09:39:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UMITO-0005Dm-VG
	for grub-devel@gnu.org; Sun, 31 Mar 2013 09:39:04 -0400
Received: from mail-lb0-f179.google.com ([209.85.217.179]:55561)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UMITO-0005Di-OB
	for grub-devel@gnu.org; Sun, 31 Mar 2013 09:39:02 -0400
Received: by mail-lb0-f179.google.com with SMTP id t1so1295032lbd.24
	for <grub-devel@gnu.org>; Sun, 31 Mar 2013 06:39:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:in-reply-to:references
	:x-mailer:mime-version:content-type;
	bh=aaFd0/LFfAJFImlWd5zMlHOqaZsTbpcMRaVe0WHoXEA=;
	b=H1yctg357rvG+aqGGkBzAKcUdOffW+7zU2e/xU1ifxQF2zRPGQ4lc6kcV1neuC1l7p
	Z3a/5TXrWzaXmGc6Xjx1P5VdsT0Xt4liKf+J3rb3VsMui5GAir+lbHugcJifznvhXc+B
	mh4W5WeL+PTtMvbE6cIo+/5k5VZX64X6RES7KOUso55rBEt+M9Uta0Cht7+S6CW1hndO
	ueRF8cUgexFvjc2fQZeX8WtPqp42RE9OuByG0pTQORsAQoLTmolpkAdJie2w8oeFp59R
	vVsFRSvaly1fQh1fwfrOFH2c64gk+Fj3pQ9xV5sFLR+gVCx3bqS0mQPYAxjxB45NEMot
	PczA==
X-Received: by 10.112.82.164 with SMTP id j4mr4243855lby.112.1364737140930;
	Sun, 31 Mar 2013 06:39:00 -0700 (PDT)
Received: from opensuse.site ([94.29.72.160])
	by mx.google.com with ESMTPS id oy10sm4026313lab.8.2013.03.31.06.39.00
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sun, 31 Mar 2013 06:39:00 -0700 (PDT)
Date: Sun, 31 Mar 2013 17:38:58 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: Grub verify module failed to verify a signed file
Message-ID: <20130331173858.45811454@opensuse.site>
In-Reply-To: <51582B3F.5030004@gmail.com>
References: <5BA5293F2AE26249A73BD98C735FBBD0043E8F1358@sxnghq01-v>
	<51582B3F.5030004@gmail.com>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/Pt0lgcWGUjl3JAhk4QD4EG_";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.217.179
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
X-List-Received-Date: Sun, 31 Mar 2013 13:39:08 -0000

--Sig_/Pt0lgcWGUjl3JAhk4QD4EG_
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Sun, 31 Mar 2013 14:25:35 +0200
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> Only DSA is supported for now and your key is RSA.
>=20

I have exactly the same problem with DSA key:

bor@opensuse:~> gpg --list-keys DA5DF78C=20
pub   1024D/DA5DF78C 2002-02-07
uid                  Andrey Borzenkov <arvidjaar@gmail.com>
uid                  Andrey Borzenkov <arvidjaar@newmail.ru>
uid                  Andrey Borzenkov <arvidjaar@mail.ru>
uid                  Andrej Borsenkow <arvidjaar@mail.ru>
sub   1024g/3C88F322 2002-02-07
bor@opensuse:~> LC_ALL=3DC gpg --verify --verbose /tmp/test/myfile.txt.sig
gpg: assuming signed data in `/tmp/test/myfile.txt'
gpg: Signature made Sat Mar 30 17:23:57 2013 MSK using DSA key ID DA5DF78C
gpg: using classic trust model
gpg: Good signature from "Andrey Borzenkov <arvidjaar@gmail.com>"
gpg:                 aka "Andrey Borzenkov <arvidjaar@newmail.ru>"
gpg:                 aka "Andrey Borzenkov <arvidjaar@mail.ru>"
gpg:                 aka "Andrej Borsenkow <arvidjaar@mail.ru>"
gpg: binary signature, digest algorithm SHA1

This file and signature fail verification in grub.

--Sig_/Pt0lgcWGUjl3JAhk4QD4EG_
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlFYPHIACgkQR6LMutpd94xu1QCgkYhzDmNl0pFGPTrlQ/BsjdwG
w8IAnj8uYbKt/G9x5J4y0hIPW7MXY7Fj
=zLAb
-----END PGP SIGNATURE-----

--Sig_/Pt0lgcWGUjl3JAhk4QD4EG_--

