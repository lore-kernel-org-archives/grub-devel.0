Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NzTE8-0002wA-S6
	for mharc-grub-devel@gnu.org; Wed, 07 Apr 2010 07:15:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NzTE6-0002u6-Ex
	for grub-devel@gnu.org; Wed, 07 Apr 2010 07:15:18 -0400
Received: from [140.186.70.92] (port=48097 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NzTE4-0002rB-7g
	for grub-devel@gnu.org; Wed, 07 Apr 2010 07:15:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NzTE1-0002IZ-Go
	for grub-devel@gnu.org; Wed, 07 Apr 2010 07:15:16 -0400
Received: from mail-fx0-f212.google.com ([209.85.220.212]:33253)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NzTE1-0002IS-CE
	for grub-devel@gnu.org; Wed, 07 Apr 2010 07:15:13 -0400
Received: by fxm4 with SMTP id 4so917273fxm.26
	for <grub-devel@gnu.org>; Wed, 07 Apr 2010 04:15:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=gnrglnlTV0uKq6ap1zGXT5OtbT6Glc7Ena8EEhM+KlQ=;
	b=P3qqZIfgH3+Pk1mWBcBZvkugmqrw9QAwaEySatW63JVbPY4IJlLYyDNmwjGZpsZ/cJ
	SLypH2gfGQJr9mIcvavYwXZBQRNo8qZGGxcX4PJkBKhZarLjKkQsyPL/Bygih8zlpIVB
	ijGl2Pqz6UotFNoI7qJ0bToScLGBYtefPDyDI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=e5DlOLR58gesqYEonkixAJ0www5zh1sMlGkvg6rNFpDd/Z64C1k+AJHg3UDM5aBMBR
	JbwtBAPX4CoMKXiHZHN4vuIkTlQ8vp1LTyt/iE3o5GIuf6ycFJDqncCEy1CV6wBQkioP
	s9bbEucDO2s3LgOsXggFijsErotcE2839/1ac=
Received: by 10.223.66.204 with SMTP id o12mr1131445fai.97.1270638911830;
	Wed, 07 Apr 2010 04:15:11 -0700 (PDT)
Received: from debian.bg45.phnet (149-144.203-62.cust.bluewin.ch
	[62.203.144.149])
	by mx.google.com with ESMTPS id 18sm3126833fkq.34.2010.04.07.04.15.10
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 07 Apr 2010 04:15:11 -0700 (PDT)
Message-ID: <4BBC693D.4090208@gmail.com>
Date: Wed, 07 Apr 2010 13:15:09 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <d019d53c1003160256r7da222e8r1eddff583552a7cf@mail.gmail.com>
	<d019d53c1003161022h70611eb4t5242f42e256fd944@mail.gmail.com>
In-Reply-To: <d019d53c1003161022h70611eb4t5242f42e256fd944@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig661885752B75B24370FB0D64"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Testcase for checking msdos and gpt partitions logic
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
X-List-Received-Date: Wed, 07 Apr 2010 11:15:18 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig661885752B75B24370FB0D64
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

BVK Chaitanya wrote:
> This new patch has checks for sun and apple partition types.
>
>
>
>  =20
Please resync before comitting. Now the partitions are named as .e.g.
hd0,msdos1 and not hd0,1. Can you add a check that no unexpected
partitons are found. Perhaps you can put an fs on partitions and check
that fs is seen (so in particular partitions aren't off-by-one sector)
>  =20
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig661885752B75B24370FB0D64
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAku8aT0ACgkQNak7dOguQgmZ4gD+OqcC5J4kjWulyQguOAfUMEyk
zfP25Ax3xgmcbelHeicA/3GJwkaeaPpp8ggt74HmluZO1JQeipTNEF641cPUNHOu
=iiGM
-----END PGP SIGNATURE-----

--------------enig661885752B75B24370FB0D64--


