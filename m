Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pau0P-00009m-Vh
	for mharc-grub-devel@gnu.org; Thu, 06 Jan 2011 12:52:10 -0500
Received: from [140.186.70.92] (port=39347 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pau0N-000086-FD
	for grub-devel@gnu.org; Thu, 06 Jan 2011 12:52:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pau0M-0003oQ-9l
	for grub-devel@gnu.org; Thu, 06 Jan 2011 12:52:07 -0500
Received: from mail-bw0-f41.google.com ([209.85.214.41]:55149)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pau0M-0003oJ-0t
	for grub-devel@gnu.org; Thu, 06 Jan 2011 12:52:06 -0500
Received: by bwz16 with SMTP id 16so19212309bwz.0
	for <grub-devel@gnu.org>; Thu, 06 Jan 2011 09:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=YeHlOOdRFeSEoKkHj8bXmIjnXh8mjOrQ2RaiO19idD8=;
	b=BCCAr/8tlcwBAQLJ4Eii0jMLeuYm7htjAy7lwgUKSwtGBloWSFvT2QRDZlbCsjLyXy
	voXyNGMepfWgEUXdfwvq+/k1PmT4tp6RyDPOR+6qOpBdSciafCGax4TtcxC4jxHfMA+g
	gj+SVixfuKEb1/3yUhoSUsmpD5f+F9e3Slfa4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=wJb/YKlmlhj2fVkn8oPXkLZnG75D2tQp639xVaO40Vx8zdK7+v1M+yFWiXb2rrHA6N
	dHeG7a6j25WqMZQd+Dwyy14SFVE4iSzZELdakZgkqBa4SXhs9OdZP6VndTF/Ydm2RCcP
	RCVjBdrBHulFW+fA1B5MCGLun5i+iG0qZPWqo=
Received: by 10.204.54.69 with SMTP id p5mr18543445bkg.82.1294336323908;
	Thu, 06 Jan 2011 09:52:03 -0800 (PST)
Received: from debian.bg45.phnet (gprs21.swisscom-mobile.ch [193.247.250.21])
	by mx.google.com with ESMTPS id
	f20sm11171548bkf.4.2011.01.06.09.52.00
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 06 Jan 2011 09:52:02 -0800 (PST)
Message-ID: <4D260132.4050607@gmail.com>
Date: Thu, 06 Jan 2011 18:51:46 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4D25FEC8.7020500@gmail.com>
In-Reply-To: <4D25FEC8.7020500@gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig6789347D25547618B71D08AC"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Build failure on NetBSD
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
X-List-Received-Date: Thu, 06 Jan 2011 17:52:08 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig6789347D25547618B71D08AC
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/06/2011 06:41 PM, Gr=C3=A9goire Sutre wrote:
> Hi,
>
> Trunk does not build on NetBSD (it's 5.99.41 in case that matters).
>
> $ (./autogen.sh ; ./configure ; gmake) > /tmp/grub-build.log 2>&1
>
> gives, at the end of the log:
>
> grub-core/kern/emu/hostdisk.c:102:27: error: libdevmapper.h: No such
> file or directory
> grub-core/kern/emu/misc.c:46:27: error: libdevmapper.h: No such file
> or directory
> gmake: *** [libgrub.pp] Error 1
>
This means that HAVE_DEVICE_MAPPER is defined. It shouldn't be. Can you
post config.log?
> Gr=C3=A9goire
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig6789347D25547618B71D08AC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0mATIACgkQNak7dOguQgnGuQD/byLkQGUHdS8zmFzhy85fv+fi
ryGZcoIt0yqE3smgiZgBAJN3YYXd12vZK27glPtJ/cFIZL6asfXQIyceMtk6KDdp
=5Ntc
-----END PGP SIGNATURE-----

--------------enig6789347D25547618B71D08AC--

