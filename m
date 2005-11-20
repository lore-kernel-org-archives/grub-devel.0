Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EdqvJ-0005Ao-La
	for mharc-grub-devel@gnu.org; Sun, 20 Nov 2005 10:16:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EdqvH-00056Z-0D
	for grub-devel@gnu.org; Sun, 20 Nov 2005 10:16:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EdqvA-0004xT-HL
	for grub-devel@gnu.org; Sun, 20 Nov 2005 10:16:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Edque-0004Nt-6L
	for grub-devel@gnu.org; Sun, 20 Nov 2005 10:15:28 -0500
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1Edqud-0007V1-W3
	for grub-devel@gnu.org; Sun, 20 Nov 2005 10:15:28 -0500
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	jAKFFLci015606
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sun, 20 Nov 2005 15:15:25 GMT
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EdquV-0007Ly-SP
	for grub-devel@gnu.org; Sun, 20 Nov 2005 15:15:19 +0000
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sun, 20 Nov 2005 15:15:19 +0000 (GMT)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 20 Nov 2005 15:15:02 +0000
User-Agent: KMail/1.8.2
References: <200511182237.33441.T.E.Baldwin99@members.leeds.ac.uk>
	<200511191122.19345.T.E.Baldwin99@members.leeds.ac.uk>
	<2142c555064066b0c3d477dd0bd79ed7@penguinppc.org>
In-Reply-To: <2142c555064066b0c3d477dd0bd79ed7@penguinppc.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart2115935.tDAs4SVOFa";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200511201515.16914.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: Re: RISC OS rescue mode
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
X-List-Received-Date: Sun, 20 Nov 2005 15:16:08 -0000

--nextPart2115935.tDAs4SVOFa
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Saturday 19 Nov 2005 21:50, Hollis Blanchard wrote:
> On Nov 19, 2005, at 5:22 AM, Timothy Baldwin wrote:
> >>> 2005-08-29  Timothy Baldwin <T.E.Baldwin99@members.leeds.ac.uk>
> >>> 	* boot/arm/RISC_OS/!Run,feb: New file.
> >>
> >> What on earth is this file...? :)
> >
> > A script which loads the GRUB kernel.
>
> What I meant is that the filename is extremely unusual for Unix
> filesystems. Can it be named differently?

In the source any name is possible if build system is changed to allow=20
renaming files before/during installation.

The intention is for that file to execute whenever the directory it's insid=
e=20
is executed. For that it has to be called "!Run"  in RISC OS, and have the=
=20
correct filetype attribute. The de-facto standard means of storing the=20
filetype attribute in non RISC OS systems is to append it to the filename i=
n=20
hexidecimal. The exceptions being FAT and SMB without long filenames,=20
ISO9660, and zip files.


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart2115935.tDAs4SVOFa
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDgJMEjXSPyZ9/z+QRAsBpAKDMUbsQAbp4w3J56dUIDpnTRgl0GgCg3ZDQ
ZNvVxfVAVmrJr3Gzauki/50=
=sgUg
-----END PGP SIGNATURE-----

--nextPart2115935.tDAs4SVOFa--


