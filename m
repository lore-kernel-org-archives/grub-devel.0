Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MMRBe-0005VC-Kd
	for mharc-grub-devel@gnu.org; Thu, 02 Jul 2009 14:39:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MMRBc-0005V5-P9
	for grub-devel@gnu.org; Thu, 02 Jul 2009 14:39:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MMRBY-0005RI-7E
	for grub-devel@gnu.org; Thu, 02 Jul 2009 14:39:08 -0400
Received: from [199.232.76.173] (port=55686 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MMRBY-0005RF-48
	for grub-devel@gnu.org; Thu, 02 Jul 2009 14:39:04 -0400
Received: from vader.rez-gif.supelec.fr ([160.228.154.1]:45999)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <thomas@duboucher.eu>) id 1MMRBX-0006ws-MA
	for grub-devel@gnu.org; Thu, 02 Jul 2009 14:39:03 -0400
Received: from localhost (localhost [127.0.0.1])
	by vader.rez-gif.supelec.fr (Postfix) with ESMTP id 537352C6A57
	for <grub-devel@gnu.org>; Thu,  2 Jul 2009 20:39:02 +0200 (CEST)
X-Virus-Scanned: amavisd-new at rez-gif.supelec.fr
Received: from vader.rez-gif.supelec.fr ([127.0.0.1])
	by localhost (vader.rez-gif.supelec.fr [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id GnUkS4XuDijg for <grub-devel@gnu.org>;
	Thu,  2 Jul 2009 20:38:59 +0200 (CEST)
Received: from [127.0.0.1] (duboucher2.rez-gif.supelec.fr [160.228.159.225])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by vader.rez-gif.supelec.fr (Postfix) with ESMTPS id 697EE2C6A54
	for <grub-devel@gnu.org>; Thu,  2 Jul 2009 20:38:59 +0200 (CEST)
Message-ID: <4A4CFEBC.90109@duboucher.eu>
Date: Thu, 02 Jul 2009 20:38:52 +0200
From: Duboucher Thomas <thomas@duboucher.eu>
User-Agent: Thunderbird 2.0.0.22 (Windows/20090605)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980907020148l2028fb3fl706fecc7d8d00f4d@mail.gmail.com>
	<1246557074.30158.20.camel@mj>
In-Reply-To: <1246557074.30158.20.camel@mj>
X-Enigmail-Version: 0.95.7
OpenPGP: id=A79F86A8
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Some ideas about new features of grub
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
X-List-Received-Date: Thu, 02 Jul 2009 18:39:09 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Pavel Roskin a =E9crit :
>> LUA integration.
>> LUA is quite powerful, it's more suitable to do complicated task than
>> sh script. For example, we can use it to detect os at runtime,
>> implement simple commands, or draw the graphic menu.
>=20
> Yes, I think LUA improvements should continue.  We may switch to a LUA
> implementation of grub.cfg at some point.

	Is there someone working on Lua now? The last commit is 6 months backwar=
d.
	I have some experience in the C part of Lua, perhaps I should write a
line or two. ;)
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (MingW32)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iEYEARECAAYFAkpM/rwACgkQBV7eXqefhqhI2wCeNmkXaQ9q+wMUNvv/GxbsA6uO
TooAoJ3ujoTRv7xI4OD75pUM09ngkcPH
=3DmVIq
-----END PGP SIGNATURE-----


