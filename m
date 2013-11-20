Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VjAFp-0000vu-Ln
	for mharc-grub-devel@gnu.org; Wed, 20 Nov 2013 11:03:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39521)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VjAFf-0000u0-Bh
	for grub-devel@gnu.org; Wed, 20 Nov 2013 11:03:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VjAFV-0004FC-32
	for grub-devel@gnu.org; Wed, 20 Nov 2013 11:03:39 -0500
Received: from mail-ea0-x230.google.com ([2a00:1450:4013:c01::230]:43315)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VjAFU-0004F7-Ry
	for grub-devel@gnu.org; Wed, 20 Nov 2013 11:03:29 -0500
Received: by mail-ea0-f176.google.com with SMTP id h14so1777492eaj.21
	for <grub-devel@gnu.org>; Wed, 20 Nov 2013 08:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=m322Dgni1VCfYTj41Fy6GxpNzA3kkQgSmE9rYfn4UQM=;
	b=goa1hp6Z3BUpLYzoYRIg9CHfLuc+ueF9aLtnvLgGA/iPyVh5SE6w03f5+g5Rmdil0Q
	xn7bgo6XHDHxTo6rXKXNFUqr6Kg87R4qQM2x/e36Mc76Fe/8Pw/TDDHCjMBa8dCabFxv
	PaunXcF1t4jFC5SyuJRJFhsYz1jqvLzMg7P5J0MHZWuY+p6CYz9nf4JP06XmT8LML+yL
	en6Bi7v89t9sQkbwQGHpX07gSyDEuu4Dsu1ihgvuPQYGRUDf40Wn/xU3+ZaWFW+4wQGs
	1Y+9ylGS3eW8mSJdjThThnyPP9gCtwm0NiCFPRmbknCSrPJYU2HgZ+hmFZ2LKrUAmI/7
	Tvjg==
X-Received: by 10.14.42.6 with SMTP id i6mr1771758eeb.65.1384963407356;
	Wed, 20 Nov 2013 08:03:27 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	v45sm11486838eef.11.2013.11.20.08.03.26 for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 20 Nov 2013 08:03:26 -0800 (PST)
Message-ID: <528CDD4D.9050501@gmail.com>
Date: Wed, 20 Nov 2013 17:03:25 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: Holger Goetz <holgerg@hgsys.de>
Subject: Re: Booting to local disk from UEFI_PXE booted grub
References: <5289D0C5.9080108@hgsys.de> <528CDAE2.1060305@gmail.com>
	<528CDC3B.7020309@hgsys.de>
In-Reply-To: <528CDC3B.7020309@hgsys.de>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2MKLPTQXIFSDKTMTVHOPI"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::230
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 20 Nov 2013 16:03:47 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2MKLPTQXIFSDKTMTVHOPI
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 20.11.2013 16:58, Holger Goetz wrote:
> On 20.11.2013 16:53, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> On 18.11.2013 09:33, Holger Goetz wrote:
>>> Hi all,
>>>
>>> I'm looking for the equivalent of "Local boot / boot from HD" for BIO=
S
>>> mode when running in grub stared in UEFI-PXE.
>>>
>>> With (U)EFI it's no longer easy to say, "boot from HD" as there could=
 be
>>> multiple bootloaders present on the EFI  System Partition (ESP).
>>> Basically only the UEFI boot system knows which one to boot from the
>>> "Bootorder" or "Bootnext" EFI Variable(s).
>>> Any approach ? Or is there a way to access these EFI variables from t=
he
>>> grub config file?
>>>
>> I would just show menu entries for every available /EFI/*/*.EFI. This
>> woud add more flexibility.
> Hi Vladimir,
>=20
> Is there easy way of doing this?
> That was one idea in mind which could be done based on the info from th=
e
> (U)EFI EVs to be displayed. Or it means to (1) search for the files and=

> (2) dynamically puzzle together a (sub) menu i guess.
>=20
Have a look at autoiso.cfg and osdetect.cfg for how to find files.
> Thanks,
> Holger
>=20



------enig2MKLPTQXIFSDKTMTVHOPI
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKM3U0ACgkQmBXlbbo5nOsT3gD+LqzsFm8EJ8B1euMiTecKMYPI
ihnAdZMd0P98h65NztYBAJ+vTX874o49wmnlMe3SYfoSKW3VPamcus2hlg4H3G4l
=OxEe
-----END PGP SIGNATURE-----

------enig2MKLPTQXIFSDKTMTVHOPI--

