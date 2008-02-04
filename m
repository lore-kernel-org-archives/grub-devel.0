Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JM8zq-0004MW-VR
	for mharc-grub-devel@gnu.org; Mon, 04 Feb 2008 16:36:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JM8zp-0004Kr-8u
	for grub-devel@gnu.org; Mon, 04 Feb 2008 16:36:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JM8zo-0004Jo-Jz
	for grub-devel@gnu.org; Mon, 04 Feb 2008 16:36:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JM8zo-0004Jd-GT
	for grub-devel@gnu.org; Mon, 04 Feb 2008 16:36:56 -0500
Received: from crypt.ethx.net ([82.165.27.140])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <sam@robots.org.uk>) id 1JM8zo-0003Yw-50
	for grub-devel@gnu.org; Mon, 04 Feb 2008 16:36:56 -0500
Received: from 79-66-164-5.dynamic.dsl.as9105.com ([79.66.164.5] helo=xerces)
	by crypt.ethx.net with esmtpsa (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <sam@robots.org.uk>) id 1JM8zk-0001pq-9R
	for grub-devel@gnu.org; Mon, 04 Feb 2008 21:36:53 +0000
Received: from sam by xerces with local (Exim 4.68)
	(envelope-from <sam@robots.org.uk>) id 1JM8zd-0002r3-JK
	for grub-devel@gnu.org; Mon, 04 Feb 2008 21:36:45 +0000
From: Sam Morris <sam@robots.org.uk>
To: grub-devel@gnu.org
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-b/tYOpgVK78VC8fBhP1y"
Date: Mon, 04 Feb 2008 21:36:45 +0000
Message-Id: <1202161005.7223.38.camel@xerces>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 
X-Spam-Bars: /
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: grub2 and Linux software RAID devices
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
X-List-Received-Date: Mon, 04 Feb 2008 21:36:57 -0000


--=-b/tYOpgVK78VC8fBhP1y
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

Hi there,

A while ago, I tried grub2 on my Debian system, which has my root
filesystem on a Linux software RAID-1 array. I ran into some problems,
and while they were raised here, nothing really came of them. Robert
Millan suggested I post my problem again to see if anything can be done
to fix it.

I think my problems stem from the Promise IDE controller that my second
disk is connected to. It does not support 48-bit LBA addressing, and so
any attempt to read the end of the disk using BIOS calls will fail. Of
course, once an operating system has loaded its own driver for the
controller, the disk can be read correctly.

Here's what the two disks look like:

        Model: Maxtor 6L300R0 (ide)
        Disk /dev/hdb: 300GB
        Sector size (logical/physical): 512B/512B
        Partition Table: msdos
       =20
        Number  Start   End    Size   Type     File system  Flags
         1      32.3kB  543MB  543MB  primary                   =20
         2      543MB   300GB  300GB  primary  ext3         raid=20

The first partition is swap, the second is the root filesystem.

The first problem is the operation of the grub-probe partition. Debian's
post-install script runs the following command to determine which
modules to include in the generated core.img file:

        grub-probe --target=3Dpartmap --device-map=3D/boot/grub/device.map =
/boot/grub

Which fails with the error:

        grub-probe: error: Cannot detect partition map for md0

It appears that grub-probe expects to find a partition table inside the
RAID device, when of course, it is really in its containing
device, /dev/hdb.

Debian's post-install script has actually been written to substitute 'pc
gpt' if the partmap probing fails, so I should still be able to boot up
manually. However, I now hit the second problem: the menu that grub
presents has no text! It seems to have an entry, however, as there is a
highlighted line.

The third problem is that if I press enter, or wait for the timeout to
finish, or the screen blanks, and I get the message "Booting '". The
system then freezes and I have to use the hardware reset switch to
continue (ctrl+alt+del does not work). Pressing 'e', or the up or down
keys also freeze the system, without the "Booting '" message.

I am able to get to the console by pressing 'c'. Here I can attempt to
load the raid module, however I run into a fourth problem: I get the
error, "out of disk": presumably because GRUB is trying to read past the
apparent end of the disk connected to my promise controller.

Jeroen Dekkers previously suggested a patch to suppress the 'out of
disk' error, at
<http://www.mail-archive.com/grub-devel@gnu.org/msg02873.html> but no
one ever committed it.

--=20
Sam Morris
http://robots.org.uk/

PGP key id 1024D/5EA01078
3412 EA18 1277 354B 991B  C869 B219 7FDB 5EA0 1078


--=-b/tYOpgVK78VC8fBhP1y
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHp4Vtshl/216gEHgRAr59AKDJd3DFLPL4rTm6zyuo8SbiA5UVuwCdEGsx
XyizKcBtv2tnE6PQlZBXvOM=
=o24J
-----END PGP SIGNATURE-----

--=-b/tYOpgVK78VC8fBhP1y--


