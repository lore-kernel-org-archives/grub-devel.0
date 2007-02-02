Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HCyHp-00082l-CJ
	for mharc-grub-devel@gnu.org; Fri, 02 Feb 2007 08:17:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HCyHn-00082Y-VZ
	for grub-devel@gnu.org; Fri, 02 Feb 2007 08:17:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HCyHm-00082E-A5
	for grub-devel@gnu.org; Fri, 02 Feb 2007 08:17:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HCyHm-00082B-56
	for grub-devel@gnu.org; Fri, 02 Feb 2007 08:17:02 -0500
Received: from mbox.unige.ch ([129.194.9.209])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HCyHl-0000Fo-Sa
	for grub-devel@gnu.org; Fri, 02 Feb 2007 08:17:02 -0500
Received: from conversion-daemon.mbox.unige.ch by mbox.unige.ch
	(Sun Java System Messaging Server 6.2-6.01 (built Apr  3 2006))
	id <0JCU006015LMH400@mbox.unige.ch> (original mail from luca@pca.it)
	for grub-devel@gnu.org; Fri, 02 Feb 2007 14:17:01 +0100 (CET)
Received: from gismo.pca.it ([129.194.56.110])
	by mbox.unige.ch (Sun Java System Messaging Server 6.2-6.01 (built Apr
	3 2006)) with ESMTP id <0JCU005ZF7JMQPG0@mbox.unige.ch> for
	grub-devel@gnu.org; Fri, 02 Feb 2007 14:16:34 +0100 (CET)
Received: by gismo.pca.it (Postfix, from userid 1000)	id 07BB63EE3; Fri,
	02 Feb 2007 14:16:34 +0100 (CET)
Date: Fri, 02 Feb 2007 14:16:31 +0100
From: Luca Capello <luca@pca.it>
To: ML GRUB-devel <grub-devel@gnu.org>
Message-id: <87zm7wbsy8.fsf@gismo.pca.it>
MIME-version: 1.0
Content-type: multipart/signed; protocol="application/pgp-signature";
	micalg=pgp-sha1; boundary="=-=-="
X-Comment: This message was scanned against viruses by mbox.unige.ch.
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/22.0.93 (gnu/linux)
X-detected-kernel: Solaris 10 (beta)
Subject: Chainload FreeDOS from GRUB2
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
X-List-Received-Date: Fri, 02 Feb 2007 13:17:04 -0000


--=-=-=
Content-Transfer-Encoding: quoted-printable

Hello!

I'm trying to boot the FreeDOS boot floppy [1] from GRUB2 with the
loopback module under QEMU (but the same happens on a real system).
On the GRUB2 console I have:
=3D=3D=3D=3D=3D
grub> loobpack (fd0) (hd0,1)/boot/fdboot.img
grub> chainloader (hd0,1)/boot/fdboot.img
grub> boot
FreeDOS
=3D=3D=3D=3D=3D

And the system freezes.

I also tried the DOS 6.22 fd image at [2], but with the same commands
above I obtain:
=3D=3D=3D=3D=3D
Non-System disk or disk error
Replace and press any key when ready
=3D=3D=3D=3D=3D

BTW, both fd images works OK when tested directly in QEMU, i.e. with
`qemu -fda $IMG`.

Now, is it possible to load a fd image from GRUB2?  And if yes,
where's the error in my case?

Thx, bye,
Gismo / Luca

Footnotes:=20
[1] http://www.ibiblio.org/pub/micro/pc-stuff/freedos/files/distributions/1=
.0/fdboot.img
[2] http://www.bootdisk.com/bootdisk.htm

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQFFwzmyVAp7Xm10JmkRAiy+AJ4oXIATa3ns/7Z9hUVaUfzKSo10RQCfVdfj
2mR2+UP2YYzJycp1Fqw84U4=
=UDbx
-----END PGP SIGNATURE-----
--=-=-=--


