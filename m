Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QaJdk-0006fS-Ku
	for mharc-grub-devel@gnu.org; Fri, 24 Jun 2011 23:34:36 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33083)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QaJdg-0006f1-5L
	for grub-devel@gnu.org; Fri, 24 Jun 2011 23:34:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QaJSk-0003IM-Ji
	for grub-devel@gnu.org; Fri, 24 Jun 2011 23:23:18 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:62954)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QaJSg-0003Et-RF
	for grub-devel@gnu.org; Fri, 24 Jun 2011 23:23:11 -0400
Received: by wyg36 with SMTP id 36so2768053wyg.0
	for <grub-devel@gnu.org>; Fri, 24 Jun 2011 20:23:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=Ay7o8IySjxdMG+Jt0Rq8npgS7MPW0B2sDeoFY7xpbvA=;
	b=SEVUIbGpf3h5jMAKxfcaGTjXwsyDyNvht9hBjdZU1B1HxiEZYG2mQ9Wsmbkun5ULys
	4cF/NPEETkfwwhNyRyv7dJ0pKFWdtBpluEPZ8QQNMsptzFKK258Apw57oJQsBK4x6A5Z
	Yew05SuzkFwMDzXfIx/xDRWU2LUC5YX50mM5c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=pqH1jWkYo83M9mQbxJqe6BVAprg6NL7OjroGFt5c7rQKlcflLfA13V7MSBajjolsX2
	k4nNK1YZenC74Nf/3vaGzTBbfAKoAlQ6TJkrCeF/yyXEzvBQstghpWV2xCFlIQobMoFo
	pYWBYfkFb/+kWBgcx2g0RsiOxbcCDCgX9T8IU=
Received: by 10.216.61.145 with SMTP id w17mr283257wec.59.1308972189022;
	Fri, 24 Jun 2011 20:23:09 -0700 (PDT)
Received: from debian.x201.phnet (6.71.63.81.cust.bluewin.ch [81.63.71.6])
	by mx.google.com with ESMTPS id d19sm2435370wbh.8.2011.06.24.20.23.06
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 24 Jun 2011 20:23:07 -0700 (PDT)
Message-ID: <4E055499.1030207@gmail.com>
Date: Sat, 25 Jun 2011 05:23:05 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.17) Gecko/20110606 Iceowl/1.0b2 Icedove/3.1.10
MIME-Version: 1.0
To: Graeme Russ <graeme.russ@gmail.com>
Subject: Re: Contribution: a file loading module
References: <BANLkTikOnfjuu-7z-pYDFQuA-J2gpkUDPg@mail.gmail.com>
	<4E035EF8.8050803@gmail.com> <4E0546CA.9070704@gmail.com>
In-Reply-To: <4E0546CA.9070704@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigEB5F2971F20F64B524D29DD4"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Pierre-Nicolas Clauss <pini@tuxfamily.org>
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
X-List-Received-Date: Sat, 25 Jun 2011 03:34:34 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigEB5F2971F20F64B524D29DD4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 25.06.2011 04:24, Graeme Russ wrote:
> would fit my needs perfectly. The U-Boot images are raw (not ELF) with =
a
> 32-bit entry point at the first byte of the file but this may change (I=
 may
> put the version string at the start of the file) so the optional
> execute_address could come in handy.
This is perfectly accomodated by multiboot specification. Just add a
small structure somewhere in the first 8K of the file and your image is
multiboot-compliant.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigEB5F2971F20F64B524D29DD4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4FVJkACgkQNak7dOguQgkdjwD/VldPZ482Tim+i5V5+hswBt6k
ioTjMstYen1FCB+Lt74A+wcDiyLc0PnD58iUw2tvZlkCIUmC1KNW+hXop6evcgln
=xZhl
-----END PGP SIGNATURE-----

--------------enigEB5F2971F20F64B524D29DD4--

