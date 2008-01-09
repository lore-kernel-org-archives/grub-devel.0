Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCbK7-0006qn-2K
	for mharc-grub-devel@gnu.org; Wed, 09 Jan 2008 08:50:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCbK4-0006lA-Nn
	for grub-devel@gnu.org; Wed, 09 Jan 2008 08:50:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCbK3-0006hg-2m
	for grub-devel@gnu.org; Wed, 09 Jan 2008 08:50:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCbK2-0006hP-V9
	for grub-devel@gnu.org; Wed, 09 Jan 2008 08:50:22 -0500
Received: from smtp20.orange.fr ([80.12.242.26])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <braurede@free.fr>) id 1JCbK2-0003FO-RI
	for grub-devel@gnu.org; Wed, 09 Jan 2008 08:50:23 -0500
Received: from me-wanadoo.net (localhost [127.0.0.1])
	by mwinf2006.orange.fr (SMTP Server) with ESMTP id 68DEF1C000AA
	for <grub-devel@gnu.org>; Wed,  9 Jan 2008 14:50:21 +0100 (CET)
Received: from [192.168.0.21] (ABordeaux-158-1-43-20.w90-55.abo.wanadoo.fr
	[90.55.210.20])
	by mwinf2006.orange.fr (SMTP Server) with ESMTP id 2414C1C000A6
	for <grub-devel@gnu.org>; Wed,  9 Jan 2008 14:50:21 +0100 (CET)
X-ME-UUID: 20080109135021148.2414C1C000A6@mwinf2006.orange.fr
From: Martin Braure de Calignon <braurede@free.fr>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1199886020.6568.5.camel@localhost.localdomain>
References: <20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
	<ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
	<ca0f59980801080511qa2de925x6844e84e7d1504d1@mail.gmail.com>
	<1199798453.7601.17.camel@localhost.localdomain>
	<20080108150140.GA470@thorin> <20080108152102.GA13078@thorin>
	<1199826360.6104.19.camel@peder.flower> <20080108215515.GA7346@thorin>
	<1199869237.6137.2.camel@peder.flower> <20080109114134.GB11819@thorin>
	<1199886020.6568.5.camel@localhost.localdomain>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-wT5mFvLFgmjKg8duy6Ol"
Date: Wed, 09 Jan 2008 14:50:20 +0100
Message-Id: <1199886620.6568.8.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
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
X-List-Received-Date: Wed, 09 Jan 2008 13:50:25 -0000


--=-wT5mFvLFgmjKg8duy6Ol
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


Le mercredi 09 janvier 2008 =C3=A0 14:40 +0100, Martin Braure de Calignon a
=C3=A9crit :

> /usr/lib/grub/update-grub_lib: line 103: probe: command not found
> Updating /boot/grub/grub.cfg ...
> Found linux image: /boot/vmlinuz-2.6.23-1-amd64
> Found initrd image: /boot/initrd.img-2.6.23-1-amd64
> done

GRUB_PRELOAD_MODULES=3D"`${GRUB_PRELOAD_MODULES} ${grub-probe} -t abstrac


on this line change ${grub-probe} ${grub_probe}

now I reboot to see if it works
--=20
Martin Braure de Calignon

--=-wT5mFvLFgmjKg8duy6Ol
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHhNEbcHEx8cor214RAjR1AJ9S03wBA9NjrO/V2VtLcw2nDPeZSACg46XO
f8bpr1N570LKAMEfOGuYKuk=
=Lgw0
-----END PGP SIGNATURE-----

--=-wT5mFvLFgmjKg8duy6Ol--




