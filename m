Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HdQF5-0001xy-Cp
	for mharc-grub-devel@gnu.org; Mon, 16 Apr 2007 08:23:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HdQF3-0001xt-N1
	for grub-devel@gnu.org; Mon, 16 Apr 2007 08:23:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HdQEz-0001xd-DH
	for grub-devel@gnu.org; Mon, 16 Apr 2007 08:23:32 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HdQEz-0001xa-8p
	for grub-devel@gnu.org; Mon, 16 Apr 2007 08:23:29 -0400
Received: from mxfep02.bredband.com ([195.54.107.73])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jrydberg@gnu.org>) id 1HdQAK-0006AM-Rd
	for grub-devel@gnu.org; Mon, 16 Apr 2007 08:18:42 -0400
Received: from ironport.bredband.com ([195.54.107.82] [195.54.107.82])
	by mxfep02.bredband.com with ESMTP
	id <20070416121802.GAJQ2832.mxfep02.bredband.com@ironport.bredband.com>
	for <grub-devel@gnu.org>; Mon, 16 Apr 2007 14:18:02 +0200
Received: from c-e8df71d5.029-19-73746f13.cust.bredbandsbolaget.se (HELO
	localhost.localdomain) ([213.113.223.232])
	by ironport.bredband.com with ESMTP; 16 Apr 2007 14:18:02 +0200
From: Johan Rydberg <jrydberg@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <000001c77d36$d27e7f80$030010ac@ozeki>
Date: Mon, 16 Apr 2007 14:26:07 +0200
In-Reply-To: <000001c77d36$d27e7f80$030010ac@ozeki> (Hitoshi Ozeki's message
	of "Fri, 13 Apr 2007 04:14:29 +0900")
Message-ID: <873b30sdy8.fsf@gnu.org>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
X-detected-kernel: Solaris 8 (1)
Subject: Re: GRUB 1.95 cannot read the ufs filesystem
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
X-List-Received-Date: Mon, 16 Apr 2007 12:23:34 -0000

--=-=-=

"Hitoshi Ozeki" <h-ozeki@ck2.so-net.ne.jp> writes:

> GRUB 1.95 cannot read the ufs filesystem.
> Because, 1.95 mistakes a usage of char pointer.
> This patch fixes this problem, and make it a bit better.

Thanks for you contribution.

> Attached file: ufs.patch.gz (1Kbytes)

In the future, could you maybe attach patches uncompressed, and
inlined (or with mime-type text/plain or similar) so we can review the
patch directly within the mail, and give you comments.

Thanks again,
Johan.

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2.2 (GNU/Linux)

iD8DBQBGI2ti3CqIy3K3X2ERAikiAKCWPtzriPoBB9juMDHJb+iZixKD/ACg3ZI6
10F/BkzaOmqojIkdMDQIUXw=
=kc4V
-----END PGP SIGNATURE-----
--=-=-=--


