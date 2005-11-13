Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EbPKq-0004Tl-K0
	for mharc-grub-devel@gnu.org; Sun, 13 Nov 2005 16:24:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EbPKp-0004So-82
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:24:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EbPKk-0004RR-AS
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:24:22 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EbPKj-0004RB-PD
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:24:17 -0500
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EbPKi-0007cR-DB
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:24:17 -0500
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	jADLOAci018153
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sun, 13 Nov 2005 21:24:11 GMT
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EbPKb-0000Tt-2E
	for grub-devel@gnu.org; Sun, 13 Nov 2005 21:24:09 +0000
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sun, 13 Nov 2005 21:24:09 +0000 (GMT)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 13 Nov 2005 21:24:07 +0000
User-Agent: KMail/1.8.2
References: <200511131915.12348.T.E.Baldwin99@members.leeds.ac.uk>
	<877jbcgsyu.fsf@student.han.nl>
In-Reply-To: <877jbcgsyu.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1481472.KH2rJdRal7";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200511132124.07486.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: Re: symbol.h fix for ARM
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
X-List-Received-Date: Sun, 13 Nov 2005 21:24:23 -0000

--nextPart1481472.KH2rJdRal7
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Sunday 13 Nov 2005 21:04, Marco Gerards wrote:
> Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:
> > In ARM GAS syntax "@" marks the start of comment, which breaks symbol.h.
> > I choose double quotes as a replacement as they can't be used to start
> > comments.
> >
> > 2005-11-13  Timothy Baldwin  <T.E.Baldwin99@members.leeds.ac.uk>
> >
> >         Fix symbol.h for ARM.
> >
> >         * include/grub/symbol.h: (FUNCTION): Use double quotes
> > 	instead of "@" which marks the start of a comment on ARM.
> > 	(VARIABLE): Likewise.
>
> Have you tested if other archs keep working with this patch applied?

Tested both i386 and PowerPC. I don't see why it should break elsewhere as=
=20
giving double quotes a conflicting meaning would break .string etc. The GAS=
=20
manual does not mention any system dependences.

=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart1481472.KH2rJdRal7
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDd673jXSPyZ9/z+QRAvk2AJ90hbZ/I3UTO1pLi+1yTYR+y8H9mgCgzOhE
SSGOSDT7Xz0v4+H7dscaCqk=
=y01e
-----END PGP SIGNATURE-----

--nextPart1481472.KH2rJdRal7--


