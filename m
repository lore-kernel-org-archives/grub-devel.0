Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GuUCs-000597-9w
	for mharc-grub-devel@gnu.org; Wed, 13 Dec 2006 08:31:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GuUCq-00057X-Ge
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:31:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GuUCp-00056Z-J5
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:31:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GuUCp-00056Q-BH
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:31:31 -0500
Received: from [199.232.76.164] (helo=fencepost.gnu.org)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GuUCp-00016i-Dp
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:31:31 -0500
Received: from tschwinge by fencepost.gnu.org with local (Exim 4.52)
	id 1GuUCo-00007j-SX; Wed, 13 Dec 2006 08:31:30 -0500
Date: Wed, 13 Dec 2006 14:31:30 +0100
From: Thomas Schwinge <tschwinge@gnu.org>
To: "Yoshinori K. Okuji" <okuji@enbug.org>
Message-ID: <20061213133130.GI19641@fencepost>
References: <20061022144651.GD6928@fencepost>
	<200610281547.09771.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="vkEkAx9hr54EJ73W"
Content-Disposition: inline
In-Reply-To: <200610281547.09771.okuji@enbug.org>
X-Homepage: http://nic-nac-project.de/~schwinge/
User-Agent: Mutt/1.5.9i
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
X-List-Received-Date: Wed, 13 Dec 2006 13:31:32 -0000


--vkEkAx9hr54EJ73W
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello!

On Sat, Oct 28, 2006 at 03:47:09PM +0200, Yoshinori K. Okuji wrote:
> On Sunday 22 October 2006 16:46, Thomas Schwinge wrote:
> > On request / suggestion / whatever ;-) of Marco I created the following
> > patch.  Its origin: I was trying to build GRUB2 on a system where no
> > (n)curses header files were installed (which configure even detected
> > correctly, but didn't complain about it) and then the build stopped with
> > an error when building `grub-emu''s object files.  As `grub-emu' is
> > considered to ``only'' be a debugging tool, the patch disables it for a
> > default build (and thusly also avoids the (n)curses dependency for a
> > default build).
>=20
> This patch is good. But we need a copyright assignment to apply it. I wil=
l=20
> send another mail to you later.

This has been resolved some time ago, so you could now install that patch
(or enable me to do it).


Regards,
 Thomas

--vkEkAx9hr54EJ73W
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFFgACygfzh735dTTURAmVmAJ4t4jeE2m0V3Q0xQp+b18ZKOXhBjgCgyioo
WiddH/5NraHJsZj+hK5ge2o=
=LIL+
-----END PGP SIGNATURE-----

--vkEkAx9hr54EJ73W--


