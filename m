Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ETo7e-0002jl-1P
	for mharc-grub-devel@gnu.org; Sun, 23 Oct 2005 18:15:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ETo7a-0002iY-Qc
	for grub-devel@gnu.org; Sun, 23 Oct 2005 18:15:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ETo7Z-0002h2-8I
	for grub-devel@gnu.org; Sun, 23 Oct 2005 18:15:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ETo7Y-0002gn-OH
	for grub-devel@gnu.org; Sun, 23 Oct 2005 18:15:16 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1ETo7Y-0007UY-H0
	for grub-devel@gnu.org; Sun, 23 Oct 2005 18:15:16 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j9NMFDci005261
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sun, 23 Oct 2005 23:15:15 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1ETo7U-0004dQ-M4
	for grub-devel@gnu.org; Sun, 23 Oct 2005 23:15:12 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sun, 23 Oct 2005 23:15:12 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 23 Oct 2005 23:15:09 +0100
User-Agent: KMail/1.8.2
References: <200510211417.41141.T.E.Baldwin99@members.leeds.ac.uk>
	<87ek6eo6nn.fsf@student.han.nl>
In-Reply-To: <87ek6eo6nn.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1726172.KNdpSuCf9D";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200510232315.10472.T.E.Baldwin99@members.leeds.ac.uk>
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
X-List-Received-Date: Sun, 23 Oct 2005 22:15:19 -0000

--nextPart1726172.KNdpSuCf9D
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Friday 21 Oct 2005 23:18, Marco Gerards wrote:

> Why did you choose this name?  What about using grub_sector_t instead
> as name?

I now see Linux uses sector_t.

Revised patch using grub_sector_t and definition higher up types.h:
http://www.majoroak.f2s.com/tim/grub/patches/grub2-patch14b.diff.gz

It needs testing on PowerPC and SPARC.

> I still have to look at the RISC OS patches you sent in so far.  I
> hope you can still wait a bit, my own hacking already consumes all
> time I have... :-/.  Sorry for this very long delay.

I've merged some bug fixes into the patches they correct, and added rules f=
or
your parser. See: http://www.majoroak.f2s.com/tim/grub/RISC_OS/

Good luck with your exams.


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart1726172.KNdpSuCf9D
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDXAtujXSPyZ9/z+QRAvZDAJ9/HwkrFDvGKdG0avqTdOnFEcsscACeINe6
SZJrL1mgqu4PC40G8qTf4Nw=
=FBR9
-----END PGP SIGNATURE-----

--nextPart1726172.KNdpSuCf9D--


