Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EOKtW-00071v-V6
	for mharc-grub-devel@gnu.org; Sat, 08 Oct 2005 16:02:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EOKtV-00071h-7f
	for grub-devel@gnu.org; Sat, 08 Oct 2005 16:02:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EOKtT-00071V-HA
	for grub-devel@gnu.org; Sat, 08 Oct 2005 16:02:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EOKtT-00071S-EV
	for grub-devel@gnu.org; Sat, 08 Oct 2005 16:02:07 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EOKtT-00037x-09
	for grub-devel@gnu.org; Sat, 08 Oct 2005 16:02:07 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j98K22ci027573
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sat, 8 Oct 2005 21:02:04 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EOKtN-00074P-Km
	for grub-devel@gnu.org; Sat, 08 Oct 2005 21:02:01 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sat, 08 Oct 2005 21:02:01 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 8 Oct 2005 21:01:39 +0100
User-Agent: KMail/1.8.2
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1166522.XyyiKyAt7Y";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200510082102.00044.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: RISC OS Port Part 2 - Address space abstraction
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
X-List-Received-Date: Sat, 08 Oct 2005 20:02:09 -0000

--nextPart1166522.XyyiKyAt7Y
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

I have uploaded part 2 of the the RISC OS port to my website:
http://www.majoroak.f2s.com/tim/grub/patches/grub2-patch6.diff.gz

Like before the remaining changes to my tree are at:
http://www.majoroak.f2s.com/tim/grub/patches/grub2-patch6-remainder.diff.gz

To avoid confusion I have created a (temporary) webpage for the RISC OS Por=
t:
http://www.majoroak.f2s.com/tim/grub/RISC_OS.html

This part consists of a general purpose address space abstraction which=20
allows:
=2D Allocating and freeing memory from the target address space.
=2D Allocating and freeing memory in GRUB's address space to store data int=
ended=20
for the corresponding area in the target address space.
=2D Booting a system into the address space.

The implemention for physical address space on RISC OS uses are:
=2D memory/defragment.c, a generic page move list calculator.
=2D memory/arm/mmu_off.S, MMU disabling code for ARM, uses the instruction =
cache=20
to prevent reads from the physical address corresponding to it's virtual=20
address.
=2D memory/arm/relocate.S, an ARM page move routine.


This code could also be used to:
=2D Boot from Windows CE (aka PocketPC) and EPOC32.
=2D Boot from Linux using the kexec system call.
=2D Boot remote systems using the GDB protocol, often used on development=20
boards.
=2D Removing the requirement for the booted OS to be located in grub_os_are=
a on=20
i386.

There are a couple of issues with this code:

How should I print a grub_addr_t, so that it aligns up in columns?

Their is no support for OS boot functions to return errors. I propose that =
the=20
responsibility for calling grub_machine_fini be move to OS boot functions,=
=20
which will return a grub_err_t in case of an error.


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart1166522.XyyiKyAt7Y
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDSCW4jXSPyZ9/z+QRAgYYAJ9SLqxZsOWEHM/rKV5s/f97fTZhsgCgkjE7
2ZeQS8v0hNxx2xoIp1QjNHA=
=bNbH
-----END PGP SIGNATURE-----

--nextPart1166522.XyyiKyAt7Y--


