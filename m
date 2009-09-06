Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MkJVu-0003RW-7r
	for mharc-grub-devel@gnu.org; Sun, 06 Sep 2009 11:18:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MkJVp-0003Om-Gw
	for grub-devel@gnu.org; Sun, 06 Sep 2009 11:18:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MkJVn-0003OF-K7
	for grub-devel@gnu.org; Sun, 06 Sep 2009 11:18:40 -0400
Received: from [199.232.76.173] (port=41907 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MkJVn-0003O4-E2
	for grub-devel@gnu.org; Sun, 06 Sep 2009 11:18:39 -0400
Received: from smtp23.services.sfr.fr ([93.17.128.19]:39759)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <thomas@duboucher.eu>) id 1MkJVm-0004wL-FX
	for grub-devel@gnu.org; Sun, 06 Sep 2009 11:18:38 -0400
Received: from filter.sfr.fr (localhost [127.0.0.1])
	by msfrf2321.sfr.fr (SMTP Server) with ESMTP id E825E70000A9
	for <grub-devel@gnu.org>; Sun,  6 Sep 2009 17:18:32 +0200 (CEST)
Received: from [127.0.0.1] (117.241.93-79.rev.gaoland.net [79.93.241.117])
	by msfrf2321.sfr.fr (SMTP Server) with ESMTP id CBD25700009E
	for <grub-devel@gnu.org>; Sun,  6 Sep 2009 17:18:32 +0200 (CEST)
X-SFR-UUID: 20090906151832834.CBD25700009E@msfrf2321.sfr.fr
Message-ID: <4AA3D2C6.5040007@duboucher.eu>
Date: Sun, 06 Sep 2009 17:18:30 +0200
From: Duboucher Thomas <thomas@duboucher.eu>
User-Agent: Thunderbird 2.0.0.23 (Windows/20090812)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4A9EA1E4.30909@zetam.org>	<E03A4F8E-2629-45B3-9903-178FEBA1B575@zetam.org>
	<20090906145733.GB3548@thorin>
In-Reply-To: <20090906145733.GB3548@thorin>
X-Enigmail-Version: 0.96.0
OpenPGP: id=A79F86A8
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Change clean rules to properly remove files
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
X-List-Received-Date: Sun, 06 Sep 2009 15:18:42 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Robert Millan a =E9crit :
> On Sun, Sep 06, 2009 at 02:19:54PM +0200, Yves Blusseau wrote:
>> Is it ok to commit ?
>=20
> Please wait a few more days.  It's doubtful that anyone would be intere=
sted
> (and capable) of reviewing ruby code, but it's still worth a try.
>=20
> If noone objects, you can commit this.
>=20

	I don't know if someone encountered the same issue yet, but, when doing
a 'make clean', 'rm' returned the error that it can't handle too much
files at a time.
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (MingW32)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iEYEARECAAYFAkqj0sYACgkQBV7eXqefhqg0swCghrwbEK6GDqFsTGnfIZCPYr7m
IREAnR+jYg0mQDJ/wtJkBlnCOU1gVBTI
=3DIbj+
-----END PGP SIGNATURE-----




