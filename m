Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ER4lT-0006LB-UQ
	for mharc-grub-devel@gnu.org; Sun, 16 Oct 2005 05:25:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ER4lP-0006El-SG
	for grub-devel@gnu.org; Sun, 16 Oct 2005 05:25:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ER4lL-0006B4-3n
	for grub-devel@gnu.org; Sun, 16 Oct 2005 05:25:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ER4lK-0006Aq-Ps
	for grub-devel@gnu.org; Sun, 16 Oct 2005 05:25:02 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1ER4lK-0002fw-Kr
	for grub-devel@gnu.org; Sun, 16 Oct 2005 05:25:02 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j9G9Owci010014
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sun, 16 Oct 2005 10:25:00 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1ER4lF-0004KA-0v
	for grub-devel@gnu.org; Sun, 16 Oct 2005 10:24:57 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sun, 16 Oct 2005 10:24:56 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 16 Oct 2005 10:24:43 +0100
User-Agent: KMail/1.8.2
References: <200510150147.45096.T.E.Baldwin99@members.leeds.ac.uk>
	<200510151007.24103.okuji@enbug.org>
	<200510151934.11795.okuji@enbug.org>
In-Reply-To: <200510151934.11795.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart3734144.xC9LOLHdbF";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200510161024.54262.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: Re: gzio is broken (fix)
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
X-List-Received-Date: Sun, 16 Oct 2005 09:25:10 -0000

--nextPart3734144.xC9LOLHdbF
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

The patch fixes it:

diff -u -p -r1.2 gzio.c
=2D-- grub2/io/gzio.c   15 Oct 2005 09:22:31 -0000      1.2
+++ grub2/io/gzio.c   16 Oct 2005 08:55:38 -0000
@@ -1193,7 +1193,7 @@ grub_gzio_read (grub_file_t file, char *
        inflate_window (file);

       srcaddr =3D (char *) ((offset & (WSIZE - 1)) + gzio->slide);
=2D      size =3D gzio->saved_offset - file->offset;
+      size =3D gzio->saved_offset - offset;
       if (size > len)
        size =3D len;


2005-10-16  Timothy Baldwin <T.E.Baldwin99@members.leeds.ac.uk>

        * io/gzio.c (grub_gzio_read): Use offset instead of file->offset
	consistently within loop.

> I don't see any problem on my laptop (i386).

Did you apply my test patch and use a test file with an uncompressed size=20
larger than 32KiB?


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart3734144.xC9LOLHdbF
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDUhxmjXSPyZ9/z+QRApfXAJ0XfdlmcduN2BUXmV6ag/Ei+VZ/OgCfYja2
ciKXhMOXI/Viqh/m1036UbU=
=Twpd
-----END PGP SIGNATURE-----

--nextPart3734144.xC9LOLHdbF--


