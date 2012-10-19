Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TPI2O-0003xN-JC
	for mharc-grub-devel@gnu.org; Fri, 19 Oct 2012 15:15:16 -0400
Received: from eggs.gnu.org ([208.118.235.92]:34642)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TPI2M-0003wb-Hh
	for grub-devel@gnu.org; Fri, 19 Oct 2012 15:15:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TPI2L-0003U9-F3
	for grub-devel@gnu.org; Fri, 19 Oct 2012 15:15:14 -0400
Received: from mail-wi0-f177.google.com ([209.85.212.177]:40751)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TPI2L-0003TX-7f
	for grub-devel@gnu.org; Fri, 19 Oct 2012 15:15:13 -0400
Received: by mail-wi0-f177.google.com with SMTP id hj13so459095wib.12
	for <grub-devel@gnu.org>; Fri, 19 Oct 2012 12:15:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=htbJ5XJdXl+ha6Tvg0WFeSHEgilF9kOff4w9itlaG/E=;
	b=hBJaoHRM2LWtZAPYAvkmv4pgfG6SKnwo4qkZeJQU+NohxgUDXMIc7NC1uwbsQNS5sy
	4Jmx6hVY1rBwplQoFl0f7Nu2vLWwQQwOsY7Gx/4Jg6R/VLmojxrINiz/8X9p5pOQEQu6
	Yw8cIIFYj9G055I4jqbByHmNcTspSKf8AXe+aHNbFXumhklPHVXMgG9+aovaR2aN6HGs
	6V/58K22x44c7P9S9/speEofikwRy0oQMRUP7YoVmfs13bD2K3Q1nIWiXxGd8bXqMb7c
	Z6SmHJiiJyAuWouYFr0Oy2ljKRzO9P8Xho457ab5m+zSNuSZccoxljVcPvG6S4srNPYg
	6IUA==
Received: by 10.216.207.93 with SMTP id m71mr1183200weo.201.1350674112160;
	Fri, 19 Oct 2012 12:15:12 -0700 (PDT)
Received: from debian.x201.phnet (18-108.78-83.cust.bluewin.ch. [83.78.108.18])
	by mx.google.com with ESMTPS id hv8sm2568948wib.0.2012.10.19.12.15.11
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 19 Oct 2012 12:15:11 -0700 (PDT)
Message-ID: <5081A6BD.3090700@gmail.com>
Date: Fri, 19 Oct 2012 21:15:09 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.7) Gecko/20120922 Icedove/10.0.7
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB port for ARMv7-A U-Boot
References: <5081a0af.21b4340a.1059.ffffb383SMTPIN_ADDED@mx.google.com>
	<CAH+uV=y5JtnopfyW4rPRPyNEK1Pu+Q4ohHtnmC5Kefr9tV7EKw@mail.gmail.com>
In-Reply-To: <CAH+uV=y5JtnopfyW4rPRPyNEK1Pu+Q4ohHtnmC5Kefr9tV7EKw@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig82BCF5510305F730AD1B7921"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.177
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
X-List-Received-Date: Fri, 19 Oct 2012 19:15:15 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig82BCF5510305F730AD1B7921
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 19.10.2012 21:08, Adam Hunston wrote:

> Sounds like you have accomplished what I set out to do, well done. In
> regards to Third Party software, I believe you can publish what you hav=
e
> used, as long as you give credit to the original software, although
> sometimes I am lost in the bureaucracy...

This is wrong. Copyright isn't academic research. You have to respect
various licenses. In this case it seems that it can be easily done but
sometimes it's not so.
Also your original question made no sense since there are a lot of
different incompatible ARM platforms.
--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig82BCF5510305F730AD1B7921
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlCBpr0ACgkQNak7dOguQgmgGwD/as2djl/vpAoEMbfU+feZ2X/o
UqBRso+bw0emwFHOVP0BAK8DhnsqE9QxHlW2AZuxb+xsr668stE4fW9mPZ3I6Zro
=N6QV
-----END PGP SIGNATURE-----

--------------enig82BCF5510305F730AD1B7921--

