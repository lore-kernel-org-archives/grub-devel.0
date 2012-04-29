Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOWoZ-0006Al-Ih
	for mharc-grub-devel@gnu.org; Sun, 29 Apr 2012 12:17:35 -0400
Received: from eggs.gnu.org ([208.118.235.92]:54801)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SOWoX-0006Ae-0Y
	for grub-devel@gnu.org; Sun, 29 Apr 2012 12:17:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SOWoU-00058F-PM
	for grub-devel@gnu.org; Sun, 29 Apr 2012 12:17:32 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:57347)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SOWoU-000585-GT
	for grub-devel@gnu.org; Sun, 29 Apr 2012 12:17:30 -0400
Received: by werj55 with SMTP id j55so1827376wer.0
	for <grub-devel@gnu.org>; Sun, 29 Apr 2012 09:17:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=7nCYflIm0BYW1hbmt8mV6FJ/VQJCSiaG2zQbv9TjHck=;
	b=aNpTwIvuigZtP32O8pPwEy+PjkZnm3Q3/gmfQgMRgHg9bNbnG3sAW8DVo2eB+OyjaS
	aEKq34vghH07bz7cvctBJt+/8oWfI9dtNHs+X0SQuELveSxJCh0woFNlIOapt4yASCBz
	rAguJpwFf40Ge+G4j/PCD7MHS+lc74N4ttpnBFh40hdBJ4nMzLfKwth3ZKZ51xWzLWiA
	Rk9N4DJI3UJqhRNNaS40E58mk/wiNrTT5qvqWjh8YElMdouAUv2COEsWupr/eQhXsuRc
	8ttJrRbkmm0NHVzeTI8CKPCSDn5tEvkFEj0Y9VZiXlQ8It+7u2wFmB213qlOR2HuFpUg
	UiEA==
Received: by 10.180.81.135 with SMTP id a7mr6179141wiy.16.1335716248550;
	Sun, 29 Apr 2012 09:17:28 -0700 (PDT)
Received: from debian.x201.phnet (226-72.76-83.cust.bluewin.ch. [83.76.72.226])
	by mx.google.com with ESMTPS id gd4sm34555460wib.6.2012.04.29.09.17.26
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 29 Apr 2012 09:17:27 -0700 (PDT)
Message-ID: <4F9D6993.10508@gmail.com>
Date: Sun, 29 Apr 2012 18:17:23 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Detect starfield theme font path
	/usr/share/fonts/dejavu/DejaVuSans.ttf for Fedora
References: <4F9D4D80.8020008@kiilerich.com>
In-Reply-To: <4F9D4D80.8020008@kiilerich.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig10BD98B05B21DFF7693C60BF"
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
X-List-Received-Date: Sun, 29 Apr 2012 16:17:34 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig10BD98B05B21DFF7693C60BF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Committed, thanks.
On 29.04.2012 16:17, Mads Kiilerich wrote:
> =3D=3D=3D modified file 'ChangeLog'
> --- ChangeLog    2012-04-26 18:51:06 +0000
> +++ ChangeLog    2012-04-29 14:13:52 +0000
> @@ -1,3 +1,8 @@
> +2012-04-29  Mads Kiilerich <mads@kiilerich.com>
> +
> +    * configure.ac: Detect starfield theme font path
> +    /usr/share/fonts/dejavu/DejaVuSans.ttf for Fedora
> +
>  2012-04-26  Vladimir Serbinenko <phcoder@gmail.com>
>
>      * grub-core/term/ieee1275/console.c (grub_console_dimensions):
> Use 80x24
>
> =3D=3D=3D modified file 'configure.ac'
> --- configure.ac    2012-04-19 09:34:43 +0000
> +++ configure.ac    2012-04-29 14:11:37 +0000
> @@ -940,7 +940,7 @@
>
>  if test x"$starfield_excuse" !=3D x; then
>     for ext in pcf pcf.gz bdf bdf.gz ttf ttf.gz; do
> -     for dir in . /usr/src /usr/share/fonts/X11/misc
> /usr/share/fonts/truetype/ttf-dejavu; do
> +     for dir in . /usr/src /usr/share/fonts/X11/misc
> /usr/share/fonts/truetype/ttf-dejavu /usr/share/fonts/dejavu; do
>          if test -f "$dir/DejaVuSans.$ext"; then
>            DJVU_FONT_SOURCE=3D"$dir/DejaVuSans.$ext"
>            break 2
>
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



--------------enig10BD98B05B21DFF7693C60BF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+daZMACgkQNak7dOguQgk7xQD/VdXBMYOGZ9FfYPpxUYMqi1p1
9TupFjok7IIzig7VzkUA/2V4c6nnyJgChm0vhsnDv5oQxJqc8tHf7zvXa7vk5R20
=RUFu
-----END PGP SIGNATURE-----

--------------enig10BD98B05B21DFF7693C60BF--

