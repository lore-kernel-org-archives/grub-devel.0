Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PfaPF-0003Uk-GO
	for mharc-grub-devel@gnu.org; Wed, 19 Jan 2011 10:57:09 -0500
Received: from [140.186.70.92] (port=48506 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PfaPB-0003RB-Dx
	for grub-devel@gnu.org; Wed, 19 Jan 2011 10:57:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PfaP5-0005Df-HS
	for grub-devel@gnu.org; Wed, 19 Jan 2011 10:57:05 -0500
Received: from mail-ey0-f169.google.com ([209.85.215.169]:57636)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PfaP5-0005DQ-CX
	for grub-devel@gnu.org; Wed, 19 Jan 2011 10:56:59 -0500
Received: by eyh6 with SMTP id 6so475974eyh.0
	for <grub-devel@gnu.org>; Wed, 19 Jan 2011 07:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=HeJcmNkkn5kEA2279CkOIYogF3ilxjnnvQg2MkFCshQ=;
	b=gvCgOrakleJs/rAdm//VmbTCPa5Sdb3sBE/Ft2W7Km2hkSYCNMv6hAkXtaNMU1Bx0d
	NS/hkZVAaATw4Ctz2sR6PJKIGzvz9x3QQoqZugwwcvdWfSgx4eAsiEEGbbmIEOTZKhiq
	X6UkNuoTYLEJ1IiGdPbNS5/t4r9jLTkvIhT9g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=YdUKUwL4KWSwE+rjFBidooeDv30nddIelcmmraIzxFIPeTnfMOG7VfzRguRE4wOfNb
	RWq78repKDWEEM6L/dqWUGt8ZCoOFkgNnPhWNt+kyQ7BEuIZtu6AHb2EczsQ8EyTNFR5
	ZEt4i75z8TSRjb3LRRRLH1pOyUEq977P7SBHU=
Received: by 10.204.71.77 with SMTP id g13mr764295bkj.170.1295452618408;
	Wed, 19 Jan 2011 07:56:58 -0800 (PST)
Received: from debian.x201.phnet (gprs11.swisscom-mobile.ch [193.247.250.11])
	by mx.google.com with ESMTPS id z18sm1162893bkf.8.2011.01.19.07.56.55
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 19 Jan 2011 07:56:56 -0800 (PST)
Message-ID: <4D3709D1.7090303@gmail.com>
Date: Wed, 19 Jan 2011 16:57:05 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <691276.5747.qm@web120307.mail.ne1.yahoo.com>
	<979742.10593.qm@web120315.mail.ne1.yahoo.com>
In-Reply-To: <979742.10593.qm@web120315.mail.ne1.yahoo.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigBDEA9751F05B7CC44AD0D90F"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Is grub2 capable of displaying truetype fonts?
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
X-List-Received-Date: Wed, 19 Jan 2011 15:57:06 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigBDEA9751F05B7CC44AD0D90F
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/19/2011 07:11 AM, crocket wrote:
> I remember I saw a patch that enables drawing truetype fonts on grub2, =
but I=20
> don't remember where it is now.
> I guess it hasn't been merged or become popular.
>
>  =20
Truetype basically means vector font. grub-mkfont can transform it into
the suitable for GRUB bitmap format. Other than the inconvenience of
having several prescaled size if needed, it results in identical results
(as in-per-pixel) at the fraction of complexity and much faster at boot
time (not all supported platforms even have FPU).
The patch you probaly refer to is anti-aliasing which is a separate
concept and the patch in question will be merged after 1.99 release.
> ----- Original Message ----
> From: crocket <crockabiscuit@yahoo.com>
> To: grub-devel@gnu.org
> Sent: Wed, January 12, 2011 11:49:59 PM
> Subject: Is grub2 capable of displaying truetype fonts?
>
> I wonder if it is possible now.
>
>
>
>      =20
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



--------------enigBDEA9751F05B7CC44AD0D90F
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk03CdEACgkQNak7dOguQgmnYgD/bJcEB1rnUv63nMP5Sh7/EkUT
QYjtD31jsy8Y6vjhPN0A/R7e4FpPiuPTSpVjkuCk9AK+6hduBjRIyCSmAmHx68dN
=DpdM
-----END PGP SIGNATURE-----

--------------enigBDEA9751F05B7CC44AD0D90F--

