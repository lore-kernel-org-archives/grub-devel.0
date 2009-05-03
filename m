Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0lFE-0006He-3u
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 19:37:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0lFC-0006HV-23
	for grub-devel@gnu.org; Sun, 03 May 2009 19:37:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0lF7-0006FH-BB
	for grub-devel@gnu.org; Sun, 03 May 2009 19:37:13 -0400
Received: from [199.232.76.173] (port=44086 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0lF7-0006F4-7s
	for grub-devel@gnu.org; Sun, 03 May 2009 19:37:09 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:40327)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1M0lF6-00021S-Oc
	for grub-devel@gnu.org; Sun, 03 May 2009 19:37:09 -0400
Received: by ewy6 with SMTP id 6so3656735ewy.42
	for <grub-devel@gnu.org>; Sun, 03 May 2009 16:37:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=B3JR16oNWltVHF57TDJu+AFFMRbA5DTT8qohZIk98+g=;
	b=nbGwpVj3sBXEJeL3DNgnptdEStiADTs1VPOrQ9LsV3aW7G6A8Sitt5GN4gFJR1VfF2
	9QsRWnBw5r3TFwY+kWax8ybSuDGgaNTALgI2QQcfIhdxNAUeIwA+bwDNA4zVv9ah2Cry
	Wfl6G+G+0Feb9dd+3csk2zzXF2aEzsZVS6M/0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=QtCUWgcz9RET+S8JhZoA5qzlGNusCbM6aSAgGe1felIWhQ/grwEvvhMW9DPJQlg2D1
	CTTgvW4feCnOnGgM3yJcYqJ4gQYlLjG6lJcTxzuM3m8IOVTSgcPrm9K6ANwbJGFDE3FQ
	vgv1TflNEWOjhhbXsLjuWnFBItE8y0yB8AHj4=
Received: by 10.210.116.14 with SMTP id o14mr1759467ebc.33.1241393827719;
	Sun, 03 May 2009 16:37:07 -0700 (PDT)
Received: from ?192.168.1.104? (213.37.226.100.dyn.user.ono.com
	[213.37.226.100])
	by mx.google.com with ESMTPS id 28sm7218548eye.36.2009.05.03.16.37.05
	(version=SSLv3 cipher=RC4-MD5); Sun, 03 May 2009 16:37:06 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1241384352.2442.133.camel@ct>
References: <49E3E0FB.1070907@verizon.net> <49E5A102.40701@verizon.net>
	<49E5A394.8050108@gmail.com> <49E5A91C.3000109@verizon.net>
	<49E5AA2F.1060305@gmail.com> <1240003243.6449.7.camel@localhost>
	<49E90CCD.90207@verizon.net>
	<d7ead6de0904171646w5e8f7f0dia8cf80ab1158157b@mail.gmail.com>
	<49E91862.9090103@verizon.net>
	<1240021094.19677.29.camel@accesodirecto.casa>
	<d7ead6de0904171936s12bf8b65h2e8dec77513eee2e@mail.gmail.com>
	<1241308934.4290.79.camel@accesodirecto.casa>
	<1241384352.2442.133.camel@ct>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-QMIfTeEj5QDmzjRqp0mT"
Date: Mon, 04 May 2009 01:37:12 +0200
Message-Id: <1241393832.6586.35.camel@accesodirecto.casa>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: status grub2 port of grub-legasy map command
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
X-List-Received-Date: Sun, 03 May 2009 23:37:14 -0000


--=-QMIfTeEj5QDmzjRqp0mT
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

El dom, 03-05-2009 a las 16:59 -0400, Pavel Roskin escribi=C3=B3:
> On Sun, 2009-05-03 at 02:02 +0200, Javier Mart=C3=ADn wrote:
> > I am glad to inform that, with the new version of the mmap patch,
> > drivemap now boots all my hd1 installs of:
> > - Windows XP (Pro x64)
> > - ReactOS
> > - FreeDOS
>=20
> I confirm that 32-bit Windows XP is working too.
>=20
> > I would suggest, however, that the return type of
> > grub_mmap_malign_and_register be changed to void* from char*, just like
> > the return type from malloc, because it's the meaningful data type to
> > indicate a pointer to generic memory _and_ it automatically casts to an=
y
> > pointer type the caller uses (which is the reason it's used in malloc).
>=20
> Done.
>=20
> A few comments regarding the code.
>=20
> The patch adds many trailing spaces.  I suggest that you run GNU indent
> on drivemap.c.  It will take care of most of the trailing spaces.
> Comments will still need to be fixed.
>=20
> Assembler files use different formatting in GRUB.  Also, it's better to
> use meaningful names for the labels.  Label 4 is unused.
Where can I find those assembly formatting conventions? From what I see
in your version of the patch, the gist is that asm instructions start at
the 8th column (not after a \t). This carries an unpleasant
FORTRAN-esque smell that I would rather avoid.

>=20
> Some comments are excessive or unnecessary.  "These functions defined in
> this file may be called from C" - irrelevant, we have no such functions.
> Complaints that the processor is not in 64-bit mode are also useless.  I
> don't understand what "bundle" means in the comments.
Sorry, I copied the initial comment from another .S file in GRUB2 as a
kind-of-boilerplate. In this context, "bundle" means the whole "int13
handler" package that is deployed to the reserved memory address,
consisting of the old IVT pointer, the actual int13h handler code and
the entry map.

>=20
> Why do we have duplication between grub_drivemap_int13_mapstart and
> grub_drivemap_int13_size?
It was initially added so that install_int13_handler would make no
assumptions about the structure of the bundle it was copying. However,
given that it already assumes that the map space is the last thing in
the bundle, your change is fine.

>=20
> What is "(void) mod;"?  It doesn't prevent any warnings for me.
Once again, boilerplate code copied from hello.c long ago. I suspect
this stopped being required when the command framework was revamped.

>=20
> grub_symbol_t is already used in kern/dl.c with a different meaning.
> Why not just use void?
The reason to avoid using a plain "void" is that it might be a slightly
confusing sight, so a future coder might have an idea-of-the-moment and
change it to a "meaningful type" like void*. The presence of an explicit
type with a big comment is supposed to at least make people think twice
before changing it.

>=20
> Please use "void" in the argument list if the function takes no
> arguments, as in uninstall_int13_handler().
>=20
> "two arguments required" may be misleading.  In some cases, only one
> argument is required, such as "-l".  Let's make drivemap without
> arguments show the map.
Good idea.

>=20
> Improved patch is attached.
Thanks. I will read it thoroughly tomorrow when I'm back from uni. I
think that drivemap.h could be scrapped, its contents incorporated into
drivemap.c so as to reduce clutter and bitrot potential, and would
reduce the impact of the declaration of grub_symbol_t even more.

--=20
-- Lazy, Oblivious, Recurrent Disaster -- Habbit

--=-QMIfTeEj5QDmzjRqp0mT
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Esto es una parte de mensaje firmado digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAABAgAGBQJJ/iqfAAoJEKSl+Fbdeo72f0AP/2B9FdxD+dyjJ2uYvUZGUrIP
r+t4RGoC9HSlhH6oFGdQJGK2wtcf36v0OxtrIgr/xWgD/P5RlJchKPx3O+N2NLLn
1ZdLNk2knuX5qowUuNUhzVHEk9XKpqx1/C6NNLTqxY+MM8s9TdRiJwPkzA6U0wt0
uwry6+VhS6mSADCtqmTrywIuPd4Yrjo3U+Y7E+o6DkDP0fY9u9Keep3WF5cjZfIn
CUQNc/yOWytV4HpvVqhRMn6hzu97u/EzTSnLKXrpmYuDXTeCCpMhQ+ocMITzpu/e
WnNPC0QDF7FAbZi7t0BVg6qlgTE292rzPExV3X6k1uY+iFDRZ1e831Gv0qCsgEDF
DR+tYvQziLy+uPPH0MZGz2dULJQgHbDMU2z/JX7cqf1lUT5nLbKBo1o+OnWPceAv
dgX+0Lq4krp/gejXdrl3KK4q3cgUoq8DLBuAxJRv1t4kuYuO5byWYCQao0FZCfxF
JP9yhthFRom3Xgyxq5JPV+jCdyWv/6We0FOMV5CLZDARBlm1liPxNqQCxT6C2Q0S
ltIHE0ErSwECnVYFGCV6EFfikOGoNumK+JYEW7R2B3J5GHJyNoWeNZEty3PMeHYg
4hloSWOeCK3Tm76AtQyiSO3ihjSs4ZFLJbULucgaCDbSs5ag+rbujb32HkI9pfPr
obGqdVlCVoMkw1JilPLj
=FaV3
-----END PGP SIGNATURE-----

--=-QMIfTeEj5QDmzjRqp0mT--



