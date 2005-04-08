Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJwUX-0003SL-BH
	for mharc-grub-devel@gnu.org; Fri, 08 Apr 2005 12:37:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DJwUR-0003Pi-Qz
	for grub-devel@gnu.org; Fri, 08 Apr 2005 12:37:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJwUN-0003Mm-Ol
	for grub-devel@gnu.org; Fri, 08 Apr 2005 12:37:50 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJwUN-0003H7-GX
	for grub-devel@gnu.org; Fri, 08 Apr 2005 12:37:47 -0400
Received: from [213.146.113.242] (helo=scice.schottelius.org)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DJwtM-0005xT-Nj
	for grub-devel@gnu.org; Fri, 08 Apr 2005 13:03:37 -0400
Received: (qmail 18287 invoked by uid 1000); 8 Apr 2005 17:04:39 -0000
Date: Fri, 8 Apr 2005 19:04:39 +0200
From: Nico -telmich- Schottelius <nico-linux-grub@schottelius.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050408170439.GJ23464@schottelius.org>
References: <20050407214610.GF5211@schottelius.org>
	<a17d9b7003484414a0e52fc2e84f847f@penguinppc.org>
	<20050408100102.GC23464@schottelius.org>
	<87k6ndo9fd.fsf@student.han.nl>
	<20050408120327.GE23464@schottelius.org>
	<87fyy1o3x7.fsf@student.han.nl>
	<20050408150355.GI23464@schottelius.org>
	<87d5t58d03.fsf@student.han.nl>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="kr14OxHsRwZHHqxS"
Content-Disposition: inline
In-Reply-To: <87d5t58d03.fsf@student.han.nl>
User-Agent: echo $message | gpg -e $sender  -s | netcat mailhost 25
X-Linux-Info: http://linux.schottelius.org/
X-Operating-System: Linux 2.6.11.6
X-Confmrm-Reading-To: nico-vs-devk@schottelius.org
Subject: Re: [BUG+Experiences] grub2 on ppc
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
X-List-Received-Date: Fri, 08 Apr 2005 16:37:52 -0000


--kr14OxHsRwZHHqxS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Marco Gerards [Fri, Apr 08, 2005 at 06:11:24PM +0200]:
> Nico -telmich- Schottelius <nico-linux-grub@schottelius.org> writes:
>=20
> >> How did you load GRUB?  By going to OF from yaboot and loading GRUB
> >> there?
> >
> > Yes and one time I also went there with apple+alt+o+f.
> > But that does not make any difference imho, does it?
>=20
> It shouldn't.  But your email looked like it did.  And when I run it
> like this (apple+alt+o+f) I don't see anything weird.  But I will try
> again.

Ok, in that's what you mean:

- if yaboot boots before, it prints text, which is _not_ cleared by grub
- as far as I can remember the text printed by of is overwritten by grub

Hope to described it more clear now.

Nico

--=20
Keep it simple & stupid, use what's available.
Please use pgp encryption: 8D0E 27A4 is my id.
http://nico.schotteli.us | http://linux.schottelius.org

--kr14OxHsRwZHHqxS
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.0 (GNU/Linux)

iQIVAwUBQla5pbOTBMvCUbrlAQLMZg//ViduPhKJzGtz0J7mTjLCKWAbp88r7A3i
4cAEWwSaB4UIst5UTEJz7LfAGarau22fNVmPvJ4QrB1LR+p+Xt2F5fo8mbXUo8zq
ebj3GIaKrr9zYBdy0rfcvvz02rhvuyxSPjBzcdsNxn5mTh+fwT24j7DUydDE0ysy
PBAvRETeirN57oE6bN5Zosq23p2ejboDhQj+QGMISk0HkfLIi+MZAwZis6ba9fc1
R2Bi+FLO8obQSdmkEE8fpeqvDOzPqi+T3PPXgl+5+KR2D3O4U4DjuT1IBadbGoDR
dbW4ynmtF/V6s3avqCYmo84sxuZUOA5rT62k8JScFlUkzELdP5ZHbdwp4xx4m2tj
pjxujWGWY/qLvnQrFhsABYvpc09DuC4m6TzZCAFqNtp90BfZnZFuYRYkJpeZYEqL
0bFsWaI2Ze8PDqW1Sg4KRQwGeMl6krscO7DnYMdMfXUqlArc1qlVtMOSDIGEuqC3
op2SDSM3+4n3RQZk/NjGPMWVoFdwWcN754P+naMrSNNKU6Kfa0MG0blQJlE6USk8
KV4ZwGlPpr3ltN1t7Y7XWtwoUBB7HnV4OS4jQLfIcfEj+Zn9+W8b1sjlFMouOhpy
bP1PaBkBP0NLqmJiDMdk+Xs4Z4REvlz34aE2DmRaXYnbq2teoQkupZhMXaa1hgeF
wusOqnm0dE4=
=YGgD
-----END PGP SIGNATURE-----

--kr14OxHsRwZHHqxS--


