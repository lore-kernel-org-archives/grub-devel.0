Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ET6az-0004wb-As
	for mharc-grub-devel@gnu.org; Fri, 21 Oct 2005 19:46:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ET6aw-0004wL-Op
	for grub-devel@gnu.org; Fri, 21 Oct 2005 19:46:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ET6av-0004w9-6E
	for grub-devel@gnu.org; Fri, 21 Oct 2005 19:46:42 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ET6av-0004w6-0W
	for grub-devel@gnu.org; Fri, 21 Oct 2005 19:46:41 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1ET6av-00029C-16
	for grub-devel@gnu.org; Fri, 21 Oct 2005 19:46:41 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j9LNkbci027166
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sat, 22 Oct 2005 00:46:39 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1ET6ap-0000mx-Ip
	for grub-devel@gnu.org; Sat, 22 Oct 2005 00:46:35 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sat, 22 Oct 2005 00:46:35 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 22 Oct 2005 00:46:33 +0100
User-Agent: KMail/1.8.2
References: <200510211417.41141.T.E.Baldwin99@members.leeds.ac.uk>
	<87ek6eo6nn.fsf@student.han.nl>
	<200510220024.48173.okuji@enbug.org>
In-Reply-To: <200510220024.48173.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart18238928.R6JxA0JrFE";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200510220046.33572.T.E.Baldwin99@members.leeds.ac.uk>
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
X-List-Received-Date: Fri, 21 Oct 2005 23:46:42 -0000

--nextPart18238928.R6JxA0JrFE
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Friday 21 Oct 2005 23:24, Yoshinori K. Okuji wrote:
> On Saturday 22 October 2005 12:18 am, Marco Gerards wrote:
> > > 	* include/grub/types.h (grub_lba_t): New typedef.
> >
> > Why did you choose this name?=20

LBA as an abbreviation of logical block address is in common use. And makes=
 it=20
clear that it is a count of sectors not bytes.

> > What about using grub_sector_t instead=20
> > as name?

Good. Just not as immediately obvious that it is an address, as opposed 512=
=20
bytes of data, but may be more easier understood.

> I think it is better to define grub_off_t as grub_uint64_t, and use
> grub_off_t.

Misleading as POSIX uses off_t as a byte offset. Also grub_off_t would be=20
logical type name for file offsets, which should use a separate type to aid=
=20
changing it.

Also grub_off_t is used in kern/mm.c to count bytes of memory.

And finally I just noticed grub_lba_t (or whatever) should be defined furth=
er=20
up types.h.=20


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart18238928.R6JxA0JrFE
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDWX3ZjXSPyZ9/z+QRAqYnAJ4rPTbp1M9y/LI1Ig21OUMlr/pCigCgwhL2
8p2fmBGjigbrcPAHvXAL4P4=
=XvOk
-----END PGP SIGNATURE-----

--nextPart18238928.R6JxA0JrFE--


