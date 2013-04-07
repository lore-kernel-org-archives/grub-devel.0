Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UOj0M-0006v8-MT
	for mharc-grub-devel@gnu.org; Sun, 07 Apr 2013 02:23:06 -0400
Received: from eggs.gnu.org ([208.118.235.92]:46326)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UOj0F-0006tR-Od
	for grub-devel@gnu.org; Sun, 07 Apr 2013 02:23:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UOj0C-00018a-13
	for grub-devel@gnu.org; Sun, 07 Apr 2013 02:22:59 -0400
Received: from mail-la0-x232.google.com ([2a00:1450:4010:c03::232]:60035)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UOj0B-00018U-Pv
	for grub-devel@gnu.org; Sun, 07 Apr 2013 02:22:55 -0400
Received: by mail-la0-f50.google.com with SMTP id em20so105400lab.37
	for <grub-devel@gnu.org>; Sat, 06 Apr 2013 23:22:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:in-reply-to:references
	:x-mailer:mime-version:content-type;
	bh=8F8ZRYKghOcgYUkuHWI1l6YV1KkrIc0qObaAGOnZY5E=;
	b=hhX1PRwqhIyIBtd1a4Hd+jjmlH71f1O4Rp60GtRlVbvdJeOfq8GVQmtBb1aiGd7D9Z
	6yTH+8aAyOtIsY9M5nfwRiYmywQa2gNOvfE8lqVqONHBYWN3WnHFHuGjoOJ3XD/Wibb2
	S7tGgJrY3IQsaJ/Z5T609ZHV9Ckvia0SPIzv8wf1iN9+iQjuK7Is3+UR3srY/QlpMGT0
	03xAIf2bCvFoHebQF0fLUKYawMGsgOY9AxQnOnV5EHYJALGyokz7PvnS15W+/jxHNm4m
	21TgDF/2MNlgTkXOYJVNv0eaUMK98Q7Us8HTbOT+SIGswAbiJpg9Kqb2gcHjwRW/yIvL
	JP2A==
X-Received: by 10.112.8.164 with SMTP id s4mr9019307lba.106.1365315774637;
	Sat, 06 Apr 2013 23:22:54 -0700 (PDT)
Received: from opensuse.site ([94.29.72.160])
	by mx.google.com with ESMTPS id xx3sm1091336lbb.14.2013.04.06.23.22.53
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sat, 06 Apr 2013 23:22:54 -0700 (PDT)
Date: Sun, 7 Apr 2013 10:22:52 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: autogen.sh from bzr failed : configure.ac:382: error: expected
	source file, required through AC_LIBSOURCES, not found
Message-ID: <20130407102252.1428a2a8@opensuse.site>
In-Reply-To: <87vc7zuguf.fsf@alice.fifthhorseman.net>
References: <87vc7zuguf.fsf@alice.fifthhorseman.net>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/ctAEKteYj_c./IfsN7Q2tb0";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::232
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
X-List-Received-Date: Sun, 07 Apr 2013 06:23:06 -0000

--Sig_/ctAEKteYj_c./IfsN7Q2tb0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: quoted-printable

=F7 Sun, 07 Apr 2013 00:04:08 -0400
Daniel Kahn Gillmor <dkg@fifthhorseman.net> =D0=C9=DB=C5=D4:

> hi grub folk--
>=20
> I'm trying to build grub from the current bzr head on a powerpc64 debian
> unstable system.  I'm afraid i'm getting stuck right at the beginning,
> as i try to autogen:
>=20
> 0 dkg@reason:~/src/grub/grub$ ./autogen.sh=20
> Importing unicode...
> Importing libgcrypt...
> Creating Makefile.tpl...
> Running autogen...
> Saving timestamps...
> Running autoreconf...
> autoreconf: Entering directory `.'
> autoreconf: configure.ac: not using Gettext
> autoreconf: running: aclocal -I m4
> missing file grub-core/gnulib/getopt1.c

Do you actually have this file? Just to be sure?

> configure.ac:382: error: expected source file, required through AC_LIBSOU=
RCES, not found
> m4/gnulib-comp.m4:100: gl_INIT is expanded from...
> configure.ac:382: the top level
> autom4te: /usr/bin/m4 failed with exit status: 1
> aclocal: /usr/bin/autom4te failed with exit status: 1
> autoreconf: aclocal failed with exit status: 1
> 1 dkg@reason:~/src/grub/grub$=20
>=20
> I don't know what this error means; i've got gnulib and the various
> auto* packages installed:
>=20
> 0 dkg@reason:~/src/grub/grub$ dpkg -l 'auto*' gnulib
> Desired=3DUnknown/Install/Remove/Purge/Hold
> | Status=3DNot/Inst/Conf-files/Unpacked/halF-conf/Half-inst/trig-aWait/Tr=
ig-pend
> |/ Err?=3D(none)/Reinst-required (Status,Err: uppercase=3Dbad)
> ||/ Name           Version      Architecture Description
> +++-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D-=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D-=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> ii  autoconf       2.69-1       all          automatic configure script b=
uilde
> un  autoconf-archi <none>                    (no description available)
> un  autoconf-doc   <none>                    (no description available)
> un  autoconf2.13   <none>                    (no description available)
> un  autofs         <none>                    (no description available)
> ii  autogen        1:5.17.2-1   powerpc      automated text file generator
> ii  automake       1:1.12.6-2   all          Tool for generating GNU Stan=
dards
> un  automake1.10-d <none>                    (no description available)
> un  automake1.12   <none>                    (no description available)
> un  automake1.5    <none>                    (no description available)
> un  automake1.6    <none>                    (no description available)
> un  automake1.9    <none>                    (no description available)
> un  automaken      <none>                    (no description available)
> ii  autopoint      0.18.1.1-10  all          The autopoint program from G=
NU ge
> ii  autotools-dev  20120608.1   all          Update infrastructure for co=
nfig.
> ii  gnulib         20120404+sta all          GNU Portability Library
> 0 dkg@reason:~/src/grub/grub$=20
>=20
> i've also tried it with automake 1:1.11.6-1 and autogen 1:5.12-0.1, and
> i get the same error messages when doing ./autogen.sh from a clean copy.
>=20
> what am i missing?
>=20
>      --dkg


--Sig_/ctAEKteYj_c./IfsN7Q2tb0
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlFhELwACgkQR6LMutpd94yeFACfYCZtVFhCiZGOZpek1N1koqpa
W9oAnjtgPb/gwhNSeMT81j2wc7Fi11If
=vbfc
-----END PGP SIGNATURE-----

--Sig_/ctAEKteYj_c./IfsN7Q2tb0--

