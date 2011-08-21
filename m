Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QuvtG-0006js-S0
	for mharc-grub-devel@gnu.org; Sat, 20 Aug 2011 20:27:50 -0400
Received: from eggs.gnu.org ([140.186.70.92]:36862)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QuvtC-0006ca-CT
	for grub-devel@gnu.org; Sat, 20 Aug 2011 20:27:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QuvtB-0007Jf-Dw
	for grub-devel@gnu.org; Sat, 20 Aug 2011 20:27:46 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:48878)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QuvtB-0007Jb-5B
	for grub-devel@gnu.org; Sat, 20 Aug 2011 20:27:45 -0400
Received: by fxg9 with SMTP id 9so3243567fxg.0
	for <grub-devel@gnu.org>; Sat, 20 Aug 2011 17:27:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=Qt2FNiVqEA8Z6tHitrWYPVlaVzoY0PCcQAGnoz67d/s=;
	b=BiYVw5dpOEpFayWIP9j+Vw+MM3D3LaTqEBajXIowZSBC/eeQTDjMTxTX2BPzX/AE4W
	b237IgFL10Fpt8+wF6Qyv+32FTR2YI4tytMRGjCAA4D93ZleXzP9ufwDLxw/Nkyr2xcW
	4opZnGCOBI4Tk9wO6NkCvfCc/xhEzfjUYjQgw=
Received: by 10.223.62.7 with SMTP id v7mr572570fah.148.1313886464495;
	Sat, 20 Aug 2011 17:27:44 -0700 (PDT)
Received: from debian.x201.phnet (44-141.62-81.cust.bluewin.ch [81.62.141.44])
	by mx.google.com with ESMTPS id 22sm3811936fat.17.2011.08.20.17.27.42
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 20 Aug 2011 17:27:43 -0700 (PDT)
Message-ID: <4E5050FC.8080503@gmail.com>
Date: Sun, 21 Aug 2011 02:27:40 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.18) Gecko/20110626 Iceowl/1.0b2 Icedove/3.1.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Loongson 2E support available (was Re: Loongson 2E boot failure)
References: <20110726131229.GA30427@riva.dynamic.greenend.org.uk>	<20110726152502.GA3028@riva.dynamic.greenend.org.uk>	<4E2EE59C.8080305@gmail.com>	<20110726161932.GB3028@riva.dynamic.greenend.org.uk>	<CAOfDtXMa8qAzvbSnLd+jSuLFBMpCNPESkpwj0=z4kC1XQ6kfSA@mail.gmail.com>	<4E4522C1.9010508@gmail.com>
	<20110813103231.GP2657@mails.so.argh.org>
In-Reply-To: <20110813103231.GP2657@mails.so.argh.org>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigDFD545CEE80A75338A5EEE77"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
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
X-List-Received-Date: Sun, 21 Aug 2011 00:27:47 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigDFD545CEE80A75338A5EEE77
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

As a followup: we fixed the issues on IRC and now it's committed upstream=
=2E

> No real behaviour change - still fails within grub_font_init (using
> the for(;;);-method).
>
Was bad compile option (-march=3Dloongson2f)

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigDFD545CEE80A75338A5EEE77
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk5QUPwACgkQNak7dOguQgmh8AD9GwoOZUjI8rswqMZRG4iZkg5X
K2taF7Dg9z2fKvzy0vsBAKzpGoUPOrJBgKNtU9YRUTRBDrG58b0FRm80Y6D5V05m
=rz4t
-----END PGP SIGNATURE-----

--------------enigDFD545CEE80A75338A5EEE77--

