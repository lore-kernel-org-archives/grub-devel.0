Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pne80-0006Q6-6E
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2011 16:32:40 -0500
Received: from [140.186.70.92] (port=36914 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pne7v-0006Lt-Ny
	for grub-devel@gnu.org; Thu, 10 Feb 2011 16:32:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pne7u-0008Cw-Jm
	for grub-devel@gnu.org; Thu, 10 Feb 2011 16:32:35 -0500
Received: from mail-ew0-f41.google.com ([209.85.215.41]:45223)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pne7u-00087R-Aq
	for grub-devel@gnu.org; Thu, 10 Feb 2011 16:32:34 -0500
Received: by mail-ew0-f41.google.com with SMTP id 27so1041702ewy.0
	for <grub-devel@gnu.org>; Thu, 10 Feb 2011 13:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=aSgJ1WEEXidvIgRXrqjB0amrnH8K5Ow+as1ToOp2zrw=;
	b=rsnofcgk0FGs9Jx+yZLjQA+RZauRZiDSSmnh2aMXrO4/7dWohzswJefmUAIsKu8FD5
	HTPt2xU2H7L8YMm71USmrXQQLuVlecGZt/LiCwUL1Bj2LRPuCRfJFxAB1VG2Yrg0hi56
	l4+oHIDPKhJVL5IwFybK2h4cjYJEafMKA7OgM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=tMoppxq2FUs/+Akgkkn8b7tguHLtsbr+MsooYeWZUZQrywCOdmuOp98SDi26a+bUK7
	eYzYaqVMMp7dcS3Yc/iI0OtPNhmBKJLB+gquBK5OK9eHd2JnGZlgWI3dbrIq0EJKI9j8
	Hn5SviXhQC2WP8G78cMUOLCh/qI3kyPDuoO0c=
Received: by 10.213.4.67 with SMTP id 3mr4340459ebq.46.1297373553858;
	Thu, 10 Feb 2011 13:32:33 -0800 (PST)
Received: from debian.x201.phnet (vpn-global-dhcp3-047.ethz.ch
	[129.132.210.47])
	by mx.google.com with ESMTPS id t5sm69459eeh.2.2011.02.10.13.32.32
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 10 Feb 2011 13:32:32 -0800 (PST)
Message-ID: <4D54596E.4090406@gmail.com>
Date: Fri, 11 Feb 2011 00:32:30 +0300
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20110209134530.GB8349@riva.ucam.org>
In-Reply-To: <20110209134530.GB8349@riva.ucam.org>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigDCA97412D59B360BD4D87B2E"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.215.41
Subject: Re: FreeBSD relocator crash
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
X-List-Received-Date: Thu, 10 Feb 2011 21:32:38 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigDCA97412D59B360BD4D87B2E
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 02/09/2011 04:45 PM, Colin Watson wrote:
> While working on Debian bug #612128 in a KVM instance, I found that any=

> call to kfreebsd_module_elf seems to crash GRUB (1.99~rc1).  I
> reproduced this with both FreeBSD 7.2 + acpi.ko and FreeBSD 8.1 +
> ufs.ko.  This sequence of commands:
>
>   kfreebsd /boot/kfreebsd-8.1-1-686.gz
>   set debug=3Dall
>   kfreebsd_module_elf /lib/modules/8.1-1-686/ufs.ko
>
> ... results in this sequence of debug messages just before hanging:
>
>   kern/disk.c:245: Opening `hd0,msdos1'...
>   partmap/msdos.c:140: partition 0: flag 0x80, type 0xa5, start 0x3f, l=
en 0x13fff71
>   kern/fs.c:54: Detecting ufs2...
>   lib/relocator.c:1211: min_addr =3D 0xec6fec, max_addr =3D 0xffffffff,=
 target =3D 0xec7000
>   lib/relocator.c:424: trying to allocate in 0xec7000-0xffffffff aligne=
d 0x1 size 0x43ab8
>
> Does anyone know what's wrong here, or my best strategy for gathering
> more information if it isn't obvious?
>
>  =20
Could you supply a minimal ISO and exact kvm configuration which
recreates the problem?
> Thanks,
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigDCA97412D59B360BD4D87B2E
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk1UWW4ACgkQNak7dOguQgktqAEAxBFIBvC/nIHh9uSMldUrkA1c
PKoRkUmp+afR0UWTKQUBAKNxTCzjIx/0mot9dQRadrt1QW1tXQQwKbDC2WutNGQb
=78vT
-----END PGP SIGNATURE-----

--------------enigDCA97412D59B360BD4D87B2E--

