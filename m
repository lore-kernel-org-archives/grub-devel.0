Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JL0ss-00040f-Hk
	for mharc-grub-devel@gnu.org; Fri, 01 Feb 2008 13:45:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JL0sr-0003zc-Cu
	for grub-devel@gnu.org; Fri, 01 Feb 2008 13:45:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JL0sq-0003yb-B9
	for grub-devel@gnu.org; Fri, 01 Feb 2008 13:45:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JL0sq-0003yJ-5O
	for grub-devel@gnu.org; Fri, 01 Feb 2008 13:45:04 -0500
Received: from smtp.prismnet.com ([209.198.128.91])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <pelliott@io.com>) id 1JL0sp-0007t5-NA
	for grub-devel@gnu.org; Fri, 01 Feb 2008 13:45:03 -0500
Received: from hrnowl.io.com (206-224-83-26-dialup.io.com [206.224.83.26])
	by smtp.prismnet.com (8.14.1/8.14.1) with ESMTP id m11IiPCH081013
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Fri, 1 Feb 2008 12:44:31 -0600 (CST)
	(envelope-from pelliott@io.com)
Received: from hrnowl.io.com (localhost [127.0.0.1])
	by hrnowl.io.com (8.13.8/8.13.8/SuSE Linux 0.8) with ESMTP id
	m11IiJuF009539
	for <grub-devel@gnu.org>; Fri, 1 Feb 2008 12:44:19 -0600
Received: (from pelliott@localhost)
	by hrnowl.io.com (8.13.8/8.12.6/Submit) id m11IiDv8009538
	for grub-devel@gnu.org; Fri, 1 Feb 2008 12:44:13 -0600
Date: Fri, 1 Feb 2008 12:44:13 -0600
From: Paul Elliott <pelliott@io.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080201184413.GA9474@io.com>
References: <20080131160805.GA6114@io.com> <1201798681.14129.2.camel@dv>
	<20080201043402.GA5385@io.com> <1201841437.18433.70.camel@dv>
	<20080201125939.GA7004@io.com> <1201886730.7586.22.camel@dv>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="d6Gm4EdcadzBjdND"
Content-Disposition: inline
In-Reply-To: <1201886730.7586.22.camel@dv>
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
X-List-Received-Date: Fri, 01 Feb 2008 18:45:05 -0000


--d6Gm4EdcadzBjdND
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Feb 01, 2008 at 12:25:30PM -0500, Pavel Roskin wrote:
> On Fri, 2008-02-01 at 06:59 -0600, Paul Elliott wrote:
>=20
> > As usb devices become more used this will be an important problem.
>=20
> Are you sure that it will be seen as a separate device?
>=20
> > For example, I want to create a usb flash drive for use in an
> > installfest, for people with no CD or floppy.
>=20
> That would be great.
>=20
> > Partition 1 will have the kernel and initrd for the Fedora installation
> > process.
> >=20
> > Partition 2 will have the same for Opensuse.
> >=20
> > Partiton 3 the same for Mandriva.
> >=20
> > Partiton 4 ubuntu.
> >=20
> > How do I write a menu.lst to boot these different kernels with
> > different parameters, and partitions? I do not know which device the
> > usbstick will be at boot time, because the target systems have
> > different number of hard disks.
>=20
> Would not the boot device be hd0?

No, usually the first hard disk is hd0, the second hard disk
is hd1, and the usb sticks come after that. At least that is
how it works under my computer. Usually it is because the number
of hard disks differ that causes you not to know which device
the usb stick is.

The Problem does not have to involve usbsticks. One can imagine
a situation in which to device one is booting from is always
the first scsi disk. But some computers have one or more IDE
drives wich are recognized by the bios as hd0, hd1, ect.

The Fedora/RedHat kernels/initrd have this feature where you can
specify the root partition to the kernel/initrd by volume label. You
can say 'root=3DLABEL=3D/' to tell the kernel to find the partition with the
label '/' and use that as the root partition. This feature does not
require LVN. The kernel/initrd will check all the partitons and find
the one lableled '/'.

But this does not have anything to do with how one
specifies partitions to grub. But perhaps grub should adopt a similar
feature.


>=20
> > As matters now stand, there is no way to do it, and you seem to be
> > telling me the problem is not fixed with grub2!
>=20
> Even if I add boot_device now, there is an issue with the variable
> expansion, to that ($boot_device,3) would not expand to a valid device
> name.
>=20
> One possible approach would be to use LVM (Logical Volume Manager) -
> it's supported by grub2.  You could install grub on a small boot
> partition and allocate the rest to as an LVM partition, that would be
> split into volumes.  Then you could refer to the volumes by name.
>=20

This seems a long way to drag the cat around the barn. Or this
would be like kicking dead whales down the beach. One should
not have to invoke the complexity of LVN just so one can specify
partitions.


> > It is easy to think of many analogous problems, in the comercial world.
>=20
> I agree.
>=20

--=20
Paul Elliott                       1(512)837-1096
pelliott@io.com                    PMB 181, 11900 Metric Blvd Suite J
http://www.io.com/~pelliott/pme/   Austin TX 78758-3117

--d6Gm4EdcadzBjdND
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.5 (GNU/Linux)

iD8DBQFHo2h9iv9zpDRc3ZkRAtdwAJ9BVPBQFQ1qfao4PdjBJPsU3Hxs+QCeI/v3
mcsZjEeL/TBW4dGRwqDHzy4=
=NMdT
-----END PGP SIGNATURE-----

--d6Gm4EdcadzBjdND--


