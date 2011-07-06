Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QeVK0-0000Yf-Qz
	for mharc-grub-devel@gnu.org; Wed, 06 Jul 2011 12:51:32 -0400
Received: from eggs.gnu.org ([140.186.70.92]:48370)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QeVJx-0000Xo-Ji
	for grub-devel@gnu.org; Wed, 06 Jul 2011 12:51:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QeVJw-0002gg-2n
	for grub-devel@gnu.org; Wed, 06 Jul 2011 12:51:29 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:53411)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QeVJv-0002gX-JM
	for grub-devel@gnu.org; Wed, 06 Jul 2011 12:51:27 -0400
Received: by wwf22 with SMTP id 22so104259wwf.30
	for <grub-devel@gnu.org>; Wed, 06 Jul 2011 09:51:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=tcGFEguY8GhImlJLbEFpRKdvZIZT+R6LS/agIR1QZDc=;
	b=eXNXRb0Egs3oiIcKjObHaRPomvN5RgPZcTWyVXGHET7guudDhWNq4JYSFlcjAmdqyF
	HHc0ilSMxUxBW60h6SSggdCwL1KWFUv4r/uikpx/fxyam8BbXpLErp+MwpU6wSdKZLL6
	kxVPm2w1w3JPfjo6dCqVIzze27Km+/P0Rx7JI=
Received: by 10.227.196.209 with SMTP id eh17mr7751375wbb.92.1309971086321;
	Wed, 06 Jul 2011 09:51:26 -0700 (PDT)
Received: from debian.x201.phnet (102.73.202.62.cust.bluewin.ch
	[62.202.73.102])
	by mx.google.com with ESMTPS id gd1sm1550005wbb.61.2011.07.06.09.51.24
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 06 Jul 2011 09:51:25 -0700 (PDT)
Message-ID: <4E149288.20108@gmail.com>
Date: Wed, 06 Jul 2011 18:51:20 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.18) Gecko/20110626 Iceowl/1.0b2 Icedove/3.1.11
MIME-Version: 1.0
To: David Miller <davem@davemloft.net>
Subject: Re: Determining boot server and own IP on sparc64-ieee1275
References: <4E145160.2040203@gmail.com>
	<20110706.053517.574923587170357917.davem@davemloft.net>
In-Reply-To: <20110706.053517.574923587170357917.davem@davemloft.net>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigFA2B122A4B0E84520EA076C7"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Wed, 06 Jul 2011 16:51:31 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigFA2B122A4B0E84520EA076C7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06.07.2011 14:35, David Miller wrote:
> From: Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>
> Date: Wed, 06 Jul 2011 14:13:20 +0200
>
>> 1) Is there any way to retrieve client and server IP on sparc64 used b=
y
>> IEEE1275 or do we have to redo RARP ourselves?
> "/chosen/{client,server,gateway}-ip"
>
Unfortunately my Netra X1 creates no such entries. I suppose that my
machine is too old to have those.
>> According to a web search newer sparc machines use BOOTP or DHCP inste=
ad
>> of or as an alternative to RARP.
> I am not familiar with anything in sparc openboots that supports full
> blown DHCP, sorry.
Ok, NP.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigFA2B122A4B0E84520EA076C7
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4UkogACgkQNak7dOguQgmaGQEAiMZBgUn/H8R4XqNZ7PjmBqRL
q90o4EUjx6GBettqJVYA/1oDamlknjZ3XMGLfyzvSp2jpq9Ld6QIvZCzj51KpOyr
=dlmu
-----END PGP SIGNATURE-----

--------------enigFA2B122A4B0E84520EA076C7--

