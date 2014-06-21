Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WyWee-0005bW-Ck
	for mharc-grub-devel@gnu.org; Sat, 21 Jun 2014 21:33:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54746)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WyWeX-0005aQ-CQ
	for grub-devel@gnu.org; Sat, 21 Jun 2014 21:33:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WyWeR-0004YU-UJ
	for grub-devel@gnu.org; Sat, 21 Jun 2014 21:33:05 -0400
Received: from mail-lb0-x22e.google.com ([2a00:1450:4010:c04::22e]:56405)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WyWeR-0004YF-Kf
	for grub-devel@gnu.org; Sat, 21 Jun 2014 21:32:59 -0400
Received: by mail-lb0-f174.google.com with SMTP id u10so3185891lbd.5
	for <grub-devel@gnu.org>; Sat, 21 Jun 2014 18:32:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=ta2It5ogMEl2gYPC+0dqtGiqGjQKGMehiMIlAilmN18=;
	b=VAo37PSAcYnH9TS5iuPyXvDSIMswwGtDucBpvI8GcyPWASTh/VO2BNrlv3Q1NpBsmW
	1ggrKJ/vSgNtWE/NjTpAmMsoOpf6NEzQlTcK/UtzB7XHnlY2DUKBi+JxM43Xd/pczlhR
	3RossYoi86oMiRtHItCPNN3x3GRjoq+mnRXaL2imni4fxmIvbninCYfqcXVa/XHMkPUN
	qz1MdkrOOGeJA0xvTIKUh2Jer4lYPB28P9vU2agwOvcWd1kfWCe/H9mc9uX0WxlGYWNJ
	SZ6LdRdRjE2aZKA3f8X6g93bnOapZVGh7Dvzdv8vL71ef97WcnFpWNH4agCrWqRr2RgQ
	PJfA==
X-Received: by 10.112.149.102 with SMTP id tz6mr9443561lbb.27.1403400777725;
	Sat, 21 Jun 2014 18:32:57 -0700 (PDT)
Received: from [10.150.23.44] ([195.96.78.12])
	by mx.google.com with ESMTPSA id mv4sm1769526lbc.11.2014.06.21.18.32.52
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 21 Jun 2014 18:32:56 -0700 (PDT)
Message-ID: <53A5CE93.40703@gmail.com>
Date: Sat, 21 Jun 2014 20:27:31 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:30.0) Gecko/20100101 Icedove/30.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] util/grub-gen-asciih: fix build warning->error
References: <1401282382-9806-1-git-send-email-trevor.woerner@linaro.org>
In-Reply-To: <1401282382-9806-1-git-send-email-trevor.woerner@linaro.org>
X-Enigmail-Version: 1.6+git0.20140323
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="dJFs6duE019ljstmxWtBe0U95tQprCmSa"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22e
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
X-List-Received-Date: Sun, 22 Jun 2014 01:33:11 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--dJFs6duE019ljstmxWtBe0U95tQprCmSa
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 28.05.2014 15:06, Trevor Woerner wrote:
> Using a GCC 4.8.1 cross-compiler for ARM a "may be used uninitialized i=
n this
> function" warning is generated which is converted to an error via -Werr=
or.
> This patch eliminates the warning by initializing the structure then ch=
ecking
> it has been filled in correctly after calling add_glyph().
>=20
Fixed few problems and applied, thanks.
> Signed-off-by: Trevor Woerner <trevor.woerner@linaro.org>
> ---
>  util/grub-gen-asciih.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>=20
> diff --git a/util/grub-gen-asciih.c b/util/grub-gen-asciih.c
> index e01447a..c143afd 100644
> --- a/util/grub-gen-asciih.c
> +++ b/util/grub-gen-asciih.c
> @@ -131,6 +131,8 @@ write_font_ascii_bitmap (FILE *file, FT_Face face)
>    struct grub_glyph_info glyph;
>    int char_code;
> =20
> +  memset (&glyph, 0, sizeof(glyph));
> +
>    fprintf (file, "/* THIS CHUNK OF BYTES IS AUTOMATICALLY GENERATED */=
\n");
>    fprintf (file, "unsigned char ascii_bitmaps[] =3D\n");
>    fprintf (file, "{\n");
> @@ -144,6 +146,12 @@ write_font_ascii_bitmap (FILE *file, FT_Face face)=

>  	return;
>        add_glyph (glyph_idx, face, char_code, &glyph);
> =20
> +      if (glyph.bitmap =3D=3D 0)
> +        {
> +          fprintf (stderr, "grub-gen-asciih: add_glyph not successful"=
);
> +          exit (1);
> +        }
> +
>        if (glyph.width =3D=3D 8 && glyph.height =3D=3D 16
>  	  && glyph.x_ofs =3D=3D 0 && glyph.y_ofs =3D=3D 0)
>  	{
>=20



--dJFs6duE019ljstmxWtBe0U95tQprCmSa
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlOlzpMACgkQmBXlbbo5nOvXngD/WVhU3m9xu9/5pInbXQHNnQWf
W2QGQNNfstqzosUcnKoA/imrVXh0/YRbZofhtsv1gww9xB3TYnOu7t4cjRdgx0ZO
=DS7f
-----END PGP SIGNATURE-----

--dJFs6duE019ljstmxWtBe0U95tQprCmSa--

