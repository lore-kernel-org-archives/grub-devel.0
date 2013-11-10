Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfUfI-0000BC-7A
	for mharc-grub-devel@gnu.org; Sun, 10 Nov 2013 08:02:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50478)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VfUf8-0000B2-L7
	for grub-devel@gnu.org; Sun, 10 Nov 2013 08:02:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VfUf0-0008Qa-6x
	for grub-devel@gnu.org; Sun, 10 Nov 2013 08:02:46 -0500
Received: from mail-lb0-x22f.google.com ([2a00:1450:4010:c04::22f]:41973)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VfUez-0008QR-Vl
	for grub-devel@gnu.org; Sun, 10 Nov 2013 08:02:38 -0500
Received: by mail-lb0-f175.google.com with SMTP id z5so2604576lbh.6
	for <grub-devel@gnu.org>; Sun, 10 Nov 2013 05:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=aR1NyT5iYFEHHM0QS8UCLbnk/Nkg/Xjkx5ExW8YNTmA=;
	b=0okO8Gr6V3dhE6WjEOd0qhvOl3cIBtLmY9JaM5p2TEdLS2xsSha2t+oZOS9Ehsk9EZ
	4eskO0YqAFmT9FR5FMPzCIu4FEOSuRdv6kQQzhAARX6OrQ3eyR1LpOxfOXywyKwZ4bl8
	nJvy329iQbt7dlsFLLe+SMTK4nPD3d+VezWkDtfu2x1B/rCaAaqMuL9k+epKbKfa8+xT
	TJfODAArWijBdG2VrXdDtO3PBjJUBBk2BJs/eBjswhmCZZNFobq73TWHnNKVwgi5gPHT
	ujrjMNmun/sKJ6+Vlc2DnTvfNuqnR/pL5uiisD8ji5WageizvrqUqSAYwPl6ckf+mvVV
	+q0w==
X-Received: by 10.152.23.137 with SMTP id m9mr18530738laf.17.1384088556818;
	Sun, 10 Nov 2013 05:02:36 -0800 (PST)
Received: from opensuse.site (ppp91-76-174-89.pppoe.mtu-net.ru. [91.76.174.89])
	by mx.google.com with ESMTPSA id n15sm17943264laa.2.2013.11.10.05.02.35
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sun, 10 Nov 2013 05:02:36 -0800 (PST)
Date: Sun, 10 Nov 2013 17:02:34 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: __stack_chk_fail in regexp is not defined
Message-ID: <20131110170234.3c46b23c@opensuse.site>
In-Reply-To: <527F79A1.1000405@gmail.com>
References: <20131108124231.3fa344de@crass-Ideapad-Z570>
	<527D3373.9020804@gmail.com>
	<20131108144243.79c1af39@crass-Ideapad-Z570>
	<20131109081158.2d933f37@opensuse.site>
	<527E1E64.4010601@gmail.com>
	<20131109230935.47ce1eaf@crass-Ideapad-Z570>
	<20131110093906.08e8c893@opensuse.site>
	<20131110113512.1dc916ef@opensuse.site>
	<527F79A1.1000405@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/o35ltnnZfGlzi4vLo1+stz1";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22f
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
X-List-Received-Date: Sun, 10 Nov 2013 13:02:55 -0000

--Sig_/o35ltnnZfGlzi4vLo1+stz1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Sun, 10 Nov 2013 13:18:41 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> Fixed, thanks for spotting those tests.

 if test x"$efiemu_excuse" =3D x ; then
   AC_CACHE_CHECK([whether options required for efiemu work], grub_cv_cc_ef=
iemu,
 [
-    CFLAGS=3D"$TARGET_CFLAGS -m64 -mcmodel=3Dlarge -mno-red-zone -nostdlib"
+    CFLAGS=3D"$TARGET_CFLAGS -march=3Dcore2 -m64 -mcmodel=3Dlarge -mno-red=
-zone -nost
dlib"

That's still wrong. efiemuXX.o does not use TARGET_CFLAGS, this test
will always fail on x86 because at this point TARGET_CFLAGS contains
-m32 already.

--Sig_/o35ltnnZfGlzi4vLo1+stz1
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlJ/g+oACgkQR6LMutpd94yMogCgvA4K0IDqK5+JU2YCWvy28NN/
osEAn3JEipHebInri1l55KBAAniptQht
=tE8S
-----END PGP SIGNATURE-----

--Sig_/o35ltnnZfGlzi4vLo1+stz1--

