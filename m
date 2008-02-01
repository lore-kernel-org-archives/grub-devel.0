Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKnba-00048E-O2
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 23:34:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKnbZ-00047K-Rj
	for grub-devel@gnu.org; Thu, 31 Jan 2008 23:34:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKnbY-00045u-HY
	for grub-devel@gnu.org; Thu, 31 Jan 2008 23:34:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKnbY-00045j-9F
	for grub-devel@gnu.org; Thu, 31 Jan 2008 23:34:20 -0500
Received: from smtp.prismnet.com ([209.198.128.91])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <pelliott@io.com>) id 1JKnbX-0006xQ-RZ
	for grub-devel@gnu.org; Thu, 31 Jan 2008 23:34:20 -0500
Received: from hrnowl.io.com (206-224-83-89-dialup.io.com [206.224.83.89])
	by smtp.prismnet.com (8.14.1/8.14.1) with ESMTP id m114YAOH042428
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Thu, 31 Jan 2008 22:34:17 -0600 (CST)
	(envelope-from pelliott@io.com)
Received: from hrnowl.io.com (localhost [127.0.0.1])
	by hrnowl.io.com (8.13.8/8.13.8/SuSE Linux 0.8) with ESMTP id
	m114Y8fK005418
	for <grub-devel@gnu.org>; Thu, 31 Jan 2008 22:34:08 -0600
Received: (from pelliott@localhost)
	by hrnowl.io.com (8.13.8/8.12.6/Submit) id m114Y84i005417
	for grub-devel@gnu.org; Thu, 31 Jan 2008 22:34:08 -0600
Date: Thu, 31 Jan 2008 22:34:02 -0600
From: Paul Elliott <pelliott@io.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080201043402.GA5385@io.com>
References: <20080131160805.GA6114@io.com> <1201798681.14129.2.camel@dv>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="oyUTqETQ0mS9luUI"
Content-Disposition: inline
In-Reply-To: <1201798681.14129.2.camel@dv>
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Virus-Scanned: ClamAV version 0.91.2,
	clamav-milter version 0.91.2 on smtp.prismnet.com
X-Virus-Status: Clean
X-detected-kernel: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: Does grub2 solve this problem I am having with grub1? RE:
	usbsticks.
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
X-List-Received-Date: Fri, 01 Feb 2008 04:34:22 -0000


--oyUTqETQ0mS9luUI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Jan 31, 2008 at 11:58:01AM -0500, Pavel Roskin wrote:
> On Thu, 2008-01-31 at 10:08 -0600, Paul Elliott wrote:
>=20
> > Is there a solution for this in grub2? That is in writting
> > the equivalent of menu.lst for grub2, is there a way to
> > specify "the device that my menu.lst and my stage files
> > are on" without knowing in advance where that will be?
> >=20
> > If so, how would one do this in grub2?
>=20
> I think that device will be in the root variable.  You'll just need to
> use paths without the device name, e.g.
>=20
> linux /boot/vmlinuz
> initrd /boot/initrd.img
>=20

Ok, but how do I say the same device as I am in now, but the
3rd partiton, rather than the first.

How do I say (hdX,3) where X in the device I am in now? And
X may vary at boot time depending on the number of hard disks
on the target system?



--=20
Paul Elliott                       1(512)837-1096
pelliott@io.com                    PMB 181, 11900 Metric Blvd Suite J
http://www.io.com/~pelliott/pme/   Austin TX 78758-3117

--oyUTqETQ0mS9luUI
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.5 (GNU/Linux)

iD8DBQFHoqE6iv9zpDRc3ZkRAn4mAJ9p6nVOnUWOF+4l44xQ85ChIZudFACeO7/z
1icsQZBlGZ0sqeEi7s0DgqM=
=xWuM
-----END PGP SIGNATURE-----

--oyUTqETQ0mS9luUI--


