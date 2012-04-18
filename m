Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SKRRh-0007If-BD
	for mharc-grub-devel@gnu.org; Wed, 18 Apr 2012 05:45:05 -0400
Received: from eggs.gnu.org ([208.118.235.92]:45424)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SKRRZ-00070v-VR
	for grub-devel@gnu.org; Wed, 18 Apr 2012 05:45:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SKRRX-0005P5-4Y
	for grub-devel@gnu.org; Wed, 18 Apr 2012 05:44:57 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:56101)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SKRRW-0005Fs-SB
	for grub-devel@gnu.org; Wed, 18 Apr 2012 05:44:55 -0400
Received: by mail-ey0-f169.google.com with SMTP id l1so1915921eaa.0
	for <grub-devel@gnu.org>; Wed, 18 Apr 2012 02:44:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=qHvdlF3c0r+suZBcPGnffm35Xb/nBdXJZ8+syHDDrgw=;
	b=oq8orEteAcgW5fkl4baGbBf3UIAfN9/a0EWFpDyY5pmZ4lDK2GE04boJvDxiCpctYW
	Bb0CFDPh/d97dpHW6I0oDbJnuQpC/fPeEHixH+RSa8Zv6F0DNVTmhNaNvoo8NNrswB7b
	YfdS5LODO8OZQgHf8wAN90JKSjr9RwQki15DmkRZqAbpcQS8jICfRH0YspQmvyHE/y1i
	4YF7zDz3sjSKVRTH4/qUAKyegiO5HiP/17/FRk2Mtpjck9mAPzEhJN9JFKZ5F3utWwti
	8pyDdsE8t7kqsq3IwltmWiodonloq/0QdRrBum94tN6sRUQNVhXkJ7vcBt+1Qec7W07a
	ABOQ==
Received: by 10.14.50.74 with SMTP id y50mr197238eeb.107.1334742293932;
	Wed, 18 Apr 2012 02:44:53 -0700 (PDT)
Received: from fedora.x201.phnet (vpn-global-225-dhcp.ethz.ch.
	[129.132.211.225])
	by mx.google.com with ESMTPS id q45sm115420108eem.7.2012.04.18.02.44.52
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 18 Apr 2012 02:44:53 -0700 (PDT)
Message-ID: <4F8E8A2B.8070308@gmail.com>
Date: Wed, 18 Apr 2012 11:32:27 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:11.0) Gecko/20120329 Thunderbird/11.0.1
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Make the unifont FONT_SOURCE configurable as
	--with-unifont=FILE
References: <4F7F29EE.8080808@kiilerich.com> <4F8E8918.9080405@gmail.com>
In-Reply-To: <4F8E8918.9080405@gmail.com>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig16821C24B367D6E2E44A41FD"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.215.169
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
X-List-Received-Date: Wed, 18 Apr 2012 09:45:04 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig16821C24B367D6E2E44A41FD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 18.04.2012 11:27, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 06.04.2012 19:37, Mads Kiilerich wrote:
>> Fonts might be located in different locations,
> If so, please supply the relevant locations. It's usually a bad idea to=

> make user to think about where a file X is located on his system.
>> and the default fonts (Unifont and DejaVu Sans)
>> are not available on all systems or other fonts might be preferred.
>>
> There are reasons why exactly these fonts are chosen and their use in
> GRUB differs.
> Unifont is chosen for comprehensive BMP coverage,
And also it's a monospace font used for terminal, you can't replace it
with a proportional font.
>  while DejaVu Sans was
> chosen as a part of starfield theme design.
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig16821C24B367D6E2E44A41FD
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+OiisACgkQNak7dOguQgmLTwEAkIEAPmapdz3VtXcfFGoQxKkP
GVYcdFm1Pl6Scsgx2ZwA/3M4s48+BKTCLCjCKb5fj6qGUKiCQHk2/qRhKPPTtzZg
=hxUv
-----END PGP SIGNATURE-----

--------------enig16821C24B367D6E2E44A41FD--

