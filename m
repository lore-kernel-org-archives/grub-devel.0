Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HH3WY-0003T4-WD
	for mharc-grub-devel@gnu.org; Tue, 13 Feb 2007 14:41:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HH3WX-0003Sn-EQ
	for grub-devel@gnu.org; Tue, 13 Feb 2007 14:41:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HH3WV-0003Pq-7z
	for grub-devel@gnu.org; Tue, 13 Feb 2007 14:41:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HH3WV-0003Pi-53
	for grub-devel@gnu.org; Tue, 13 Feb 2007 14:41:07 -0500
Received: from wp050.webpack.hosteurope.de ([80.237.132.57])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.52) id 1HH3WU-0004Gu-Gl
	for grub-devel@gnu.org; Tue, 13 Feb 2007 14:41:06 -0500
Received: from dslb-084-056-022-053.pools.arcor-ip.net ([84.56.22.53]
	helo=greenwood); authenticated
	by wp050.webpack.hosteurope.de running ExIM using esmtpsa
	(TLSv1:DES-CBC3-SHA:168)
	id 1HH3WR-0005QZ-Cn; Tue, 13 Feb 2007 20:41:03 +0100
Date: Tue, 13 Feb 2007 20:41:10 +0100
From: Uwe Hermann <uwe@hermann-uwe.de>
To: Patrick Connolly <pjc999@gmail.com>
Message-ID: <20070213194110.GB2142@greenwood>
References: <ef4cc8c10702081125g72b0a681k347e1f2a2d33186a@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="XF85m9dhOBO43t/C"
Content-Disposition: inline
In-Reply-To: <ef4cc8c10702081125g72b0a681k347e1f2a2d33186a@mail.gmail.com>
User-Agent: Mutt/1.5.13 (2006-08-11)
X-bounce-key: webpack.hosteurope.de;uwe@hermann-uwe.de;1171395666;21ea4508;
X-detected-kernel: Linux 2.6 (newer, 1)
Cc: grub-devel@gnu.org
Subject: Re: Adapting GRUB to boot directly from RAM in protected mode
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
X-List-Received-Date: Tue, 13 Feb 2007 19:41:09 -0000


--XF85m9dhOBO43t/C
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Feb 08, 2007 at 11:25:15AM -0800, Patrick Connolly wrote:
> Can anyone think of a straightforward way to modify GRUB to boot a linux
> kernel directly from RAM in protected mode?
>=20
> We have an embedded system with a special BIOS that places a file (any fi=
le)
> at a fixed location in RAM and executes it (in protected mode) starting at
> that same fixed location.  We'd like the file to be a linux kernel (with
> boot code) and we're wondering if GRUB could be adapted to do this.  We
> realize that some assembly-level modifications would be needed but we are=
n't
> sure how extensive those modifications might be expected to be.

You might want to have a look at LinuxBIOS, it seems like it can do what
you want: http://linuxbios.org


HTH, Uwe.
--=20
http://www.hermann-uwe.de  | http://www.holsham-traders.de
http://www.crazy-hacks.org | http://www.unmaintained-free-software.org

--XF85m9dhOBO43t/C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQFF0hRWXdVoV3jWIbQRAjhwAJwOtF0TBrPLMGttxd40MhF+i+v7EwCcC+18
O/uk1iJZMPH0/GdvT8D+EdI=
=KHTA
-----END PGP SIGNATURE-----

--XF85m9dhOBO43t/C--


