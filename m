Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QrUYb-00084d-Iu
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2011 08:40:17 -0400
Received: from eggs.gnu.org ([140.186.70.92]:49713)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QrUYV-00083L-8K
	for grub-devel@gnu.org; Thu, 11 Aug 2011 08:40:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QrUYR-0000tU-6Q
	for grub-devel@gnu.org; Thu, 11 Aug 2011 08:40:11 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:56493)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QrUYQ-0000s5-Tc
	for grub-devel@gnu.org; Thu, 11 Aug 2011 08:40:07 -0400
Received: by wwf10 with SMTP id 10so1685507wwf.30
	for <grub-devel@gnu.org>; Thu, 11 Aug 2011 05:40:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=CYzKEYKv5jdlT24C+ws9pMXkkLKthEv/6OjQhwncUW0=;
	b=jIAm/O0rGZw7BDfYCoQlyPex6c6UJ08bGzIQVwZRQsgXj436JYQKgKJk8JdVthk5n3
	GEw7Ih8YyF/I/G2fK5CzS6XCEArzljWimh6lm9etfEX5KOevNmSYtnBzVIO4MdnGzo29
	bt2YjF4st6yMyKRNCZE7t3XSD7p84fVt6r7OM=
Received: by 10.216.61.145 with SMTP id w17mr1798790wec.59.1313066405471;
	Thu, 11 Aug 2011 05:40:05 -0700 (PDT)
Received: from debian.x201.phnet (gprs17.swisscom-mobile.ch [193.247.250.17])
	by mx.google.com with ESMTPS id ew4sm1529061wbb.8.2011.08.11.05.40.02
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 11 Aug 2011 05:40:03 -0700 (PDT)
Message-ID: <4E43CD99.60607@gmail.com>
Date: Thu, 11 Aug 2011 14:39:53 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.18) Gecko/20110626 Iceowl/1.0b2 Icedove/3.1.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: error from make on luks branch
References: <Pine.LNX.4.64.1108101541140.11998@shell.eskimo.com>
In-Reply-To: <Pine.LNX.4.64.1108101541140.11998@shell.eskimo.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF58CC85B0C4D9C110A71CD3A"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Thu, 11 Aug 2011 12:40:15 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF58CC85B0C4D9C110A71CD3A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 11.08.2011 01:01, Charles A. Hewson wrote:
> Hi all,
> Today I did bzr checkout, configure & make. GRUB_CRYPTODISK_ENABLE=3Dy
> was set and exported. Did I miss some dependency? Will this work on
> 32-bit machine? I am new to bzr. Is something required besides
> checkout? What additional information can I provide? Charles
Luks branch isn't used anymore. What was in it is already merged into
mainline
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF58CC85B0C4D9C110A71CD3A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk5DzaAACgkQNak7dOguQgk8AAD/W6KnkDyUq2YAmwPqkeTvGVp1
Z/G2Nq9sjciBDUpOVRcA+gP+3P2MrVxy5MICjtWPY4V+lNcdRSvJVgXwNXngpODE
=0rmo
-----END PGP SIGNATURE-----

--------------enigF58CC85B0C4D9C110A71CD3A--

