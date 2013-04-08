Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UP22k-0002iw-2p
	for mharc-grub-devel@gnu.org; Sun, 07 Apr 2013 22:42:50 -0400
Received: from eggs.gnu.org ([208.118.235.92]:41513)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UP22d-0002ip-2G
	for grub-devel@gnu.org; Sun, 07 Apr 2013 22:42:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UP22W-00056a-La
	for grub-devel@gnu.org; Sun, 07 Apr 2013 22:42:42 -0400
Received: from mail-la0-x22a.google.com ([2a00:1450:4010:c03::22a]:39198)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UP22W-00056M-Dx
	for grub-devel@gnu.org; Sun, 07 Apr 2013 22:42:36 -0400
Received: by mail-la0-f42.google.com with SMTP id fe20so4962457lab.15
	for <grub-devel@gnu.org>; Sun, 07 Apr 2013 19:42:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:in-reply-to:references
	:x-mailer:mime-version:content-type;
	bh=FCDNDJIdvy9g6aov0DlY5ASR9cHa5ljjUcd+1l9XIU0=;
	b=jmnjUg61Qt8g3ir+DA+Ss6XTw3FXhaL9YSq8xtArUc3FaNZrhggXgQpb+B0yzJ9Y2Q
	DMHYlF7vb/3AdjIuMUFSqsP2wzWWFNY9Lvq5O6rMAal42l0sVauWuth00NQWJVdeCNCA
	2S1aLakyK3cNi/Ycsd3TYazVJOvAPbzWp9B7ENnzpv1HDV9rFQYUhp0hxlyRbSKctfJ1
	4lv80M30WPx2RqolVAs2TGyiIY/uw6DOyAjgqFtVOYumsq9g8VZeEWfzgUQFgnKKUHvS
	9xLF+GTS0QPFqtMi7G4qBWXLaTdQiQ0+4UFndXz9sGS0089fzIYN/nQsMNkA6vOQzUsW
	Wfpg==
X-Received: by 10.112.4.10 with SMTP id g10mr10632727lbg.41.1365388954601;
	Sun, 07 Apr 2013 19:42:34 -0700 (PDT)
Received: from opensuse.site ([94.29.72.160])
	by mx.google.com with ESMTPS id pk1sm10231608lab.0.2013.04.07.19.42.33
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sun, 07 Apr 2013 19:42:33 -0700 (PDT)
Date: Mon, 8 Apr 2013 06:42:32 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] fix entry editor screen screen layout corruption in trunk
Message-ID: <20130408064232.6f538a2f@opensuse.site>
In-Reply-To: <20130407225029.79b6795e@opensuse.site>
References: <20130217191559.1de3c574@opensuse.site>
	<515C2D17.2040800@gmail.com>
	<20130407162652.72df7a1f@opensuse.site> <51619575.50309@gmail.com>
	<20130407225029.79b6795e@opensuse.site>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/wm5BR4wWTbIT70n=tZ2mhX+";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22a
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
X-List-Received-Date: Mon, 08 Apr 2013 02:42:49 -0000

--Sig_/wm5BR4wWTbIT70n=tZ2mhX+
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Sun, 7 Apr 2013 22:50:29 +0400
Andrey Borzenkov <arvidjaar@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> =D0=92 Sun, 07 Apr 2013 17:49:09 +0200
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
> > On 07.04.2013 14:26, Andrey Borzenkov wrote:
> >=20
> > > =D0=92 Wed, 03 Apr 2013 15:22:31 +0200
> > > Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=
=D0=B8=D1=88=D0=B5=D1=82:
> > >=20
> > >> On 17.02.2013 16:15, Andrey Borzenkov wrote:
> > >>
> > >>> See screenshot for what I get using current trunk.
> > >>>
> > >>> I do not pretend to fully understand all this code so review is
> > >>> appreciated. So far it does fix both gfxterm and console cases for =
me.
> > >>
> > >> I've fixed the same problem by much smaller logic change
> > >>
> > >=20
> > > Unfortunately now gfxterm case it completely broken. IIRC with my pat=
ch
> > > it worked right in both cases ...
> > >=20
> >=20
> > Thank you for reporting this. Fixed.
> >=20
> >=20
>=20
> Not quite. Better, but ...
>=20

Mail was rejected due to size so here link to screenshot:

http://susepaste.org/49485899=20

--Sig_/wm5BR4wWTbIT70n=tZ2mhX+
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlFiLpgACgkQR6LMutpd94zWAgCfXoLev5SclWkvFuCbD233LpXq
vzEAnjD20VgEfAP3fg1Tfjz3b66O1JFD
=KWxg
-----END PGP SIGNATURE-----

--Sig_/wm5BR4wWTbIT70n=tZ2mhX+--

