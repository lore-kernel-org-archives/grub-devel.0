Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SKcTd-00032f-62
	for mharc-grub-devel@gnu.org; Wed, 18 Apr 2012 17:31:49 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33473)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SKcTY-00031C-9s
	for grub-devel@gnu.org; Wed, 18 Apr 2012 17:31:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SKcTU-00033W-0a
	for grub-devel@gnu.org; Wed, 18 Apr 2012 17:31:43 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:39543)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SKcTT-00033J-OH
	for grub-devel@gnu.org; Wed, 18 Apr 2012 17:31:39 -0400
Received: by werj55 with SMTP id j55so6465384wer.0
	for <grub-devel@gnu.org>; Wed, 18 Apr 2012 14:31:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=SJFzhC1FhZI7uJAJCztmhfYjrzejoYeAb/sgITvX8eg=;
	b=Pioiz+pWoaj/rZQNRq1jARYhDbeHdewKHd5u6NYlNIg5uDnLnw1S+RHwHaTW9U4Y4G
	DO7EFsp/hnm+KZsKxXnPeeTaO8/LLYauA7EG+TYmM4hYCN8TNY41Vzers0lx+DuRLb89
	aF6Uhdhf3b1Xo6vZTZ0pexjZxO9HMSKN9q/zEhOHzlWN8QxS3fJPnRJJ5FtKZIawlIB2
	rRUQ4FUubp7X6oIrB5hzQgCIY+kbRlvJB6q9tYUTaPENmeTPfv4yOwMhW8N1TA0BKrO3
	hadfFBlvU2fZ4y9iG7zLq0jknHvRfwP854U9XatjfFNRWqJAHlObDcC7nvodA++nFNWU
	l0Wg==
Received: by 10.216.132.18 with SMTP id n18mr2349555wei.81.1334784697863;
	Wed, 18 Apr 2012 14:31:37 -0700 (PDT)
Received: from debian.x201.phnet (79-233.197-178.cust.bluewin.ch.
	[178.197.233.79]) by mx.google.com with ESMTPS id
	ev10sm37389977wid.10.2012.04.18.14.31.35
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 18 Apr 2012 14:31:36 -0700 (PDT)
Message-ID: <4F8F32B5.2090902@gmail.com>
Date: Wed, 18 Apr 2012 23:31:33 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH v2] Files left by the rpm package manager should be
	considered garbage
References: <4F7E3D81.6030605@kiilerich.com>
In-Reply-To: <4F7E3D81.6030605@kiilerich.com>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF943676CD87D018AA3C9EF59"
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
X-List-Received-Date: Wed, 18 Apr 2012 21:31:48 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF943676CD87D018AA3C9EF59
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06.04.2012 02:49, Mads Kiilerich wrote:
> 2012-04-06  Mads Kiilerich <mads@kiilerich.com>
>
>          * grub-mkconfig_lib.in: ignore *.rpmnew and *.rpmsave .
>
Comitted, thanks.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF943676CD87D018AA3C9EF59
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+PMrUACgkQNak7dOguQglsFAD/UWxlRJ1bejJQKqoq121KxFd7
In/A+3Q0PXW2CUPxaiABALXzc37q3Qox9CnPjDya4q0Wrp7CzZPowoF+/fQylxI8
=3ysr
-----END PGP SIGNATURE-----

--------------enigF943676CD87D018AA3C9EF59--

