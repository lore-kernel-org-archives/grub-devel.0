Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EU7mk-00042i-EL
	for mharc-grub-devel@gnu.org; Mon, 24 Oct 2005 15:15:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EU7mh-00042C-HF
	for grub-devel@gnu.org; Mon, 24 Oct 2005 15:15:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EU7me-00041d-OH
	for grub-devel@gnu.org; Mon, 24 Oct 2005 15:15:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EU7me-00041a-LU
	for grub-devel@gnu.org; Mon, 24 Oct 2005 15:15:00 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EU7me-00080E-Fo
	for grub-devel@gnu.org; Mon, 24 Oct 2005 15:15:00 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j9OJEtci002632
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Mon, 24 Oct 2005 20:14:58 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EU7mY-0001Vz-Lg
	for grub-devel@gnu.org; Mon, 24 Oct 2005 20:14:54 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Mon, 24 Oct 2005 20:14:54 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 24 Oct 2005 20:14:41 +0100
User-Agent: KMail/1.8.2
References: <200510211417.41141.T.E.Baldwin99@members.leeds.ac.uk>
	<200510232315.10472.T.E.Baldwin99@members.leeds.ac.uk>
	<8764rnmcrm.fsf@student.han.nl>
In-Reply-To: <8764rnmcrm.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1753898.X21m7xjXbo";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200510242014.52110.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: RISC OS patches (was [patch] 64 bit disk address support (= 8192EiB
	disks))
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
X-List-Received-Date: Mon, 24 Oct 2005 19:15:03 -0000

--nextPart1753898.X21m7xjXbo
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Monday 24 Oct 2005 11:26, Marco Gerards wrote:
> Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:
> >> I still have to look at the RISC OS patches you sent in so far.  I
> >> hope you can still wait a bit, my own hacking already consumes all
> >> time I have... :-/.  Sorry for this very long delay.
> >
> > I've merged some bug fixes into the patches they correct, and added rul=
es
> > for your parser. See: http://www.majoroak.f2s.com/tim/grub/RISC_OS/
>
> I just committed this patch to CVS.  What are the rules/bug-fixes you
> added?

The bug-fixes to RISC OS code I have previously posted to this list, and th=
e=20
make rules needed by your parser on RISC OS.


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart1753898.X21m7xjXbo
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDXTKsjXSPyZ9/z+QRAk51AKDdbkGFR3auFFzwhks1YwTWckwrTwCeOGR0
F12Uk3kuXXqv3+EFdzhOX40=
=UFpO
-----END PGP SIGNATURE-----

--nextPart1753898.X21m7xjXbo--


