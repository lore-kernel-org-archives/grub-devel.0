Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ObhH4-0004yA-02
	for mharc-grub-devel@gnu.org; Wed, 21 Jul 2010 17:56:22 -0400
Received: from [140.186.70.92] (port=34492 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ObhH0-0004xy-DR
	for grub-devel@gnu.org; Wed, 21 Jul 2010 17:56:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1ObhGz-0004LW-9P
	for grub-devel@gnu.org; Wed, 21 Jul 2010 17:56:18 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:36063)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1ObhGz-0004LQ-3u
	for grub-devel@gnu.org; Wed, 21 Jul 2010 17:56:17 -0400
Received: by fxm20 with SMTP id 20so4392609fxm.0
	for <grub-devel@gnu.org>; Wed, 21 Jul 2010 14:56:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:x-enigmail-version:content-type;
	bh=Vrpqq2hZcG8eX2Hw0RJD0xEd44uUwNLqVDo2fQByU8o=;
	b=JXwQeFFR0FGwUuFOkdDtGq65hOox3k1vSPECj1N48pB7oZOTYxaviMMdv6m90NPMYP
	qx1ouGM8PhyOlMhQw9pvPfT1oz7iWAMe1SppFqx9UWUmFv+RfqfEDDB+PRyStBbW5gaO
	HwZaQj5Jo4YS79cIgQDPaf0uef7FNEW8RjJNw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=iATQq++vdI6QjAJeb3usXqJ5ZJyHBsO910JG2YzYCUVA0SN3mSzfdsV4O4P9GZC2bi
	+H6KCJSu9pbN2eVJQw8o73SYke7H6bXa+o418aU5nj860gWFPk4G9f2zXQf2PlDiEpXS
	60rYRZHuiuXNApRHmrsCPHMnyUjRKMctONT2g=
Received: by 10.223.111.206 with SMTP id t14mr1031895fap.32.1279749376402;
	Wed, 21 Jul 2010 14:56:16 -0700 (PDT)
Received: from debian.bg45.phnet (vpn-global-dhcp2-123.ethz.ch
	[129.132.209.123])
	by mx.google.com with ESMTPS id k15sm3048182fai.40.2010.07.21.14.56.15
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 21 Jul 2010 14:56:15 -0700 (PDT)
Message-ID: <4C461E6D.2070107@gmail.com>
Date: Wed, 21 Jul 2010 00:08:45 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.10) Gecko/20100620 Icedove/3.0.5
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>, BRLTTY@mielke.cc
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig2AFA442A19C687F77698E7F5"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: [RFC] GRUB2 and braille support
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
X-List-Received-Date: Wed, 21 Jul 2010 21:56:20 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig2AFA442A19C687F77698E7F5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. RMLL2010 was useful for GRUB project too. On one hand it
allowed me to give a speech about it and on the other hand it has
brought new ideas. In particular with Samuel Thibault we discussed
accessibility. Mainstream color defaults are black and white which gives
good contrast and no problems for colorblind people. If distribution
changes these defaults they have to ensure that their defaults  Next
step is to help people having either vision or motor problems.
@Samuel: whcih options can we propose for people which aren't blind but
have vision problems?
It's already possible to load bigger fonts.
Now I'm working on braille support. I already coded 40x1 menu selector
and menuentry editor. For 40x1 console I need to add scrolling first.
it's in branches/a11y
I also coded FTDI and PL3203 usbserial drivers. It's in branches/usb.
Now we need the braille drivers to go in-between. I thought of importing
Linux braille drivers since they seem to be under GPLv2+. I hope that I
CC the right list for it. My plan is to have an import similar to what
we have with libgcrypt: we copy the patches verbatim and try to emulate
the environment similar to native one. If any preprocessing is needed we
have 2 directories: one with files as they are imported and another with
the files to compile. The second one is generated from the first one
with python script at autogen phase. This way we avoid forking and can
easily resync
What do you think?

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig2AFA442A19C687F77698E7F5
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkxGHnQACgkQNak7dOguQgmFbQD/c2IVLCSCu3w992jqylertEvc
rU1yESPEecK23yT4uoYA/AjcZSO9wXy276XsPO+5lLhRa6vqYbpeuOQewiTdzZzl
=7vNh
-----END PGP SIGNATURE-----

--------------enig2AFA442A19C687F77698E7F5--

