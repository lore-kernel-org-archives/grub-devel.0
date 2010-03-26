Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NvBKK-000310-6k
	for mharc-grub-devel@gnu.org; Fri, 26 Mar 2010 11:20:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NvBKI-00030p-Ou
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:19:58 -0400
Received: from [140.186.70.92] (port=40915 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NvBKH-00030R-0S
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:19:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NvBKG-0008Cr-2M
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:19:56 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:56133)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NvBKF-0008Ck-Ox
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:19:56 -0400
Received: by bwz19 with SMTP id 19so285624bwz.26
	for <grub-devel@gnu.org>; Fri, 26 Mar 2010 08:19:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=79/ZM9lmqzVBDFZLSHkdCo+qsr7y/Nx/sTlc5mtKvhs=;
	b=EEsBSaGgGrjG7Y+FBuIKrTlwPd1LUZe3YcQ3yLUTJjgrp3sXe9wxKRFz0EeoGkggFW
	QKcYHJrFwG19KvZmAgiAe5NMso0j+jPuO/qOADu1xNMXo2CFbgbwTkHfH4NUhHMSQRx8
	Z7+cdwEodEukj/S70jwH9VbRPePoBE9VAKHzw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=F2GYj2aixNM5LCI9ZPGxxccEPWp4on1AQlqA+EZTUF7n7L0yzZ7oTdxiIbD3VCHzNU
	OCaeOHy3ceNFeb4tVTXFAmyr/HJcObuFsmLdHyGJIT5JWg0Vzbkbr768DGz9pd7AbuGX
	PW7xBJLKRByWTUqf/LbRPT89iCKaLX+IV2Zrc=
Received: by 10.204.144.156 with SMTP id z28mr1255695bku.188.1269616794418;
	Fri, 26 Mar 2010 08:19:54 -0700 (PDT)
Received: from debian.bg45.phnet (gprs29.swisscom-mobile.ch [193.247.250.29])
	by mx.google.com with ESMTPS id 16sm582919bwz.1.2010.03.26.08.19.51
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 26 Mar 2010 08:19:53 -0700 (PDT)
Message-ID: <4BACD094.1080604@gmail.com>
Date: Fri, 26 Mar 2010 16:19:48 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <d019d53c1003220518o740bb2fbh73999257c71ac55d@mail.gmail.com>
In-Reply-To: <d019d53c1003220518o740bb2fbh73999257c71ac55d@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7F18CC7D0534610883359757"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [BUG][PATCH] Bug fix and a test case for the last
 semicolon	behavior in grub-script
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
X-List-Received-Date: Fri, 26 Mar 2010 15:19:59 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7F18CC7D0534610883359757
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

BVK Chaitanya wrote:
> Hi,
>
>
> GRUB script has a bug in identifying semicolon character at the end of
> a command line; it raises an unnecessary syntax error.  Attached patch
> has a fix and a test case for that bug.
>
> It is pushed into branches/semicolon-test branch.
>
>  =20
Please commit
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



--------------enig7F18CC7D0534610883359757
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkus0JUACgkQNak7dOguQglvVwD/UO6hjK7+eeg+ZiJFN3gc3km1
QRq5pyd2ucCioj0zLOQA/01FheyxcgQHEYrBKZT1b6aE8HSMNS9uy/pdakcICjEk
=xB3B
-----END PGP SIGNATURE-----

--------------enig7F18CC7D0534610883359757--


