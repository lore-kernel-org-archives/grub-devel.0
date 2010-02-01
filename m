Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NbyEl-0001uP-KA
	for mharc-grub-devel@gnu.org; Mon, 01 Feb 2010 10:30:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NbyEj-0001tm-R8
	for grub-devel@gnu.org; Mon, 01 Feb 2010 10:30:49 -0500
Received: from [199.232.76.173] (port=34334 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NbyEj-0001tW-Ef
	for grub-devel@gnu.org; Mon, 01 Feb 2010 10:30:49 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <phcoder@gmail.com>) id 1NbyEh-0005G8-V6
	for grub-devel@gnu.org; Mon, 01 Feb 2010 10:30:48 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215]:47998)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NbyEg-0005DU-5B
	for grub-devel@gnu.org; Mon, 01 Feb 2010 10:30:46 -0500
Received: by bwz7 with SMTP id 7so2742986bwz.26
	for <grub-devel@gnu.org>; Mon, 01 Feb 2010 07:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=5Fr8vp4sW+RIymjytgSBxDlKh2RWxzB4Ji4M3IuqW+4=;
	b=BW2983MbxhlqGwVDc95Hsbwgii0lC6hIpfVMM2l5qxI98P4rqjWdls+CFBUseCXnCX
	kxAjUc53rWr9TEGblEx/ZEcH7tQTAJZZuiiHL4Mxm+NogqMGtLL3xLbIv/g/C9cvqDln
	hkskRLSEwPOKL/C68vf0P+pv+mZLGwXy0sxYU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=IdBbg5itDmP7gDDMrHd8Dd/oE22/Xv9sGxpgYzl5O2oALxcG0JyDfEzFnLWg4/jBof
	GXgDdpYTO/t/gq2J0SOfl0DYmlEu2R2kJJ3YhPYrAC5WKLsBFeUgMPX/vei9QUOgWCrg
	4YI3exm7uQRK+6uQfnKvJQ1P4OUHamPyzTSIo=
Received: by 10.204.130.91 with SMTP id r27mr1782564bks.207.1265038237178;
	Mon, 01 Feb 2010 07:30:37 -0800 (PST)
Received: from debian.bg45.phnet (hg-public-dock-238-dhcp.ethz.ch
	[82.130.80.238])
	by mx.google.com with ESMTPS id 13sm2168410bwz.14.2010.02.01.07.30.35
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 01 Feb 2010 07:30:35 -0800 (PST)
Message-ID: <4B66F393.9090205@gmail.com>
Date: Mon, 01 Feb 2010 16:30:27 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: George Buranov <gburanov@gmail.com>
References: <28743023.11265007634572.JavaMail.root@wombat>
	<4B66DCF8.7030500@rfc2549.org> <4B66DF9C.4060802@gmail.com>
	<d516a67d1002010608i3878891pd909bb6230dd699f@mail.gmail.com>
In-Reply-To: <d516a67d1002010608i3878891pd909bb6230dd699f@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig85A8C767AA77C60F921775BB"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Build GRUB for UEFI (not EFI), 64 bit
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
X-List-Received-Date: Mon, 01 Feb 2010 15:30:50 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig85A8C767AA77C60F921775BB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

George Buranov wrote:
>
>
>     >
>     It works on tianocore.
>     > Arne
>     >
>
>
> yes, if you are talking about 32-bit emulation of UEFI, created by
> Tianocore, then yes =3D)
>
I tested with 64-bit qemu-tianocore actually, and in this case it's not
an emulation.
> Regards,
> Georgy
> =20
>
>     >
>     > _______________________________________________
>     > Grub-devel mailing list
>     > Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     > http://lists.gnu.org/mailman/listinfo/grub-devel
>     >
>     >
>
>
>     --
>     Regards
>     Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig85A8C767AA77C60F921775BB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAktm85oACgkQNak7dOguQgnSFQEAqL0ofvdFhiYsxEAGfR2CAxxU
MWCUHqkO9uQK+IrYjf0BAJ0bulmiicXotSA2l79yYEqsIUGzt3VnZ+LFlhG1TVUk
=6qJb
-----END PGP SIGNATURE-----

--------------enig85A8C767AA77C60F921775BB--


