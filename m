Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LRrol-0003Dx-Bp
	for mharc-grub-devel@gnu.org; Tue, 27 Jan 2009 12:33:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LRrod-0003Ci-SQ
	for grub-devel@gnu.org; Tue, 27 Jan 2009 12:33:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LRroa-0003Bv-Lx
	for grub-devel@gnu.org; Tue, 27 Jan 2009 12:33:33 -0500
Received: from [199.232.76.173] (port=48712 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LRroZ-0003Bm-EA
	for grub-devel@gnu.org; Tue, 27 Jan 2009 12:33:31 -0500
Received: from mail-ew0-f20.google.com ([209.85.219.20]:36136)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1LRroY-00010d-U4
	for grub-devel@gnu.org; Tue, 27 Jan 2009 12:33:31 -0500
Received: by ewy13 with SMTP id 13so2150477ewy.18
	for <grub-devel@gnu.org>; Tue, 27 Jan 2009 09:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=2nWo0+K6bzLcKEMiqcOVZ8GcWZpOW9oHkEnSz9IINjg=;
	b=dL1UhBq21BsfgYfOxcLKGSQIlR0uGtyX7S3B2UDWtd0E2mefFDPMxNKTLox+RBuw/A
	Df79ls41aky4N4zexHGK33mh49HzijAPEewFCsiKtggD5sFFz9QgYXwazQDy+rloDqp8
	On49upQpxf9gwRj9KRq5yfidiuzHSM/yBoSLk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=APXl8iX3yPEX/IOB9IuoxI6RVjORNjd+EMWjLsDQP9x9K5CFE+YJIKKR5boJgtu+Ya
	RTDGG8QX+U93wbnnHAouzO96rdBqZ0m2Sp/P6867mS3WPMGe/QKnUMEuSwTTNYk6ZOTo
	wmANaLaKxKe8zzKSszweRWIsQ+U/fq1pvX9X4=
Received: by 10.86.4.2 with SMTP id 2mr46598fgd.34.1233077609400;
	Tue, 27 Jan 2009 09:33:29 -0800 (PST)
Received: from ?192.168.1.102? (213.37.137.93.dyn.user.ono.com [213.37.137.93])
	by mx.google.com with ESMTPS id l12sm3507016fgb.48.2009.01.27.09.33.28
	(version=SSLv3 cipher=RC4-MD5); Tue, 27 Jan 2009 09:33:28 -0800 (PST)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <497F3B98.6060504@nic.fi>
References: <20090125231241.GA27873@thorin> <497E1596.7040802@t-online.de>
	<1233008230.24663.8.camel@localhost>  <497F3B98.6060504@nic.fi>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-yem9YvooMskWduXezgWR"
Date: Tue, 27 Jan 2009 18:33:47 +0100
Message-Id: <1233077628.2937.7.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.2 
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] remove target_os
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
X-List-Received-Date: Tue, 27 Jan 2009 17:33:36 -0000


--=-yem9YvooMskWduXezgWR
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

El mar, 27-01-2009 a las 18:51 +0200, Vesa J=C3=A4=C3=A4skel=C3=A4inen escr=
ibi=C3=B3:
> Javier Mart=C3=ADn wrote:
> > A, say, AMD64 Linux cross compiler hosted on x86 Cygwin would have
> > $build=3Di686-pc-cygwin and $host=3Damd64-linux-gnu. Thus, no conflict =
ought
> > to arise even with cross compilation enabled.
> >=20
> > AFAIK, the full power of $build+$host+$target only matters when buildin=
g
> > _compilers_ (and binutils, etc.), because you might want to use an
> > AMD64/Linux machine to build a compiler that will run on PPC/Darwin but
> > produce executables for a x86/Cygwin machine
>=20
> Now lets move this idea to GRUB 2:
>=20
> There is a build server is running on PPC/Linux and it wants to build
> all architectures supported by GRUB 2 (provide proper boot code for all
> arch and tools) and then makes software bundles (rpm,deb, or so) for all
> architectures.
>=20
> In example if all shell tools are to be ran on x86-64/Linux and then
> boot code needs to be compatible with x86-32 as there is PC-BIOS present
> on target system.

So you propose --target to be reused like this (a PS3 building GRUB2 for
an amd64 BIOS PC with Linux) :
./configure --build=3Dppc64-linux --host=3Dx86_64-linux-gnu --target=3Di686=
-pc
              ^--compiling system ^--tools system         ^--boot arch

I think we already have a better-geared switch for that (--with-platform
it is?), which is currently used to distinguish between BIOS and EFI
boot code on both x86 and x86-64.

>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

--=-yem9YvooMskWduXezgWR
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
 digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAABAgAGBQJJf0V3AAoJEKSl+Fbdeo72FogP/3r8qrIfHEEiwwHEhpOaWQbt
W0yk+TfApZqh1QY0Ajv1xg0Rlg7foJFmVFz6U2F2STjficS1mzxhUaOlwtLmFbab
TxWHCJD+ukMPx2w3ZHuBCI6ypVWAxGeBVvb/UKSJOpJFo0/STyG8M3gxA5+hFd2k
6xltOdiR95EbakFqZtWgkAkNjQDvvGfbVaDr9gQ+d7Hfxnwuwj/uxyXUgCnJ4WH+
Wh17pGPbo+hGXX7SldxczusmutcYGhUquI07ug9voZ8qzMcOry33LaeY4XV3LNbL
KsGDzpY3h2LKmQfD7KmGVpn2z7P1wfpqblKq/naIxQLW2zlp4ZZ5T7AplwqqPTW2
xkO3G89mxEAEwQwC+rfPZuP+Y5CyO7EOMfg3lE5Tp2WDUFEZhu2L6oV3kL2vYewT
x5GaS3O7yU6KwvYVo1PfF0oJMnILrx825GIjah48dtrCJfRykyBNrO0GjdYN8iAS
m0znaArqrtVPi+VkshXju3xkdaQVvr061j/XJ7/YpbU1YI8N8w9z9n+UnCFS8UFI
EVCEqpkPYxuPMZ7snCNrZ/0XYyHJbKKQ0tTvq/8od+UksBqCGRTQp1Q3vnP81Odh
aDuq0Vt7Bjgyx25IfPtZNtRr+2rG0HurfLSaPdQ2y5SswuM4y3aEM1IzkwpHee5f
T9JQsKrjm3qTriRvEl2x
=qNav
-----END PGP SIGNATURE-----

--=-yem9YvooMskWduXezgWR--



