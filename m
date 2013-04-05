Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UO5Ee-0004ca-8E
	for mharc-grub-devel@gnu.org; Fri, 05 Apr 2013 07:55:12 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50331)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UO5EX-0004Tt-HE
	for grub-devel@gnu.org; Fri, 05 Apr 2013 07:55:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UO5EP-00052p-GA
	for grub-devel@gnu.org; Fri, 05 Apr 2013 07:55:05 -0400
Received: from mail-lb0-f172.google.com ([209.85.217.172]:58658)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UO5EP-00052c-91
	for grub-devel@gnu.org; Fri, 05 Apr 2013 07:54:57 -0400
Received: by mail-lb0-f172.google.com with SMTP id u10so3682249lbi.31
	for <grub-devel@gnu.org>; Fri, 05 Apr 2013 04:54:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:in-reply-to:references
	:x-mailer:mime-version:content-type;
	bh=885peOJF7e9gTA0C2WS6xgLUc/t8Kav86uu5vPRcsgE=;
	b=zAPpKaVpl/614jCKnJ1CdEGIg9XgbH3cN72X9zYXliSzLfVCS4JcJSbheM1Tb9EzJy
	QZYptWdY6ZV3uiedSSOEoHqPoJUUz1NfwbRDGzQs0wBHvx12gpDbJKu26+kj++3tiaKt
	QJDHDXVDXr+yg3SSY40UwmsMDxVyRe1BnuOtZH22Rc2kkx0JsZZ7Yw96D9yGPuP6gI3Q
	om5Vr+BCphOkemtudM21lOQK8qLA2rA5Om29ePhBIk4+zslEj+rKeNNgDHsCwVFu146Y
	Y4jw8mpGB3PTG+APlt2Z77V7mJb5Fscbhpq9xrqyjwNNn66lX2tPYJy921rKQHFa9R6x
	44/Q==
X-Received: by 10.152.110.6 with SMTP id hw6mr5899462lab.43.1365162896159;
	Fri, 05 Apr 2013 04:54:56 -0700 (PDT)
Received: from opensuse.site ([94.29.72.160])
	by mx.google.com with ESMTPS id pk1sm5562170lab.0.2013.04.05.04.54.55
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Fri, 05 Apr 2013 04:54:55 -0700 (PDT)
Date: Fri, 5 Apr 2013 15:54:54 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] make autogen.sh work on tardist again
Message-ID: <20130405155454.48b2225b@opensuse.site>
In-Reply-To: <515EBA12.5020600@gmail.com>
References: <1365161428-8455-1-git-send-email-arvidjaar@gmail.com>
	<515EBA12.5020600@gmail.com>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/AmBzr1qm.G_/5jAqyKAeqc7";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.217.172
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
X-List-Received-Date: Fri, 05 Apr 2013 11:55:11 -0000

--Sig_/AmBzr1qm.G_/5jAqyKAeqc7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Fri, 05 Apr 2013 13:48:34 +0200
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> Please includew ChangeLog entry

From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] make autogen.sh work on tardist again

bor@opensuse:~/build/grub/foo/grub-2.00> ./autogen.sh=20
Importing unicode...
Importing libgcrypt...
WARNING: grub-core/lib/libgcrypt-grub already exists
WARNING: grub-core/lib/libgcrypt-grub/cipher already exists
WARNING: grub-core/lib/libgcrypt-grub/mpi already exists
WARNING: grub-core/lib/libgcrypt-grub/src already exists
./autogen.sh: line 16: grub-core/lib/libgcrypt/src/gcrypt.h.in: ??? ?????? =
????? ??? ????????
bor@opensuse:~/build/grub/foo/grub-2.00> cp ~/src/grub/grub-core/lib/libgcr=
ypt/src/gcrypt.h.in grub-core/lib/libgcrypt/src/gcrypt.h.in
bor@opensuse:~/build/grub/foo/grub-2.00> ./autogen.sh Importing unicode...
Importing libgcrypt...
WARNING: grub-core/lib/libgcrypt-grub already exists
WARNING: grub-core/lib/libgcrypt-grub/cipher already exists
WARNING: grub-core/lib/libgcrypt-grub/mpi already exists
WARNING: grub-core/lib/libgcrypt-grub/src already exists
sed: ?????????? ??????? ???? util/import_gcrypth.sed: ??? ?????? ????? ??? =
????????

Signed-off-by: Andrey Borzenkov <arvidjaar@gmail.com>

---
 ChangeLog                | 4 ++++
 conf/Makefile.extra-dist | 2 ++
 2 files changed, 6 insertions(+)

diff --git a/ChangeLog b/ChangeLog
index 41370a1..ca60bb3 100644
--- a/ChangeLog
+++ b/ChangeLog
@@ -1,3 +1,7 @@
+2013-04-05  Andrey Borzenkov <arvidjaar@gmail.com>
+
+	* conf/Makefile.extra-dist: Add missing files required for autogen.sh.
+
 2013-04-05  Vladimir Serbinenko  <phcoder@gmail.com>
=20
 	* util/grub-mkfont.c: Prefer enum to #define.
diff --git a/conf/Makefile.extra-dist b/conf/Makefile.extra-dist
index c862206..2e36500 100644
--- a/conf/Makefile.extra-dist
+++ b/conf/Makefile.extra-dist
@@ -31,11 +31,13 @@ EXTRA_DIST +=3D $(shell find $(top_srcdir)/include -nam=
e '*.h')
 EXTRA_DIST +=3D $(shell find $(top_srcdir)/grub-core/lib -name '*.h')
 EXTRA_DIST +=3D $(shell find $(top_srcdir)/grub-core/gnulib -name '*.h')
 EXTRA_DIST +=3D grub-core/efiemu/runtime/config.h
+EXTRA_DIST +=3D grub-core/lib/libgcrypt/src/gcrypt.h.in
=20
 EXTRA_DIST +=3D grub-core/lib/LzmaDec.c
=20
 EXTRA_DIST +=3D BUGS
 EXTRA_DIST +=3D util/i386/efi/grub-dumpdevtree
+EXTRA_DIST +=3D util/import_gcrypth.sed
=20
 EXTRA_DIST +=3D m4/gnulib-cache.m4
 EXTRA_DIST +=3D m4/glibc2.m4
--=20
tg: (28877a0..) u/fix-autogen-crypto (depends on: master)

--Sig_/AmBzr1qm.G_/5jAqyKAeqc7
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlFeu44ACgkQR6LMutpd94wwcACfX/t/vApi8mgaYcZb0QpJcHh6
HuwAoJrJ1ET6oPZ4x1O0tqT3QBDGpxT0
=GqUL
-----END PGP SIGNATURE-----

--Sig_/AmBzr1qm.G_/5jAqyKAeqc7--

