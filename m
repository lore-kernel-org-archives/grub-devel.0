Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VqKrh-00015C-Fj
	for mharc-grub-devel@gnu.org; Tue, 10 Dec 2013 05:48:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55563)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VqKrX-00014p-SO
	for grub-devel@gnu.org; Tue, 10 Dec 2013 05:48:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VqKrP-0007mB-FL
	for grub-devel@gnu.org; Tue, 10 Dec 2013 05:48:23 -0500
Received: from mail-la0-x231.google.com ([2a00:1450:4010:c03::231]:40365)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VqKrP-0007m6-77
	for grub-devel@gnu.org; Tue, 10 Dec 2013 05:48:15 -0500
Received: by mail-la0-f49.google.com with SMTP id er20so2477534lab.22
	for <grub-devel@gnu.org>; Tue, 10 Dec 2013 02:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=UIGoS/w2rbnu0z5u4naXGTZwp7Oo8uXUDpIBnOhTVj4=;
	b=b2Wyz4VUvItV/P/OJmGR6mn2B29IsKHboC8P8ccvN7bXb25flMBFeZFGRAMn21qDiR
	Ey8Rw7L2Oi9canBmpJD/uwhAb63nfRIV6wZwaSeq2Nvn2/KkqUSf44Ot91mj1ubgn1TT
	tCqOJq0udykA5PkCpaauT/N62K8oZ8WLzJa8BpwaP3V4rlOMTK6NuislaBMcQYx9qI8o
	QyJWyrlEvyApiY2jcl0Rn0kj5hFYhdq7MkJigB1ctkuO9+ej+42cLffTC0G7jzFGyS9R
	gcS2gY5z6gaZsCkTDJ/V+CEgvdYvlZqe/6vQ6ciHYmZFYb1WuQx1c/cKp737p3wKvxve
	4hYQ==
X-Received: by 10.152.203.168 with SMTP id kr8mr4871372lac.44.1386672494080;
	Tue, 10 Dec 2013 02:48:14 -0800 (PST)
Received: from opensuse.site (ppp91-76-134-134.pppoe.mtu-net.ru.
	[91.76.134.134])
	by mx.google.com with ESMTPSA id xl4sm20926605lac.9.2013.12.10.02.48.12
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Tue, 10 Dec 2013 02:48:13 -0800 (PST)
Date: Tue, 10 Dec 2013 14:48:11 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] improve formatting and content of target list in
	grub-probe help
Message-ID: <20131210144811.64fe7def@opensuse.site>
In-Reply-To: <52A6CC2B.40109@gmail.com>
References: <1386422824-20342-1-git-send-email-arvidjaar@gmail.com>
	<52A6585A.3060608@gmail.com>
	<20131210094852.39fd9b39@opensuse.site> <52A6CC2B.40109@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/VetcZ5T0L81n2rxj8GUClCC";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::231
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
X-List-Received-Date: Tue, 10 Dec 2013 10:48:32 -0000

--Sig_/VetcZ5T0L81n2rxj8GUClCC
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Tue, 10 Dec 2013 09:09:15 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> On 10.12.2013 06:48, Andrey Borzenkov wrote:
> > =D0=92 Tue, 10 Dec 2013 00:55:06 +0100
> > Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=
=D0=B8=D1=88=D0=B5=D1=82:
> >=20
> >> On 07.12.2013 14:27, Andrey Borzenkov wrote:
> >>> +	  ret =3D xasprintf ("%s\n%s %s [default=3D%s]", _("print TARGET"),
> >> where does "print" come from?h
> >>
> >=20
> > You mean "print" as in "print TARGET" or as in `targets[print]'?
> >=20
> >=20
> I mean former

The original help was "print filesystem module, GRUB drive ..." but it
was too long. As it is mostly internal tool, intention was to provide
reference for possible values for --target (I personally do not
remember them all) rather than explaining what they are.

--Sig_/VetcZ5T0L81n2rxj8GUClCC
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlKm8WsACgkQR6LMutpd94w5jwCfb7ubjauwhPU+xdqSpiq6RhM0
Q2AAoJxAg4q21ATyX8MijkaYxbxz3HMQ
=EcK+
-----END PGP SIGNATURE-----

--Sig_/VetcZ5T0L81n2rxj8GUClCC--

