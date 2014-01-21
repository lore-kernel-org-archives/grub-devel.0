Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W5WUo-0000Sz-Gt
	for mharc-grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35770)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5WUh-0000It-Pc
	for grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5WUb-00072P-I8
	for grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:35 -0500
Received: from mail-ea0-x232.google.com ([2a00:1450:4013:c01::232]:42336)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5WUb-00071d-Ao
	for grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:29 -0500
Received: by mail-ea0-f178.google.com with SMTP id a15so2400871eae.23
	for <grub-devel@gnu.org>; Tue, 21 Jan 2014 00:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=Zz1kvnQ1Yp+kFCKjGIVNBPSfXzcT1seghWXLzr27O0Y=;
	b=cM0zDwM7Ij0yqOCbEv3DbeXwhPhSJgN4iHQz9ru6Nu9EUMrv28/B5E/iF9o/mgweuB
	4wh734YrJEYV0j5Pf13M851HqKEMQ+akT6qAimoiUMvz0s0syITVwcqgh8y+TFFzG2q2
	4eNsroHS2qsknN+KWbmRYqKxRXo5pAcEGb7V7PkvKOoSgacvGtltDDFMz9VLGkTekltU
	wZ8z70ioHmRH9DhBO7dJ1ErZEGJItucNjj1btjdsp5hr46OHOpcHgSj1boskGZgFsx0W
	crvOEo3dANL2oC03n7LqkNpVkmvZJZN7zfE2zn7HUpHF6hBVE1TE8AQcocB4unxxum3K
	lY/Q==
X-Received: by 10.14.148.138 with SMTP id v10mr22374402eej.37.1390292128590;
	Tue, 21 Jan 2014 00:15:28 -0800 (PST)
Received: from [192.168.42.236] (83-224.197-178.cust.bluewin.ch.
	[178.197.224.83])
	by mx.google.com with ESMTPSA id 46sm11963691ees.4.2014.01.21.00.15.26
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 21 Jan 2014 00:15:27 -0800 (PST)
Message-ID: <52DE25E1.3030006@gmail.com>
Date: Tue, 21 Jan 2014 08:46:41 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Improve DejaVuSans detection
References: <1389528954-24812-1-git-send-email-arvidjaar@gmail.com>
	<1390060691-9862-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1390060691-9862-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="S05GEOMtRdKQ6HOL5aXBcWBTx73GRJGgO"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::232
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
X-List-Received-Date: Tue, 21 Jan 2014 08:15:41 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--S05GEOMtRdKQ6HOL5aXBcWBTx73GRJGgO
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 18.01.2014 16:58, Andrey Borzenkov wrote:
> Look also in /usr/share/fonts/truetype, it is installed in this path on=

> openSUSE.
>=20
> Prefer DejaVuSansMono if found, on openSUSE DejaVuSans is proportional =
font.
>=20
> Add detected path name to summary output.
>=20
> ---
>  configure.ac | 13 ++++++++-----
>  1 file changed, 8 insertions(+), 5 deletions(-)
>=20
> diff --git a/configure.ac b/configure.ac
> index 2e4cf3c..98f6012 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -1378,11 +1378,13 @@ fi
> =20
>  if test x"$starfield_excuse" =3D x; then
>     for ext in pcf pcf.gz bdf bdf.gz ttf ttf.gz; do
> -     for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/=
truetype/ttf-dejavu /usr/share/fonts/dejavu; do
> -        if test -f "$dir/DejaVuSans.$ext"; then
> -          DJVU_FONT_SOURCE=3D"$dir/DejaVuSans.$ext"
> -          break 2
> -        fi
> +     for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/=
truetype/ttf-dejavu /usr/share/fonts/dejavu /usr/share/fonts/truetype; do=

> +	for font in DejaVuSansMono DejaVuSans; do
> +	  if test -f "$dir/$font.$ext"; then
> +	    DJVU_FONT_SOURCE=3D"$dir/$font.$ext"
> +	    break 2
> +	  fi
> +	done
It's fine to use SansMono for terminal (I'd prefer unifont though) but
this change also changes the way various items in menu are displayed.
Monospace fonts are less dense so allow less info in menu on small screen=
s.
>       done
>     done
> =20
> @@ -1805,6 +1807,7 @@ echo grub-mount: No "($grub_mount_excuse)"
>  fi
>  if [ x"$starfield_excuse" =3D x ]; then
>  echo starfield theme: Yes
> +echo With DejaVuSans font from $DJVU_FONT_SOURCE
>  else
>  echo starfield theme: No "($starfield_excuse)"
>  fi
>=20



--S05GEOMtRdKQ6HOL5aXBcWBTx73GRJGgO
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLeJeEACgkQmBXlbbo5nOtntQD9H/g6KPRLkWWx/aMpNh27XePZ
q1DDaV1x4t4esgci9tkA/0pIsnwoWJVoQub1fcNIScFOVTRhvC7nTnRTVr/M6EVC
=NIeR
-----END PGP SIGNATURE-----

--S05GEOMtRdKQ6HOL5aXBcWBTx73GRJGgO--

