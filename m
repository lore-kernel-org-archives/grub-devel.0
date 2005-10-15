Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EQs7p-0000Ip-Kl
	for mharc-grub-devel@gnu.org; Sat, 15 Oct 2005 15:55:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EQs7n-0000HK-Kn
	for grub-devel@gnu.org; Sat, 15 Oct 2005 15:55:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EQs7m-0000Gz-3x
	for grub-devel@gnu.org; Sat, 15 Oct 2005 15:55:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EQs7l-0000Gw-Up
	for grub-devel@gnu.org; Sat, 15 Oct 2005 15:55:22 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EQs7m-0004Ch-1d
	for grub-devel@gnu.org; Sat, 15 Oct 2005 15:55:22 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j9FJtHci004980
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sat, 15 Oct 2005 20:55:20 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EQs7g-0006qD-62
	for grub-devel@gnu.org; Sat, 15 Oct 2005 20:55:16 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sat, 15 Oct 2005 20:55:16 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 15 Oct 2005 20:55:13 +0100
User-Agent: KMail/1.8.2
References: <200510150147.45096.T.E.Baldwin99@members.leeds.ac.uk>
	<200510151007.24103.okuji@enbug.org>
	<200510151934.11795.okuji@enbug.org>
In-Reply-To: <200510151934.11795.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart3228638.NqePk4fT9H";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200510152055.13526.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: Re: gzio is broken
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
X-List-Received-Date: Sat, 15 Oct 2005 19:55:23 -0000

--nextPart3228638.NqePk4fT9H
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Saturday 15 Oct 2005 18:34, Yoshinori K. Okuji wrote:
> On Saturday 15 October 2005 10:07 am, Yoshinori K. Okuji wrote:
> > > Problem 2: Reading gzip files all at once results in corruption of the
> > > data. It can be exposed by this patch:
> >
> > Can you investigate this problem?
>
> I don't see any problem on my laptop (i386). So this might be specific to
> ARM.

It isn't, the problem shows up on my i386 desktop in grub-emu. On i386 at l=
east,
it shows up with a clean source + patch from my last email:

grub> cmp /grub2-20051007.tar /grub2-20051007.tar.gz
Compare `/grub2-20051007.tar' and `/grub2-20051007.tar.gz':
Differ at the offset 65536: 0x63 [/grub2-20051007.tar], 0x0 [/grub2-2005100=
7.tar.gz]

I've tried with all these compilers:

$ gcc --version
gcc (GCC) 4.0.2 (Debian 4.0.2-2)
Copyright (C) 2005 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

$ /usr/bin/gcc-3.4 --version
gcc-3.4 (GCC) 3.4.5 20050821 (prerelease) (Debian 3.4.4-8)
Copyright (C) 2004 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

$ /usr/bin/gcc-3.3  --version
gcc-3.3 (GCC) 3.3.6 (Debian 1:3.3.6-10)
Copyright (C) 2003 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.


I have double checked that the files are identical after decompression, and
the cmp command works correctly with uncompressed files.

The SHA1 hashes of the test data are:
2ca1f322c8d030bbe661de37eddfbe846c9b935e  /mnt/grub2-20051007.tar
fde79ad954b655bbde711684b3a403919928fbb3  /mnt/grub2-20051007.tar.gz

And it is still at:
http://www.majoroak.f2s.com/tim/grub/downloads/grub2-20051007.tar.gz

=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart3228638.NqePk4fT9H
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDUV6hjXSPyZ9/z+QRAk2nAJwMPazB6AXP3Q0yc6KkslSWoO5SfQCgzy0K
QYCIldai3oZqYlbEmpb8Z84=
=0ma/
-----END PGP SIGNATURE-----

--nextPart3228638.NqePk4fT9H--


