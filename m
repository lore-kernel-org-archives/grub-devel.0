Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W4Xl9-00064x-Uf
	for mharc-grub-devel@gnu.org; Sat, 18 Jan 2014 10:24:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34221)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4Xl3-00061k-Ca
	for grub-devel@gnu.org; Sat, 18 Jan 2014 10:24:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4Xky-00044j-EZ
	for grub-devel@gnu.org; Sat, 18 Jan 2014 10:24:25 -0500
Received: from mail-ee0-x22f.google.com ([2a00:1450:4013:c00::22f]:34057)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4Xky-00044e-7f
	for grub-devel@gnu.org; Sat, 18 Jan 2014 10:24:20 -0500
Received: by mail-ee0-f47.google.com with SMTP id d49so1843208eek.6
	for <grub-devel@gnu.org>; Sat, 18 Jan 2014 07:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=DAL/t5bdC5XPZmibjhO5zgFn78O7V1d4Nu2vsl4bcH4=;
	b=kxIticaJ1+IkKLwAEtnsULunElptSBKBjczgTBvPdnQm4YpypDHLIccDRZkgkDwrp2
	8mGXNr4a3kPRTs7PQ0J/Zmvi/ZBA1Olw00NQVawCWO4CYpshqje4kjQH719Uaype91gO
	4qTtFU0scunoCV3zlw7nGIs+CD/k8TXMmiDz42C4d27PIod06Wmp54Er8jewhtqDgBbR
	F9fHl0qqda9Z50UNHOjJvl4It6Ycf/dMyDMICCw1v1rVeOLqMRutPIyI5y8iisY/hmDJ
	znMaVIsU9JOATkfU20TmKOpphWoZrTQX3p8XxbTGl2x8wkh+Iwz8ywu3YfJhDnc6eBLc
	7xvw==
X-Received: by 10.15.24.72 with SMTP id i48mr2211208eeu.74.1390058659471;
	Sat, 18 Jan 2014 07:24:19 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id v7sm36018972eel.2.2014.01.18.07.24.18
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 18 Jan 2014 07:24:18 -0800 (PST)
Message-ID: <52DA9CA1.9010509@gmail.com>
Date: Sat, 18 Jan 2014 16:24:17 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] reintroduce BUILD_LDFLAGS for the cross-compile case
References: <20140112161121.4d2d4b2b@opensuse.site>
In-Reply-To: <20140112161121.4d2d4b2b@opensuse.site>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="M7t38Tl0fcxMjGR1f1oJPVNb4ojqdx6Pu"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22f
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
X-List-Received-Date: Sat, 18 Jan 2014 15:24:30 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--M7t38Tl0fcxMjGR1f1oJPVNb4ojqdx6Pu
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead.
On 12.01.2014 13:11, Andrey Borzenkov wrote:
> This allows providing separate LDFLAGS for build and host environment, =
which
> are not necessary the same for cross-compile case. In particular, it al=
lows
> building host programs statically to not depend on presence of librarie=
s at
> run-time (e.g. MinGW environment on Windows) while continue to use defa=
ult
> build time dynamic linking.
>=20
> Also fix obsolete comments in confgure.ac - we do use different environ=
ment
> for build and host now.
>=20
> In principle, it would be enough to just reset LDFLAGS before
> performing build time tests, but I think this functionality is useful
> by itself (e.g. to be able to link with libraries in non-standard
> location). And patch itself it trivial enough.
>=20
> Attached because git won't send mail with so long lines.
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--M7t38Tl0fcxMjGR1f1oJPVNb4ojqdx6Pu
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLanKEACgkQmBXlbbo5nOtOTQD+IEtmJIl6xlZ8FXxVKvHuN0SC
iaHDfeuQ3JnRJqtThMkA/1GF+25sw8tDqMeFKQSmi3raAuP9MljMUniDEQZ2Z3bi
=n1Qu
-----END PGP SIGNATURE-----

--M7t38Tl0fcxMjGR1f1oJPVNb4ojqdx6Pu--

