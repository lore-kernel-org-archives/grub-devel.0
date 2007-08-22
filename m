Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1INoVT-0002ji-Hg
	for mharc-grub-devel@gnu.org; Wed, 22 Aug 2007 07:36:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1INoVR-0002jT-Sd
	for grub-devel@gnu.org; Wed, 22 Aug 2007 07:36:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1INoVL-0002iD-Pa
	for grub-devel@gnu.org; Wed, 22 Aug 2007 07:36:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1INoVL-0002hz-LJ
	for grub-devel@gnu.org; Wed, 22 Aug 2007 07:36:07 -0400
Received: from ch-smtp02.sth.basefarm.net ([80.76.149.213])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jrydberg@gnu.org>) id 1INoVL-0002RB-6Y
	for grub-devel@gnu.org; Wed, 22 Aug 2007 07:36:07 -0400
Received: from [80.216.246.123] (port=62536 helo=localhost.localdomain)
	by ch-smtp02.sth.basefarm.net with esmtp (Exim 4.66)
	(envelope-from <jrydberg@gnu.org>)
	id 1INoVG-0001Ck-86; Wed, 22 Aug 2007 13:36:05 +0200
From: Johan Rydberg <jrydberg@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200708072126.31267.okuji@enbug.org>
	<1187698568.46cad78834141@imp.free.fr>
Date: Wed, 22 Aug 2007 14:05:39 +0200
In-Reply-To: <1187698568.46cad78834141@imp.free.fr> (tgingold@free.fr's
	message of "Tue, 21 Aug 2007 14:16:08 +0200")
Message-ID: <87y7g3epv0.fsf@gnu.org>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
X-Originating-IP: 80.216.246.123
X-Scan-Result: No virus found in message 1INoVG-0001Ck-86.
X-Scan-Signature: ch-smtp02.sth.basefarm.net 1INoVG-0001Ck-86
	fc571d10fac310c57fbf9a0cf583b8b3
X-Detected-Kernel: Linux 2.6? (barebone, rare!)
Cc: "Yoshinori K. Okuji" <okuji@enbug.org>
Subject: Re: pending patches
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
X-List-Received-Date: Wed, 22 Aug 2007 11:36:14 -0000

--=-=-=
Content-Transfer-Encoding: quoted-printable

tgingold@free.fr writes:

>   During work on EFI, I have written a standalone ELF to PE/COFF converte=
d.  I
>   still have to mark it work within the grub framework.  Not a lot of wor=
k but
>   it requires a few hours.

IIRC, we already have a ELF to PE/COFF converter in GRUB.  Look at=20
util/i386/efi/grub-mkimage.c .

If not, I have one written for GNUFI that could be used.=20=20

~j

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2.2 (GNU/Linux)

iD8DBQBGzCaW3CqIy3K3X2ERAgbTAKC1R+vI7cGXPOh0QNna5D3rhkAzuwCgr0ia
McLciZ016B7yGE/S4Rxnj0M=
=rrA+
-----END PGP SIGNATURE-----
--=-=-=--



