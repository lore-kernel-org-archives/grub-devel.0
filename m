Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SKRRZ-00070m-Ly
	for mharc-grub-devel@gnu.org; Wed, 18 Apr 2012 05:44:57 -0400
Received: from eggs.gnu.org ([208.118.235.92]:45404)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SKRRW-00070f-EZ
	for grub-devel@gnu.org; Wed, 18 Apr 2012 05:44:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SKRRU-0005Kx-Mh
	for grub-devel@gnu.org; Wed, 18 Apr 2012 05:44:53 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:56101)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SKRRU-0005Fs-64
	for grub-devel@gnu.org; Wed, 18 Apr 2012 05:44:52 -0400
Received: by mail-ey0-f169.google.com with SMTP id l1so1915921eaa.0
	for <grub-devel@gnu.org>; Wed, 18 Apr 2012 02:44:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=DVDgzPSvsJn5Y81FzKzQ6QpUVTSKo5FKx0uxeIZEkYQ=;
	b=U7HjfEoDwZSBs0mUVLdozFqFkK4O8KVUXt9LCk+8CwE+ZOQgL7aCxrmDWXuH0Hm0yU
	A233KDM0tj5bOq1Y69C5sX2GtDFBJ6OrBsYvij0dJP0wA6lSHLHVXUV8bAOj0V+AwM+P
	ckJ7VkD+p4TkISeK3G13YmONC4XC6tRErragOyLa+i4/X7j8dAKyhiDFsydbH52bdu6y
	jxRZGXpe9SQNygJmBaODbA5zfN5aQxBPoRKO06gZXA5BHLG1KToEftPpu7MU+dOOAsCI
	CoyBWp32qVnV6xZy5+4PzYhgx0H9KQ1CgqJ8eqj+LYuETJyaxuyfsASw5NxFspdXeyQ1
	b0Aw==
Received: by 10.14.94.133 with SMTP id n5mr214942eef.21.1334742291260;
	Wed, 18 Apr 2012 02:44:51 -0700 (PDT)
Received: from fedora.x201.phnet (vpn-global-225-dhcp.ethz.ch.
	[129.132.211.225])
	by mx.google.com with ESMTPS id r44sm115443446eef.2.2012.04.18.02.44.49
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 18 Apr 2012 02:44:49 -0700 (PDT)
Message-ID: <4F8E8918.9080405@gmail.com>
Date: Wed, 18 Apr 2012 11:27:52 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:11.0) Gecko/20120329 Thunderbird/11.0.1
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Make the unifont FONT_SOURCE configurable as
	--with-unifont=FILE
References: <4F7F29EE.8080808@kiilerich.com>
In-Reply-To: <4F7F29EE.8080808@kiilerich.com>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig426E365BB3FEC1F3E4679C9C"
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
X-List-Received-Date: Wed, 18 Apr 2012 09:44:56 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig426E365BB3FEC1F3E4679C9C
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06.04.2012 19:37, Mads Kiilerich wrote:
> Fonts might be located in different locations,
If so, please supply the relevant locations. It's usually a bad idea to
make user to think about where a file X is located on his system.
> and the default fonts (Unifont and DejaVu Sans)
> are not available on all systems or other fonts might be preferred.
>
There are reasons why exactly these fonts are chosen and their use in
GRUB differs.
Unifont is chosen for comprehensive BMP coverage, while DejaVu Sans was
chosen as a part of starfield theme design.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig426E365BB3FEC1F3E4679C9C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+OiRgACgkQNak7dOguQglZmAEAmnNDVazYGRKRx/lpvC5dCDje
E9prKeIOerJHTbpBcAsA/jLaHLDK4Af+bBm5OEk7o9gigw50ZdjpGSssb+i39Gk8
=ZIWA
-----END PGP SIGNATURE-----

--------------enig426E365BB3FEC1F3E4679C9C--

