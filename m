Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSx31-0000bS-6K
	for mharc-grub-devel@gnu.org; Tue, 12 Aug 2008 12:48:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSx2y-0000Wr-OZ
	for grub-devel@gnu.org; Tue, 12 Aug 2008 12:48:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSx2x-0000Th-9F
	for grub-devel@gnu.org; Tue, 12 Aug 2008 12:48:36 -0400
Received: from [199.232.76.173] (port=54913 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSx2w-0000TD-RJ
	for grub-devel@gnu.org; Tue, 12 Aug 2008 12:48:34 -0400
Received: from naboo.kollasch.net ([64.71.161.77]:64322)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jakllsch@kollasch.net>) id 1KSx2w-0006J3-FO
	for grub-devel@gnu.org; Tue, 12 Aug 2008 12:48:34 -0400
Received: from mail.kollasch.net (mail.kollasch.net
	[IPv6:2002:a867:36dd:1::19])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(Client CN "mail.kollasch.net",
	Issuer "CA Cert Signing Authority" (verified OK))
	by naboo.kollasch.net (Postfix) with ESMTPS id C05BC49C7B
	for <grub-devel@gnu.org>; Tue, 12 Aug 2008 16:48:32 +0000 (UTC)
Received: from tazenda.kollasch.net (tazenda.kollasch.net
	[IPv6:2002:a867:36dd:410:216:3eff:fe1e:883])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	(Authenticated sender: jakllsch@KOLLASCH.NET)
	by mail.kollasch.net (Postfix) with ESMTP id 352D13A32D
	for <grub-devel@gnu.org>; Tue, 12 Aug 2008 16:48:30 +0000 (UTC)
Date: Tue, 12 Aug 2008 16:48:29 +0000
From: "Jonathan A. Kollasch" <jakllsch@kollasch.net>
To: grub-devel@gnu.org
Message-ID: <20080812164829.GD23213@tazenda.kollasch.net>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="M38YqGLZlgb6RLPS"
Content-Disposition: inline
User-Agent: Mutt/1.5.17 (2007-11-01)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: multiboot ELF section header table info passing missing in grub2?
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
X-List-Received-Date: Tue, 12 Aug 2008 16:48:37 -0000


--M38YqGLZlgb6RLPS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

hi,

Robert noted that I should mention this:

The ELF section header table MBI seems to not be implemented in grub2.
NetBSD/i386 uses this to find symbol names in it's kernel debugger.

	Jonathan Kollasch

--M38YqGLZlgb6RLPS
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (NetBSD)

iEYEARECAAYFAkihvt0ACgkQOjx1ye3hmonCDwCggQDYgN8SETQYJBSrkeHCa6PE
2mYAnR5VdPpSN+otqHbUP050tkPu9jo+
=pLk2
-----END PGP SIGNATURE-----

--M38YqGLZlgb6RLPS--


