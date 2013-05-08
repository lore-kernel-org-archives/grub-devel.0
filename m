Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ua5jq-0001DY-L1
	for mharc-grub-devel@gnu.org; Wed, 08 May 2013 10:53:02 -0400
Received: from eggs.gnu.org ([208.118.235.92]:57210)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Ua5jj-0001D1-HF
	for grub-devel@gnu.org; Wed, 08 May 2013 10:53:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Ua5jg-0005on-5k
	for grub-devel@gnu.org; Wed, 08 May 2013 10:52:55 -0400
Received: from mail-lb0-f170.google.com ([209.85.217.170]:36242)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Ua5jf-0005oP-UM
	for grub-devel@gnu.org; Wed, 08 May 2013 10:52:52 -0400
Received: by mail-lb0-f170.google.com with SMTP id t11so2065702lbd.15
	for <grub-devel@gnu.org>; Wed, 08 May 2013 07:52:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:in-reply-to:references
	:x-mailer:mime-version:content-type;
	bh=XZYU2PVQPoAdCWlHyHwuPtEsnOde+L7GOmRWN37Jl5s=;
	b=olVX06mGWzNeTxcgc0s9v3gpvU9FRaoM4a79FM+WxXJKq7vYZK/edIDAlq7MYIQpgk
	y3JayGrlgbHJcwQP3k4QOPf8WVYohdraGQuoZMTosGS6bgsqLwQOTZ75t2QF50sixokl
	xYqgny+4I/juAv0RNmpSzxPzUkkUNidC1agsv3wZckCqb0v56MNmpiKc0vp1Z1hazFmB
	P5K9cXhTPpErrpgzMwJ2iAn1q1mR7D7ogCPLShmBibMCN4rCngTT1ruY+t0ejtiXRHbL
	51VKW/nP8t9WF7EDTPz64ej8Kb/FyYKZUeADF3Klyqz8URbnlCgUz2xnHvdjufvujb6w
	qjog==
X-Received: by 10.112.126.9 with SMTP id mu9mr3410831lbb.99.1368024770321;
	Wed, 08 May 2013 07:52:50 -0700 (PDT)
Received: from opensuse.site ([94.29.72.160])
	by mx.google.com with ESMTPSA id 4sm5271507lbi.16.2013.05.08.07.52.49
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Wed, 08 May 2013 07:52:49 -0700 (PDT)
Date: Wed, 8 May 2013 18:52:48 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: Documentation for (Re: Obtaining the MAC address of the boot
	NIC for a PXE boot)
Message-ID: <20130508185248.62840b3e@opensuse.site>
In-Reply-To: <518959CA.2010608@gmail.com>
References: <1367240132.58582.YahooMailNeo@web120204.mail.ne1.yahoo.com>
	<20130501185934.3f2b9c28@opensuse.site>
	<518578B3.5040003@gmail.com> <51857B76.6080001@gmail.com>
	<20130505091708.13b0a8c8@opensuse.site>
	<5188D187.3040302@gmail.com>
	<20130507215020.5771cd87@opensuse.site>
	<518959CA.2010608@gmail.com>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/StXfs3sPRB_gff0D_rvdiwR";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.217.170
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
X-List-Received-Date: Wed, 08 May 2013 14:53:00 -0000

--Sig_/StXfs3sPRB_gff0D_rvdiwR
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Tue, 07 May 2013 21:45:14 +0200
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

>=20
> > +@item net_default_interface
> > +The name of interface that was used to load grub.  Read-only.
> > +
>=20
> It's read-write. Also its value doesn't influence anything other than
> net_default_* variables.

Added clarification.

>=20
> >  @item net_default_server
> > -The default server.  Read-write, although setting this is only useful
> > +The default TFTP server.  Read-write, although setting this is only us=
eful
> >  before opening a network device.
>=20
> It's not restricted to tftp. You can do e.g. cat (http)/boot/grub/grub.cfg

OK, reverted and reference to Device syntax section

> Other than these 2 problems patch is ok to commit.
>=20

pushed with above changes.

--Sig_/StXfs3sPRB_gff0D_rvdiwR
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlGKZsAACgkQR6LMutpd94wjlgCg0x9In40uoTdNJMxkGU/4VbzD
7qcAnA0RWDIgq0Cbin4XhVj+R8OGzDbc
=ccYk
-----END PGP SIGNATURE-----

--Sig_/StXfs3sPRB_gff0D_rvdiwR--

