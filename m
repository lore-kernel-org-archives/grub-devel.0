Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W4YjA-0005KC-90
	for mharc-grub-devel@gnu.org; Sat, 18 Jan 2014 11:26:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43724)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4Yj3-0005Es-AJ
	for grub-devel@gnu.org; Sat, 18 Jan 2014 11:26:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4Yix-000487-OI
	for grub-devel@gnu.org; Sat, 18 Jan 2014 11:26:25 -0500
Received: from mail-ee0-x235.google.com ([2a00:1450:4013:c00::235]:52124)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4Yix-00047y-H6
	for grub-devel@gnu.org; Sat, 18 Jan 2014 11:26:19 -0500
Received: by mail-ee0-f53.google.com with SMTP id t10so2657620eei.12
	for <grub-devel@gnu.org>; Sat, 18 Jan 2014 08:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=WtpgAkOI5LtqtNrY0X95X9fUJD/HDMzk4Q+DmFiL1G8=;
	b=U6NVAICB99a5ZoapOCCd6M82VQWArwYvb6V2QmzuNAu+vEWZ437pyU+cq4a0SNJ7Ik
	PA/3lqk8Td1hq4x8D1stgFd4m2MuJVrLpgAlOzZOv5aYcsRUhs/Rztgf+PYDu871RFmk
	ss/CvBRYt/pCvdEkgwqlOPvw6uhBvcdtHpCx4KcKQ0uMXuf0/RzFRruNIO8YSAGNJd+h
	/xA7xtY5YrFJp+r2km4QjU+CaupTBV100sTcwtZTI/17xSA+bOl6r/wFXA/Hbr2CGxKl
	+OQA92LwhXQXqz87goZ+sai/FyRbWxFTOhCDnnITVV20kDIUHxarutyoNTNmbcoDuuMk
	OyMg==
X-Received: by 10.15.52.136 with SMTP id p8mr8499989eew.11.1390062378752;
	Sat, 18 Jan 2014 08:26:18 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85]) by mx.google.com with ESMTPSA id
	o47sm36477126eem.21.2014.01.18.08.26.17 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 18 Jan 2014 08:26:17 -0800 (PST)
Message-ID: <52DAAB28.7060606@gmail.com>
Date: Sat, 18 Jan 2014 17:26:16 +0100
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
	boundary="VrS4emMKQinKiAqS0oPpcXlfSu8AhPvF9"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::235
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
X-List-Received-Date: Sat, 18 Jan 2014 16:26:30 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--VrS4emMKQinKiAqS0oPpcXlfSu8AhPvF9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 18.01.2014 16:58, Andrey Borzenkov wrote:
> Look also in /usr/share/fonts/truetype, it is installed in this path on=

> openSUSE.
>=20
> Prefer DejaVuSansMono if found, on openSUSE DejaVuSans is proportional =
font.
>=20
It's not right solution. Proportional fonts must be preffered for
themes. Only terminal requires monospace fonts. You need to set
gfxterm_font to unifont name.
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



--VrS4emMKQinKiAqS0oPpcXlfSu8AhPvF9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLaqygACgkQmBXlbbo5nOtOyAD/WhxWHsf0OzWkAMJYVfdjBOQM
6eRcM7RJgISmljsNnvsA/igAhKvgumplfcbswhZG+Lz2qrxW1AfZ3KYNgceerwXt
=IgNt
-----END PGP SIGNATURE-----

--VrS4emMKQinKiAqS0oPpcXlfSu8AhPvF9--

