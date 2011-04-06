Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7Nty-0006wW-CR
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2011 04:15:46 -0400
Received: from [140.186.70.92] (port=44375 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7Ntu-0006tX-Ej
	for grub-devel@gnu.org; Wed, 06 Apr 2011 04:15:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7Nts-0004lk-UJ
	for grub-devel@gnu.org; Wed, 06 Apr 2011 04:15:42 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:40571)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7Nts-0004lX-QB
	for grub-devel@gnu.org; Wed, 06 Apr 2011 04:15:40 -0400
Received: by wyf19 with SMTP id 19so1244135wyf.0
	for <grub-devel@gnu.org>; Wed, 06 Apr 2011 01:15:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=RXtSyOBupYQ2aLUTDDI8VOGhEVX+fKvl5jijkgLL2fc=;
	b=pkhJqYfqQ72HcG3il07/1EjfUwH0nhsbd8stpuk8uICreIQKl35MfuLkDEN8EKyTkv
	6HEApFetuklpM4xCgLqb5akBomw3z4MZD1tNQ6qx4ahezuDAcC+WtuRUu8w8opRS0/Vy
	eAAWGEVYdFUKGKZmuPTXNHuuVdWLBcjgK5xo4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=Z6hlO5KkFDspr0P0dUieIbPQXsBvxORnMVJKTU4/rBIp9LybmDQ9chcltitEJ7aGBJ
	QvH6cueJZTD0chLaNdXKfojsf0Vz/ByKbSBs/T/cEfkAhTt2dB4bObyQyGzWBBf12dE5
	vR+4WUPgSInKJ5FZ9cXORaXcKdSDOd1uQi2hE=
Received: by 10.216.181.199 with SMTP id l49mr2863183wem.68.1302077739991;
	Wed, 06 Apr 2011 01:15:39 -0700 (PDT)
Received: from debian.x201.phnet (etx-public-dock-98-dhcp.ethz.ch
	[82.130.81.98])
	by mx.google.com with ESMTPS id o6sm186263wbo.37.2011.04.06.01.15.38
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 06 Apr 2011 01:15:38 -0700 (PDT)
Message-ID: <4D9C211E.3090002@gmail.com>
Date: Wed, 06 Apr 2011 10:15:26 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <BANLkTiko0UDYzzxk0Og7Nja1CNgJ9iRQkg@mail.gmail.com>
In-Reply-To: <BANLkTiko0UDYzzxk0Og7Nja1CNgJ9iRQkg@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigA00A9B9FC0A41C8F537D85B2"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
Subject: Re: With grub.cfg Linux Kernel boot hangs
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
X-List-Received-Date: Wed, 06 Apr 2011 08:15:43 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA00A9B9FC0A41C8F537D85B2
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06.04.2011 09:38, Naresh Bhat wrote:
> grub> set debug=3Dvideo

> grub> insmod efi_gop
>grub> boot
There are obviously some more commands here. Which ones?

> set debug=3Dvideo
debug messages can sometimes confuse the EFI console. Have you tried w/o
them?
> insmod efi_gop
>
> menuentry "Linux Kernel-2.6.32.28 (Single Image)" {
> 	linux (hd2,gpt2)/bzImage
Have you tried with "noefi"
> }


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigA00A9B9FC0A41C8F537D85B2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2cIR4ACgkQNak7dOguQglFNAEAqtlIrrEC+XcAKsUma0FwmgCT
ZRHwnVrdjYWnhFVKLg4BAMRQPgxy7YkkfJzu+Z3j4T7wyFnIkQNZWfFLzCc8iKed
=M5JB
-----END PGP SIGNATURE-----

--------------enigA00A9B9FC0A41C8F537D85B2--

