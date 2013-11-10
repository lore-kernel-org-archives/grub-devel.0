Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfV8x-0001IN-Mr
	for mharc-grub-devel@gnu.org; Sun, 10 Nov 2013 08:33:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55923)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfV8q-0001Hz-Tn
	for grub-devel@gnu.org; Sun, 10 Nov 2013 08:33:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfV8l-0000h4-Fg
	for grub-devel@gnu.org; Sun, 10 Nov 2013 08:33:28 -0500
Received: from mail-ea0-x235.google.com ([2a00:1450:4013:c01::235]:60887)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfV8l-0000gv-8i
	for grub-devel@gnu.org; Sun, 10 Nov 2013 08:33:23 -0500
Received: by mail-ea0-f181.google.com with SMTP id d10so2104811eaj.26
	for <grub-devel@gnu.org>; Sun, 10 Nov 2013 05:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=LrrrYVPFo9WB/t6AkdvXQJC7DjpQP/MBASZp/l9F3HM=;
	b=jECbdGdFrWhESttq4Cz8ilj08TMKIhqbXdSA/3zHDlEFY4m3V7XGlS8LgYpd/tBSON
	OVbZEnLYjdpgRP0Xbtgqj6PTJuMnnc4DygITxthCbldvvhQ+Pkmj8w+xkmvwrFiKlRgE
	ZaQiv7dfZhymdSkXxYcH5jAqfyIrYaw/jRxwTybKK/7whnyeGbzuYNKvibOfgQkcaARS
	9h35u6ZS1Hyrrwxu7Km6LtYkOaPoZLA5lFGzrL8xxPoe5n+iwMy9vvpbunI4Vk/OMqNI
	9ZvpW4kwXMWtRKuA0JTA4r4IaghXonsMCLrWu8gvYxYu00XRSunCryzLEuQtfnID3Iou
	NJVQ==
X-Received: by 10.14.104.5 with SMTP id h5mr2302347eeg.58.1384090402411;
	Sun, 10 Nov 2013 05:33:22 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id w6sm49322258eeo.12.2013.11.10.05.33.21
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 10 Nov 2013 05:33:21 -0800 (PST)
Message-ID: <527F8B1E.8040303@gmail.com>
Date: Sun, 10 Nov 2013 14:33:18 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Install_c merge intention
References: <527E2FBD.6060501@gmail.com>
	<20131110085808.261cc703@opensuse.site>
In-Reply-To: <20131110085808.261cc703@opensuse.site>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2BEPVFECLLSWQCDRAJRCB"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::235
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 10 Nov 2013 13:33:34 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2BEPVFECLLSWQCDRAJRCB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10.11.2013 05:58, Andrey Borzenkov wrote:
> =D0=92 Sat, 09 Nov 2013 13:51:09 +0100
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
>> Hello, all. install_c is feature complete and I intent to make it
>> upstream unless issues are raised until 16 Nov. It's available under
>> http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphcoder/install_c
>>
>=20
> Does not build here
>=20
> util/grub-mkimage.c:48:29: fatal error: grub/emu/config.h: =D0=9D=D0=B5=
=D1=82 =D1=82=D0=B0=D0=BA=D0=BE=D0=B3=D0=BE =D1=84=D0=B0=D0=B9=D0=BB=D0=B0=
 =D0=B8=D0=BB=D0=B8 =D0=BA=D0=B0=D1=82=D0=B0=D0=BB=D0=BE=D0=B3=D0=B0
> compilation terminated.
>=20
It was improperly ignored. Added it and pushed.
Thanks.
> HEAD is 1622e97606772a1a1c841ba15c67b8d5b419a027.
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2BEPVFECLLSWQCDRAJRCB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ/ix8ACgkQmBXlbbo5nOtaXgD/X370q+8XsyfqFnWQWRqvMSoI
6rS1uf1dQ+k/Xdhmlu4A/jpA+5B/uTz0XdKcTnIRKWMQuJjMjzdCUM6fZfSk0egI
=oQE3
-----END PGP SIGNATURE-----

------enig2BEPVFECLLSWQCDRAJRCB--

