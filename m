Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ROQ4P-0002I8-UY
	for mharc-grub-devel@gnu.org; Thu, 10 Nov 2011 03:33:13 -0500
Received: from eggs.gnu.org ([140.186.70.92]:36685)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ROQ4M-0002Dg-2z
	for grub-devel@gnu.org; Thu, 10 Nov 2011 03:33:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ROQ4K-0002y9-QC
	for grub-devel@gnu.org; Thu, 10 Nov 2011 03:33:10 -0500
Received: from mail-ey0-f169.google.com ([209.85.215.169]:59440)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ROQ4K-0002xu-Ln
	for grub-devel@gnu.org; Thu, 10 Nov 2011 03:33:08 -0500
Received: by eye4 with SMTP id 4so2438873eye.0
	for <grub-devel@gnu.org>; Thu, 10 Nov 2011 00:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=FfsQ1/AVpsvkDPAjVeYtHM9qNgEWlbzPdx4Zu4VVkSU=;
	b=njqJ/kuolgbLRHcUVmMtjwpQECvtPpCreleLUIY3jYr5srwCuHzjw+axtW1R5tzWWg
	hi79idssm+RRZ2LF/jBOVVH2yerqHMQjWf2YZF42miDbKY+Leag+0hoajGadnHEwJS9h
	UiVwBLuHbtgSInL1WeJS7CVs8uwZK9L6KgxGA=
Received: by 10.213.32.197 with SMTP id e5mr478218ebd.142.1320913986901;
	Thu, 10 Nov 2011 00:33:06 -0800 (PST)
Received: from debian.x201.phnet (public-docking-hg-8-042.ethz.ch.
	[195.176.121.42])
	by mx.google.com with ESMTPS id o4sm20511194eeb.0.2011.11.10.00.33.04
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 10 Nov 2011 00:33:05 -0800 (PST)
Message-ID: <4EBB8C3F.70702@gmail.com>
Date: Thu, 10 Nov 2011 09:33:03 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111010 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC, RFT] Use ZFS embedding area
References: <4EB6F7DB.30408@gmail.com>
	<C0CE1DDC-5A90-4841-9C4F-125E9463E2A1@oracle.com>
In-Reply-To: <C0CE1DDC-5A90-4841-9C4F-125E9463E2A1@oracle.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig3C5A012CC83B2C8DFE9F3EEA"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.215.169
Cc: Seth Goldberg <seth.goldberg@oracle.com>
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
X-List-Received-Date: Thu, 10 Nov 2011 08:33:11 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig3C5A012CC83B2C8DFE9F3EEA
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06.11.2011 23:59, Seth Goldberg wrote:
> Hi,
>
>  Aside from a typo ("curently" -> "currently"), it looks great!  I vote=
 for a commit :).
>
Have you tested it?
>  --S
>
> On Nov 6, 2011, at 1:10 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
wrote:
>
>> Attached patch makes it possible to install GRUB into ZFS partition or=

>> whole-disk ZFS sanely. May be dangerous so I recommend a VM and/or bac=
kup.
>>
>> --=20
>> Regards
>> Vladimir '=CF=86-coder/phcoder' Serbinenko
>>
>> <zfsembed.diff>_______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig3C5A012CC83B2C8DFE9F3EEA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk67jD8ACgkQNak7dOguQgnuUgD/Z88pIVOzunmf0KQ7o/TLHiwZ
SeRaiZ7KyL+QzGobvW4BALI9IEmfJv11HhvhLwA6t98dZ0qI8ves6h19SzRyxnBY
=BY4m
-----END PGP SIGNATURE-----

--------------enig3C5A012CC83B2C8DFE9F3EEA--

