Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ETHy3-0007ft-5H
	for mharc-grub-devel@gnu.org; Sat, 22 Oct 2005 07:55:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ETHxy-0007fY-EL
	for grub-devel@gnu.org; Sat, 22 Oct 2005 07:55:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ETHxu-0007f8-PF
	for grub-devel@gnu.org; Sat, 22 Oct 2005 07:55:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ETHwS-0007X4-GB
	for grub-devel@gnu.org; Sat, 22 Oct 2005 07:53:41 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1ETHwS-0007id-C0
	for grub-devel@gnu.org; Sat, 22 Oct 2005 07:53:40 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j9MBrZci020928
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sat, 22 Oct 2005 12:53:37 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1ETHwL-0005Ja-Ps
	for grub-devel@gnu.org; Sat, 22 Oct 2005 12:53:33 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sat, 22 Oct 2005 12:53:33 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 22 Oct 2005 12:53:22 +0100
User-Agent: KMail/1.8.2
References: <200510211417.41141.T.E.Baldwin99@members.leeds.ac.uk>
	<200510220046.33572.T.E.Baldwin99@members.leeds.ac.uk>
	<200510220206.22576.okuji@enbug.org>
In-Reply-To: <200510220206.22576.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1428361.7J2basJidQ";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200510221253.31223.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: Re: [patch] 64 bit disk address support (= 8192EiB disks)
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
X-List-Received-Date: Sat, 22 Oct 2005 11:55:16 -0000

--nextPart1428361.7J2basJidQ
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Saturday 22 Oct 2005 01:06, Yoshinori K. Okuji wrote:
> On Saturday 22 October 2005 01:46 am, Timothy Baldwin wrote:

> > Misleading as POSIX uses off_t as a byte offset. Also grub_off_t would =
be
> > logical type name for file offsets, which should use a separate type to
> > aid changing it.
>
> I disagree. The development environment of GRUB was created to be
> intentionally similar to POSIX. For example, look at the usage of
> grub_size_t. It is rather convenient that one can guess how to program in
> GRUB based on an experience on POSIX.

That is exactly my point. POSIX uses off_t as a byte counts into files, the=
=20
type we are discussing the name of is used for sector counts.

> > Also grub_off_t is used in kern/mm.c to count bytes of memory.
>
> What is bad?

It should use grub_size_t for memory, in order follow POSIX.


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart1428361.7J2basJidQ
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDWig7jXSPyZ9/z+QRAtYcAJ4qA2/RldK5oX+c/Gr+eFeEszQbCgCfQd0Q
UTa5XrE7oJqwezYYQS5B3qY=
=L3pv
-----END PGP SIGNATURE-----

--nextPart1428361.7J2basJidQ--


