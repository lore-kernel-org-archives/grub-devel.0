Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JC0V8-00049X-1u
	for mharc-grub-devel@gnu.org; Mon, 07 Jan 2008 17:31:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JC0V6-000475-Gt
	for grub-devel@gnu.org; Mon, 07 Jan 2008 17:31:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JC0V6-00045u-2G
	for grub-devel@gnu.org; Mon, 07 Jan 2008 17:31:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JC0V5-00045i-Ne
	for grub-devel@gnu.org; Mon, 07 Jan 2008 17:31:19 -0500
Received: from smtp8-g19.free.fr ([212.27.42.65])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <braurede@free.fr>) id 1JC0V5-0007or-6s
	for grub-devel@gnu.org; Mon, 07 Jan 2008 17:31:19 -0500
Received: from smtp8-g19.free.fr (localhost [127.0.0.1])
	by smtp8-g19.free.fr (Postfix) with ESMTP id BD37F17F51E
	for <grub-devel@gnu.org>; Mon,  7 Jan 2008 23:31:18 +0100 (CET)
Received: from [192.168.1.2] (error3.dyndns.org [82.236.47.90])
	by smtp8-g19.free.fr (Postfix) with ESMTP id 75C4A17F537
	for <grub-devel@gnu.org>; Mon,  7 Jan 2008 23:31:18 +0100 (CET)
From: Martin Braure de Calignon <braurede@free.fr>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080107220751.GB23660@thorin>
References: <1199736618.7025.9.camel@localhost.localdomain>
	<20080107220751.GB23660@thorin>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-7k3r/beVvpO2k6z+2TzT"
Date: Mon, 07 Jan 2008 23:31:17 +0100
Message-Id: <1199745077.7025.38.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: LVM on debian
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
X-List-Received-Date: Mon, 07 Jan 2008 22:31:20 -0000


--=-7k3r/beVvpO2k6z+2TzT
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable


On lun, 2008-01-07 at 23:07 +0100, Robert Millan wrote:
> Hi Martin!
>=20
> On Mon, Jan 07, 2008 at 09:10:18PM +0100, Martin Braure de Calignon wrote=
:
> > I've just try for the first time grub2.
> >=20
> > I'm on debian/unstable (grub2 version 1.95+20080105)
> > I have only one thing to say. It's simply amazing !
> > I love it !
>=20
> Glad to hear that.
>=20
> > I have an lvm /usr partition. And everything works great.
> > I only have to look on /etc/grub.d/10_linux to see what was the variabl=
e
> > for command line option of the kernel.
>=20
> Yeah I'm afraid we lack documentation.  We could use some help on that ;-=
)

Of course. One possible temporary solution would be to insert all
customization variables in 10_linux and other files in /etc/default/grub
with no value no and a simple comment over it (all the common used
variables). I can try to do it if you want, but I've just discovered
grub2 so it's quite risky.
Is it complicated to convert kopt=3D options in grub menu.lst to the
GRUB_CMDLINE_LINUX ? in postinst ?

> > So I had to had GRUB_CMDLINE_LINUX on /etc/default/grub. I also have to
> > edit /etc/grub.d/00_header because grub does not work if he cannot
> > access to the font (that are on my /usr partition).
>=20
> There's something wrong here.  update-grub is supposed to detect when you=
r
> /usr is inaccessible and disable font automaticaly.  You mean that it
> falls back to text mode, or that it won't install/boot at all?

Well, when I tried, I had a graphical menu with no entry. I had to type
'ESC' and try to find what was wrong (that's where I discover insert
lvm). If you wan't me to try again somes things, I can. I think it
disable font but try to load graphic mode without font. Is it possible ?

> > Thanks all for your work. Now I'm looking forward to the next upload of
> > grub2 on debian to have TGA image support :-)
>=20
> I can't yet!  I'm waiting for #459352

So I just need to wait until the next upload of debian-desktop that's it
no ? black color is better for text of course :-). But I'm not
debian-desktop developper. I'm not DD, so I can't upload it :-/

Cheers,
--=20
Martin Braure de Calignon

--=-7k3r/beVvpO2k6z+2TzT
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHgqg1cHEx8cor214RAhL6AJ9d4TjigbleayXLig73YlFm+cQNAgCgniyC
B0qSPfM99mo9Mpl9W9rVAwg=
=vcgL
-----END PGP SIGNATURE-----

--=-7k3r/beVvpO2k6z+2TzT--



