Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GdqAM-0002x1-Jm
	for mharc-grub-devel@gnu.org; Sat, 28 Oct 2006 11:32:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GdqAK-0002rU-Fw
	for grub-devel@gnu.org; Sat, 28 Oct 2006 11:32:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GdqAJ-0002ow-Mw
	for grub-devel@gnu.org; Sat, 28 Oct 2006 11:32:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GdqAJ-0002oj-GX
	for grub-devel@gnu.org; Sat, 28 Oct 2006 11:32:07 -0400
Received: from [199.232.76.164] (helo=fencepost.gnu.org)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GdqAJ-0001W9-In
	for grub-devel@gnu.org; Sat, 28 Oct 2006 11:32:07 -0400
Received: from tschwinge by fencepost.gnu.org with local (Exim 4.34)
	id 1GdqAI-0003M7-E0; Sat, 28 Oct 2006 11:32:07 -0400
Date: Sat, 28 Oct 2006 17:32:05 +0200
From: Thomas Schwinge <tschwinge@gnu.org>
To: "Yoshinori K. Okuji" <okuji@enbug.org>
Message-ID: <20061028153205.GY6928@fencepost>
References: <20061022144651.GD6928@fencepost>
	<200610281547.09771.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="1IWgL8yD8uKyf/Tu"
Content-Disposition: inline
In-Reply-To: <200610281547.09771.okuji@enbug.org>
X-Homepage: http://nic-nac-project.de/~schwinge/
User-Agent: Mutt/1.5.6+20040907i
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Conditionally building `grub-emu'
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
X-List-Received-Date: Sat, 28 Oct 2006 15:32:08 -0000


--1IWgL8yD8uKyf/Tu
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello!

On Sat, Oct 28, 2006 at 03:47:09PM +0200, Yoshinori K. Okuji wrote:
> On Sunday 22 October 2006 16:46, Thomas Schwinge wrote:
> > As `grub-emu' is considered to ``only'' be a debugging tool, the
> > patch disables it for a default build (and thusly also avoids the
> > (n)curses dependency for a default build).
>=20
> This patch is good. But we need a copyright assignment to apply it. I wil=
l=20
> send another mail to you later.

This is in process now.


> > Running `make grub_script.tab.h' and then again `make' makes the build
> > succeed.  So my guess is that there is a missing dependency somewhere a=
nd
> > it wasn't a problem so far because the file was built earlier (for
> > `grub-emu'?).  Someone who knows the dependencies between the source
> > files should be able to quickly spot the missing one.
>=20
> For this problem, I think we should remove the inclusion of script.h in=
=20
> normal.h, and add a dependency explicitly to normal.mod. I'll try.

The patch you applied indeed does fix this problem.  Thanks.


Regards,
 Thomas

--1IWgL8yD8uKyf/Tu
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.5 (GNU/Linux)

iD8DBQFFQ3f1gfzh735dTTURAgxPAJ91hapKu5EG8Hs1QqAJEP9LdkjGJgCfWOYb
evfg6ShHt7OstphcedR+2h4=
=sSeK
-----END PGP SIGNATURE-----

--1IWgL8yD8uKyf/Tu--


