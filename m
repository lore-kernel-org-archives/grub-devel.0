Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XxfCM-0001Gw-G0
	for mharc-grub-devel@gnu.org; Sun, 07 Dec 2014 12:00:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53339)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XxfCE-0001CD-Fa
	for grub-devel@gnu.org; Sun, 07 Dec 2014 12:00:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XxfC8-0004Fj-Un
	for grub-devel@gnu.org; Sun, 07 Dec 2014 12:00:34 -0500
Received: from mail-lb0-x22e.google.com ([2a00:1450:4010:c04::22e]:46755)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XxfC8-0004FH-Nw
	for grub-devel@gnu.org; Sun, 07 Dec 2014 12:00:28 -0500
Received: by mail-lb0-f174.google.com with SMTP id 10so1122695lbg.5
	for <grub-devel@gnu.org>; Sun, 07 Dec 2014 09:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=exBJRFY9BorkxYFxO9fQIaImOd4lCB2J+BimC1Zq2u4=;
	b=WEw/WpWAxOvsjqGnFGSumlb2iLfYoAUl/aTvVWpK8ry6aXX3Fn0AaLeP3Zz9WasGRD
	wdNXn3uCNs8+/MkYeqoLv65vKdXK7q4NI4wnub69OK2VgNw0rBkhcUsvPYf86V3wYaNe
	ts8PN0/0yVlwiQtDFFEsfabSRSfZeTmyM12tQjWSaVQWj9gbB6QVo2BUamjRvgcRb6wj
	XKTD/hCicHyAGanXmjaW1EH3iXVlOTv9wbdZLtnXwKMnK5UiCFpX3WJ2JgvGvIHdXJI2
	ddnaJo0yfCrdpjlSH3WYRic7QssnQuzkud0lLcdH5vcoc9KcSRgxTT3glgaYwiTiDE7k
	xENA==
X-Received: by 10.112.159.129 with SMTP id xc1mr12616475lbb.24.1417971626966; 
	Sun, 07 Dec 2014 09:00:26 -0800 (PST)
Received: from opensuse.site (ppp91-76-15-25.pppoe.mtu-net.ru. [91.76.15.25])
	by mx.google.com with ESMTPSA id
	vr7sm10095134lbb.21.2014.12.07.09.00.25 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 07 Dec 2014 09:00:26 -0800 (PST)
Date: Sun, 7 Dec 2014 20:00:21 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: grub_func_test (video checksums tests)
Message-ID: <20141207200021.28fa94a3@opensuse.site>
In-Reply-To: <5484811C.9040707@gmail.com>
References: <20141205183349.293657c0@opensuse.site>
	<5484811C.9040707@gmail.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.25; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	boundary="Sig_/=Ll6x76h6vXmOVEtMP+jcc4";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22e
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
X-List-Received-Date: Sun, 07 Dec 2014 17:00:40 -0000

--Sig_/=Ll6x76h6vXmOVEtMP+jcc4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Sun, 07 Dec 2014 17:32:28 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> On 05.12.2014 16:33, Andrei Borzenkov wrote:
> > If I understand it correctly, it computes checksums of each frame on
> > gfxterm. But will not screen content depend on QEMU version, font
> > source used to create unifont and probably other? I.e. - how useful is
> > it to be included in distribution?
> >=20
> It doesn't depend on qemu version. But unfortunately it depends on the
> font. Can we somehow pin the font used?

It does use unifont, but probably different version. I have

Name        : gnu-unifont-bitmap-fonts
Version     : 20080123

The only way to make sure is probably to ship unifont as part of grub
if possible.

> > I ask because it fails for me and I'm not sure whether it's worth to
> > refresh checksums.h or simply ignore it.=20
> >=20
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >=20
>=20
>=20


--Sig_/=Ll6x76h6vXmOVEtMP+jcc4
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iEYEARECAAYFAlSEh6gACgkQR6LMutpd94wtJwCbBgifn6C+qYWv/PLQlfjbVAGc
vPsAnjvY+pFwDHtq2FF3whUbEvejljKH
=HdTq
-----END PGP SIGNATURE-----

--Sig_/=Ll6x76h6vXmOVEtMP+jcc4--

