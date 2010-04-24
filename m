Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O5l49-0001EQ-5O
	for mharc-grub-devel@gnu.org; Sat, 24 Apr 2010 15:31:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O5l45-0001Dr-VK
	for grub-devel@gnu.org; Sat, 24 Apr 2010 15:30:58 -0400
Received: from [140.186.70.92] (port=41940 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O5l44-0001De-CE
	for grub-devel@gnu.org; Sat, 24 Apr 2010 15:30:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O5l43-0003hM-5X
	for grub-devel@gnu.org; Sat, 24 Apr 2010 15:30:56 -0400
Received: from mail-bw0-f223.google.com ([209.85.218.223]:40057)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O5l42-0003h9-G3
	for grub-devel@gnu.org; Sat, 24 Apr 2010 15:30:55 -0400
Received: by bwz23 with SMTP id 23so10914038bwz.26
	for <grub-devel@gnu.org>; Sat, 24 Apr 2010 12:30:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=XzoqEDT2CoEsN1oOMqME6AqJ4TCwen/S/eQDO56ji6g=;
	b=HbKbZLONQLwg7sEaMpUNSlejoHsepaU+H4lEIViYAxtouOyavuOu8xRyBun/LAx40W
	br88UVzQJbg3RpOWA5Q7p+wLJ2YRuzYLRQ+odBSnTgDlEAgrqUxpPPdGLTVzdrmK2FgF
	uYJcxZi7cs4tWQmQiyZFmuvWtg1MnjEL/vYYQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=kDdNskId5Fx/hu0fFKeNkcb6ck6KT40pMDhNmu43U2rJEr4iM0GTUUVevAdFdgq28R
	CLOo1D64vWEhKKF+3UQ/8Buy5KyLMGAUwIgmtZU9BgU0bJutvRrbd3x2UZIlMk/LAIJC
	72F/R/E2P0kx/csU+xKmj8GDuJthG/X+xs45I=
Received: by 10.204.163.129 with SMTP id a1mr1086357bky.144.1272137452711;
	Sat, 24 Apr 2010 12:30:52 -0700 (PDT)
Received: from debian.bg45.phnet (39-210.2-85.cust.bluewin.ch [85.2.210.39])
	by mx.google.com with ESMTPS id 14sm916907bwz.2.2010.04.24.12.30.51
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 24 Apr 2010 12:30:52 -0700 (PDT)
Message-ID: <4BD346D9.7080306@gmail.com>
Date: Sat, 24 Apr 2010 21:30:33 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <alpine.GSO.2.00.1004221328370.101348@oretfbsg.ybpny>
	<106469098316503@192.168.2.69>
In-Reply-To: <106469098316503@192.168.2.69>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig0D989001536D8143F0244D45"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: xorriso and EFI boot images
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
X-List-Received-Date: Sat, 24 Apr 2010 19:30:58 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig0D989001536D8143F0244D45
Thomas Schmitt wrote: 

> The description is very similar to what i
> implemented as --efi-boot.
> But -no-emul-boot is implied by --efi-boot and
> we are not in sync with the size of sectors:
> The web page talks of 2048 where i use 512.
>
> As far as El Torito 1.0 is concerned, the case is
> clear: Figure 5 - Section Entry talks of
> "virtual/emulated sectors". Paragraph 1.5 defines
> a Virtual Sector as [0x]200 bytes. A CD sector is
> [0x]800.
> But is EFI following this convention ?
>
>
> Vladimir ? 512 or 2048 ?
>
>  =20
I suppose it's 512. At least how it is now it works.
> Since -eltorito-alt-boot is part of original
> mkisofs i will use the same option for my
> emulation.
> It will be implicit with --efi-boot.
>
> I will have to ponder about implementing
> option -e .
> Anybody has a man page where it is described ?
>
>
>  =20
which probably just is "set platform-id to 0xef"



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig0D989001536D8143F0244D45
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvTRuoACgkQNak7dOguQglYywD9H5PBt8Gz4/NEhvzQG7/7rY3x
mNqPTCTuBVeu5JNPv48A/1t/Lu/I2n0gt9iPYQv22ZPVUERNjjJDscT/l18WlZtA
=JDjj
-----END PGP SIGNATURE-----

--------------enig0D989001536D8143F0244D45--


