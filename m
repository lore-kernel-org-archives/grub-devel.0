Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M2QDB-0004B8-3g
	for mharc-grub-devel@gnu.org; Fri, 08 May 2009 09:34:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M2QD8-00048L-Mh
	for grub-devel@gnu.org; Fri, 08 May 2009 09:33:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M2QD3-00041z-15
	for grub-devel@gnu.org; Fri, 08 May 2009 09:33:57 -0400
Received: from [199.232.76.173] (port=47109 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M2QD2-00041j-Ll
	for grub-devel@gnu.org; Fri, 08 May 2009 09:33:52 -0400
Received: from mail-fx0-f169.google.com ([209.85.220.169]:49871)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1M2QD2-00033p-2S
	for grub-devel@gnu.org; Fri, 08 May 2009 09:33:52 -0400
Received: by fxm17 with SMTP id 17so1471204fxm.42
	for <grub-devel@gnu.org>; Fri, 08 May 2009 06:33:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=2QBJfD4U6KflmHNguV/ZPje37bzSz1iT7COrxPU1SXs=;
	b=SNYuxzT0nyeGNKd1rUICilVV3AzjpP9EqXAlroHizXOOgemuTAPc7bqQfdyMcjUbet
	CXrRdB0PTIqxWIQ3ALidZCkI+DpesL1DAsIlsMQWxcKcQOKpxZrkKQnVkGTw/5ah2e7p
	v5O/AZ1ZA2t+Y0Ih3Fpaa7UZxUemmKaLo5nM8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=oQ/Gt5tw3PqoSNC8z2ZHlR/OqU8LXOJD1kc6RZU2GvcuyFgB0sUWhk7a5PPWLwdka/
	9akSTVdyHnaqkU39kOfzh98KYDxl3NU9TScdWeWIgoaNzT5Kr/drV33IRN+fzZ5iWEad
	+8J4OmWhj34KghMmPrPdoH6Jke1cTz8yE6vRs=
Received: by 10.103.24.17 with SMTP id b17mr2347856muj.21.1241789630407;
	Fri, 08 May 2009 06:33:50 -0700 (PDT)
Received: from ?192.168.1.104? (213.37.226.100.dyn.user.ono.com
	[213.37.226.100])
	by mx.google.com with ESMTPS id e10sm575330muf.14.2009.05.08.06.33.49
	(version=SSLv3 cipher=RC4-MD5); Fri, 08 May 2009 06:33:49 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0905080416l59eb6f32y67d2a90f72064b5a@mail.gmail.com>
References: <1f29b8940905080048i24f0b441w151f915ce81ed8aa@mail.gmail.com>
	<d7ead6de0905080416l59eb6f32y67d2a90f72064b5a@mail.gmail.com>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-mrpf2qG/7+MIH0N7MEAU"
Date: Fri, 08 May 2009 15:33:54 +0200
Message-Id: <1241789634.14156.5.camel@accesodirecto.casa>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub Scripting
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
X-List-Received-Date: Fri, 08 May 2009 13:33:59 -0000


--=-mrpf2qG/7+MIH0N7MEAU
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

El vie, 08-05-2009 a las 13:16 +0200, Vladimir 'phcoder' Serbinenko
escribi=C3=B3:
>=20
>=20
> On Fri, May 8, 2009 at 9:48 AM, Chris Umphress <umphress@gmail.com>
> wrote:
>         Hey,
>        =20
>         We have some computers that need a boot loader to
>         self-destruct at the
>         end of a school year. In order to accomplish this we would
>         like to use
>         Grub scripting. From what I have been able to find, the
>         support is
>         incomplete and we would have to write the code to
>         self-destruct
>         somehow.
> Why do you need this? Remember that destroying bootloader leaves all
> the data intact. Furthermore it looks like that your goal is to
> restrict a legitimate freedom. I can't be sure of it since I don't
> know more details but don't expect us to help you to restrict
> freedom.=20
It does not only leave all the data intact, but also most computers
nowadays allow selecting the boot device with a key press on boot, plus
booting from USB drives and/or memory cards. Put those things together
and your scheme becomes useless. I think it's way simpler to just lock
the computer room at the end of the school year.

The opposite extreme would be to implement an actual hard drive nuking
at the end of the school year (with DBAN for example, www.dban.org),
which would not be that much of a problem if your computers are similar
enough to keep just a handful of disk images handy to restore them to
life next September. However, implementing a self-destruct scheme would,
even if possible, be risky - just suppose that the BIOS date gets
somehow changed: bang! you're dead.

--=20
-- Lazy, Oblivious, Recurrent Disaster -- Habbit

--=-mrpf2qG/7+MIH0N7MEAU
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Esto es una parte de mensaje firmado digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAABAgAGBQJKBDS/AAoJEKSl+Fbdeo723NEP/2kJlFDNneMdsbxG+pvomyKC
8c+uwaSvDhFmXIWjj1H6Lrofxts71RtZERU5FW8RTx3V+uxqbfPTnhwtzIQ+JZ0J
CzpoVv9SxBBvJVDOaPHxm9gfaI7OHofgYFyMVu1bmg3O/PG3iSZOHmlqx20C/vdi
4fCiBDJq7Raac+fVqZGuYYa6D4sjMIMuKqX2PC08elpgBDG6epQfqgwZTOqFsplT
NAebtO0jbIyWG/q9f3X6++ve2RMpfWrpOV1Y7pmBW4ZmgI6bBqVz4C1InQV/EDqt
TvZj7HoEc4hbOb352z5QuurgV/uEl0TN+wWKtL5n0FLXhi1RbjHgdA7+UEAVaDlU
hkqQ6MrvbJKXKSuzwlTuLwjBxWtiTYMAzIRlQiu3Bywc2br8/9r+WG1Ooy0hoZta
JH9SAhTkCrprB+2pi+yoko05z3gL41KVY4XYktxmWBbHyP5cRFdbgQBWGAm6h2ZV
KW+jrjaxswv4dPlG0yGyJubsEYbecHeeFWUyTSO0Lmph1qKR06WbzuXXeAGX50jf
GEj8dqdYB2W+JlBoIIdidAJrdD0SYSBwZnyTnAQfd72OdFQkpSsZaP9XUjeiRhmd
MVhuMbjardRZsJQkRlava6o87BCS37cqCVBl0gBVIpzIXNfXl4vOyAYPMCyBdLYC
ttH9AWcelWN56TK4aBLE
=yAlJ
-----END PGP SIGNATURE-----

--=-mrpf2qG/7+MIH0N7MEAU--



