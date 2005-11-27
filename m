Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EgTj1-0006TT-7Z
	for mharc-grub-devel@gnu.org; Sun, 27 Nov 2005 16:06:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EgTiz-0006SH-Aw
	for grub-devel@gnu.org; Sun, 27 Nov 2005 16:06:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EgTiw-0006R2-1N
	for grub-devel@gnu.org; Sun, 27 Nov 2005 16:06:16 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EgTiv-0006Qs-Sk
	for grub-devel@gnu.org; Sun, 27 Nov 2005 16:06:13 -0500
Received: from [213.189.149.230] (helo=hydrogenium.schottelius.org)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EgTiv-0002kT-Bd
	for grub-devel@gnu.org; Sun, 27 Nov 2005 16:06:13 -0500
Received: (qmail 14024 invoked by uid 1000); 27 Nov 2005 21:06:02 -0000
Date: Sun, 27 Nov 2005 22:06:02 +0100
From: Nico -telmich- Schottelius <nico-linux-grub@schottelius.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20051127210602.GD13283@schottelius.org>
References: <200510201547.51345.T.E.Baldwin99@members.leeds.ac.uk>
	<200511081920.13335.T.E.Baldwin99@members.leeds.ac.uk>
	<877jbclelh.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="jCrbxBqMcLqd4mOl"
Content-Disposition: inline
In-Reply-To: <877jbclelh.fsf@student.han.nl>
User-Agent: echo $message | gpg -e $sender  -s | netcat mailhost 25
X-Linux-Info: http://linux.schottelius.org/
X-Operating-System: Linux 2.6.14
Subject: VCS [Was: Linux/ADFS partition table support]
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
X-List-Received-Date: Sun, 27 Nov 2005 21:06:18 -0000


--jCrbxBqMcLqd4mOl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Sorry to misuse this thread, but I've a small question to this
regarding something different, the VCS (version control system):

Marco Gerards [Sun, Nov 13, 2005 at 05:03:38PM +0100]:
> [...]
> Please include the Changelog entry every time you send in a patch,
> otherwise I can't reply to in the a single mail.  I've included it
> this time

Wouldn't it be much easier, if we work with a distributed VCS like
monotone, arch or git? This way people can do their work, we can
pull it or modify it much better than in discussing code on the ML.

This way you could easily move acorn.c to another place without needing
to modify the patch, simply move it in your tree.

It's my general idea to let people do the work how they want to do and
if they want their code in a mainstream project they or we have to simply
include it with our coding standards. And this process, again imho,
is much better supported by distributed version control systems.

Nico

--jCrbxBqMcLqd4mOl
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iQIVAwUBQ4ofurOTBMvCUbrlAQIHTA/+O54EQQkzy8ftpWSgYhF+cSPPzhdDZrT9
QedGNGsZynKGnPvc58RX/OzsTRrZSzS2EBDLiPcWx6ok6VSP8HHQty7HYl1UVpq+
gBsSUEx0FAQo8zxWNvtVq4QCFctk5nl3PuxzbD4KBhA4+ODvU6pblFmHo8rvq9pq
J+AZPJdxLVlYVLv6kKfrpBJrKSt041J+7vsNoQgGKTqHZN5Rkg7mSA6HacpUoI3p
azWpkg0YXG48haW5etkjbRhSoWTWbifn8Z07IHwQV4ZPvXdKpzX2aofyP/SnxIJN
cuEdmWUBcMwKLUYTx1NRGUXtDYxfPC+xIIxmeMIfq74A7vxlos4N6LpR0ocSU6lH
2sJD6A2Y4G7FHPeQ13DCXD2B+FAYpgUykCM+JqoWXP5iG4lwj2DawT0WJzbguL2/
Q86WdYHuoI8jvGYQlMCXXx/GfUilp6x/Xm3EFu7FyeLajHqwidfIaqvKuBR1Azff
6EGBecG+B16Ygg1/QcQUGyKyEYjIiPSwHFYnsAlU1DDnauqjT+8UNgHlhLw5Gx/F
OlYwZxaaU75w09jY2O3g4Lb+IlUWmgXhfTOGcXJE5C1ONVAUTEHN1/QdWrFPaD+A
ioHasu+IUGrAnIe55KSqRUw3W9H4g9kROdGcXFxSwVa0xL4qMPYlAwOWsIQO7b2Z
w1yMP4GST80=
=QG4V
-----END PGP SIGNATURE-----

--jCrbxBqMcLqd4mOl--


