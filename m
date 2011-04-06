Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7UiB-0006Tl-8g
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2011 11:32:03 -0400
Received: from [140.186.70.92] (port=53725 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7Ui7-0006Pl-G5
	for grub-devel@gnu.org; Wed, 06 Apr 2011 11:32:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1Q7Ui6-00081J-6j
	for grub-devel@gnu.org; Wed, 06 Apr 2011 11:31:59 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:45860)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1Q7Ui6-00080i-1c
	for grub-devel@gnu.org; Wed, 06 Apr 2011 11:31:58 -0400
Received: by fxm18 with SMTP id 18so1347785fxm.0
	for <grub-devel@gnu.org>; Wed, 06 Apr 2011 08:31:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:subject:from:to:cc:in-reply-to:references
	:content-type:date:message-id:mime-version:x-mailer;
	bh=fYfxdBHjq7Jy5uNwJdllrHutbFmlmLzs0PlUGyd0mKg=;
	b=qmTSFos9DwBn+fLmUde4p1oFM9j1wdx3NHP6eXVYeOjokfylihpASZ0jEFFBDzpjHC
	B7fau+FEHUWrfIufZSkJU+nuGcWml0CuV/g8x1QOEFcJEXLVbtdPdB072DC3023NZa1u
	+65w0Wv3w1GfRrqwH/GN9N8rMt7HvOuq1Zt1M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=subject:from:to:cc:in-reply-to:references:content-type:date
	:message-id:mime-version:x-mailer;
	b=efUkJXA2JZ5ldPfNugQ7weo9OEhqBbClZsB9kG7arTtiNXjR8U3e7vVOdcrlrNeq3v
	w9nUsRrmKYvfS+AoEsFcXRGtKBpIPyi5RDv8RXpuCJ3f3ybTmddDNJIbQqH829tfCvqG
	Dibwe92ntnrK9BS1yy/IQqlLsOPNMHNJnZv9c=
Received: by 10.204.20.79 with SMTP id e15mr1015891bkb.147.1302103916976;
	Wed, 06 Apr 2011 08:31:56 -0700 (PDT)
Received: from [192.168.2.2] (p5499C736.dip.t-dialin.net [84.153.199.54])
	by mx.google.com with ESMTPS id z18sm435092bkf.8.2011.04.06.08.31.54
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 06 Apr 2011 08:31:56 -0700 (PDT)
From: Alexander Kurtz <kurtz.alex@googlemail.com>
To: Nicolas de =?ISO-8859-1?Q?Peslo=FCan?= <nicolas.2p.debian@gmail.com>, 
	Colin Watson <cjwatson@ubuntu.com>
In-Reply-To: <4D9B8959.4090504@gmail.com>
References: <1302008107.14852.20.camel@alexander>
	<4D9B6A7D.4090306@gmail.com>	<1302031960.30533.7.camel@localhost>
	<4D9B7692.2020309@gmail.com> <20110405205306.GJ9163@riva.ucam.org>
	<4D9B8959.4090504@gmail.com>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-iSjsiBnd6G1hQw5MQu/4"
Date: Wed, 06 Apr 2011 17:31:53 +0200
Message-ID: <1302103913.4698.4.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] add proper variable quoting to grub-mkconfig_lib
 (Debian bug #612417)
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
X-List-Received-Date: Wed, 06 Apr 2011 15:32:00 -0000


--=-iSjsiBnd6G1hQw5MQu/4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Am Dienstag, den 05.04.2011, 23:27 +0200 schrieb Nicolas de Peslo=C3=BCan:
> Le 05/04/2011 22:53, Colin Watson a =C3=A9crit :
>=20
> > On Unix-like systems, though, and particularly when it comes to shell,
> > this often involves knowing about historical behaviour as well as
> > current behaviour.
>=20
> Thanks Colin, for clarifying this!!
>=20
> Very appreciated.

Now that we've all learned something new again (at least I have ;-) ),
let's go back to the main topic:

What do you think of the patch itself?

Best regards

Alexander Kurtz

--=-iSjsiBnd6G1hQw5MQu/4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iQIcBAABAgAGBQJNnIdpAAoJECmUnEL6df6R8I8P/3WL3ZDyW1C5BpRv+a0kU79r
Euqv4y41i0AhPlOKqZiqWhrv6KHST5GXKZNLi+Klik+XXL5ckjmXL9cpjDAvdz2R
A1Oisj7+ta3GoyLuXV8tA8nvXEXStdclWKfc41Ie6P8m9WHssfN8CGr2ya/M++Yy
2GlOMayyNbOyws0T6X3l66OlppytW+Xuhc3Tf1JW/CnmfT4p2m8aHnRzMNPQmyHt
KDF4rWVLZRPpsg2copUevbk47vQZEQVfrcxKXnVuAU+cvkLe5oCKUj/Ta20EvqMS
SNIoAgbprfgjeyqVB9MAqx0zEAWiRX3+CySsjin7g+djq2XV+coJXbrp+JXTXyVb
pXrIZCkclpFxk6hIAmuMNmSTnYVMrHp8rJuOKSph6GiKkLU3lGmRAV3lM5LhzBjJ
55HWD+d+UIRiD5hrOcDhA1NzwtTV7B5q4VkILZdCBE+Tgd89YQ0rdBJIHvEfvbse
NR3XGlz76OrX6/I7uDFdiha20XRWMQLjeawFYh81JQFzxyCPrMcn4EcAcZRiZGd8
1XYU1zvc6GXyJrPHgsd4CAnIxQasvH7Hs1YFaqB58FUFVQZFCyeJFd8LBv8sX9KV
5hthq7acvGRzmNZ2UE87rN76hVukZ3g9OrLJuv4arfxn+r1K1F0+NR3DX/wL8UNH
qveQPmh1HTWeB+niKgr4
=fNdU
-----END PGP SIGNATURE-----

--=-iSjsiBnd6G1hQw5MQu/4--


