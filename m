Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EcAWP-0000K8-MM
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2005 18:47:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EcAWL-0000Jp-UN
	for grub-devel@gnu.org; Tue, 15 Nov 2005 18:47:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EcAWK-0000Jc-BF
	for grub-devel@gnu.org; Tue, 15 Nov 2005 18:47:25 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EcAWK-0000JZ-5N
	for grub-devel@gnu.org; Tue, 15 Nov 2005 18:47:24 -0500
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EcAWK-0004fM-6A
	for grub-devel@gnu.org; Tue, 15 Nov 2005 18:47:24 -0500
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	jAFNlLci018664
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 15 Nov 2005 23:47:22 GMT
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EcAWF-0006VE-P1
	for grub-devel@gnu.org; Tue, 15 Nov 2005 23:47:19 +0000
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Tue, 15 Nov 2005 23:47:19 +0000 (GMT)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 15 Nov 2005 23:47:17 +0000
User-Agent: KMail/1.8.2
References: <a6265da20511151307g7aac4e2fs4d9e81b9976c0907@mail.gmail.com>
	<200511151558.56537.hollis@penguinppc.org>
	<a6265da20511151434q542782e5ya8f116c203351659@mail.gmail.com>
In-Reply-To: <a6265da20511151434q542782e5ya8f116c203351659@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart3950154.LiRSovo245";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200511152347.17600.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Cc: Dennis Clarke <blastwave@gmail.com>
Subject: Re: A ready to run GRUB2 boot loader for the Genesi ODW ?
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
X-List-Received-Date: Tue, 15 Nov 2005 23:47:26 -0000

--nextPart3950154.LiRSovo245
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Tuesday 15 Nov 2005 22:34, Dennis Clarke wrote:

> One of the many joys of GRUB2 is that it isn't specific to anything
> really.  But I am guessing.  Maybe it could never work on ARM or a Dec
> Alpha but I don't see why not.

It *does* work on ARM, though the needed changes aren't in the CVS yet. The=
=20
only firmware supported so far is RISC OS. I've thought about using the Lin=
ux=20
kexec system call, and standalone and Windows CE ports.


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart3950154.LiRSovo245
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD4DBQBDenOFjXSPyZ9/z+QRAoJBAJd+AMZaXOOA1CuJ9ug/4t/+T9X+AKCR7XCV
LtZj0TDPVpfX7XUcLLE1xw==
=b8o+
-----END PGP SIGNATURE-----

--nextPart3950154.LiRSovo245--


