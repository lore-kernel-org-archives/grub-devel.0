Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SnQvp-0003IJ-Kr
	for mharc-grub-devel@gnu.org; Sat, 07 Jul 2012 05:04:01 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56985)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SnQvm-0003H9-Bp
	for grub-devel@gnu.org; Sat, 07 Jul 2012 05:03:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SnQvk-0002Ku-8d
	for grub-devel@gnu.org; Sat, 07 Jul 2012 05:03:57 -0400
Received: from mail-wi0-f177.google.com ([209.85.212.177]:52407)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SnQvj-0002JO-VL
	for grub-devel@gnu.org; Sat, 07 Jul 2012 05:03:56 -0400
Received: by wibhm11 with SMTP id hm11so1055648wib.12
	for <grub-devel@gnu.org>; Sat, 07 Jul 2012 02:03:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=SdWdrjGNwZ7h9ilAMij5vhri3od09pr9bwwFKywY8Kc=;
	b=sl0OfN7V4ZtWEMVSYsdXC2YfLA2TcKUKfmIbjWJ8eLnv45yO5ddKF2SxHJ1cyMhwVc
	6uYV7flN5kSe5tby27ScnpuvWjzbUJd2xhxK5y0MM8zXniiUabIh4/2oezON6Lr8ihET
	d5IW1mqj3TiT2qdAng5E0s0LKcZmoPGeJZmwQW0QUOP2xhQ0E3YJ3uQabFrw/GP/jrzT
	XT6S2YMVy4UaxzBk7ZvEChWcTycVqKMZmHs6NTR7IyUwNKxIxxminldg1D5Did3jlwZx
	hkKR5RbTy7VClFU8KJycEX94ia5VfkgQI7fltV8KC3/HiM2Wtx5XcqXP25nmjvq4fbyc
	om2g==
Received: by 10.216.134.20 with SMTP id r20mr4523441wei.61.1341651833470;
	Sat, 07 Jul 2012 02:03:53 -0700 (PDT)
Received: from debian.x201.phnet (27-233.197-178.cust.bluewin.ch.
	[178.197.233.27])
	by mx.google.com with ESMTPS id o2sm12538987wiz.11.2012.07.07.02.03.52
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 07 Jul 2012 02:03:53 -0700 (PDT)
Message-ID: <4FF7FB76.6060708@gmail.com>
Date: Sat, 07 Jul 2012 11:03:50 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.5) Gecko/20120624 Icedove/10.0.5
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Fix for grub-2.0 build on systems with eglibc-2.16
References: <20120704153225.GC15100@jama.jama.net>
In-Reply-To: <20120704153225.GC15100@jama.jama.net>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig599312008B99ABE140DF6B7A"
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
X-List-Received-Date: Sat, 07 Jul 2012 09:03:59 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig599312008B99ABE140DF6B7A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 04.07.2012 17:32, Martin Jansa wrote:

> Hi, this fixes grub-2.0 build for me on gentoo with eglibc-2.16
> installed.

This is gnulib change. Please post it to gnlulib list and it will be
pulled in on next gnulib update.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig599312008B99ABE140DF6B7A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk/3+3cACgkQNak7dOguQgn9yAD/SKoRTe1D1M80NcuoVGX5MLW2
0VAWZv9hLKwZTpRxhlkBAIVrkGTIVHR+JD5B/Aq/GjjqCW86RrishJ0L6c7C5+4U
=VnRr
-----END PGP SIGNATURE-----

--------------enig599312008B99ABE140DF6B7A--

