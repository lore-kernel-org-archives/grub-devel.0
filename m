Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCfld-0006RR-EU
	for mharc-grub-devel@gnu.org; Wed, 09 Jan 2008 13:35:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCflb-0006P3-Eb
	for grub-devel@gnu.org; Wed, 09 Jan 2008 13:35:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCflZ-0006Lg-Nf
	for grub-devel@gnu.org; Wed, 09 Jan 2008 13:35:07 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCflZ-0006LB-Iv
	for grub-devel@gnu.org; Wed, 09 Jan 2008 13:35:05 -0500
Received: from smtp8-g19.free.fr ([212.27.42.65])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <braurede@free.fr>) id 1JCflZ-0004h0-BU
	for grub-devel@gnu.org; Wed, 09 Jan 2008 13:35:05 -0500
Received: from smtp8-g19.free.fr (localhost [127.0.0.1])
	by smtp8-g19.free.fr (Postfix) with ESMTP id 21F0017F5FB
	for <grub-devel@gnu.org>; Wed,  9 Jan 2008 19:35:04 +0100 (CET)
Received: from [192.168.1.2] (error3.dyndns.org [82.236.47.90])
	by smtp8-g19.free.fr (Postfix) with ESMTP id C2A7017F60F
	for <grub-devel@gnu.org>; Wed,  9 Jan 2008 19:35:03 +0100 (CET)
From: Martin Braure de Calignon <braurede@free.fr>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080109153648.GA8510@thorin>
References: <20080108150140.GA470@thorin> <20080108152102.GA13078@thorin>
	<1199826360.6104.19.camel@peder.flower> <20080108215515.GA7346@thorin>
	<1199869237.6137.2.camel@peder.flower> <20080109114134.GB11819@thorin>
	<1199886020.6568.5.camel@localhost.localdomain>
	<1199886620.6568.8.camel@localhost.localdomain>
	<20080109143446.GD2684@thorin>
	<1199890518.16753.8.camel@localhost.localdomain>
	<20080109153648.GA8510@thorin>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-c/scZjz32gYL6KzROnx/"
Date: Wed, 09 Jan 2008 17:27:37 +0100
Message-Id: <1199896057.16753.23.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.2 
X-detected-kernel: by monty-python.gnu.org: Error: This connection is not (no
	longer?) in the cache.
Subject: Re: [PATCH] force load of lvm and raid before entering normal mode
	(Re: LVM on debian)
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
X-List-Received-Date: Wed, 09 Jan 2008 18:35:07 -0000


--=-c/scZjz32gYL6KzROnx/
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


Le mercredi 09 janvier 2008 =C3=A0 16:36 +0100, Robert Millan a =C3=A9crit =
:

> There should be one.  Can you find out why 00_header is not echoing it?

because font_path is never called ?

with font_path under update-grub_lib in 00headers it works

--=20
Martin Braure de Calignon

--=-c/scZjz32gYL6KzROnx/
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHhPX5cHEx8cor214RAoIIAKDztrgtz9KUoi8VHdKpSFh2B4dQBACg0Qx0
tWGsflBzhW0jDo74JcUm4FA=
=PQ/W
-----END PGP SIGNATURE-----

--=-c/scZjz32gYL6KzROnx/--



