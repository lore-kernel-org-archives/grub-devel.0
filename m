Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EJpfQ-0001F0-Jo
	for mharc-grub-devel@gnu.org; Mon, 26 Sep 2005 05:53:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EJpfP-0001Ed-3c
	for grub-devel@gnu.org; Mon, 26 Sep 2005 05:52:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EJpc5-0008Vh-BG
	for grub-devel@gnu.org; Mon, 26 Sep 2005 05:49:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EJpVe-0005Li-46
	for grub-devel@gnu.org; Mon, 26 Sep 2005 05:42:54 -0400
Received: from [216.136.173.58] (helo=smtp014.mail.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EJoRa-0001kX-Ax
	for grub-devel@gnu.org; Mon, 26 Sep 2005 04:34:39 -0400
Received: (qmail 25307 invoked from network); 26 Sep 2005 08:34:32 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type;
	b=ykyH4mqteeyIaLIsRswVqMWH/xa+UG56X0tpODuvUL6gTo5glk+wfuMDqW7J4OEk62ARbl3XGpqh9UKDDYW/+lsWMQXF7OGF9K1L5TkXKi1ty0cYqbg+D19CL0Be1oz5jJJ72N/ZFUvx0YGV1c6PCMtuhqjBCwXjQ3x7VnTBmMg=
	; 
Received: from unknown (HELO ?192.168.242.102?) (subdino2004@82.226.112.70
	with plain)
	by smtp014.mail.yahoo.com with SMTP; 26 Sep 2005 08:34:31 -0000
Message-ID: <4337B258.1000807@yahoo.fr>
Date: Mon, 26 Sep 2005 10:33:28 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Mozilla Thunderbird 1.0.6 (X11/20050802)
X-Accept-Language: fr, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4323B40E.20909@bartgrantham.com> <43252D74.5050001@yahoo.fr>
	<4333AEF4.6010205@bartgrantham.com>
In-Reply-To: <4333AEF4.6010205@bartgrantham.com>
X-Enigmail-Version: 0.92.0.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enig36343741AFF55215A94FD08A"
Subject: Re: GRUB2 Sparc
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
X-List-Received-Date: Mon, 26 Sep 2005 09:52:59 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig36343741AFF55215A94FD08A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Bart Grantham a =C3=A9crit :
> Turns out that the installation of
> gcc that I have on my Ultra5 (gentoo stage 3) doesn't support 64bit
> binaries, so I think I'll have to rebuild gcc to really get underway.

Building a working 32bits binary could be another task, to make it
easier to build from 32bits userspace - I think OF can boot from 32bits
code, and I don't think 64bits are needed.

> - My (admittedly somewhat hazy) understanding of how an Ultrasparc
> machine boots from disk (any IEEE1275 machine?) is that it reads the
> first sector on the given partition as OF bytecode, which then loads up=

> a secondary bootloader or kernel.

I think you're right. But I haven't had time to try this (problems
booting from floppy, problems writing an OF-valid partition table to a
disk...).

> I apologize for the list-wide reply, but I figured that if Vincent is
> unavailable, perhaps someone else could help me.  Thanks for any
> filling-in (or corrections :) ) that anyone can provide.

Sorry, I had a big problem with my yahoo mail account, so I just
received ~100 mails for the last week, including this list.

Vincent Pelletier


--------------enig36343741AFF55215A94FD08A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFDN7JdFEQoKRQyjtURAmocAJ4iigTKEiTBJxtzVW00UFRZ2RTvQgCgo2BO
W1ALq221k2R8ifX5TEpN4qE=
=Vmnu
-----END PGP SIGNATURE-----

--------------enig36343741AFF55215A94FD08A--

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



