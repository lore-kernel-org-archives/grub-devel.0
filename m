Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N9IBF-0007v3-DV
	for mharc-grub-devel@gnu.org; Sat, 14 Nov 2009 07:56:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N9IBB-0007uB-Se
	for grub-devel@gnu.org; Sat, 14 Nov 2009 07:56:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N9IBA-0007tY-C6
	for grub-devel@gnu.org; Sat, 14 Nov 2009 07:56:36 -0500
Received: from [199.232.76.173] (port=51636 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N9IBA-0007tS-6H
	for grub-devel@gnu.org; Sat, 14 Nov 2009 07:56:36 -0500
Received: from ey-out-1920.google.com ([74.125.78.145]:6900)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1N9IB9-0004ZE-Ji
	for grub-devel@gnu.org; Sat, 14 Nov 2009 07:56:35 -0500
Received: by ey-out-1920.google.com with SMTP id 3so1169935eyh.34
	for <grub-devel@gnu.org>; Sat, 14 Nov 2009 04:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=3h4nfAG/SIdV7GB406qk+g0nDiXFluK2F4neQeTW6d0=;
	b=uiNal/e10+be7HIJ0SAG/eg2IoT13OoFVApBAR4t8tlY4oH/jZ7k5AlaOZPlaWg/KS
	MEtrbpuxDfGasyDVbEYZJ6q+Ya15PDtEziJZa4t3uJ1fEkDWTnMZUdE6+VIuYwEKlKb3
	NQ/YmfCILQncOmlDP6ut3KNDUStQDMMe2LPSM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=EhZPXuCNJ0Gf3wmI+ZXjYrnknEJZtsI6vuLYKScDzgEMCTQr1DHef1V7dG3O9PghFK
	f7P9AWiOP8i79NQoInt6cIRG1kEqNjzWkqj+oLi9/9paNUhYjC+XKo8d+uel3XxLfrs0
	MX9kBHCf68YKZY2eIWgUFQLCTSZC8t81jJohs=
Received: by 10.213.0.216 with SMTP id 24mr3549651ebc.55.1258203394844;
	Sat, 14 Nov 2009 04:56:34 -0800 (PST)
Received: from debian.bg45.phnet (125-69.1-85.cust.bluewin.ch [85.1.69.125])
	by mx.google.com with ESMTPS id 28sm2128044eyg.14.2009.11.14.04.56.33
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 14 Nov 2009 04:56:34 -0800 (PST)
Message-ID: <4AFEA8F6.7090505@gmail.com>
Date: Sat, 14 Nov 2009 13:56:22 +0100
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4AFD9755.90805@gmx.de> <1258135011.2703.63.camel@fz.local>
	<4AFEA0FF.7090002@gmx.de>
In-Reply-To: <4AFEA0FF.7090002@gmx.de>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig099E45011F750CFC3C9F333A"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Booting TrueCrypt Windows Hard Drive
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 14 Nov 2009 12:56:38 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig099E45011F750CFC3C9F333A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Johannes Bauer wrote:
> >Did you try without drivemap?
>  =20
>
> Yup. TrueCrypt immediately complains:
>
>  TrueCrypt Boot Loader
> Loader Damaged! Use Rescue Disk: [blabla]
>
>  =20
There are 2 kind of booters:
Type (a) always try to boot from first disk. They need drivemap.
Type (b) respect the disk passed in %dl and boot from it.
Apparently truecrypt is of type (a) and win7 is of type (b) and is
additionally incompatible with drivemap. I see 2 solutions:
1) Ask truecrypt to make their loader respect %dl and don't use drivemap
2) Find out why our drivemap isn't compatible with win7. I suspect we
need to modify some more info about disks for it to work. I've heard
that BIOS supplies mapping between its own drives and hardware drives. I
guess we need to modify it, however  don't know the details. Can you
gather the documentation about this subject?



--=20
Regards
Vladimir 'phcoder' Serbinenko



--------------enig099E45011F750CFC3C9F333A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkr+qQAACgkQNak7dOguQgntpQD+JfaXipl06vOc+f1LiID4b6yo
zcBSiSufnXZ45GVRwWwA/1eE5tZIBG2dQ7CdI0kgWKW6aV1L/U6BjuoZppCkWGxx
=LUZ/
-----END PGP SIGNATURE-----

--------------enig099E45011F750CFC3C9F333A--


