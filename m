Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QBMgl-0005zw-SP
	for mharc-grub-devel@gnu.org; Sun, 17 Apr 2011 03:46:36 -0400
Received: from eggs.gnu.org ([140.186.70.92]:53141)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QBMgj-0005zq-8F
	for grub-devel@gnu.org; Sun, 17 Apr 2011 03:46:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QBMgi-0000kb-1i
	for grub-devel@gnu.org; Sun, 17 Apr 2011 03:46:33 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:59468)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QBMgh-0000kU-OH
	for grub-devel@gnu.org; Sun, 17 Apr 2011 03:46:31 -0400
Received: by wwb39 with SMTP id 39so3899680wwb.30
	for <grub-devel@gnu.org>; Sun, 17 Apr 2011 00:46:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=tHMy86ojAVB644qeMDmHqh4/WW/BZhbKZhEfNqgRU8Q=;
	b=C1tr3s610tGtDX9qg67ZDg6v5NN4jwNComVxrFdHurxS66dQeeZ0KDLVUUDXX8EKrQ
	oUOTASUg/5dl3EJOZJVdN+ZjoaGuOlBbfrqKtvSYCuFPw1LK/qqAs0CK6msQ6dWCg2Ca
	Nz7BnG7HyUBiUV7y2wfArpQ0LbZjbv/9mJ/yM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=wwv/b1OAYDHqZmXYBEDVWXLQuBhyuAIDaL4Xpv2WN24hkk7fiiPi1PrpJduQrGMZQU
	fKd/bgbanx9PXpv/qFtl9ERFHWIymXJVy7VKGs/RGUJx3K6Kx3iXL2GjTdBBF0kQlOiP
	9csgKIV40QnuL7hxo9k097a+N7DWB37NvXiI4=
Received: by 10.227.131.195 with SMTP id y3mr3921188wbs.38.1303026390282;
	Sun, 17 Apr 2011 00:46:30 -0700 (PDT)
Received: from debian.x201.phnet (gprs45.swisscom-mobile.ch [193.247.250.45])
	by mx.google.com with ESMTPS id
	bs4sm2548183wbb.35.2011.04.17.00.46.26
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 17 Apr 2011 00:46:28 -0700 (PDT)
Message-ID: <4DAA9AB8.6080303@gmail.com>
Date: Sun, 17 Apr 2011 09:46:00 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: why grub theme doesn't work?!
References: <BANLkTikE=4=X59ZtTwwP_mHKrA+ocZWP2Q@mail.gmail.com>
In-Reply-To: <BANLkTikE=4=X59ZtTwwP_mHKrA+ocZWP2Q@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig261B75256F0E432A3E781435"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 17 Apr 2011 07:46:34 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig261B75256F0E432A3E781435
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 17.04.2011 09:31, Elham Rastgoo wrote:
> Hi
> why grub theme doesn't work?!
> I set GRUB_THEME in /etc/default/grub and run grub-mkconfig -o
> /boot/grub/grub.cfg
> after that run it makes some line in the grub.cfg
> but after reboot system  background is black!!!
You need to use the theme for GRUB2. They are available at
http://www2.apebox.org/wordpress/linux/228/ and
http://download.savannah.gnu.org/releases/grub-extras/. Older version
themes won't work. Also note that versions other than current bzr will
silently discard the theme if any error occurs. In bzr it will give you
the error and wait for 10 seconds.
Also note that you need to use gfxterm.
>
> --=20
> Best Regards
> E.R
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig261B75256F0E432A3E781435
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2qms0ACgkQNak7dOguQgkSugEAmdn1KYqSA8euXM6VYwgi6UA3
EXD/66RYhndCysKyWTcA/jHuMKcbUWM+8o3nYBhF57bZZ5CTybWOHbupvwBMGQib
=YB95
-----END PGP SIGNATURE-----

--------------enig261B75256F0E432A3E781435--

