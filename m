Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OoCXa-000672-WB
	for mharc-grub-devel@gnu.org; Wed, 25 Aug 2010 05:45:07 -0400
Received: from [140.186.70.92] (port=48078 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OoCXX-00066Q-Uq
	for grub-devel@gnu.org; Wed, 25 Aug 2010 05:45:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OoCXW-00022S-Qm
	for grub-devel@gnu.org; Wed, 25 Aug 2010 05:45:03 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:42015)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OoCXW-00022I-Kw
	for grub-devel@gnu.org; Wed, 25 Aug 2010 05:45:02 -0400
Received: by bwz6 with SMTP id 6so558103bwz.0
	for <grub-devel@gnu.org>; Wed, 25 Aug 2010 02:45:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=n/bnnQgrH5Q/6y0HNzfZDZcuYZ8KZp3DZqyPlq2OgWo=;
	b=vNChZDdnBGFzqr+TD41g3q5Qu30DzeyW0mA3AnpVjYmUI9ylHH5WTd09tgAXTGZZE9
	MnMICPwUmN8jvtQY/8zY+Kf/BzesuGHz9prDNW/5nChEOhstknZWKXvwjrJCLNb7goZO
	XFyfp3D32wl+xNw0hJb0NV52vPoBUn4ovGy5k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=NS0AWk1HVija6XSmybiPg5G8ByMf2GPCSxck4HFUg0NZCeQ1WR88TfFdQpWexC4fbE
	wpvM4tQ+qrrS/4mSsdOID8Ao4OjV9iIRn3y03G07mQfIhoKqOnMTK+mYDUHS6ueb3P++
	rFreuPN426Hm19DksHLmOb9UJjYWVbipbeerg=
Received: by 10.204.51.67 with SMTP id c3mr5779481bkg.69.1282729501587;
	Wed, 25 Aug 2010 02:45:01 -0700 (PDT)
Received: from debian.bg45.phnet (gprs41.swisscom-mobile.ch [193.247.250.41])
	by mx.google.com with ESMTPS id g12sm865149bkb.14.2010.08.25.02.44.59
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 25 Aug 2010 02:45:00 -0700 (PDT)
Message-ID: <4C74E602.1060308@gmail.com>
Date: Wed, 25 Aug 2010 11:44:34 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTin=6G8xiibdnUR9XzZH_v7Pv1p5ADKiUK33zL_m@mail.gmail.com>	<4C747249.4080205@gmail.com>
	<AANLkTi=ojV6b2ed6_CGvHaCbQrkaz9DR2Kc=J38Wgbzc@mail.gmail.com>
In-Reply-To: <AANLkTi=ojV6b2ed6_CGvHaCbQrkaz9DR2Kc=J38Wgbzc@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig059C7A48159591DC1245D8DE"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Completely disable graphics support in grub2 x86_64-efi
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
X-List-Received-Date: Wed, 25 Aug 2010 09:45:05 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig059C7A48159591DC1245D8DE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 08/25/2010 08:44 AM, KESHAV P.R. wrote:
> no video mode activated error still comes. No change.
> I talked to Tianocore guys about this and they told me that EDK1 DUET
> (based on UEFI 2.1) does not include BiosVideo support. EDK2 DuetPkg
> supports it and I tested DuetPkg X64 (UEFI 2.3) and the background
> image came up properly and the kernel boot messages were displayed.
> For people who are using old UEIF firmware (based on EDK1) are out of
> luck. How come the bzr main trunk's grub.efi shows boot messages even
> with the old firmware?
>
>  =20
Were you testing inside qemu? If so then mainline version has used
video_cirrus module which wasn't propagated into newreloc until I
resynced it recently
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig059C7A48159591DC1245D8DE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkx05hgACgkQNak7dOguQgljsQD+PJYooU5F8ICy/gbZOZhYHSUt
30d6puPLSCJggfLJCR4A/1ezyWIlLdna+oABeZfp1Hqe5qZ1L7XNqhJmr4k7c77e
=52uj
-----END PGP SIGNATURE-----

--------------enig059C7A48159591DC1245D8DE--

