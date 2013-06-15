Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Unvq4-0003Oa-TQ
	for mharc-grub-devel@gnu.org; Sat, 15 Jun 2013 15:08:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48455)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Unvq0-0003Nk-Em
	for grub-devel@gnu.org; Sat, 15 Jun 2013 15:08:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Unvpz-0006lD-CC
	for grub-devel@gnu.org; Sat, 15 Jun 2013 15:08:36 -0400
Received: from mail-ee0-x232.google.com ([2a00:1450:4013:c00::232]:35552)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Unvpz-0006kx-5U
	for grub-devel@gnu.org; Sat, 15 Jun 2013 15:08:35 -0400
Received: by mail-ee0-f50.google.com with SMTP id d49so950932eek.23
	for <grub-devel@gnu.org>; Sat, 15 Jun 2013 12:08:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=8svR+BN9uAMUn7+GYmOdSqtg1F7MtOU+Ei7EE5nKa5Q=;
	b=AZW2FpY6LxnaZiuSR3FFotcYUEWapsRnCquiUXMxhiatnFEjhXev+dN2FNE74eEBNW
	lRCNLpGGxQOoXPenBpWW+x44J4hHbEoeZB/e95I3M7Mg1xRazCPYiWAxOZjX9XbTecLV
	7SiCXAUHP4otdZh4UBrS3II0b8otpVVZwCKhVYPit0n395VrhSbS6/8ifQPg2yWxkBYr
	y8fxDNVNLm7KarX2/jO8O9buKsD8ngb8XjdXXyoYM3Dn6DH6+RQLr7Dm9/ijyZ316aXg
	HBkw+Im+r3fIzuvBxXv8lmDqruqz5HVA6GqNajn5u/bv8+ufEC+ZeWssmcJuZiSlhMlx
	Xs6A==
X-Received: by 10.14.106.195 with SMTP id m43mr9148974eeg.60.1371323313957;
	Sat, 15 Jun 2013 12:08:33 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	u11sm11787250eev.12.2013.06.15.12.08.32 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 15 Jun 2013 12:08:32 -0700 (PDT)
Message-ID: <51BCBBAB.5040109@gmail.com>
Date: Sat, 15 Jun 2013 21:08:27 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130518 Icedove/17.0.5
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [BUG][PATCH] configure.ac: Respect the configured freetype-config
References: <CAEvUa7ki25JDVF_QQnNsVDwWvkpzvd0xBZpTF1EzVqoLvaFx0w@mail.gmail.com>
	<20130607222002.6d37ec61@opensuse.site>
	<CAEvUa7knKT=PJoHQMs8SrBDCW9Hi0+fXNTdL1NJ__0+s0tQcOQ@mail.gmail.com>
	<20130608080051.26e42526@opensuse.site>
	<CAEvUa7=pycMfFiAw8oUVkQ9LDF2R_X4n_NiEck8PX=0itZ01Hg@mail.gmail.com>
	<CAEvUa7nRmfMv4QF4+BZJh0=Zu4SJ0tQG86SDdifHazrAwrdMSw@mail.gmail.com>
	<20130611184802.7336d060@opensuse.site>
	<CAEvUa7m=X4h-6ECcroZYkQPJfjbevqeVDiHu7Jmqqkn7HxGKzg@mail.gmail.com>
	<20130611194126.1075e13e@opensuse.site>
	<CAEvUa7k0AAS1ixmMQO3LJsxc6URonf=i0E7s82ByDRqWHJ40UA@mail.gmail.com>
In-Reply-To: <CAEvUa7k0AAS1ixmMQO3LJsxc6URonf=i0E7s82ByDRqWHJ40UA@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2RXDSVUJIOHAGILHJMKAE"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::232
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
X-List-Received-Date: Sat, 15 Jun 2013 19:08:38 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2RXDSVUJIOHAGILHJMKAE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 11.06.2013 19:31, David Michael wrote:
> Hi,
>=20
> A patch with a ChangeLog entry follows.  I didn't see very specific
> submission guidelines, so let me know if this message needs to be sent
> in some more rigid format.
>=20
> Thanks.

Patch is good. Comitting it.
@Andrey: Thanks for handling this.
>=20
> David
>=20
>=20
> =3D=3D=3D modified file 'ChangeLog'
> --- ChangeLog	2013-06-07 16:36:42 +0000
> +++ ChangeLog	2013-06-11 16:28:03 +0000
> @@ -1,3 +1,8 @@
> +2013-06-11  David Michael  <fedora.dm0@gmail.com>
> +
> +	* configure.ac (FREETYPE): Change AC_CHECK_PROGS to AC_CHECK_TOOLS.
> +	(freetype_cflags,freetype_libs): Change freetype-config to $FREETYPE.=

> +
>  2013-06-07  Andrey Borzenkov <arvidjaar@gmail.com>
>=20
>  	* grub-core/script/execute.c (grub_script_execute_sourcecode): Split
>=20
> =3D=3D=3D modified file 'configure.ac'
> --- configure.ac	2013-06-07 14:02:16 +0000
> +++ configure.ac	2013-06-11 13:54:44 +0000
> @@ -944,7 +944,7 @@
>=20
>  if test x"$grub_mkfont_excuse" =3D x ; then
>    # Check for freetype libraries.
> -  AC_CHECK_PROGS([FREETYPE], [freetype-config])
> +  AC_CHECK_TOOLS([FREETYPE], [freetype-config])
>    if test "x$FREETYPE" =3D x ; then
>      grub_mkfont_excuse=3D["need freetype2 library"]
>    fi
> @@ -952,8 +952,8 @@
>=20
>  if test x"$grub_mkfont_excuse" =3D x ; then
>    # Check for freetype libraries.
> -  freetype_cflags=3D`freetype-config --cflags`
> -  freetype_libs=3D`freetype-config --libs`
> +  freetype_cflags=3D`$FREETYPE --cflags`
> +  freetype_libs=3D`$FREETYPE --libs`
>    SAVED_CPPFLAGS=3D"$CPPFLAGS"
>    CPPFLAGS=3D"$CPPFLAGS $freetype_cflags"
>    AC_CHECK_HEADERS([ft2build.h], [],
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2RXDSVUJIOHAGILHJMKAE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlG8u6sACgkQNak7dOguQgn8pgD8DBTDxE+Ricqf42ppxbZVKIsn
zSBxUJEshwbXCPiVWZcA/18BpwXMul6eHUUUMGleFuEhgKVtErQR3rr+Q4IsTwPD
=cW5Q
-----END PGP SIGNATURE-----

------enig2RXDSVUJIOHAGILHJMKAE--

