Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BXyB5-0002EE-2K
	for mharc-grub-devel@gnu.org; Wed, 09 Jun 2004 04:11:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BXyB3-0002Dt-EJ
	for grub-devel@gnu.org; Wed, 09 Jun 2004 04:11:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BXyB2-0002DT-8D
	for grub-devel@gnu.org; Wed, 09 Jun 2004 04:11:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BXyB2-0002DQ-54
	for grub-devel@gnu.org; Wed, 09 Jun 2004 04:11:16 -0400
Received: from [212.250.162.6] (helo=fep05-winn.mailhost.ntl.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BXyAM-0006tw-IR
	for grub-devel@gnu.org; Wed, 09 Jun 2004 04:10:34 -0400
Received: from bfg.majoroak.f2s.com ([217.137.179.28])
	by fep05-winn.mailhost.ntl.com with SMTP id
	<20040609081031.POUN4546.fep05-winn.mailhost.ntl.com@bfg.majoroak.f2s.com>
	for <grub-devel@gnu.org>; Wed, 9 Jun 2004 09:10:31 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.32)
	id 1BXosf-0003Kq-SD
	for grub-devel@gnu.org; Tue, 08 Jun 2004 23:15:42 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Tue, 08 Jun 2004 23:15:41 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 8 Jun 2004 16:21:26 +0100
User-Agent: KMail/1.6.2
References: <200405221621.51788.T.E.Baldwin99@members.leeds.ac.uk>
	<200405311209.42401.T.E.Baldwin99@members.leeds.ac.uk>
	<200406011930.36235.okuji@enbug.org>
In-Reply-To: <200406011930.36235.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
	micalg=pgp-sha1; boundary="Boundary-02=_3ldxA01o9LRppIf";
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Message-Id: <200406081621.27587.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <T.E.Baldwin99@members.leeds.ac.uk>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Sender: Timothy Baldwin <tim@majoroak.f2s.com>
Subject: Re: RISC OS/ARM port
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Wed, 09 Jun 2004 08:11:17 -0000


--Boundary-02=_3ldxA01o9LRppIf
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Tuesday 01 June 2004 18:30, Yoshinori K. Okuji wrote:
> On Monday 31 May 2004 13:09, Timothy Baldwin wrote:
> > The filing system API is older (before 1982), and well documented,
> > and has been used by 1000's or more released programs, the newer (1st
> > version of RISC OS at about 1987, with later revsions) block device
> > API has been used by about 10 released programs. Any comparisons with
> > PC BIOSes are irrelevant.
>
> Where is the documentation on the API? Is it possible to get it online?

Sorry for the slow replay.

Official documention exists as PDFs on CD-ROM and out of print, slightly ou=
t=20
of date books as the RISC OS Programmer's Reference Manual. (PRM)

Third party documention covering most system calls (SWIs), but no overview,=
 is=20
available online at:

> I'd like to look at it.

Unfortunately it is in non-standard format and the programs to convert to H=
TML=20
seem broken. However it a text based markup language in a continuous=20
allocation filesystem, so a text file viewer/editor which copes with illega=
l=20
characters should suffice.

=46or the block device (except CDs) interface lookup FileCore, for the FS=20
interface lookup FileSwitch, OS_File, OS_Find, OS_BPut, OS_BGet, OS_Args,=20
OS_GBPB and OS_FSControl.

I point out that R0 to R15 are CPU registers, and "pointer to FileCore=20
instance private word" should be "contents of word pointed to by FileCore=20
instance private word".

=2D-=20
Member AFFS, WYLUG, SWP (UK), ANL, RESPECT, Leeds SA, Leeds Anti-war coalit=
ion
No to software patents!    No to DRM/EUCD - hands off our computers!



--Boundary-02=_3ldxA01o9LRppIf
Content-Type: application/pgp-signature
Content-Description: signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.4 (GNU/Linux)

iD8DBQBAxdl3jXSPyZ9/z+QRAqLmAKCBozgQIAW+uU/eFsT4iAfDTLEZOACgz0o3
rOtEksnQI5JmXQD6Bephh8U=
=C16W
-----END PGP SIGNATURE-----

--Boundary-02=_3ldxA01o9LRppIf--


