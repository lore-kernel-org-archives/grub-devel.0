Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EEivA-0002Pp-JH
	for mharc-grub-devel@gnu.org; Mon, 12 Sep 2005 03:40:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EEiu7-0002AZ-Iz
	for grub-devel@gnu.org; Mon, 12 Sep 2005 03:39:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EEisn-0001xi-6q
	for grub-devel@gnu.org; Mon, 12 Sep 2005 03:37:43 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EEiqF-0001XA-Nj
	for grub-devel@gnu.org; Mon, 12 Sep 2005 03:35:03 -0400
Received: from [217.12.11.33] (helo=smtp002.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EEiiC-0004DX-3Z
	for grub-devel@gnu.org; Mon, 12 Sep 2005 03:26:44 -0400
Received: (qmail 97210 invoked from network); 12 Sep 2005 07:26:07 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type;
	b=RXQZmznpXz7sSGhCEOaXGzFCNNgWZP35BXtac1C0n8AbQ6GXc9KQ1tDl7jeOh78FdWgq40tx0uBuNlzJudeK8oyTTyqcSYrb/89LUoKkgDSFB+jbFF6rV5Qg9wyMpA+HQFpvY6vgtZ93PADVsdgf5SRz5H9etz4zpEMVLWxB5u8=
	; 
Received: from unknown (HELO ?192.168.242.102?) (subdino2004@82.226.112.70
	with plain)
	by smtp002.mail.ukl.yahoo.com with SMTP; 12 Sep 2005 07:26:06 -0000
Message-ID: <43252D74.5050001@yahoo.fr>
Date: Mon, 12 Sep 2005 09:25:40 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Mozilla Thunderbird 1.0.6 (X11/20050802)
X-Accept-Language: fr, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4323B40E.20909@bartgrantham.com>
In-Reply-To: <4323B40E.20909@bartgrantham.com>
X-Enigmail-Version: 0.92.0.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enig03DE8B839B0913F2D3BC0521"
Subject: Re: GRUB2 Sparc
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
X-List-Received-Date: Mon, 12 Sep 2005 07:39:57 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig03DE8B839B0913F2D3BC0521
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Bart Grantham a =E9crit :
> I am interested in the development of the Sparc port of GRUB2 and was
> wondering who I could contact about doing some testing, etc.  Would the=

> maintainer please contact me so I could find out current status, if
> there are any ways that I could help out, etc.

Hi.

Current status (on CVS) :
Grub 2 boots to rescue mode, ls is buggy.
Only tested in netboot environment (my U10 can boot grubof
straightforward, it's an ELF64 file).

Current status (on my disk) :
Grub 2 has module support, ls is still buggy, I tested some modules and
they work - loaded from disk. It still can't boot anything.

I have to make a patch, but i have few time now (and no internet at
home, and almost no "home" for now...). I haven't moved my U10 yet, so I
can't work on it now. I think everything will be ok around the middle of
october.

I'm sorry not to have synced the cvs to my current progress on the port,
module loading is quite blocking. What you can still work on is that ls
problem : it loops forever, listing drives and throwing some OpenBoot
errors. I think the problem is in disk/ieee1275/ofdisk.c, but I haven't
 searched much. Same symptoms in normal mode (when module loading works).=


Vincent Pelletier


--------------enig03DE8B839B0913F2D3BC0521
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFDJS14FEQoKRQyjtURAgaTAJ9lRrUpc2u+qSo+N8gG+QAFH6YvdACgkCHB
oVSRXEcX5Jui94tagTbrEEQ=
=gszt
-----END PGP SIGNATURE-----

--------------enig03DE8B839B0913F2D3BC0521--

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



