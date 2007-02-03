Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HDJGw-00047R-Kz
	for mharc-grub-devel@gnu.org; Sat, 03 Feb 2007 06:41:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HDJGv-00047M-9U
	for grub-devel@gnu.org; Sat, 03 Feb 2007 06:41:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HDJGu-00047A-RL
	for grub-devel@gnu.org; Sat, 03 Feb 2007 06:41:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HDJGu-000477-O8
	for grub-devel@gnu.org; Sat, 03 Feb 2007 06:41:32 -0500
Received: from fencepost.gnu.org ([199.232.76.164])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HDJGu-0001Uc-FS
	for grub-devel@gnu.org; Sat, 03 Feb 2007 06:41:32 -0500
Received: from tschwinge by fencepost.gnu.org with local (Exim 4.60)
	(envelope-from <tschwinge@gnu.org>) id 1HDJFs-0005Uf-D0
	for grub-devel@gnu.org; Sat, 03 Feb 2007 06:40:28 -0500
Date: Sat, 3 Feb 2007 12:40:28 +0100
From: Thomas Schwinge <tschwinge@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20070203114028.GD19627@fencepost.gnu.org>
References: <20061108214054.GU32338@fencepost>
	<20061215193609.GV19641@fencepost>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="VV4b6MQE+OnNyhkM"
Content-Disposition: inline
In-Reply-To: <20061215193609.GV19641@fencepost>
X-Homepage: http://nic-nac-project.de/~schwinge/
User-Agent: Mutt/1.5.11
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Stack protection via GCC's `-fstack-protector'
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
X-List-Received-Date: Sat, 03 Feb 2007 11:41:33 -0000


--VV4b6MQE+OnNyhkM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello!

On Fri, Dec 15, 2006 at 08:36:09PM +0100, I wrote:
> I created the following patch to be able to continue building GRUB2 on
> systems that have `-fstack-protector' enabled by default.  (This patch is
> equal to what we've been using in GNU Mach for some time now.)
>=20
>=20
> 2006-12-15  Thomas Schwinge  <tschwinge@gnu.org>
>=20
> 	* aclocal.m4 (grub_CHECK_STACK_PROTECTOR): New definition.
> 	* configure.ac: Use it for testing the HOST and TARGET compilers.

At Marco's disposition I just checked this in.


Regards,
 Thomas

--VV4b6MQE+OnNyhkM
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2.2 (GNU/Linux)

iD8DBQFFxHSsgfzh735dTTURAuGuAKCkf5vSQn9F6TcqiNcdeo+x4xvPwwCfVSXR
X7W+Xx3wzSRpIcAFGjDpbII=
=MsHg
-----END PGP SIGNATURE-----

--VV4b6MQE+OnNyhkM--


