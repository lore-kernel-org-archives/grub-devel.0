Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QeRFb-0004lk-Kx
	for mharc-grub-devel@gnu.org; Wed, 06 Jul 2011 08:30:43 -0400
Received: from eggs.gnu.org ([140.186.70.92]:49037)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QeRFT-0004jR-Bn
	for grub-devel@gnu.org; Wed, 06 Jul 2011 08:30:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QeRFN-0007D9-4p
	for grub-devel@gnu.org; Wed, 06 Jul 2011 08:30:35 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:41180)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QeRFM-0007D1-Pu
	for grub-devel@gnu.org; Wed, 06 Jul 2011 08:30:29 -0400
Received: by wwf22 with SMTP id 22so5460444wwf.30
	for <grub-devel@gnu.org>; Wed, 06 Jul 2011 05:30:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=9/dzJ7g+7vqTd/P6lcd7GmKKSCDLzyl05ZikLGRTsnE=;
	b=DUorm+2xXAYDSgcmor/TXQ5B8DdmZQUySe6y3091b+bYUm3/ZNL8eYkq8l0BXioMWG
	j0ycPHauFmQe1z/bySCdnPMTDsDgLjCN29pgfu6meA1L5r3TDxdZfqE/0hlitkB5XQBF
	81e3s9oMAj79MK06htcCAklFxHxCg80AlXL3k=
Received: by 10.216.229.200 with SMTP id h50mr7425181weq.13.1309955423881;
	Wed, 06 Jul 2011 05:30:23 -0700 (PDT)
Received: from debian.x201.phnet (102.73.202.62.cust.bluewin.ch
	[62.202.73.102])
	by mx.google.com with ESMTPS id v60sm1693463wer.10.2011.07.06.05.30.21
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 06 Jul 2011 05:30:22 -0700 (PDT)
Message-ID: <4E145559.3040204@gmail.com>
Date: Wed, 06 Jul 2011 14:30:17 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.18) Gecko/20110626 Iceowl/1.0b2 Icedove/3.1.11
MIME-Version: 1.0
To: Simon Schubert <2@0x2c.org>
Subject: Re: Integrating grub2tc into upstream GRUB
References: <4E1454E4.6040602@gmail.com>
In-Reply-To: <4E1454E4.6040602@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig9F47695EFFEE4C75B5238BEC"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 06 Jul 2011 12:30:41 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig9F47695EFFEE4C75B5238BEC
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Note: I treat truecrypt as a proprietary software but due to its
popularity it makes sense to support it.
On 06.07.2011 14:28, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> Hello, I've had a look into your grub2tc project and I think it can be
> successfully changed into a GRUB2 module. extract.rb would need to be
> rewritten in C. tcloader.S would mostly disappear and be replaced with =
a
> small C code to set the registers and load the file. Could you tell me
> the expected load address and register values? Also current license
> prohibits direct use of your code in GRUB2. Could you drop the Affero
> clause? IT's useful mainly for network-based projects.
> Also a possibility is to dump the contents of MBR gap on grub-setup and=

> if it's a truecrypt loader, save it in a file. Do you know of any
> signature which can be used for this? This way we can integrate
> truecrypt into grub-mkconfig.
> Thank you in advance
>



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig9F47695EFFEE4C75B5238BEC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4UVVkACgkQNak7dOguQgmaDwD/QHnmCQPg415F1XPy1MArIu+f
A0zI5SIzxxjisH3Aoo8A/0OzCxj8jcNpQwFFDPmQDY7Y+6f5RLu9gC2D2wMvVMmj
=S50u
-----END PGP SIGNATURE-----

--------------enig9F47695EFFEE4C75B5238BEC--

