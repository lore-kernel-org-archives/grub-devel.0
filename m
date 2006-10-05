Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GVSDE-0003Ha-6Z
	for mharc-grub-devel@gnu.org; Thu, 05 Oct 2006 08:20:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GVSDB-0003Fp-PO
	for grub-devel@gnu.org; Thu, 05 Oct 2006 08:20:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GVSD9-0003Bc-Eh
	for grub-devel@gnu.org; Thu, 05 Oct 2006 08:20:24 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GVSD9-0003BM-9b
	for grub-devel@gnu.org; Thu, 05 Oct 2006 08:20:23 -0400
Received: from [195.54.107.73] (helo=mxfep02.bredband.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GVSJn-00031E-HZ
	for grub-devel@gnu.org; Thu, 05 Oct 2006 08:27:15 -0400
Received: from ironport.bredband.com ([195.54.107.82] [195.54.107.82])
	by mxfep02.bredband.com with ESMTP id
	<20061005122022.CFLH21247.mxfep02.bredband.com@ironport.bredband.com>
	for <grub-devel@gnu.org>; Thu, 5 Oct 2006 14:20:22 +0200
Received: from c-e5df71d5.029-19-73746f13.cust.bredbandsbolaget.se (HELO
	localhost.localdomain) ([213.113.223.229])
	by ironport.bredband.com with ESMTP; 05 Oct 2006 14:20:22 +0200
From: Johan Rydberg <jrydberg@night.trouble.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1159452747.451bd84b6c61a@imp1-g19.free.fr>
Date: Thu, 05 Oct 2006 14:45:54 +0200
In-Reply-To: <1159452747.451bd84b6c61a@imp1-g19.free.fr> (tgingold@free.fr's
	message of "Thu, 28 Sep 2006 16:12:27 +0200")
Message-ID: <87k63f7wxp.fsf@night.trouble.net>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
Subject: Re: Fix grub_strtoull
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
X-List-Received-Date: Thu, 05 Oct 2006 12:20:26 -0000

--=-=-=

tgingold@free.fr writes:

> 2006-09-28  Tristan Gingold  <tristan.gingold@bull.net>
>
> 	* kern/misc.c (grub_strtoull): guess the base only if not specified.
>

Committed.

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2.2 (GNU/Linux)

iD8DBQBFJP6G3CqIy3K3X2ERAgYjAKCWjYs9GiZVwtuVmhQVyhXP2tM1tACfeGdh
iQi6vc68/2Wx7LnjpvViOXs=
=pShB
-----END PGP SIGNATURE-----
--=-=-=--


