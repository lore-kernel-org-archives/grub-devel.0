Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ny36m-0000RQ-QY
	for mharc-grub-devel@gnu.org; Sat, 03 Apr 2010 09:09:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ny36l-0000R1-Bx
	for grub-devel@gnu.org; Sat, 03 Apr 2010 09:09:51 -0400
Received: from [140.186.70.92] (port=60808 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ny36k-0000QI-AC
	for grub-devel@gnu.org; Sat, 03 Apr 2010 09:09:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Ny36j-0006uq-6d
	for grub-devel@gnu.org; Sat, 03 Apr 2010 09:09:50 -0400
Received: from mail-fx0-f227.google.com ([209.85.220.227]:52152)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Ny36j-0006ui-1n
	for grub-devel@gnu.org; Sat, 03 Apr 2010 09:09:49 -0400
Received: by fxm27 with SMTP id 27so21001fxm.8
	for <grub-devel@gnu.org>; Sat, 03 Apr 2010 06:09:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:x-enigmail-version:content-type;
	bh=weU2Z3HXdh8KEyHpeUqHAgoct95oJKkg+SI7Cv3YZko=;
	b=tSsyfrUI2sPSS5RIxdWeSdnfN8wP0WRBJLoJxLwvI51B+1WPck83tNG91pmgv7T9S5
	o4b3gtOKkHzqyJ+v5YhHNTXkvdFoZDxR8ScIVP9HWQ8m2iyPvO/T2dDLcmPxhODQs3BC
	WuhJ3nRqUAye/8754RVDZLasPvG9W/R50hdRI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=lxAQ32Fci/mgWFaLaCR5WJDiBOnUDgrtBS2rjcX/xJRW8qvGtLgq0x0PxunYX+Ax7C
	qJlfVeayRJNd698eIw8El1ij7QRsbBH7bQpzUe/0xS9/NO+1DU20Ijra6RCXLvdYwgcq
	/TGiZbS+jA6k7ceIf29z419hVNJZv1hirUDR0=
Received: by 10.223.17.197 with SMTP id t5mr3233109faa.84.1270300187581;
	Sat, 03 Apr 2010 06:09:47 -0700 (PDT)
Received: from debian.bg45.phnet (57.92.63.81.cust.bluewin.ch [81.63.92.57])
	by mx.google.com with ESMTPS id p9sm22090354fkb.3.2010.04.03.06.09.46
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 03 Apr 2010 06:09:47 -0700 (PDT)
Message-ID: <4BB73E1A.6010000@gmail.com>
Date: Sat, 03 Apr 2010 15:09:46 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC99B5A1E349A4CCB035E71AB"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: MIPS multiboot2 available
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
X-List-Received-Date: Sat, 03 Apr 2010 13:09:51 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC99B5A1E349A4CCB035E71AB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, MIPS multiboot2 specification is available in branches/multiboot2
and is implemented in bazaar trunk grub. Example kernel will be
available when I'll clean it up

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigC99B5A1E349A4CCB035E71AB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAku3PhoACgkQNak7dOguQgmLpQD/f3xxQLo6xXl7bpOlaWjtwsxy
IiyyOlFZRwghz8Hbg3AA/3Z3dHQaF6lUC2knWZZqYIKu6+is2BSpsgPzyFHJj6Jz
=n8aL
-----END PGP SIGNATURE-----

--------------enigC99B5A1E349A4CCB035E71AB--


