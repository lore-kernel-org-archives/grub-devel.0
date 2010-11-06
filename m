Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PEqGm-0005eU-TD
	for mharc-grub-devel@gnu.org; Sat, 06 Nov 2010 17:25:52 -0400
Received: from [140.186.70.92] (port=43410 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PEqGk-0005eP-FV
	for grub-devel@gnu.org; Sat, 06 Nov 2010 17:25:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <thomas@duboucher.eu>) id 1PEqGj-0005TG-7C
	for grub-devel@gnu.org; Sat, 06 Nov 2010 17:25:50 -0400
Received: from mail.rez-gif.supelec.fr ([160.228.154.1]:36137)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <thomas@duboucher.eu>) id 1PEqGj-0005T8-1I
	for grub-devel@gnu.org; Sat, 06 Nov 2010 17:25:49 -0400
Received: from localhost (localhost [127.0.0.1])
	by mail.rez-gif.supelec.fr (Postfix) with ESMTP id 3E5EE2C6A58
	for <grub-devel@gnu.org>; Sat,  6 Nov 2010 22:25:47 +0100 (CET)
X-Virus-Scanned: amavisd-new at rez-gif.supelec.fr
Received: from mail.rez-gif.supelec.fr ([127.0.0.1])
	by localhost (mail.rez-gif.supelec.fr [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id v9LXqE+gD-3f for <grub-devel@gnu.org>;
	Sat,  6 Nov 2010 22:25:44 +0100 (CET)
Received: from [10.2.0.192] (hansolo.rez-gif.supelec.fr [160.228.159.254])
	(using TLSv1 with cipher DHE-RSA-CAMELLIA256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.rez-gif.supelec.fr (Postfix) with ESMTPS id AB9922C6A4C
	for <grub-devel@gnu.org>; Sat,  6 Nov 2010 22:25:43 +0100 (CET)
Message-ID: <4CD5C7D3.2030502@duboucher.eu>
Date: Sat, 06 Nov 2010 22:25:39 +0100
From: Duboucher Thomas <thomas@duboucher.eu>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 6.1; fr;
	rv:1.9.2.12) Gecko/20101027 Thunderbird/3.1.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTikXRauqptdwuhZa9z+=BH_pwVLqppU5WwK9q+G8@mail.gmail.com>	<AANLkTimfa9RcibJ0=8Cj-cOeTafqdUTZkagBYj+rYODW@mail.gmail.com>	<4CD52893.5060701@duboucher.eu>
	<AANLkTinVkpXm0m7futzNotBM_jqK7Y8CoNXMOncAmdfJ@mail.gmail.com>
In-Reply-To: <AANLkTinVkpXm0m7futzNotBM_jqK7Y8CoNXMOncAmdfJ@mail.gmail.com>
X-Enigmail-Version: 1.1.1
OpenPGP: id=A79F86A8
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] PCI device enumeration for lua
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 06 Nov 2010 21:25:51 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Le 06/11/2010 21:12, Evan Broder a =E9crit :
> Sure, I'd be happy to submit a new patch that leaves the bit mangling
> out if that library could be added. Can you point me at the specific
> version of bitlib that Lua 5.2 will be using? The only bitlib I can
> find is <http://luaforge.net/projects/bitlib>, which as a comment that
> it's being deprecated in favor of bitop.
>=20
> Thanks,
>  - Evan
>=20

Hmm, I was a bit outdated. So you either have the choice of using bitop
if you prefer to keep Lua 5.1 (http://bitop.luajit.org/), or you can use
Lua 5.2 (http://www.lua.org/work/doc/manual.html#pdf-bit32).

- --
Thomas.
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (MingW32)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iEYEARECAAYFAkzVx9MACgkQBV7eXqefhqisTgCfeOW+1ggr0qolww+ySHvz6IQL
ctwAn04pnTjUYamtHt8DnBunaBSyPeia
=3DTZoU
-----END PGP SIGNATURE-----

