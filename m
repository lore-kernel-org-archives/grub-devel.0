Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RR6Wh-0005aV-R7
	for mharc-grub-devel@gnu.org; Thu, 17 Nov 2011 13:17:31 -0500
Received: from eggs.gnu.org ([140.186.70.92]:34012)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RR6We-0005Xp-MG
	for grub-devel@gnu.org; Thu, 17 Nov 2011 13:17:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RR6Wc-0006nI-83
	for grub-devel@gnu.org; Thu, 17 Nov 2011 13:17:28 -0500
Received: from mail-bw0-f41.google.com ([209.85.214.41]:39672)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RR6Wc-0006n5-20
	for grub-devel@gnu.org; Thu, 17 Nov 2011 13:17:26 -0500
Received: by bke17 with SMTP id 17so2831652bke.0
	for <grub-devel@gnu.org>; Thu, 17 Nov 2011 10:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=D6DLvgCN3R4K0Itoa8A6F0y9BHZDszOvuO3S6p81jds=;
	b=jYFdtKJrQklTilnnT94cNgIa9FAQ8gIQOa1hspoLSPVbF4luRzFJVQwGctE4sq+Gik
	NvVobweJjRwa6QTgQW2NFNOTv2S3FTU6BkdYMNTW6AxbPb9a2ZKExhGIrkEL5RiJx4uO
	X8jau+6mi8s2kwMUkqK6yHdb69J1MY8nA1OlE=
Received: by 10.204.152.74 with SMTP id f10mr35123729bkw.76.1321553844882;
	Thu, 17 Nov 2011 10:17:24 -0800 (PST)
Received: from debian.x201.phnet (63-232.197-178.cust.bluewin.ch.
	[178.197.232.63])
	by mx.google.com with ESMTPS id x27sm2777276fag.14.2011.11.17.10.17.23
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 17 Nov 2011 10:17:23 -0800 (PST)
Message-ID: <4EC54FA4.4070303@gmail.com>
Date: Thu, 17 Nov 2011 19:17:08 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111010 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: boot/i386/pc/startup_raw.S:115: Error: attempt to move
	.org	backwards
References: <CAAJw_Zuq-2J1H8FoFsKQm2DhX-s2eq-pYuoJxoOCecxmJs_Tgg@mail.gmail.com>	<4EC14160.5020404@gmail.com>	<CAAJw_ZsFcae4rATuK4oMNV7bJzVfAQd5_gJw1t7tXhR59S-zzQ@mail.gmail.com>	<4EC458D4.2090602@gmail.com>	<CAAJw_ZucPUZA-r4uD7TzWSYzQhZfDTQ20JRReZVJP=jMf2keTA@mail.gmail.com>	<4EC4DE5B.4000405@gmail.com>	<CAAJw_ZvyjKhrwecUHyPb2y=q9P2se_D7Y2PypZJ-wUozT9B6jA@mail.gmail.com>	<4EC53322.2070805@gmail.com>	<CAAJw_ZuCWGiY5j-kM12uBeRcjve2mnreJ2cAUx0KFT7A=WBqew@mail.gmail.com>	<4EC5376B.2000908@gmail.com>	<CAAJw_ZvKvyXKs7e572Po5YmbLCEVMkHtkjTjQQv2=Y0x7vM25A@mail.gmail.com>	<4EC549C2.7090701@gmail.com>
	<CAAJw_Zu-qa9zyFTkNKH8fTuHpTVHbkM5-gtPooF7L_brWwoyeg@mail.gmail.com>
In-Reply-To: <CAAJw_Zu-qa9zyFTkNKH8fTuHpTVHbkM5-gtPooF7L_brWwoyeg@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigCDCDAA91EBF34CF2E02F0112"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Thu, 17 Nov 2011 18:17:29 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigCDCDAA91EBF34CF2E02F0112
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 17.11.2011 19:07, Jeff Chua wrote:
> 2011/11/18 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.co=
m>:
>
>> I suppose make, sudo make install and sudo grub-install /dev/sdX as we=
ll.
>>> Tried "grub-emu" and it runs fine, but on "real" pc, it doesn't run.
> Done all that, in fact, using "root" and not sudo.
>
>> Does it work in qemu? (sudo qemu /dev/sda, be sure not to launch the O=
S
>> though)
> "qemu /dev/sda" ... same issue, stuck in ... (at least this is better
> than reboot the real PC).
>
> Booting from Hard Disk...
> GRUB loading.
> _
>
>
> Again, installing from Nov 14 src and "qemu /dev/sda" works.
Which exact revision does it refer to? Did you try r3607? The only
serious commit in that time is 3609
>
> Jeff.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigCDCDAA91EBF34CF2E02F0112
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk7FT6UACgkQNak7dOguQgmSKQEAt+ggE7mX9wuTkKKEfcilORx1
cehUhOhq6gbsRqsCEaoA/RHtVnhvbB6dcFRwNLBu3ldh/iH8X+Mi3/SIVmONct98
=5EV8
-----END PGP SIGNATURE-----

--------------enigCDCDAA91EBF34CF2E02F0112--

