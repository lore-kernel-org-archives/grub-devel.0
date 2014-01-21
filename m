Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W5WUj-0000Kt-Uv
	for mharc-grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35711)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5WUa-0000BZ-D4
	for grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5WUU-0006zz-Kf
	for grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:28 -0500
Received: from mail-ea0-x22c.google.com ([2a00:1450:4013:c01::22c]:59795)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5WUU-0006zs-D1
	for grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:22 -0500
Received: by mail-ea0-f172.google.com with SMTP id g15so2987691eak.17
	for <grub-devel@gnu.org>; Tue, 21 Jan 2014 00:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=bUl3fVtHgbgpUNC0hpgQcc81Km4E8RC0G6gmKHjg3ZM=;
	b=TigBn/XNRkHiSExveNsuJkcDaUc2t2FVQcl5jpePlITukhGhC/tI2CXzScHBz9eGNl
	tbA1aU3uWgnPBNscETKr37qkuI3cY6e7dbnuXrqhA/hdUPtDLuOIoQ3w6R6O4ixUYGJN
	c+AqQ4dYekn1OTM7tQzcE8nYHnqCrTcByIF1YMZLVr++3yj9nb6M++cMk5XxSqXlK264
	mkR9srNOJO+fx9Wty2jeNmt8uQH6X7Dzh+D0Cz+cbKni6Anai0razG04wqEOff5l9641
	jwPwYDugs0JZo9VbAxp+EL28EXDgVUpyPZuqE/a8P+zeU3T0l/jMClpXPLMAtAqyoVU2
	MMQw==
X-Received: by 10.14.204.9 with SMTP id g9mr74083eeo.82.1390292121751;
	Tue, 21 Jan 2014 00:15:21 -0800 (PST)
Received: from [192.168.42.236] (83-224.197-178.cust.bluewin.ch.
	[178.197.224.83])
	by mx.google.com with ESMTPSA id w4sm11934802eef.20.2014.01.21.00.15.19
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 21 Jan 2014 00:15:20 -0800 (PST)
Message-ID: <52DE21CE.7030905@gmail.com>
Date: Tue, 21 Jan 2014 08:29:18 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] look for DejaVu also in /usr/share/fonts/truetype
References: <1389528954-24812-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1389528954-24812-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="SplqPfsva6sEvunfiMLQs8DLXJmTJkiNJ"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22c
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
X-List-Received-Date: Tue, 21 Jan 2014 08:15:34 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--SplqPfsva6sEvunfiMLQs8DLXJmTJkiNJ
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead
On 12.01.2014 13:15, Andrey Borzenkov wrote:
> It is installed in this path on openSUSE.
>=20
> ---
>  configure.ac | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/configure.ac b/configure.ac
> index 7c5d080..e80c074 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -1375,7 +1375,7 @@ fi
> =20
>  if test x"$starfield_excuse" =3D x; then
>     for ext in pcf pcf.gz bdf bdf.gz ttf ttf.gz; do
> -     for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/=
truetype/ttf-dejavu /usr/share/fonts/dejavu; do
> +     for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/=
truetype/ttf-dejavu /usr/share/fonts/dejavu /usr/share/fonts/truetype; do=

>          if test -f "$dir/DejaVuSans.$ext"; then
>            DJVU_FONT_SOURCE=3D"$dir/DejaVuSans.$ext"
>            break 2
>=20



--SplqPfsva6sEvunfiMLQs8DLXJmTJkiNJ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLeIc4ACgkQmBXlbbo5nOu5gwD/Z1Ny1ODWZ9PWXPmwh+5y6bu8
DGCC+/WzstYBHFsnRJgA/jEUU4dl6iTPJWsCtdNJ3r0y4LUqUYQSgLIrRg02iKPt
=zVw6
-----END PGP SIGNATURE-----

--SplqPfsva6sEvunfiMLQs8DLXJmTJkiNJ--

