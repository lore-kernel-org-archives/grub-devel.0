Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SiXQl-00007S-K0
	for mharc-grub-devel@gnu.org; Sat, 23 Jun 2012 16:59:43 -0400
Received: from eggs.gnu.org ([208.118.235.92]:43653)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SiXQh-00007A-Hs
	for grub-devel@gnu.org; Sat, 23 Jun 2012 16:59:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SiXQf-0000Op-QR
	for grub-devel@gnu.org; Sat, 23 Jun 2012 16:59:39 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:53711)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SiXQf-0000Oi-Hf
	for grub-devel@gnu.org; Sat, 23 Jun 2012 16:59:37 -0400
Received: by wgbds1 with SMTP id ds1so1965311wgb.30
	for <grub-devel@gnu.org>; Sat, 23 Jun 2012 13:59:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	bh=7ZX1nyNvG3ccxnv2IMHUdwFo42hXCkAjdu+/jXQ7xk4=;
	b=iSTVAsI0kSFZhH2Oku9KpIYpYbg5hSTkEmxXwmDNGKyRhYihRvcMn3sYeLqNhYVUdl
	rfcyEvVlaUDrigUyACMY8QLSLCB2LKae50OgN7BeeKK+0jYaNxaC0CpEAvz8LnEG4GyW
	URQ8OMi/701AvxZYFw5P0xnLVvtlJLuA09+R+VAKimzOmoMTgiSTNSD93qx9WXv7rbs8
	kewDkYL/wZL7AjkmIFObPpSFcMrH6AwpeC1IQweDn1pcIyUoxCLt4W6LGsfDxzBnA8ek
	6cs4sWGUJp5erFVwaZFZQ1g6nyQQI5ugdi7zeJHOfzPEyil8DnzkRlAqL73V2X/qDAy3
	R0hQ==
Received: by 10.180.79.166 with SMTP id k6mr14031900wix.8.1340485174580;
	Sat, 23 Jun 2012 13:59:34 -0700 (PDT)
Received: from debian.x201.phnet (101-232.197-178.cust.bluewin.ch.
	[178.197.232.101])
	by mx.google.com with ESMTPS id d10sm13946948wiy.3.2012.06.23.13.59.33
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 23 Jun 2012 13:59:34 -0700 (PDT)
Message-ID: <4FE62E30.7080608@gmail.com>
Date: Sat, 23 Jun 2012 22:59:28 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.4) Gecko/20120510 Icedove/10.0.4
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Release of 2.00~rc1
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig2459E994EBD23A440E78BAA4"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Sat, 23 Jun 2012 20:59:42 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig2459E994EBD23A440E78BAA4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. I'm proud to introduce 2.00~rc1 to you.
It's available as
ftp://alpha.gnu.org/gnu/grub/grub-2.00~rc1.tar.gz
or
ftp://alpha.gnu.org/gnu/grub/grub-2.00~rc1.tar.xz
As far as I'm aware all issues have been either postponed or resolved
correctly, so I'll release 2.00 on Monday. Give ~rc1 a spin over the
weekend and report any issues.
--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig2459E994EBD23A440E78BAA4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk/mLjAACgkQNak7dOguQgkQLQD9EFruSmpMWLiZHGB+ZXh2Qf7x
8C2cFtAoRY1GG8Zry0UA/1Q2ogtjwtc7ngNpL3WcMKqiERfXvPNUsjdsYB5l8udZ
=e3EJ
-----END PGP SIGNATURE-----

--------------enig2459E994EBD23A440E78BAA4--

