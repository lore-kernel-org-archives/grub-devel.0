Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EThH6-0007dA-KB
	for mharc-grub-devel@gnu.org; Sun, 23 Oct 2005 10:56:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EThH3-0007aB-Vv
	for grub-devel@gnu.org; Sun, 23 Oct 2005 10:56:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EThH1-0007Yj-Gl
	for grub-devel@gnu.org; Sun, 23 Oct 2005 10:56:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EThGM-0007E5-OW
	for grub-devel@gnu.org; Sun, 23 Oct 2005 10:55:55 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EThGM-0006iT-Ry
	for grub-devel@gnu.org; Sun, 23 Oct 2005 10:55:55 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j9NEtpci016039
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sun, 23 Oct 2005 15:55:52 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EThGH-0005lS-LL
	for grub-devel@gnu.org; Sun, 23 Oct 2005 15:55:49 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sun, 23 Oct 2005 15:55:49 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 23 Oct 2005 15:55:38 +0100
User-Agent: KMail/1.8.2
References: <9a9e5ab90510230113u59a2c7e8j1eae510a7ba5e8c6@mail.gmail.com>
In-Reply-To: <9a9e5ab90510230113u59a2c7e8j1eae510a7ba5e8c6@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart2142098.C4YphGhBzc";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200510231555.46618.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: Re: elf substitute for nbgrub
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
X-List-Received-Date: Sun, 23 Oct 2005 14:56:39 -0000

--nextPart2142098.C4YphGhBzc
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Sunday 23 Oct 2005 09:13, Nilesh Agrawal wrote:
> Hi all,
> I am trying to boot IBM netvista thin clients using nbgrub, but it
> says unsupported file type.

GRUB Legacy only works on PC BIOS on i386 PCs.
GRUB 2 only works on PC BIOS on i386 PCs, Openfirmware on PowerPC and RISC =
OS=20
on ARM. A Openfirmware on SPARC64 port in in progress.

As far as I can tell IBM netvista thin clients are none of those.

=46urthermore GRUB 2 currently contains no network support, so only the RIS=
C OS=20
port can boot an OS from a network.

> I want an elf executable which is equivalent to nbgrub (Netboot image, mo=
de
> 2) How can i create it ??

What for? Anyhow it can be found the build directory with a filename ending=
 in=20
".exec".

=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart2142098.C4YphGhBzc
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDW6RyjXSPyZ9/z+QRArxlAJ9YeG8z7SW+BoqrPdPCANZgxM0djQCgx0WL
a9XuAgoAundQrVu+oMXzs6Y=
=9Kmt
-----END PGP SIGNATURE-----

--nextPart2142098.C4YphGhBzc--


