Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YF5au-0007Q0-2b
	for mharc-grub-devel@gnu.org; Sat, 24 Jan 2015 13:38:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37124)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YF5ar-0007Pt-Sn
	for grub-devel@gnu.org; Sat, 24 Jan 2015 13:38:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YF5am-0006yA-U6
	for grub-devel@gnu.org; Sat, 24 Jan 2015 13:38:01 -0500
Received: from mail-lb0-x22a.google.com ([2a00:1450:4010:c04::22a]:59638)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YF5am-0006xZ-Mg
	for grub-devel@gnu.org; Sat, 24 Jan 2015 13:37:56 -0500
Received: by mail-lb0-f170.google.com with SMTP id w7so2396417lbi.1
	for <grub-devel@gnu.org>; Sat, 24 Jan 2015 10:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=3Yc+vn7Ec7Uv7A8xfA4m36nHPljuRGD9Tcq0wQOhxj0=;
	b=dT5ABCVPF+Qq+NsBQeV8eiBHJ5RSr44HYUHqXF1c4Q36eOtHo/vQddJZMedTaw9nsh
	oZNLek5fp/kHaoGhy+uXJcv3YJ+8AzHsRy2yCdOk0kRTkSF5to2GikATaVXG8pz/rlz1
	0O8unPe46vFuJlqoEM0zZboawKSMJJxt/a2gfj5pCYI4E/hxsP8znYh5AoPbtz8TF4Sd
	pXtR5iG4j3lmHosZVtVKhHGguW/jMs392sVTTA3AR3tUOwrCl2a/FkUJSRxcpMEDHxUW
	xAEqt7Uzw4P+Mk0ote2EHDGLWTKxFNKpSyYKNPSEgAfvqquCj3NOz3tMgQM6bXtXT646
	Gikw==
X-Received: by 10.152.8.104 with SMTP id q8mr13464295laa.56.1422124675650;
	Sat, 24 Jan 2015 10:37:55 -0800 (PST)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	m9sm1344622laa.28.2015.01.24.10.37.54 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 24 Jan 2015 10:37:54 -0800 (PST)
Date: Sat, 24 Jan 2015 21:37:49 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: ChangeLog is generated from gitlog now.
Message-ID: <20150124213749.52165c07@opensuse.site>
In-Reply-To: <54C3C968.4040808@gmail.com>
References: <54C3C968.4040808@gmail.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.25; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	boundary="Sig_/GQL0d1e6teKrE=CC2Jw9yZA";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22a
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
X-List-Received-Date: Sat, 24 Jan 2015 18:38:02 -0000

--Sig_/GQL0d1e6teKrE=CC2Jw9yZA
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Sat, 24 Jan 2015 17:33:44 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> It's generated only on creation of dist archive.
> This also has implications to the git commit message format used.
> Now git commit message follows standard git commit writing rules rather
> than one-off rules which resulted from CSV->SVN->BZR->Git transitions.
>=20

> +ChangeLog: FORCE
> +       if test -d $(top_srcdir)/.git; then \
> +               $(gitlog_to_changelog) --srcdir=3D$(top_srcdir) --since=
=3D$(changelog_start_date) > '$@.tmp'; \
> +               rm -f '$@'; mv '$@.tmp' '$@'; \
> +       fi
> +
> +EXTRA_DIST +=3D ChangeLog ChangeLog-2015


This breaks make dist from git checkout, where repository is not
available. May be empty ChangeLog should be created by autogen.sh.

--Sig_/GQL0d1e6teKrE=CC2Jw9yZA
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iEYEARECAAYFAlTD5oAACgkQR6LMutpd94yqSQCfYxuQ8GpqzAlfKDb24eq7WSY0
m88An2qvTvmOCeXuDmUJpelg71TQcxzk
=2smY
-----END PGP SIGNATURE-----

--Sig_/GQL0d1e6teKrE=CC2Jw9yZA--

