Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WO4qL-0005ML-QQ
	for mharc-grub-devel@gnu.org; Thu, 13 Mar 2014 08:34:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43024)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WO4qB-00058M-5z
	for grub-devel@gnu.org; Thu, 13 Mar 2014 08:34:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WO4q2-0006m6-Lx
	for grub-devel@gnu.org; Thu, 13 Mar 2014 08:34:27 -0400
Received: from mail-lb0-x22b.google.com ([2a00:1450:4010:c04::22b]:38949)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WO4q2-0006la-An
	for grub-devel@gnu.org; Thu, 13 Mar 2014 08:34:18 -0400
Received: by mail-lb0-f171.google.com with SMTP id w7so629991lbi.2
	for <grub-devel@gnu.org>; Thu, 13 Mar 2014 05:34:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=Rq3PQ+sza3sf5/+bRz6SrmvGljQL2Yr4jg5SCaaS64s=;
	b=mwpYxplLg36zHgJMmB90cAdOXC1kzb7VDF14gC0czRWuyo5wJRRlDKNTn2Ra7gtIP/
	rOZ3x0pNsXCXOYWKqywZaFKjwfbKrxMKki2y60sGX1UseqPBMPJahy7NS0F9VzFlmgMM
	a15JpTW7DjYZXX8ScuqfZx0PIoy2NEcIGG84qeU3MZ81/3SS7/mrmUkqTzucsNdqe/qJ
	kpZ5w9kXV0TAAxhff4LSbL9ZdfLUMuFTEO+TUzRtQFjcR3KoJ+0HdiP3/rGYhpzkUAHl
	L6oU+rS23WdAugbgKvecmfRoHRPoItY/vxBJNyaqb1pw9vwloq0Kc6aG1RmODud33N1z
	Nczw==
X-Received: by 10.152.23.39 with SMTP id j7mr1080152laf.35.1394714057119;
	Thu, 13 Mar 2014 05:34:17 -0700 (PDT)
Received: from opensuse.site (ppp37-190-15-130.pppoe.spdop.ru. [37.190.15.130])
	by mx.google.com with ESMTPSA id z10sm2250017lbu.1.2014.03.13.05.34.15
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Thu, 13 Mar 2014 05:34:15 -0700 (PDT)
Date: Thu, 13 Mar 2014 16:34:14 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: pxe-nfs-loop-iso syntax in grub.cfg
Message-ID: <20140313163414.07a14e23@opensuse.site>
In-Reply-To: <5321A453.6030702@gmail.com>
References: <CAPSTsksOYYX2xZkAL1hV=D60wcyHYbjQxL07oRh6zjoZfEqfGg@mail.gmail.com>
	<20140313095706.3ee79700@opensuse.site>
	<5321A453.6030702@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/_fbfzyF=_4190LusHZXDQqz";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22b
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
X-List-Received-Date: Thu, 13 Mar 2014 12:34:35 -0000

--Sig_/_fbfzyF=_4190LusHZXDQqz
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Thu, 13 Mar 2014 21:58:03 +0930
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> On 13.03.2014 15:27, Andrey Borzenkov wrote:
> > If I'm not mistaken, ls currently supports only disk devices.
> tftp (protocol) simply doesn't provide any way to list files.
>=20

Yes, but I mean ls without arguments that lists devices.

--Sig_/_fbfzyF=_4190LusHZXDQqz
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iEYEARECAAYFAlMhpcYACgkQR6LMutpd94wIlwCfZd2DVLazwuNQPGVgVwQcsTq/
52IAnjM9crar3crOSi5h8xDnCbBEFZdf
=JB1E
-----END PGP SIGNATURE-----

--Sig_/_fbfzyF=_4190LusHZXDQqz--

