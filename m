Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O39n9-0005CG-SD
	for mharc-grub-devel@gnu.org; Sat, 17 Apr 2010 11:18:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O39n5-0005Bo-DN
	for grub-devel@gnu.org; Sat, 17 Apr 2010 11:18:39 -0400
Received: from [140.186.70.92] (port=38423 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O39n2-0005Bg-Mm
	for grub-devel@gnu.org; Sat, 17 Apr 2010 11:18:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O39n0-000400-Bj
	for grub-devel@gnu.org; Sat, 17 Apr 2010 11:18:36 -0400
Received: from mail-bw0-f225.google.com ([209.85.218.225]:51814)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O39n0-0003zk-6c
	for grub-devel@gnu.org; Sat, 17 Apr 2010 11:18:34 -0400
Received: by bwz25 with SMTP id 25so3477501bwz.8
	for <grub-devel@gnu.org>; Sat, 17 Apr 2010 08:18:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=e055nF68tmhuooOxtNoZ1ozSQbgHr+XARdWq4g+3sR0=;
	b=qzeHQDlC80GEJojrtVky5jWr/Alg3bD4krkRrhyMjvp8jLrTPTeDvy/7NETfmnx0OO
	oUT81+s9K+UuyTMiiQqWRXc6ye7ZvNwF9RAV70B5jteayYjNkgsycZSOJocZl6HlsnrF
	Vv+Z/6GxSf+X6lP6aZ1R3ogk4LqXuzFKYkLwk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=qmvq6w+lXBcZamw7SIWjnqTBrt237PIBWPvyQF4TJJUX4qFGhYZkMAmuty0OAAw6/x
	oY4fEYtnkKcMQdy0xhnC1ckRsiRKfiFZXuxegiEu167Mtv2icJPvICCvwLCyoZVmha/T
	PCZvhHfKW9NpDvwHD2w6L5S9IhqJzJkEIng00=
Received: by 10.204.9.6 with SMTP id j6mr2961554bkj.37.1271517512112;
	Sat, 17 Apr 2010 08:18:32 -0700 (PDT)
Received: from debian.bg45.phnet (52.115.63.81.cust.bluewin.ch [81.63.115.52])
	by mx.google.com with ESMTPS id 13sm2350146bwz.15.2010.04.17.08.18.30
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 17 Apr 2010 08:18:31 -0700 (PDT)
Message-ID: <4BC9D13D.2000107@gmail.com>
Date: Sat, 17 Apr 2010 17:18:21 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4BC81E7C.7000106@t-online.de>
In-Reply-To: <4BC81E7C.7000106@t-online.de>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigFC04E1BB13E84E504E245DBF"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix localedir in Makefile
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
X-List-Received-Date: Sat, 17 Apr 2010 15:18:39 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigFC04E1BB13E84E504E245DBF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Christian Franke wrote:
> Gettext support is not effective for the grub tools (except scripts)
> because localedir is not passed to the Makefile.
>
>
Nice spotting. Applied
> 2010-04-16  Christian Franke <franke@computer.org>
>
>     * Makefile.in: Add missing localedir setting.
>
>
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



--------------enigFC04E1BB13E84E504E245DBF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvJ0UQACgkQNak7dOguQgmuQAD8CRheRwK3TiD8iyagYa0/1Cgm
CwrhfWyqJZfyNALuqJ4A/jLhyhlZ9DHvNJuERiU+DHptwrNxTww6DhNZ93XMggfa
=5GP9
-----END PGP SIGNATURE-----

--------------enigFC04E1BB13E84E504E245DBF--


