Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mds1y-0000ue-T1
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 16:45:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mds1x-0000s4-Ld
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:45:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mds1t-0000r2-7T
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:45:13 -0400
Received: from [199.232.76.173] (port=43828 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mds1t-0000qz-1i
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:45:09 -0400
Received: from vader.rez-gif.supelec.fr ([160.228.154.1]:43043)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <thomas@duboucher.eu>) id 1Mds1s-0004KR-BK
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:45:08 -0400
Received: from localhost (localhost [127.0.0.1])
	by vader.rez-gif.supelec.fr (Postfix) with ESMTP id 63A262C6A7F
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 22:45:06 +0200 (CEST)
X-Virus-Scanned: amavisd-new at rez-gif.supelec.fr
Received: from vader.rez-gif.supelec.fr ([127.0.0.1])
	by localhost (vader.rez-gif.supelec.fr [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id ZIyElul7ImQT for <grub-devel@gnu.org>;
	Wed, 19 Aug 2009 22:45:03 +0200 (CEST)
Received: from [127.0.0.1] (duboucher2.rez-gif.supelec.fr [160.228.159.225])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by vader.rez-gif.supelec.fr (Postfix) with ESMTPS id 492412C6A73
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 22:45:02 +0200 (CEST)
Message-ID: <4A8C644D.9070000@duboucher.eu>
Date: Wed, 19 Aug 2009 22:45:01 +0200
From: Duboucher Thomas <thomas@duboucher.eu>
User-Agent: Thunderbird 2.0.0.22 (Windows/20090605)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4A8BDB5B.5000407@labri.fr>	<d7ead6de0908190451j6ea310eaj5ae0e6641b786921@mail.gmail.com>	<200908191425.29202.michael@gorven.za.net>	<20090819144232.GD4210@thorin>	<20090819201645.GH3561@mammon.mene.za.net>
	<d7ead6de0908191327k5ccb757fl7caedb05ac38d094@mail.gmail.com>
In-Reply-To: <d7ead6de0908191327k5ccb757fl7caedb05ac38d094@mail.gmail.com>
X-Enigmail-Version: 0.95.7
OpenPGP: id=A79F86A8
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Wed, 19 Aug 2009 20:45:14 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Vladimir 'phcoder' Serbinenko a =E9crit :
> How many record labels will not jump on occasion of an efficient DRM?

In France, they still believe it takes three days for a .mp3 to travel
from Japan to France ...

> How many banks will resist the temptation to say "we're more secure
> because of TPM"

When it will be more openly used, most of them will with reas

>>> Since we're going to say no anyway, there's no reason to do it later.=
  The
>>> longer we wait the stronger they'll be, and the more difficult for us=
 to
>>> reject their unreasonable demands.
>> Because there are valid use cases that aren't about restricting the ow=
ner's
>> freedom.
> Yes but the cost is too high. And few people who really need high
> security can afford coreboot motherboard.
>>> Right, but we're defending the rights of the legitimate owner of that
>>> device,
>>> which doesn't have to be the same as the end user (e.g. kiosk).
>> I don't see how you're defending the owner's rights. If the owner want=
s to
>> lock down the device then they should be able to.
> kiosks are physically protected
>=20

Another use case can be associating a MTM and a TPM (data exchange
secured between two exclusive devices, i.e. a laptop and a cellphone).

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (MingW32)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iEYEARECAAYFAkqMZE0ACgkQBV7eXqefhqi1oACfXDqR8wz0CYcgwAHU7lZrQB6F
OzEAoIlMbyhAjszQCA223k5jQHS4AxSr
=3Dtqwt
-----END PGP SIGNATURE-----


