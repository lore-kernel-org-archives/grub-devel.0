Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1THd49-0001Ue-Ut
	for mharc-grub-devel@gnu.org; Fri, 28 Sep 2012 12:05:25 -0400
Received: from eggs.gnu.org ([208.118.235.92]:53744)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1THd43-0001T2-OP
	for grub-devel@gnu.org; Fri, 28 Sep 2012 12:05:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1THd3x-0004FF-TG
	for grub-devel@gnu.org; Fri, 28 Sep 2012 12:05:19 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:49537)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1THd3x-0004Dq-Bw
	for grub-devel@gnu.org; Fri, 28 Sep 2012 12:05:13 -0400
Received: by weyu3 with SMTP id u3so1687959wey.0
	for <grub-devel@gnu.org>; Fri, 28 Sep 2012 09:05:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=xfRmupZkwNlQB2AN4G/EWR4+XMNQ4e7tFK7apXPl0lY=;
	b=Ls6+9xRCBBQnKy3VIEf4B3qxsu6YSB+luKCpVko5xwS67DLLcmzWPv4jRXe3TJh9Ng
	lXXlaLgPOxcXurIW2OnGgCrY+NkG+PVk6bErFQub/tBPPtQV5hZYgvgXbFwn4kcPfsf6
	N13C9Td4Y80HrAZUgeVeSNH/hHgmNrDBcvZKiOOqQuFA9ynoYE1AfJoTVtA+TJW5ETr+
	hQE3zaSMk4cqIasKjpu69SocOJLeVBcPMC9uO/HF6P0kZiqe8xNxee72NaQIkU+wYyJV
	enYyYb8wDZXjEp6MMijBLNyIiKTe6VAiWx538Zq17+htzS/Q6fKTCcGQDtV+9fLgZieU
	7qNQ==
Received: by 10.216.198.144 with SMTP id v16mr3635878wen.68.1348848311640;
	Fri, 28 Sep 2012 09:05:11 -0700 (PDT)
Received: from debian.x201.phnet (27-232.197-178.cust.bluewin.ch.
	[178.197.232.27])
	by mx.google.com with ESMTPS id bn7sm20042wib.8.2012.09.28.09.05.10
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 28 Sep 2012 09:05:10 -0700 (PDT)
Message-ID: <5065CAB2.5000905@gmail.com>
Date: Fri, 28 Sep 2012 18:05:06 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.7) Gecko/20120922 Icedove/10.0.7
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Add testpci command
References: <20120927214211.GS2289@earth.li>
	<1348834255.1718.1.camel@opensuse.site>
In-Reply-To: <1348834255.1718.1.camel@opensuse.site>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig591CFBC2D447E17EF4FB3948"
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
X-List-Received-Date: Fri, 28 Sep 2012 16:05:24 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig591CFBC2D447E17EF4FB3948
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 28.09.2012 14:10, Andrey Borzenkov wrote:

> =D0=92 =D0=A7=D1=82., 27/09/2012 =D0=B2 14:42 -0700, Jonathan McDowell =
=D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>> | if testpci 8086:1237; then
>=20
> What about making it "testpci --vendor XXX --product YYY" to leave room=

> for possible extensions in the future?

This is a good idea. It allows to easily have e.g. class matching.

>=20
> -andrey
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig591CFBC2D447E17EF4FB3948
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlBlyrIACgkQNak7dOguQgn1BgD/T611/fQg8upf/6a5VmTn5gmI
PJ4FafVMqkl089fYkvkA/3CbDR4iv3Nj5eLFEMen4uLyN91T4KCosqbHBccnFsSN
=gg4g
-----END PGP SIGNATURE-----

--------------enig591CFBC2D447E17EF4FB3948--

