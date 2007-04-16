Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HdQGV-0002HR-B6
	for mharc-grub-devel@gnu.org; Mon, 16 Apr 2007 08:25:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HdQGT-0002Go-5i
	for grub-devel@gnu.org; Mon, 16 Apr 2007 08:25:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HdQGR-0002GD-QU
	for grub-devel@gnu.org; Mon, 16 Apr 2007 08:25:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HdQGR-0002G9-JQ
	for grub-devel@gnu.org; Mon, 16 Apr 2007 08:24:59 -0400
Received: from mxfep02.bredband.com ([195.54.107.73])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jrydberg@gnu.org>) id 1HdQBp-0006TW-4u
	for grub-devel@gnu.org; Mon, 16 Apr 2007 08:20:13 -0400
Received: from ironport2.bredband.com ([195.54.107.84] [195.54.107.84])
	by mxfep02.bredband.com with ESMTP id
	<20070416122012.GBGB2832.mxfep02.bredband.com@ironport2.bredband.com>
	for <grub-devel@gnu.org>; Mon, 16 Apr 2007 14:20:12 +0200
Received: from c-e8df71d5.029-19-73746f13.cust.bredbandsbolaget.se (HELO
	localhost.localdomain) ([213.113.223.232])
	by ironport2.bredband.com with ESMTP; 16 Apr 2007 14:20:12 +0200
From: Johan Rydberg <jrydberg@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <000001c77d36$d27e7f80$030010ac@ozeki>
Date: Mon, 16 Apr 2007 14:28:18 +0200
In-Reply-To: <000001c77d36$d27e7f80$030010ac@ozeki> (Hitoshi Ozeki's message
	of "Fri, 13 Apr 2007 04:14:29 +0900")
Message-ID: <87y7ksqza5.fsf@gnu.org>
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
X-List-Received-Date: Mon, 16 Apr 2007 12:25:01 -0000

--=-=-=

"Hitoshi Ozeki" <h-ozeki@ck2.so-net.ne.jp> writes:

> Hello, all.
>
> GRUB 1.95 cannot read the ufs filesystem.
> Because, 1.95 mistakes a usage of char pointer.
> This patch fixes this problem, and make it a bit better.

Could you maybe point out the problem for us?  Personally, I think the
use of pointers make the code more complex.

~j

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2.2 (GNU/Linux)

iD8DBQBGI2vk3CqIy3K3X2ERAgwNAKCVU9e8opFwet4e0Xmddl6Q1QmnVACeIb1j
T9IKhzJ8GM79SmA3SmaLbIM=
=7sQF
-----END PGP SIGNATURE-----
--=-=-=--


