Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VVfsu-00013o-Bx
	for mharc-grub-devel@gnu.org; Mon, 14 Oct 2013 07:00:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45623)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VVfsj-000138-PF
	for grub-devel@gnu.org; Mon, 14 Oct 2013 07:00:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VVfsb-0003tD-BW
	for grub-devel@gnu.org; Mon, 14 Oct 2013 07:00:13 -0400
Received: from mail-ea0-x229.google.com ([2a00:1450:4013:c01::229]:47136)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VVfsb-0003qs-4L
	for grub-devel@gnu.org; Mon, 14 Oct 2013 07:00:05 -0400
Received: by mail-ea0-f169.google.com with SMTP id k11so3313116eaj.14
	for <grub-devel@gnu.org>; Mon, 14 Oct 2013 04:00:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=Ks4d0EdpBadEAD4HnDS4666jo+RphLfcuKpADe2NZJ0=;
	b=zMX7Mm9A0IgDh7Bs3gJ0R+pHN8DgWIf1HcblhdcwX9GZNa39QnTotg4dDko9nE8CZp
	1aqACPaW8pNO4MZcM4iPQ5ffaE+S5PgCkB/5Uhrt7oEGnbyr7z6Sr1b1kqNsNY8LtDRs
	lsqupoTIayURth99pydvR1mit/uRx7E3oKDIVfmPJpqQYMmTKRYJEKniWp8tB9IMAEd8
	r2kO1MW/5oyXY4sAAqewtT8ZICjN2MfSgTZClHkedibn8nsomFL/shk5sRv/ypZtXYYs
	5UgNm+xFANpqa3ofEU8Ts8Ze8BeLT3Jz8GBg+QwEnaAwow+dSykmKjMk5fherMrCh1Vc
	VucQ==
X-Received: by 10.14.37.4 with SMTP id x4mr55958822eea.16.1381748403918;
	Mon, 14 Oct 2013 04:00:03 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	l49sm67920217eeo.12.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 14 Oct 2013 04:00:03 -0700 (PDT)
Message-ID: <525BCEB2.2040708@gmail.com>
Date: Mon, 14 Oct 2013 13:00:02 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] add osdep/init.c to grub-mount files
References: <1381748135-2303-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1381748135-2303-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2NOCFJHILOKTSSADRIDKB"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::229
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
X-List-Received-Date: Mon, 14 Oct 2013 11:00:22 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2NOCFJHILOKTSSADRIDKB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead.
On 14.10.2013 12:55, Andrey Borzenkov wrote:
> util/grub_mount-grub-mount.o: In function `main':
> grub-mount.c:(.text+0x1043): undefined reference to `grub_util_host_ini=
t'
>=20
> Signed-off-by: Andrey Borzenkov <arvidjaar@gmail.com>
>=20
> ---
>  Makefile.util.def | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Makefile.util.def b/Makefile.util.def
> index 6146445..5008193 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
> @@ -267,6 +267,7 @@ program =3D {
>    common =3D util/grub-mount.c;
>    common =3D grub-core/kern/emu/hostfs.c;
>    common =3D grub-core/disk/host.c;
> +  common =3D grub-core/osdep/init.c;
> =20
>    ldadd =3D libgrubmods.a;
>    ldadd =3D libgrubgcry.a;
>=20



------enig2NOCFJHILOKTSSADRIDKB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJbzrIACgkQNak7dOguQgl17AD/a1+pnQhlAtiVuS35GtQaeOEC
auOvsRwiZZ37psFxXC8A/3oY7M1yt5DpSkU0QUdAHCyY5ABQsvJekdkMOkaX2TPi
=Keka
-----END PGP SIGNATURE-----

------enig2NOCFJHILOKTSSADRIDKB--

