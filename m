Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JByRs-0007FX-NO
	for mharc-grub-devel@gnu.org; Mon, 07 Jan 2008 15:19:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JByRr-0007F0-Hz
	for grub-devel@gnu.org; Mon, 07 Jan 2008 15:19:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JByRm-0007DM-Tq
	for grub-devel@gnu.org; Mon, 07 Jan 2008 15:19:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JByRm-0007DH-O5
	for grub-devel@gnu.org; Mon, 07 Jan 2008 15:19:46 -0500
Received: from smtp8-g19.free.fr ([212.27.42.65])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <braurede@free.fr>) id 1JByRm-0007Q4-33
	for grub-devel@gnu.org; Mon, 07 Jan 2008 15:19:46 -0500
Received: from smtp8-g19.free.fr (localhost [127.0.0.1])
	by smtp8-g19.free.fr (Postfix) with ESMTP id C1F4217F523
	for <grub-devel@gnu.org>; Mon,  7 Jan 2008 21:19:42 +0100 (CET)
Received: from [192.168.1.2] (error3.dyndns.org [82.236.47.90])
	by smtp8-g19.free.fr (Postfix) with ESMTP id 3A12317F5B9
	for <grub-devel@gnu.org>; Mon,  7 Jan 2008 21:19:41 +0100 (CET)
From: Martin Braure de Calignon <braurede@free.fr>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-xHAYTmIlVbrqHrcDtOwZ"
Date: Mon, 07 Jan 2008 21:10:18 +0100
Message-Id: <1199736618.7025.9.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: LVM on debian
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
X-List-Received-Date: Mon, 07 Jan 2008 20:19:51 -0000


--=-xHAYTmIlVbrqHrcDtOwZ
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

I've just try for the first time grub2.

I'm on debian/unstable (grub2 version 1.95+20080105)
I have only one thing to say. It's simply amazing !
I love it !
I have an lvm /usr partition. And everything works great.
I only have to look on /etc/grub.d/10_linux to see what was the variable
for command line option of the kernel.
So I had to had GRUB_CMDLINE_LINUX on /etc/default/grub. I also have to
edit /etc/grub.d/00_header because grub does not work if he cannot
access to the font (that are on my /usr partition). So I added "insmod
lvm" before font loading.
But it work and it looks very promising.

Thanks all for your work. Now I'm looking forward to the next upload of
grub2 on debian to have TGA image support :-)

--=20
Martin Braure de Calignon

--=-xHAYTmIlVbrqHrcDtOwZ
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHgocqcHEx8cor214RAmGJAKCxBJPBf25HPzBvxV+WSB511LmmRACgrecs
K0iO6wlWSdbCJvEfR7IBors=
=Ti/9
-----END PGP SIGNATURE-----

--=-xHAYTmIlVbrqHrcDtOwZ--



