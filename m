Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ICIhv-0000Ux-3d
	for mharc-grub-devel@gnu.org; Sat, 21 Jul 2007 13:25:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ICIht-0000Us-Gp
	for grub-devel@gnu.org; Sat, 21 Jul 2007 13:25:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ICIhs-0000Ud-E1
	for grub-devel@gnu.org; Sat, 21 Jul 2007 13:25:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ICIhs-0000Ua-8f
	for grub-devel@gnu.org; Sat, 21 Jul 2007 13:25:28 -0400
Received: from barmail1.idig.net ([64.34.111.254])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kevin@lacqui.com>) id 1ICIhr-0006j9-Th
	for grub-devel@gnu.org; Sat, 21 Jul 2007 13:25:28 -0400
Received: from nweb1.idig.net (nweb1.idig.net [216.187.70.70])
	by barmail1.idig.net (Spam Firewall) with ESMTP id A3C0B7EE28A
	for <grub-devel@gnu.org>; Sat, 21 Jul 2007 10:25:25 -0700 (PDT)
Received: from blk-138-49-15.eastlink.ca ([24.138.49.15]
	helo=lacqui.lacqui.com) by nweb1.idig.net with esmtp (Exim 4.63)
	(envelope-from <kevin@lacqui.com>) id 1ICIhp-0001jZ-MM
	for grub-devel@gnu.org; Sat, 21 Jul 2007 10:25:25 -0700
Received: from localhost (localhost [127.0.0.1])
	by lacqui.lacqui.com (Postfix) with SMTP id 546B06C0161
	for <grub-devel@gnu.org>; Sat, 21 Jul 2007 14:25:22 -0300 (ADT)
Date: Sat, 21 Jul 2007 14:25:14 -0300
From: Kevin Lacquement <kevin@lacqui.com>
To: grub-devel@gnu.org
Message-Id: <20070721142514.5925ce05.kevin@lacqui.com>
In-Reply-To: <20070720172105.GA32667@aragorn>
References: <20070717062925.c67ff003.kevin@lacqui.com>
	<20070720172105.GA32667@aragorn>
X-Mailer: Sylpheed 2.4.3 (GTK+ 2.10.14; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
	micalg="PGP-SHA1";
	boundary="Signature=_Sat__21_Jul_2007_14_25_15_-0300_wN9EV.52SvApo9bK"
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - nweb1.idig.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - lacqui.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-kernel: Linux 2.4-2.6
Subject: Re: [PATCH] Build issues with parallel make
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
X-List-Received-Date: Sat, 21 Jul 2007 17:25:29 -0000

--Signature=_Sat__21_Jul_2007_14_25_15_-0300_wN9EV.52SvApo9bK
Content-Type: text/plain; charset=US-ASCII
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, 20 Jul 2007 19:21:05 +0200
Robert Millan <rmh@aybabtu.com> wrote:


> Thank you for your help, but it is a bit more complicated than that.  The=
 file
> you're modifiing is dynamicaly generated with:
>=20
>   ruby1.8 genmk.rb < conf/i386-pc.rmk > conf/i386-pc.mk
>=20
> Making this work properly might be a bit trickier.  I myself don't unders=
tand
> it (plus, I'm ruby illiterate), so I'm afraid I can't be of help on this.
>=20

Thank you for your response.  As I said, it's pretty much a band-aid respon=
se.  I'll take deeper look at the build process.

Cheers,
Kevin

--Signature=_Sat__21_Jul_2007_14_25_15_-0300_wN9EV.52SvApo9bK
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.5 (GNU/Linux)

iD8DBQFGokGCr4p8oOjnnKARAqeNAJ92TO91ONg3aDlxesGHuuTK14I0ZQCfQ7CZ
SMRLoZrWzBmNr/L5lSIQ9DE=
=GEr9
-----END PGP SIGNATURE-----

--Signature=_Sat__21_Jul_2007_14_25_15_-0300_wN9EV.52SvApo9bK--


