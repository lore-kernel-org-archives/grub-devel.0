Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q8Eck-0008KI-Ut
	for mharc-grub-devel@gnu.org; Fri, 08 Apr 2011 12:33:31 -0400
Received: from [140.186.70.92] (port=53988 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q8Ecg-0008Ig-R0
	for grub-devel@gnu.org; Fri, 08 Apr 2011 12:33:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q8Ecf-0003Mw-Jg
	for grub-devel@gnu.org; Fri, 08 Apr 2011 12:33:26 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:57759)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q8Ecf-0003Ml-Ey
	for grub-devel@gnu.org; Fri, 08 Apr 2011 12:33:25 -0400
Received: by bwz17 with SMTP id 17so3474668bwz.0
	for <grub-devel@gnu.org>; Fri, 08 Apr 2011 09:33:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=reg1TvABDQaQ1h+poOtDFvmpCQiPqqsnwy40ViODC7c=;
	b=UPa8ncl6N96bn3wbZVoh11AGmHyWmQHbRCrNVLnN+nNvzCuYuOq/xju5ZepoAcOoC6
	NmWfs8bAx+twt9BRPCLMiUAqvizQnYGeklqMtmlo5BV+Gj6WG4YmBJDToGXnfXQ73/Pn
	UwVp2WA7Z63J+Oe3orCOKVVOUE9TkOT41OXNw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=C1wZO+VOcXV8E0P50zSWSST6XjPU9pPQcOlrfYxl0NiAUPZ1TcvdOwdzxEJvupLUCL
	v2Efbv1VTyyuruAcPjEenDp5J302qV/F/IEy7FpQ+EJIXIHBk3mkS6IIr8GxCH+M0ntg
	jxt3nBGFpcQ7zXOEj6t2FzlmPoVv1HCz8Pw/Y=
Received: by 10.204.136.210 with SMTP id s18mr2105233bkt.56.1302280404448;
	Fri, 08 Apr 2011 09:33:24 -0700 (PDT)
Received: from debian.x201.phnet (gprs35.swisscom-mobile.ch [193.247.250.35])
	by mx.google.com with ESMTPS id 16sm1731340bkm.18.2011.04.08.09.33.22
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 08 Apr 2011 09:33:22 -0700 (PDT)
Message-ID: <4D9F38C9.3090203@gmail.com>
Date: Fri, 08 Apr 2011 18:33:13 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <775884.3554.qm@web120005.mail.ne1.yahoo.com>
In-Reply-To: <775884.3554.qm@web120005.mail.ne1.yahoo.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig508B61D76284257A0DC30A89"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
Subject: Re: Grub2 EFI: Image loading from USB takes too long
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
X-List-Received-Date: Fri, 08 Apr 2011 16:33:27 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig508B61D76284257A0DC30A89
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06.04.2011 18:12, Aravind Srinivasan wrote:
>
> Dint see any further response on this.
Well I'm mostly puzzled as to why RedHat's grub-legacy is faster. Which
FS is it?
>  So can I assume the block-io patch=20
> provided will become part of some official release ? If so, which one ?=

It will be committed after 1.99 is released. So it will be in 2.00
>  Do I=20
> need to log a bug for this ?
No need.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig508B61D76284257A0DC30A89
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2fOMkACgkQNak7dOguQgkKRgD/UXk4Wy09jIzR8LhA/rvhuzln
1PlngKGBnImESLFnMjIA/2rJaP2Gx6aEBJ/6cE4DtgZrAtFtWZjYwjpqn1uASumy
=KTMK
-----END PGP SIGNATURE-----

--------------enig508B61D76284257A0DC30A89--

