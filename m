Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RR7Qz-00085h-01
	for mharc-grub-devel@gnu.org; Thu, 17 Nov 2011 14:15:41 -0500
Received: from eggs.gnu.org ([140.186.70.92]:37833)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RR7Qs-000849-B0
	for grub-devel@gnu.org; Thu, 17 Nov 2011 14:15:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RR7Qq-0001Rs-GY
	for grub-devel@gnu.org; Thu, 17 Nov 2011 14:15:34 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:55826)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RR7Qq-0001Rm-C9
	for grub-devel@gnu.org; Thu, 17 Nov 2011 14:15:32 -0500
Received: by wyi11 with SMTP id 11so2962707wyi.0
	for <grub-devel@gnu.org>; Thu, 17 Nov 2011 11:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=LIrOa3bJ0B/DcNUtzOcm/4eMhPpvWTBbWCjANON57hM=;
	b=coqYxoU3g7pYEEjL41/LxtxE7pWXM6EcEp83xWf8DlCq5H8sMXOyR47nQMr27W+C86
	2yHSWrDPgQL34YZI6EUhK70pSIma47wsXSMPkcL/IY5q6hwnVYrCpnZqpFLAJ+TeacHW
	GOm6skeOZB7KaHRq0mtomyoAJkapooF/Ylkes=
Received: by 10.216.165.212 with SMTP id e62mr816085wel.42.1321557331469;
	Thu, 17 Nov 2011 11:15:31 -0800 (PST)
Received: from debian.x201.phnet (public-docking-hg-4-236.ethz.ch.
	[129.132.244.236])
	by mx.google.com with ESMTPS id gb13sm12424972wbb.5.2011.11.17.11.15.29
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 17 Nov 2011 11:15:30 -0800 (PST)
Message-ID: <4EC55D48.5090108@gmail.com>
Date: Thu, 17 Nov 2011 20:15:20 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.24) Gecko/20111114 Iceowl/1.0b2 Icedove/3.1.16
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: boot/i386/pc/startup_raw.S:115: Error: attempt to move
	.org	backwards
References: <CAAJw_Zuq-2J1H8FoFsKQm2DhX-s2eq-pYuoJxoOCecxmJs_Tgg@mail.gmail.com>	<4EC14160.5020404@gmail.com>	<CAAJw_ZsFcae4rATuK4oMNV7bJzVfAQd5_gJw1t7tXhR59S-zzQ@mail.gmail.com>	<4EC458D4.2090602@gmail.com>	<CAAJw_ZucPUZA-r4uD7TzWSYzQhZfDTQ20JRReZVJP=jMf2keTA@mail.gmail.com>	<4EC4DE5B.4000405@gmail.com>	<CAAJw_ZvyjKhrwecUHyPb2y=q9P2se_D7Y2PypZJ-wUozT9B6jA@mail.gmail.com>	<4EC53322.2070805@gmail.com>	<CAAJw_ZuCWGiY5j-kM12uBeRcjve2mnreJ2cAUx0KFT7A=WBqew@mail.gmail.com>	<4EC5376B.2000908@gmail.com>	<CAAJw_ZvKvyXKs7e572Po5YmbLCEVMkHtkjTjQQv2=Y0x7vM25A@mail.gmail.com>	<4EC549C2.7090701@gmail.com>	<CAAJw_Zu-qa9zyFTkNKH8fTuHpTVHbkM5-gtPooF7L_brWwoyeg@mail.gmail.com>	<4EC54FA4.4070303@gmail.com>
	<CAAJw_ZsE-x34yMw4L39v7d7BOdohpOMmgRxGfptEc7w+ci7okA@mail.gmail.com>
In-Reply-To: <CAAJw_ZsE-x34yMw4L39v7d7BOdohpOMmgRxGfptEc7w+ci7okA@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig15A16F7E3C2EB87F699348B7"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Thu, 17 Nov 2011 19:15:39 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig15A16F7E3C2EB87F699348B7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 17.11.2011 19:36, Jeff Chua wrote:
> 2011/11/18 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.co=
m>:
>
>>> Again, installing from Nov 14 src and "qemu /dev/sda" works.
>> Which exact revision does it refer to? Did you try r3607? The only
>> serious commit in that time is 3609
Couly you try to find out the exact revision?
> I just tried compiling and runing it on 32-bit and it's working. Looks
> like it's a 64-bit problem only.  Same kernel version, gcc, glibc ...
> but 32-bit only.
It doesn't make any sense since there files modified since Nov 14 are
always compiled as 32-bit

>
> Thanks,
> Jeff
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig15A16F7E3C2EB87F699348B7
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk7FXVAACgkQNak7dOguQgnuOwD+I1NdZb6UbSB08T+jt3O8PDJU
6GpM4Fz/1pdmAOzWasoBAJf6XN5f3R1N5XKmtT9zh1MABHkzi+q27D1s5nRZ6JCN
=tzc2
-----END PGP SIGNATURE-----

--------------enig15A16F7E3C2EB87F699348B7--

