Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GXLiu-0002qM-Ey
	for mharc-grub-devel@gnu.org; Tue, 10 Oct 2006 13:49:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GXLir-0002pE-SB
	for grub-devel@gnu.org; Tue, 10 Oct 2006 13:48:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GXLio-0002mP-T3
	for grub-devel@gnu.org; Tue, 10 Oct 2006 13:48:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GXLio-0002mF-Lt
	for grub-devel@gnu.org; Tue, 10 Oct 2006 13:48:54 -0400
Received: from [195.54.107.73] (helo=mxfep02.bredband.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GXLqd-0008Jx-FT
	for grub-devel@gnu.org; Tue, 10 Oct 2006 13:56:59 -0400
Received: from ironport.bredband.com ([195.54.107.82] [195.54.107.82])
	by mxfep02.bredband.com with ESMTP id
	<20061010174853.BFPK14002.mxfep02.bredband.com@ironport.bredband.com>
	for <grub-devel@gnu.org>; Tue, 10 Oct 2006 19:48:53 +0200
Received: from c-f8df71d5.029-19-73746f13.cust.bredbandsbolaget.se (HELO
	localhost.localdomain) ([213.113.223.248])
	by ironport.bredband.com with ESMTP; 10 Oct 2006 19:48:53 +0200
From: Johan Rydberg <jrydberg@night.trouble.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1159443706.451bb4fad4e1a@imp6-g19.free.fr>
	<87hcys9k6r.fsf@night.trouble.net>
Date: Tue, 10 Oct 2006 20:15:26 +0200
In-Reply-To: <87hcys9k6r.fsf@night.trouble.net> (Johan Rydberg's message of
	"Thu, 28 Sep 2006 15:47:56 +0200")
Message-ID: <87r6xg6nr5.fsf@night.trouble.net>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
Subject: Re: Grub for ia64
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
X-List-Received-Date: Tue, 10 Oct 2006 17:48:58 -0000

--=-=-=
Content-Transfer-Encoding: quoted-printable

Johan Rydberg <jrydberg@night.trouble.net> writes:

> Anyhow, when I get a few more minutes over I'll try to review your
> patches more in depth.=20=20

A few comments;

 * Would it be possible for you to rewrite kern/ia64/efi/startup.S,
   so that you hold the copyright for it?

 * Same goes for kern/ia64/efi/reloc_ia64.S.

(Or maybe it is possible to find similar code in for example GNU libc,
 that is already copyrighted to FSF.)

 * Most of the math functions in kern/ia64 should be available in
   libgcc.  Could you try to link it against "gcc -print-libgcc-file-name"?

~j

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2.2 (GNU/Linux)

iD8DBQBFK+NB3CqIy3K3X2ERAt1eAJ48D7FILynh/lX+AGqyoeGdT42RIwCcCeTi
jdirX+a3y8IAhwSxVt3ulq0=
=SSeF
-----END PGP SIGNATURE-----
--=-=-=--


