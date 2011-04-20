Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QCYYl-0006d3-U7
	for mharc-grub-devel@gnu.org; Wed, 20 Apr 2011 10:39:15 -0400
Received: from eggs.gnu.org ([140.186.70.92]:34549)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QCYYg-0006Y0-AX
	for grub-devel@gnu.org; Wed, 20 Apr 2011 10:39:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QCYYf-0001Rl-Fm
	for grub-devel@gnu.org; Wed, 20 Apr 2011 10:39:10 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:54081)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>)
	id 1QCYYd-0001RJ-DG; Wed, 20 Apr 2011 10:39:07 -0400
Received: by wwb39 with SMTP id 39so791059wwb.30
	for <multiple recipients>; Wed, 20 Apr 2011 07:39:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=2rnAa5k56FF6i2pcHvt0yeKO1xzw7oyq2+wvJNE5n5U=;
	b=hLVUvFGlpx+SGHCNYWVS+GkC4DQiWKaQfDi3lFtDldrJ55rDjY67u2VwxJo/qVRsov
	Dlqnxu/Wgn3cAhdeKgx2V5KNNaqeeyAOWUBod22g518F3L/W/tXpYI57M8FRNIcS+a8V
	neAsKT7ukFCMUHBRYorGLvqIaAtvG1Es++XxE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=XMLoHKxlOV0HELeREBvY+zrMxuxNQcErLh85UNhScgZVka7aDI2ASAmLJk0puRByfS
	HURIzQrYlBWEK+QA7Q8uMdjz8zYUkwrHOmeF8pVSdLithY4uCRAoLIHH6ILkIj7HbeiP
	IViQ955jN0O+yfptnQnqeUa5sVWC/4WVq1pqI=
Received: by 10.216.120.201 with SMTP id p51mr7678257weh.44.1303310346249;
	Wed, 20 Apr 2011 07:39:06 -0700 (PDT)
Received: from debian.x201.phnet (gprs21.swisscom-mobile.ch [193.247.250.21])
	by mx.google.com with ESMTPS id f52sm497644wes.11.2011.04.20.07.39.03
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 20 Apr 2011 07:39:05 -0700 (PDT)
Message-ID: <4DAEF003.2040408@gmail.com>
Date: Wed, 20 Apr 2011 16:38:59 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: Jim Meyering <jim@meyering.net>
Subject: Re: [gnu-prog-discuss] GRUB 1.99~rc2 released
References: <4DAE8F8B.40801@gmail.com> <87aaflxlb6.fsf@rho.meyering.net>
In-Reply-To: <87aaflxlb6.fsf@rho.meyering.net>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig055BD876A62683D361C04AB7"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
Cc: bug-grub@gnu.org, The development of GRUB 2 <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 20 Apr 2011 14:39:15 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig055BD876A62683D361C04AB7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 20.04.2011 12:35, Jim Meyering wrote:
> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> > A source tarball for the new release can be found at:
>> >
>> >   http://alpha.gnu.org/gnu/grub/grub-1.99~rc2.tar.gz
> Hi Vladimir,
>
> Congratulations.
Thanks.
> In case you feel like also distributing xz-compressed files,
> I've included a simple patch below.  Using xz -8e on your
> release tarball compresses it to nearly half the size of the
> gzip-compressed tarball:
>
>     $ du -sh gru*?z                                                    =
          :
>     4.2M    grub-1.99~rc2.tar.gz
>     2.3M    grub-1.99~rc2.tar.xz
>
xz uploaded. I didn't use the dist target for creating tarball, I just
do it manually.
I'll come back to the patch on a latter time. Thanks for contributing.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig055BD876A62683D361C04AB7
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2u8AMACgkQNak7dOguQgleSwD/TvVViV2TZHUgH8GRPOBqTD6j
HTwtEm+XYlgcQ4Tedr4A/i+ludRV7jHHEIRx9Yc9zhbkE5P9j17yfdgBUsQbtQmt
=dEU0
-----END PGP SIGNATURE-----

--------------enig055BD876A62683D361C04AB7--

