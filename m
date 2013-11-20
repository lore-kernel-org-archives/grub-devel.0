Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VjA5h-00051I-E2
	for mharc-grub-devel@gnu.org; Wed, 20 Nov 2013 10:53:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36102)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VjA5b-00050w-8m
	for grub-devel@gnu.org; Wed, 20 Nov 2013 10:53:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VjA5V-0000nQ-U7
	for grub-devel@gnu.org; Wed, 20 Nov 2013 10:53:15 -0500
Received: from mail-ea0-x22a.google.com ([2a00:1450:4013:c01::22a]:61117)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VjA5V-0000nL-Mj
	for grub-devel@gnu.org; Wed, 20 Nov 2013 10:53:09 -0500
Received: by mail-ea0-f170.google.com with SMTP id k10so1767656eaj.29
	for <grub-devel@gnu.org>; Wed, 20 Nov 2013 07:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=lxBf2hwlgFWSmTakbTcQQfG07zOS5slY7qZtJn2LZ58=;
	b=HMGpv4UcIAGT7SLu+CRV2391BU8q5z8SGV281SxfRp/UUa0PfaeF0oEqnTYFN8XuaV
	NeT+J7ENYAkDbpKlycxL4QbwxJtCfXnHHAeOOWuuNzCKL00eGrUwDwfvTkgJDEEifN1w
	KbXNtY19r2mNZCJ2g2h1DkNOzGYeyuduY7hyu3CI3E70hlAvGmdBZwzObGcjPqQZ9vJv
	dlc/B92n+qEQIUmfdLt6JheC9ucfxLOyBllX3cFCm0aDkmUqtZJaBiKLp3HltyT+iCtP
	WUtnCjmv7Y0lc4rt5tL80r57nmk1Omb3G6Oq7laUcND1gCTWOUDk++J2FTcU8Hk735++
	RPZw==
X-Received: by 10.15.81.129 with SMTP id x1mr1744961eey.55.1384962788368;
	Wed, 20 Nov 2013 07:53:08 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	u46sm61376965eep.17.2013.11.20.07.53.06 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 20 Nov 2013 07:53:07 -0800 (PST)
Message-ID: <528CDAE2.1060305@gmail.com>
Date: Wed, 20 Nov 2013 16:53:06 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Booting to local disk from UEFI_PXE booted grub
References: <5289D0C5.9080108@hgsys.de>
In-Reply-To: <5289D0C5.9080108@hgsys.de>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2UCQHGGJDBFDFPCLXFHLI"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22a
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
X-List-Received-Date: Wed, 20 Nov 2013 15:53:20 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2UCQHGGJDBFDFPCLXFHLI
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 18.11.2013 09:33, Holger Goetz wrote:
> Hi all,
>=20
> I'm looking for the equivalent of "Local boot / boot from HD" for BIOS
> mode when running in grub stared in UEFI-PXE.
>=20
> With (U)EFI it's no longer easy to say, "boot from HD" as there could b=
e
> multiple bootloaders present on the EFI  System Partition (ESP).=20
> Basically only the UEFI boot system knows which one to boot from the
> "Bootorder" or "Bootnext" EFI Variable(s).
> Any approach ? Or is there a way to access these EFI variables from the=

> grub config file?
>=20
I would just show menu entries for every available /EFI/*/*.EFI. This
woud add more flexibility.
> Thanks,
> Holger
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2UCQHGGJDBFDFPCLXFHLI
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKM2uIACgkQmBXlbbo5nOt+LAD/ecZCP3LrLHE3nuZm+L1KZ3Jk
Ky0vFI9sFnmu2iMOx7wBAKbNf4jbptY0WmTkdQcmHmQB7SGlFpFH1ubAE+tC5V+C
=agvQ
-----END PGP SIGNATURE-----

------enig2UCQHGGJDBFDFPCLXFHLI--

