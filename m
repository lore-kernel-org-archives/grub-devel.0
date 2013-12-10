Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VqIO2-0007WF-3j
	for mharc-grub-devel@gnu.org; Tue, 10 Dec 2013 03:09:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50365)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqINu-0007NM-UD
	for grub-devel@gnu.org; Tue, 10 Dec 2013 03:09:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqINp-00034d-JL
	for grub-devel@gnu.org; Tue, 10 Dec 2013 03:09:38 -0500
Received: from mail-ee0-x22c.google.com ([2a00:1450:4013:c00::22c]:40085)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqINp-00034Z-BZ
	for grub-devel@gnu.org; Tue, 10 Dec 2013 03:09:33 -0500
Received: by mail-ee0-f44.google.com with SMTP id b57so2021531eek.17
	for <grub-devel@gnu.org>; Tue, 10 Dec 2013 00:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=hny+ZO8ZwwSgC8fM6V/8rFwmcgzlOmQF0zmBbhX6EcE=;
	b=eSGqgvVXqCxP1KtGzc44v++BBjEDjNjfowt4RLwuuPu9fAj7ostQwVAaIv+Y58GRsx
	4YuBVgKWQw5EEWQ1SGN3e24F0s/7UgbJ47NEPoa1af5JHQIckeefRwoCakQNxzL+C2/S
	zuBNw3sTN4pYyEWS1DrL3DzafEwiFNkf1S4+Ih7tOcqLu9EFGvXypM6q2acunORX6E4R
	PWLYD1MZnq8WoyXtTlmcqJjfj3bmV4Oj8WBxbaQYzZU0VK4tc4EZQFIhURh9aWsRFfXr
	zWHQ8ef1MLW2GrMHZyLU9QMLHE6ZwN0w1AOi9PGdUpyWckfa5/F9uGNsb1Et2DE/SPcc
	crOw==
X-Received: by 10.14.95.130 with SMTP id p2mr16352037eef.47.1386662972642;
	Tue, 10 Dec 2013 00:09:32 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id l4sm38142294een.13.2013.12.10.00.09.30
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 10 Dec 2013 00:09:31 -0800 (PST)
Message-ID: <52A6CC2B.40109@gmail.com>
Date: Tue, 10 Dec 2013 09:09:15 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] improve formatting and content of target list in
	grub-probe help
References: <1386422824-20342-1-git-send-email-arvidjaar@gmail.com>
	<52A6585A.3060608@gmail.com>
	<20131210094852.39fd9b39@opensuse.site>
In-Reply-To: <20131210094852.39fd9b39@opensuse.site>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="MDJ6tjrPVm1DwQM9xH1LKIswVEuTuBbLD"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22c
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
X-List-Received-Date: Tue, 10 Dec 2013 08:09:44 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--MDJ6tjrPVm1DwQM9xH1LKIswVEuTuBbLD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10.12.2013 06:48, Andrey Borzenkov wrote:
> =D0=92 Tue, 10 Dec 2013 00:55:06 +0100
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
>> On 07.12.2013 14:27, Andrey Borzenkov wrote:
>>> +	  ret =3D xasprintf ("%s\n%s %s [default=3D%s]", _("print TARGET"),=

>> where does "print" come from?h
>>
>=20
> You mean "print" as in "print TARGET" or as in `targets[print]'?
>=20
> +         ret =3D xasprintf ("%s\n%s %s [default=3D%s]", _("print TARGE=
T"),
> +                           _("available targets:"), t, targets[print])=
;
>=20
> The latter has always been there:
>=20
I mean former
>  static int print =3D PRINT_FS;
>  static unsigned int argument_is_device =3D 0;
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--MDJ6tjrPVm1DwQM9xH1LKIswVEuTuBbLD
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKmzDoACgkQmBXlbbo5nOut7wD9FjLdeaRvhYeHAnb8DUbD+7rG
MtAM5o5bLBNoQTjPlWcA/1T5F84QAsivrbsjvQViJTGMPHLCXC6fwwoiGHP1wQ45
=kJE5
-----END PGP SIGNATURE-----

--MDJ6tjrPVm1DwQM9xH1LKIswVEuTuBbLD--

