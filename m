Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJA13-00088o-4a
	for mharc-grub-devel@gnu.org; Wed, 16 Jul 2008 12:38:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJA10-00087I-Ca
	for grub-devel@gnu.org; Wed, 16 Jul 2008 12:38:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJA0y-00086S-GG
	for grub-devel@gnu.org; Wed, 16 Jul 2008 12:38:05 -0400
Received: from [199.232.76.173] (port=33889 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJA0y-00086N-AL
	for grub-devel@gnu.org; Wed, 16 Jul 2008 12:38:04 -0400
Received: from fk-out-0910.google.com ([209.85.128.186]:51014)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KJA0x-0006Nw-VE
	for grub-devel@gnu.org; Wed, 16 Jul 2008 12:38:04 -0400
Received: by fk-out-0910.google.com with SMTP id 18so3249311fkq.10
	for <grub-devel@gnu.org>; Wed, 16 Jul 2008 09:38:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=qRh8ezui21EnjrBI2OKtFhvdIkHHzIqgdxoVb+0gVi4=;
	b=vHcE1QsrVacF13KHFS+i2ymEO6CHmOvD0UCTtjONa11xWoimCEviY6+VepJn7DwRAO
	Ez6ej5PtDr34lBHq2HL+vaGREW7LF+MjeIvvEs98QW/hGDGTsNP2t/KS7R39vXu1NkuS
	80aiWjY05gNl0f7K/0wMn83LqbC9NpIif6fms=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=RUL/9PDBZCkK77CXER6Xj4Y2klj+rk0CDC2lKi8ggzbGzSfxH9MwrhS7T6Srtf+CuZ
	7f9qfgNxvQawCWqwtqjp+5vXqSnoTXN3OsuRDi4ajXY6r8YVAsXaqoKY2DEqZRdtJK+6
	b7o+49UCDQvMt5fWTCQBa++o3XUXndz8SJoUw=
Received: by 10.187.185.8 with SMTP id m8mr123834fap.93.1216226282368;
	Wed, 16 Jul 2008 09:38:02 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id 32sm1969399hui.33.2008.07.16.09.38.00
	(version=SSLv3 cipher=RC4-MD5); Wed, 16 Jul 2008 09:38:00 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <C1915CE4533B47129A352F88C937B29F@fz>
References: <20080702142245.GA21064@thorin>
	<1215027160.9353.125.camel@localhost> <20080703140211.GA19341@thorin>
	<1215104875.8123.23.camel@localhost> <20080704000829.GE4074@thorin>
	<1215135163.26019.44.camel@localhost> <20080704142125.GC2663@thorin>
	<1215182702.26019.130.camel@localhost> <20080704185723.GB32625@thorin>
	<1215204095.26019.142.camel@localhost> <20080705120757.GA1647@thorin>
	<1215282973.26019.183.camel@localhost>
	<1216220945.13612.13.camel@localhost>
	<C1915CE4533B47129A352F88C937B29F@fz>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-lhZg3Qz9Kq5vcdvii84F"
Date: Wed, 16 Jul 2008 18:38:09 +0200
Message-Id: <1216226289.13612.38.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub-probe detects ext4 wronly as ext2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 16 Jul 2008 16:38:06 -0000


--=-lhZg3Qz9Kq5vcdvii84F
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El mi=C3=A9, 16-07-2008 a las 17:27 +0200, Felix Zielcke escribi=C3=B3:
> From: "JavierMart=C3=ADn" <lordhabbit@gmail.com>
> Sent: Wednesday, July 16, 2008 5:09 PM
> To: "The development of GRUB 2" <grub-devel@gnu.org>
> Subject: Re: grub-probe detects ext4 wronly as ext2
>=20
> > I see the ext4 patch was checked in recently. Can the "forbid-incompat"
> > patch with the new, specific error messages be committed too then? I'm
> > submitting an updated version (i.e. against the current HEAD) because
> > new lines were added.
> >
> > PS: does the ext4 patch add support for META_BG? it should be added to
> > the list of supported incompat features then.
>=20
> I don't know what this META_BG is but even the ext2 kernel driver support=
s=20
> it [0]
Er... of course, the Linux extN implementation is the de-facto reference
implementation. Some incompat features are only used in newer versions
like ext3 and ext4, while others are added to ext2 too. I was talking
about the GRUB extN driver, which recently got patched by Bean.
> Maybe the list of flags have a bit changed so I'm so nice and give you ev=
en=20
> a git link to the current ext4.h in Linus' official git tree [1]
> You'll probably mean FLEX_BG :)
All those flags make my head spin so fast I'll create a dark hole
through gravitomagnetic effects. I no longer know what the hell does
each one do T_T
>=20
> I didn't take a deep look at the changes between the first patch from Bea=
n=20
> and the last one which he commited.
> But for me it's now working fine with whole / on ext4 made with the final=
=20
> e2fsprogs 1.41 in Debian unstable,
> with flex_bg,extents and uninit_bg from the INCOMPAT list, so flex_bg and=
=20
> uninit_bg should be added to your list which are ignored/supported
Uninit_bg is signaled (iIrc) in the superblock by a ROCOMPAT flag,
GDT_CSUM, and then in the block groups by whatever-it-is (head spinning
even faster).
>=20
> Maybe it's just luck for me that it works now with uninit_bg and flex_bg,=
=20
> the best would be if other people would test it
AFAIK, uninit_bg should work if the (readonly) GRUB reader respects the
spec and skips "invalid" block groups/inodes/whatever (those that
haven't been initialized). As I don't know what the f*** do META_BG and
FLEX_BG do, I can't tell you whether they truly work or it's just a
matter of luck: it's Bean who can tell us whether or not he implemented
support for them - I only added the "extents" flag to the supported list
on my patch, but including more is a matter of seconds.


--=-lhZg3Qz9Kq5vcdvii84F
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASH4j8aSl+Fbdeo72AQK9lQ/+Lj+Wfg/WZLF2n860iLm33IuUe8Alp8y4
aGsalmrBB3R6YHaWdMGT2rw+KLfYu1j17EWH3C7/py1rgcf+mlpx+JFsEPSFFztf
Bw/i7lvLhvTXpgz7KlqJWEXPo4G+45UYJoVx3VLAV2G/SXg1850tzTiDzpXTyc9E
2+NxycD2vA0L8c2s6JyOcPjLuietvy69kpCLysvPpZdbceTX666hn6dKgTA1Z40e
09Enera8cz8RgtwbP/d0QNJz6biEaRVu+/gFQCzR6d6CfSz3lWTOhUh6miF1Gq3K
8fwET0tdzNm4VAPhtBZvJXsJT2my+xo4jXB2CRNUPjdOzi83/Rk7mKySgLF41Qx1
ZT/5UG/io1tqi1z1j8syoVt9ktv+pcAuxvGTcm6JsYRGQjfrs3Zg1Juhn3wRiXmJ
yhEeHqGujI+whuJEgBug8lC4NUfQsllTTKsI1IShfeNTqK5esiDFR8RxexK2nztR
o4fVaNqJMbFnbYU+vPdj1Hc0ZGNM4/ckboMKvhZyAFuo4rpPiXp1iV5eJIJbFMtf
UzqZ+BgB7CCqBNYcYhsy7pxWltbY76HjKrlwcFqBBXxdp4rDIUY6ytJHfm6LQNsZ
BpPf3n5q6zN9g/8Cevu5x5NHKa9MarNtsP5chw2HQ9P1VIHiDW/px6n0yC0bM1WY
pw8Hms0dINE=
=reyR
-----END PGP SIGNATURE-----

--=-lhZg3Qz9Kq5vcdvii84F--



