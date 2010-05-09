Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OB6Jz-0005J7-CG
	for mharc-grub-devel@gnu.org; Sun, 09 May 2010 09:13:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1OB6Jw-0005Hp-MP
	for grub-devel@gnu.org; Sun, 09 May 2010 09:13:24 -0400
Received: from [140.186.70.92] (port=38260 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OB6Ju-0005Hh-96
	for grub-devel@gnu.org; Sun, 09 May 2010 09:13:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OB6Js-0003fV-ND
	for grub-devel@gnu.org; Sun, 09 May 2010 09:13:22 -0400
Received: from fg-out-1718.google.com ([72.14.220.153]:54420)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OB6Js-0003fK-Ha
	for grub-devel@gnu.org; Sun, 09 May 2010 09:13:20 -0400
Received: by fg-out-1718.google.com with SMTP id e12so1717278fga.12
	for <grub-devel@gnu.org>; Sun, 09 May 2010 06:13:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=kNuWSGp4HHJ/snVM1k0wcvixpaM3EdodQVFlWotC6gI=;
	b=FoR5xajap+rm5hVxdPAB36MxYzN2+PeSgihJplFlwezds9P5X0yRO30wNBO9vcoUPe
	FVaxYrcTF2U38NrkVN130R6hy1PrS1HAQywN9BjYA4u9bLz6evlNhoCqsoqwVXroM009
	vSUxl6L4pzkNwVkjCguGzTso+Z1eikEJt5lx8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=AYiTheAp0ZoUh71Dh+hSUzdsRRXlRqzOpccEt83bx9A+LzFYYCohAxoiF4N1QA/BDC
	PM2NqjYEeV3a5Pr01I4OA97KX23PQfopA2mGno00+UxyPr5hZcgH/RFlWwhsX4PR0ciG
	kgVLj5k8LmnjGsz8tn/Z1zvLsAW8/CexiWYbM=
Received: by 10.87.45.15 with SMTP id x15mr7506751fgj.42.1273410798401;
	Sun, 09 May 2010 06:13:18 -0700 (PDT)
Received: from debian.bg45.phnet (4-97.203-62.cust.bluewin.ch [62.203.97.4])
	by mx.google.com with ESMTPS id d8sm8469325fga.21.2010.05.09.06.13.16
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 09 May 2010 06:13:16 -0700 (PDT)
Message-ID: <4BE6B4E5.9050209@gmail.com>
Date: Sun, 09 May 2010 15:13:09 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <g2pd019d53c1005050341q742954dl191748df5e6203ea@mail.gmail.com>
In-Reply-To: <g2pd019d53c1005050341q742954dl191748df5e6203ea@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF0B9949A0F1DA933A6430972"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] break command support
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
X-List-Received-Date: Sun, 09 May 2010 13:13:25 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF0B9949A0F1DA933A6430972
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Other than a comment about the case n> active_loops it can go into exp
BVK Chaitanya wrote:
> Hi,
>
>
> Attached patch adds "break [n]" command support to GRUB script.  This
> needs to be applied on top of func-params patch.
>
>
>  =20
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



--------------enigF0B9949A0F1DA933A6430972
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvmtOsACgkQNak7dOguQgm3XgD+NLxhYxUZ/9BQbKBuBQc0kAZB
TP5ISM4endPr5o0EzmYBAMGQWtq1yfE8Mz79vm3AC3Mi3rVAkcD9BbYbAYD14cGV
=eFkn
-----END PGP SIGNATURE-----

--------------enigF0B9949A0F1DA933A6430972--


