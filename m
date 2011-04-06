Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7Rd5-0003XZ-MO
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2011 08:14:35 -0400
Received: from [140.186.70.92] (port=44394 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7Rd2-0003WR-QO
	for grub-devel@gnu.org; Wed, 06 Apr 2011 08:14:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7Rd1-0007Gx-LN
	for grub-devel@gnu.org; Wed, 06 Apr 2011 08:14:32 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:34181)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7Rd1-0007GS-CR
	for grub-devel@gnu.org; Wed, 06 Apr 2011 08:14:31 -0400
Received: by bwz17 with SMTP id 17so1254505bwz.0
	for <grub-devel@gnu.org>; Wed, 06 Apr 2011 05:14:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=TytNTXLGzR4eqNXg3zYx+RhMWL9iy7ft/61nGozTaHQ=;
	b=SjRyT6g1+lin5Nme7B0mhuyFLvcqTB+OpC3SxZ98PFJZRQIc+cpE7LPTHyY06p4iQf
	LtGGwkP9xr24HvqOS/n/ZRTtcr6fp4e74AkBqTVyYWPP+kHQfYFFKdw2PoQYikKZAcZa
	Gic2tywBi0Yj2yQfFW6i+WYc4KvukAbOn1DBc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=X0MKjBMtDKd57MAJ6kM0ZpEriundguazTD7JI65enkxaSelfM77jsLP6j+DF5Kz9J5
	g/RJhQkFTjrkwmR0tcud2AKf6lg9Tp6sa3it0NgrSFI6Rs+1Nh7z+p/SwhGFZ1Y+uqIz
	QjQ8ufffq2VaZuzsXiq5rer/3Y4BAF0eTlCq0=
Received: by 10.204.20.70 with SMTP id e6mr778240bkb.145.1302092070430;
	Wed, 06 Apr 2011 05:14:30 -0700 (PDT)
Received: from debian.x201.phnet (gprs17.swisscom-mobile.ch [193.247.250.17])
	by mx.google.com with ESMTPS id j13sm351451faa.1.2011.04.06.05.14.28
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 06 Apr 2011 05:14:29 -0700 (PDT)
Message-ID: <4D9C5921.2080408@gmail.com>
Date: Wed, 06 Apr 2011 14:14:25 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <BANLkTiko0UDYzzxk0Og7Nja1CNgJ9iRQkg@mail.gmail.com>	<4D9C211E.3090002@gmail.com>
	<BANLkTim_fjGLFEutgPX1cgnefaWDi5mQog@mail.gmail.com>
In-Reply-To: <BANLkTim_fjGLFEutgPX1cgnefaWDi5mQog@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig6C488BBA30CB51E36DEF26C0"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Wed, 06 Apr 2011 12:14:33 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig6C488BBA30CB51E36DEF26C0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06.04.2011 11:39, Naresh Bhat wrote:
> I have even tried with noefi option as below. The "Linux
> Kernel-2.6.32.28 (Single Image)" is hangs the system. But second
> menuentry  "Linux-2.6.32.28 Kernel with custom ramdisk image" is
> booted.
with or without noefi?
Your issue may be the one discussed in parallel thread "Grub2 EFI: Image
loading from USB takes too long"

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig6C488BBA30CB51E36DEF26C0
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2cWSEACgkQNak7dOguQgmBNQD/ZGNUtHwHxGLTu2coP6MTNRKf
N9IMQ+WCFDxW0oUluoQBAJ7uCYGgaKboFuV0BJP+ojyv3Cy311u8eevcgMfNq7Iw
=sZQP
-----END PGP SIGNATURE-----

--------------enig6C488BBA30CB51E36DEF26C0--

