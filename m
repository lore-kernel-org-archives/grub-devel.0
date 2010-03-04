Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NnCxX-00028D-2D
	for mharc-grub-devel@gnu.org; Thu, 04 Mar 2010 10:27:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NnCxT-00025w-5w
	for grub-devel@gnu.org; Thu, 04 Mar 2010 10:27:27 -0500
Received: from [140.186.70.92] (port=46314 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NnCxS-00025M-4H
	for grub-devel@gnu.org; Thu, 04 Mar 2010 10:27:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NnCxR-0000q7-Cg
	for grub-devel@gnu.org; Thu, 04 Mar 2010 10:27:26 -0500
Received: from fg-out-1718.google.com ([72.14.220.155]:62306)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NnCxR-0000pt-7r
	for grub-devel@gnu.org; Thu, 04 Mar 2010 10:27:25 -0500
Received: by fg-out-1718.google.com with SMTP id 19so86434fgg.12
	for <grub-devel@gnu.org>; Thu, 04 Mar 2010 07:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=JVVG0UD2bX7j/Oz/vmAMdaZbLtyKQnMXiVIuJBWkUUE=;
	b=h19WmPQqzmyy1gFPZcIwzI2X3x+nfn586OQqIL4OfdfEJRAkCXqEQXl6j62e5gc8/c
	u8mQdUEeT3cc2OqWhNJMz6Q4UZD1FnBhiQnDauu18cdGadsPvXZvmldIK8mmNBYf3/jc
	UUoByWYjjubOGQ5Vct6Zr2rJPsuBfnWKyV/5M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=uU87ABWcz39LnB74NUEY+hViWWL8Qncx4JhEhQTCt3eiwkiYVNp8oAT+7Kk2HotRkT
	Z29okB5eDBG7mKvWsPSH+Nun4M6amdjq3pKJb5kE60uZ9o2E8aWTrluF7KGIMFLCcKhK
	dwX16GPca6G7u0livnenyBH6TlL2tn3qv/tSM=
Received: by 10.87.2.15 with SMTP id e15mr687561fgi.22.1267716442828;
	Thu, 04 Mar 2010 07:27:22 -0800 (PST)
Received: from debian.bg45.phnet (hg-public-dock-165-dhcp.ethz.ch
	[82.130.80.165])
	by mx.google.com with ESMTPS id e3sm1333795fga.8.2010.03.04.07.27.21
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 04 Mar 2010 07:27:21 -0800 (PST)
Message-ID: <4B8FD153.2020900@gmail.com>
Date: Thu, 04 Mar 2010 16:27:15 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1267557014.2403.6.camel@jordan-desktop>
	<20100302201023.GA10685@pina.cat>
In-Reply-To: <20100302201023.GA10685@pina.cat>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7FA457844AA7F07109B18820"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Add missing dependencies to INSTALL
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
X-List-Received-Date: Thu, 04 Mar 2010 15:27:27 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7FA457844AA7F07109B18820
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Carles Pina i Estany wrote:
> Hi,
>
> On Mar/02/2010, Jordan Uggla wrote:
>  =20
>> Gettext and qemu ( for make-check ) are missing from INSTALL,
>>    =20
>
> AFAIK gettext is not a requirement, is it?
>
>  =20
Currently installing on gettext-less system creates various build bugs.
So for 1.98 we don't support this configuration. In future it may change
if someone fixes those problems
> If it's a requirement it could be just optional, but I would leave as a=

> requirement since I understand that gettext is mainly everywhere.
>
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig7FA457844AA7F07109B18820
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkuP0VgACgkQNak7dOguQgnfnAD+JkCQrhUf28y3UF/hazylYs74
ue03CmiAbFt1DPope6MA/jkhaFOoth7eV7Q9auTctKD8msAfg6PfF2zldBSSU9hl
=1EKs
-----END PGP SIGNATURE-----

--------------enig7FA457844AA7F07109B18820--


