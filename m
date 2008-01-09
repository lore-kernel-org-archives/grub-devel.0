Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCbAX-0008TM-R5
	for mharc-grub-devel@gnu.org; Wed, 09 Jan 2008 08:40:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCbAW-0008Ph-Eb
	for grub-devel@gnu.org; Wed, 09 Jan 2008 08:40:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCbAT-0008IC-Mm
	for grub-devel@gnu.org; Wed, 09 Jan 2008 08:40:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCbAT-0008Hz-JF
	for grub-devel@gnu.org; Wed, 09 Jan 2008 08:40:29 -0500
Received: from smtp20.orange.fr ([80.12.242.26])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <braurede@free.fr>) id 1JCbAS-0000Tc-Kw
	for grub-devel@gnu.org; Wed, 09 Jan 2008 08:40:29 -0500
Received: from me-wanadoo.net (localhost [127.0.0.1])
	by mwinf2006.orange.fr (SMTP Server) with ESMTP id 529861C00089
	for <grub-devel@gnu.org>; Wed,  9 Jan 2008 14:40:22 +0100 (CET)
Received: from [192.168.0.21] (ABordeaux-158-1-43-20.w90-55.abo.wanadoo.fr
	[90.55.210.20])
	by mwinf2006.orange.fr (SMTP Server) with ESMTP id EE4121C0008E
	for <grub-devel@gnu.org>; Wed,  9 Jan 2008 14:40:21 +0100 (CET)
X-ME-UUID: 20080109134021975.EE4121C0008E@mwinf2006.orange.fr
From: Martin Braure de Calignon <braurede@free.fr>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080109114134.GB11819@thorin>
References: <20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
	<ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
	<ca0f59980801080511qa2de925x6844e84e7d1504d1@mail.gmail.com>
	<1199798453.7601.17.camel@localhost.localdomain>
	<20080108150140.GA470@thorin> <20080108152102.GA13078@thorin>
	<1199826360.6104.19.camel@peder.flower> <20080108215515.GA7346@thorin>
	<1199869237.6137.2.camel@peder.flower> <20080109114134.GB11819@thorin>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-RhI8p4+6W9VO5MKeokkn"
Date: Wed, 09 Jan 2008 14:40:20 +0100
Message-Id: <1199886020.6568.5.camel@localhost.localdomain>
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
X-List-Received-Date: Wed, 09 Jan 2008 13:40:32 -0000


--=-RhI8p4+6W9VO5MKeokkn
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


Le mercredi 09 janvier 2008 =C3=A0 12:41 +0100, Robert Millan a =C3=A9crit =
:
> On Wed, Jan 09, 2008 at 10:00:37AM +0100, Jan Nieuwenhuizen wrote:
> > Robert Millan writes:
> >=20
> > > >     grub-mkimage --output=3D/boot/grub/core.img --prefix=3D/boot/gr=
ub ext2 lvm pc gpt biosdisk _chain
> >=20
> > > What happens if you change grub-mkimage parameter order?  Put "lvm" a=
s the
> > > last one.
> >=20
> > Yes, that's it.  For the archives, this
> >=20
> >     grub-mkimage --output=3D/boot/grub/core.img ext2 pc gpt biosdisk lv=
m
> >=20
> > works for me.  Thanks!
>=20
> I reworked and cleaned up the patch a bit.  Please, can you test this one=
?


Pr=C3=A9paration du remplacement de grub-pc 1.95+20080107-1 (en
utilisant .../grub-pc_1.95+20080107-1_amd64.deb) ...
D=C3=A9paquetage de la mise =C3=A0 jour de grub-pc ...
Param=C3=A9trage de grub-pc (1.95+20080107-1) ...
Installation de la nouvelle version du fichier de
configuration /etc/grub.d/00_header ...
/usr/lib/grub/update-grub_lib: line 103: probe: command not found
Updating /boot/grub/grub.cfg ...
Found linux image: /boot/vmlinuz-2.6.23-1-amd64
Found initrd image: /boot/initrd.img-2.6.23-1-amd64
done

after dpkg-reocnfigure grub-pc

 dpkg-reconfigure grub-pc
/usr/lib/grub/update-grub_lib: line 103: probe: command not found
Updating /boot/grub/grub.cfg ...
Found linux image: /boot/vmlinuz-2.6.23-1-amd64
Found initrd image: /boot/initrd.img-2.6.23-1-amd64
done


seems that ${grub-probe} =3D probe ?

--=20
Martin Braure de Calignon

--=-RhI8p4+6W9VO5MKeokkn
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHhM7EcHEx8cor214RAuQAAJwLv/lV45okJrfuj+mEsRJAOb1K6gCg25aS
EfJ5GiP6PhKNgZlRaxxBsz8=
=aKUs
-----END PGP SIGNATURE-----

--=-RhI8p4+6W9VO5MKeokkn--




