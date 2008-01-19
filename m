Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JGH4g-00012K-2m
	for mharc-grub-devel@gnu.org; Sat, 19 Jan 2008 12:01:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JGH4f-00011y-26
	for grub-devel@gnu.org; Sat, 19 Jan 2008 12:01:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JGH4Z-00011I-S6
	for grub-devel@gnu.org; Sat, 19 Jan 2008 12:01:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JGH4Z-00011E-D8
	for grub-devel@gnu.org; Sat, 19 Jan 2008 12:01:35 -0500
Received: from kollasch.net ([168.103.54.221] helo=mail.kollasch.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jakllsch@kollasch.net>) id 1JGH4Y-0002ur-TS
	for grub-devel@gnu.org; Sat, 19 Jan 2008 12:01:35 -0500
Received: from kirkkit.kollasch.net (unknown
	[IPv6:2002:a867:36dd:1:216:3eff:fed1:27c5])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	(Authenticated sender: jakllsch@KOLLASCH.NET)
	by mail.kollasch.net (Postfix) with ESMTP id C4D373C126
	for <grub-devel@gnu.org>; Sat, 19 Jan 2008 17:00:56 +0000 (UTC)
Date: Sat, 19 Jan 2008 11:01:05 -0600
From: jakllsch@kollasch.net
To: grub-devel@gnu.org
Message-ID: <20080119170105.GJ1341@kirkkit.kollasch.net>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="SLfjTIIQuAzj8yil"
Content-Disposition: inline
User-Agent: Mutt/1.5.16 (2007-06-09)
X-detected-kernel: by monty-python.gnu.org: NetBSD 3.0 (DF)
Subject: UFS (FFS) support seems broken in grub2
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
X-List-Received-Date: Sat, 19 Jan 2008 17:01:41 -0000


--SLfjTIIQuAzj8yil
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi,

The UFS (or FFS as it's known to NetBSD)
support in grub2 does not seem to work for me.

I've tried multiple configurations of partitioning
(MBR, MBR & BSD disklabel, and even no partitioning),
the best I get is "Unknown filesystem".
This happens with either [UF]FSv[12].

Judging by some printfs i added, it is seeing the
correct magic in the superblock, but tracking down
the location it's actually bailing out is a bit
more eluding to me.

I'm using a checkout of grub2 CVS from today,
compiling on Debian GNU/Linux (etch).

The newfs(8) is from NetBSD 4.99.34,
if that makes any difference.

At the very least some tips on tracking this
down would be helpful.

Thanks,

	Jonathan Kollasch

--SLfjTIIQuAzj8yil
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)

iD8DBQFHkizROjx1ye3hmokRAoeZAJwPG2OgLM6A4/9Se1RW68hG+3PQKQCfcfdi
ORRzETtmnj6/XLmCeZecUuE=
=wiX0
-----END PGP SIGNATURE-----

--SLfjTIIQuAzj8yil--


