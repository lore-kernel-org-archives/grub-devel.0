Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SKcKD-0003nT-Jk
	for mharc-grub-devel@gnu.org; Wed, 18 Apr 2012 17:22:05 -0400
Received: from eggs.gnu.org ([208.118.235.92]:42081)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SKcKA-0003mf-DK
	for grub-devel@gnu.org; Wed, 18 Apr 2012 17:22:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SKcK8-00070P-P9
	for grub-devel@gnu.org; Wed, 18 Apr 2012 17:22:01 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:34667)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SKcK8-00070J-Gg
	for grub-devel@gnu.org; Wed, 18 Apr 2012 17:22:00 -0400
Received: by werj55 with SMTP id j55so6460034wer.0
	for <grub-devel@gnu.org>; Wed, 18 Apr 2012 14:21:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=OcV0J6i/4ZM4E6KKd6M1K7HDSc+rPJaA3+sgs5UkQ6k=;
	b=aWFSWnQZBnowElp4KMU09PDIk6t4GOXJTsAkyV8HJUpYb+aKKzPDjo3QvEvWgpKM5i
	Voko2bIgn73+jUnsu0ctHnImictu1spnyk7Cb2ThsdzlPBSxRUddFE8mD73jO9mEZCFC
	VbBVNilzSLRroOaw0ewwXSrDGW2om2VHaxcOSZSCfA2rG7+qIeVybkoRYBp8RLAdRXsy
	Imj9Z50+SJ61D6M4MLm2plRGky3eoc2gz/MqZr+XNpF8ZvaQDylEHQEEvO8tWqnHR+tz
	QigcTt/7K4/lB5p355RVIr0aPvlvsVYZcVuqa2JKxd0U0fdNVAm+pteq4d/dGbXX3zXq
	Mgtw==
Received: by 10.180.105.69 with SMTP id gk5mr23329166wib.3.1334784118566;
	Wed, 18 Apr 2012 14:21:58 -0700 (PDT)
Received: from debian.x201.phnet (79-233.197-178.cust.bluewin.ch.
	[178.197.233.79])
	by mx.google.com with ESMTPS id 17sm38005633wis.0.2012.04.18.14.21.56
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 18 Apr 2012 14:21:57 -0700 (PDT)
Message-ID: <4F8F306F.7000002@gmail.com>
Date: Wed, 18 Apr 2012 23:21:51 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Bug fix for ata.c
References: <CAF-6-Q0zr2KKEvegBS3BVAg-438yaxYQQObDBQSc71CpxJHfzw@mail.gmail.com>
In-Reply-To: <CAF-6-Q0zr2KKEvegBS3BVAg-438yaxYQQObDBQSc71CpxJHfzw@mail.gmail.com>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigEE0FE2B87ECAB4D23E11957F"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Wed, 18 Apr 2012 21:22:03 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigEE0FE2B87ECAB4D23E11957F
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Welcome back.
Committed, thanks.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigEE0FE2B87ECAB4D23E11957F
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+PMG8ACgkQNak7dOguQgmqegD/ZUR+yalVB7afZ4g2a+TEG0CE
r+kE0AtBZ8uWJMhzacQA/Rx1h1GPNisVTGL6LC0chHbgqZ75asSxrPE28dM6vnmT
=HoGj
-----END PGP SIGNATURE-----

--------------enigEE0FE2B87ECAB4D23E11957F--

