Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CWeCD-0006C5-St
	for mharc-grub-devel@gnu.org; Tue, 23 Nov 2004 12:11:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CWeCA-0006Bg-If
	for grub-devel@gnu.org; Tue, 23 Nov 2004 12:11:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CWeC7-0006A9-Pk
	for grub-devel@gnu.org; Tue, 23 Nov 2004 12:11:12 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CWeC7-00069s-Lx
	for grub-devel@gnu.org; Tue, 23 Nov 2004 12:11:11 -0500
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CWe2Z-0002jA-4i
	for grub-devel@gnu.org; Tue, 23 Nov 2004 12:01:19 -0500
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	iANH1FnG028906
	(version=TLSv1/SSLv3 cipher=RC4-SHA bits=128 verify=NO)
	for <grub-devel@gnu.org>; Tue, 23 Nov 2004 17:01:17 GMT
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.34)
	id 1CWe2U-0005zf-B4
	for grub-devel@gnu.org; Tue, 23 Nov 2004 17:01:14 +0000
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Tue, 23 Nov 2004 17:01:11 +0000 (GMT)
To: grub-devel@gnu.org
Date: Tue, 23 Nov 2004 17:00:56 +0000
User-Agent: KMail/1.7
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1691885.s2ixKx7Gjx";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200411231701.07309.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Sender: Timothy Baldwin <tim@majoroak.f2s.com>
Subject: RISC OS port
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
X-List-Received-Date: Tue, 23 Nov 2004 17:11:16 -0000

--nextPart1691885.s2ixKx7Gjx
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

During the past few months I have been working on a port to RISC OS an ARM=
=20
processors. It has reached the point where it can boot Linux, and IMO is=20
nearly ready to be included in CVS. It does not support to booting of=20
compressed Linux kernels as the decompression code has not been updated to=
=20
the new parameter passing convention.

It includes support to access filesystems though the RISC OS filesystem API=
,=20
which error numbers should be returned in case of an error?

I propose returning GRUB_ERR_FILE_NOT_FOUND when RISC OS return a file not=
=20
found error, and in other cases returning an error number based on what Gru=
b=20
is trying to do, ie one of:

GRUB_ERR_FILE_CLOSE_ERROR
GRUB_ERR_FILE_OPEN_ERROR
GRUB_ERR_FILE_READ_ERROR
GRUB_ERR_DIR_READ_ERROR

The other ends which need tidying up before inclusion in CVS are:
Write a changelog
=46ix copyright notices
Write support for ARMv4 (eg. StrongARM) and ARMv5 processors (eg. XScale).
=46ix the arrow keys

What codes should the arrow keys return? The openfirmware and PC drivers=20
disagree.

Since the patch 138KiB large I have put it on the web at:
http://www.majoroak.f2s.com/tim/grub/downloads/patch2.diff

It's sha1sum is: 7b40a537ce5d110eaf3ea73801853fe198c8841f
It's md5sum is:  20ccbc634b13d86c2643adfed95d36a7

TODO list:
Support access to RISC OS files not on (or symlinked from) devices supporte=
d=20
by Grub.
Support loading of Linux initrds.
Write an installer and updater.
Possibly support attaching modules to the kernel.

=2D-=20
Member AFFS, WYLUG, SWP (UK), ANL, RESPECT, Leeds SA, Leeds Anti-war coalit=
ion
No to software patents!

--nextPart1691885.s2ixKx7Gjx
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.5 (GNU/Linux)

iD8DBQBBo2zSjXSPyZ9/z+QRAp4mAJ0a1Q4oM7XmvKCI+LEw4aMCVrp3HgCZAXvS
+OUgMI3yNmP2cv6nE8pgR+E=
=XQzD
-----END PGP SIGNATURE-----

--nextPart1691885.s2ixKx7Gjx--


