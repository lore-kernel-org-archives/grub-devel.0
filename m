Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RA3c1-0002tE-La
	for mharc-grub-devel@gnu.org; Sat, 01 Oct 2011 13:44:33 -0400
Received: from eggs.gnu.org ([140.186.70.92]:58861)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RA3bz-0002t5-DC
	for grub-devel@gnu.org; Sat, 01 Oct 2011 13:44:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RA3by-0003mH-5C
	for grub-devel@gnu.org; Sat, 01 Oct 2011 13:44:31 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:39364)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RA3by-0003m7-0e
	for grub-devel@gnu.org; Sat, 01 Oct 2011 13:44:30 -0400
Received: by eye13 with SMTP id 13so2165032eye.0
	for <grub-devel@gnu.org>; Sat, 01 Oct 2011 10:44:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=5BLXeWIbwlYy4EYqrtTVkFs2DjiS+JIpRRLudRkA5zc=;
	b=NqrZLtjdf2QMgJLflXIEI1hi7IMJWxYQ7hBIxgPMo8GtaYJObkD3ua50duRveoN07t
	hV4mgMgfFHEVTJ7JysRoWiaFjPSARs2aVk77CN4oH/f01wnCbDE4O4RrxDzAqcxnv315
	rLhdU6TukWBoGmAsf193UyurdSap/8jC1FC2Y=
Received: by 10.223.30.27 with SMTP id s27mr13528037fac.129.1317491069017;
	Sat, 01 Oct 2011 10:44:29 -0700 (PDT)
Received: from debian.x201.phnet (gprs23.swisscom-mobile.ch. [193.247.250.23])
	by mx.google.com with ESMTPS id
	h16sm12499623fab.19.2011.10.01.10.44.26
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 01 Oct 2011 10:44:27 -0700 (PDT)
Message-ID: <4E875178.8090107@gmail.com>
Date: Sat, 01 Oct 2011 19:44:24 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.21) Gecko/20110831 Iceowl/1.0b2 Icedove/3.1.13
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Fwd: Re: Vendor-power_002don-keys
References: <4E836B33.2010702@gmail.com> <4E839120.1030901@gmail.com>
In-Reply-To: <4E839120.1030901@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigBFFC8961B6B72555C8BEDDBF"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Sat, 01 Oct 2011 17:44:32 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigBFFC8961B6B72555C8BEDDBF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 28.09.2011 23:26, fekir1.618 wrote:
>
>
> -------- Messaggio originale --------
> Oggetto: 	Re: Vendor-power_002don-keys
> Data: 	Wed, 28 Sep 2011 13:45:07 -0500
> Mittente: 	Bruce Dubbs <bruce.dubbs@gmail.com>
> A: 	fekir1.618 <fekir1.618@gmail.com>
>
>
>
> It would be better to post to the grub-devel@gnu.org mailing list.
>
>   -- Bruce
>
>
> fekir1.618 wrote:
> > Hi,
> > as described here
> > https://www.gnu.org/software/grub/manual/grub.html#Vendor-power_002do=
n-keys
> >=20
> > I wanted to contribute discovering the address for using the=20
> > GRUB_DEFAULT_BUTTON, so I've done what was writed on the manual page,=
=20
> > but I was not able to find any difference between the two files I att=
ached.
> >=20
The both files are same. Either you forgot to use different button when
doing dumps, some bootmanager has cleared the bit or your BIOS uses some
mechanism different from CMOS to indicate this difference.
> > I'm using an asus eeepc 1215n (hope this helps).
> >=20
> > Excuse me if I'm writing to the wrong person, I did not know where to=
=20
> > ask, but saw that you where the maintainer of the webpage...
> >=20
> > sincerely yours
> >=20
> > Kikkas
> >=20
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigBFFC8961B6B72555C8BEDDBF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk6HUXgACgkQNak7dOguQgkIiQD/eb0c4rnWjW3ecvT4baRNWkC0
U7wJX57LzLquUaBmmh8A/iAEQDW5uFtOqGpwq2oqtIszzS99ioIM5iSRc9RrTj8s
=n8vs
-----END PGP SIGNATURE-----

--------------enigBFFC8961B6B72555C8BEDDBF--

