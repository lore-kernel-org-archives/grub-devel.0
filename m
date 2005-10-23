Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EThNs-0001fa-O0
	for mharc-grub-devel@gnu.org; Sun, 23 Oct 2005 11:03:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EThNq-0001fA-Od
	for grub-devel@gnu.org; Sun, 23 Oct 2005 11:03:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EThNn-0001dn-Nk
	for grub-devel@gnu.org; Sun, 23 Oct 2005 11:03:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EThNn-0001dI-DB
	for grub-devel@gnu.org; Sun, 23 Oct 2005 11:03:35 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EThNn-0007Fs-1M
	for grub-devel@gnu.org; Sun, 23 Oct 2005 11:03:35 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j9NF3Wci017642
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sun, 23 Oct 2005 16:03:33 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EThNj-0005tB-IE
	for grub-devel@gnu.org; Sun, 23 Oct 2005 16:03:31 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sun, 23 Oct 2005 16:03:31 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 23 Oct 2005 16:03:30 +0100
User-Agent: KMail/1.8.2
References: <435B72E9.6070603@nic.fi>
In-Reply-To: <435B72E9.6070603@nic.fi>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1195400.f49uHe0Wbm";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200510231603.30816.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: Re: Video subsystem draft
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
X-List-Received-Date: Sun, 23 Oct 2005 15:03:39 -0000

--nextPart1195400.f49uHe0Wbm
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Sunday 23 Oct 2005 12:24, Vesa J=C3=A4=C3=A4skel=C3=A4inen wrote:
> Hi,
>
> I made a draft how video subsystem could work. It doesn't currently
> contain information about internals, but is more concentrated on usage
> of the API.

GRUB should support modes with fixed palettes, in order to support (firmwar=
e)=20
windowing systems, such as RISC OS and Windows CE.

The VIDC1 256 colour with 16 entry palette modes could also treated as havi=
ng=20
a fixed palette.

=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart1195400.f49uHe0Wbm
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDW6ZCjXSPyZ9/z+QRAlUIAKCMT032q0RFbiu76reh7jiFr26kcgCfbm8u
SVMDhUVGig5Dmxh/+neKCuk=
=oFSs
-----END PGP SIGNATURE-----

--nextPart1195400.f49uHe0Wbm--


