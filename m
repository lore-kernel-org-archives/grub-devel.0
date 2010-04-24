Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O5mBS-0000Se-J5
	for mharc-grub-devel@gnu.org; Sat, 24 Apr 2010 16:42:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O5mBR-0000SU-9C
	for grub-devel@gnu.org; Sat, 24 Apr 2010 16:42:37 -0400
Received: from [140.186.70.92] (port=35843 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O5mBQ-0000SM-4Y
	for grub-devel@gnu.org; Sat, 24 Apr 2010 16:42:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O5mBO-0004vA-NX
	for grub-devel@gnu.org; Sat, 24 Apr 2010 16:42:36 -0400
Received: from mail-bw0-f223.google.com ([209.85.218.223]:62633)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O5mBO-0004uy-Go
	for grub-devel@gnu.org; Sat, 24 Apr 2010 16:42:34 -0400
Received: by bwz23 with SMTP id 23so10937134bwz.26
	for <grub-devel@gnu.org>; Sat, 24 Apr 2010 13:42:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=a0VVEg4C4zMgs4ifsN2ufiQkLRiVf34pRJf4NqXCpz4=;
	b=EjNK+qOKryGr9UH/ONwoIHHZLuNv0Lg53pC5l+Spn/kf9UjyH4f+1byaFgu+Dgo9cW
	2AMwN5NScX1QAsGRQwWjRzJUIrgDnmMNAVtcFLF8VHsyx+buoQyUGWmOYt52Vtfba5qm
	4qdc57Rxb9QWma1I82aOb+UdoB3ap4wvYWXyA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=XGP7iVE8uDN+DGPA6/f3T18qT5wLD3Hg9riOSSmJjrmIPG1mShmmPjrl33At44DFuF
	89BOxmYD6BJYkIrQl5CqEXngBpM6nPGvONejmibvPUW/VhjkbdOVwnvO+YQPYZkOQLZD
	ctFSgwIRZOskrUdVD+PUFVyf1e7QBX23Y4Uew=
Received: by 10.204.156.199 with SMTP id y7mr1109252bkw.108.1272141753088;
	Sat, 24 Apr 2010 13:42:33 -0700 (PDT)
Received: from debian.bg45.phnet (39-210.2-85.cust.bluewin.ch [85.2.210.39])
	by mx.google.com with ESMTPS id 13sm927156bwz.7.2010.04.24.13.42.31
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 24 Apr 2010 13:42:32 -0700 (PDT)
Message-ID: <4BD357AE.2080907@gmail.com>
Date: Sat, 24 Apr 2010 22:42:22 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4BCC8962.4020000@t-online.de>
In-Reply-To: <4BCC8962.4020000@t-online.de>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig905C5940EE15A3CE40547853"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix grub-emu on Cygwin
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
X-List-Received-Date: Sat, 24 Apr 2010 20:42:37 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig905C5940EE15A3CE40547853
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Applied
Christian Franke wrote:
> This fixes build of grub-emu on Cygwin, works also for
> --enable-grub-emu-modules.
>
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



--------------enig905C5940EE15A3CE40547853
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvTV7QACgkQNak7dOguQgndhgEAk5SdRRwcoakx3me+UJJ89fsG
i+JRYBndpuH4/Pk3X2UA/3UJaRJcvrBIFX7J+5LKvkGahw7Sx+3VLEvCUDVOt2/P
=duEk
-----END PGP SIGNATURE-----

--------------enig905C5940EE15A3CE40547853--


