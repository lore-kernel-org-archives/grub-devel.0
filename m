Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R9C47-0003Fj-L8
	for mharc-grub-devel@gnu.org; Thu, 29 Sep 2011 04:33:59 -0400
Received: from eggs.gnu.org ([140.186.70.92]:47943)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R9C40-0003BN-Nb
	for grub-devel@gnu.org; Thu, 29 Sep 2011 04:33:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R9C3s-0007mJ-LA
	for grub-devel@gnu.org; Thu, 29 Sep 2011 04:33:52 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:57858)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R9C3s-0007kc-Gf
	for grub-devel@gnu.org; Thu, 29 Sep 2011 04:33:44 -0400
Received: by wwf10 with SMTP id 10so2711105wwf.0
	for <grub-devel@gnu.org>; Thu, 29 Sep 2011 01:33:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=7rnqLoUiGY+ZaxyuBiXn0oIpv2R57veqyzK2wwf4tIc=;
	b=kep2IUpKJufuv23wqqO9X1js6gk05Yl8iG/z9gzaNoJZwzIycEECYXOO6GmU9xysSz
	yfnIxBT1VbktjpnvAvWM70RMgycEoYfmfBCFGQXgQY3xaR8a8METQ4Ib+fFAWDxqrB+p
	4v/BL1AaFDGemZtZQZ4VZl+qHCtfSwANauI4E=
Received: by 10.216.221.194 with SMTP id r44mr878934wep.30.1317285223441;
	Thu, 29 Sep 2011 01:33:43 -0700 (PDT)
Received: from debian.x201.phnet (public-docking-hg-2-105.ethz.ch.
	[129.132.247.105])
	by mx.google.com with ESMTPS id gg18sm1332536wbb.26.2011.09.29.01.33.40
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 29 Sep 2011 01:33:41 -0700 (PDT)
Message-ID: <4E842D63.70706@gmail.com>
Date: Thu, 29 Sep 2011 10:33:39 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.21) Gecko/20110831 Iceowl/1.0b2 Icedove/3.1.13
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH 1/3] Remove extra declaration of sleep for mingw32.
References: <4E7A4DD2.1010704@dell.com>
In-Reply-To: <4E7A4DD2.1010704@dell.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig951B67AA9709D65322C16ACB"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.41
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
X-List-Received-Date: Thu, 29 Sep 2011 08:33:56 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig951B67AA9709D65322C16ACB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Committed. Thanks. Note that your Changelog format was wrong. See the
actual commit on how to do it correctly.
On 21.09.2011 22:49, Mario Limonciello wrote:
> =3D=3D=3D modified file 'ChangeLog'
> --- ChangeLog   2011-09-17 21:40:10 +0000
> +++ ChangeLog   2011-09-21 20:36:50 +0000
> @@ -1,3 +1,7 @@
> +2011-09-21  Mario Limonciello <mario_limonciello@dell.com>
> +
> +       * Remove extra declaration of sleep for mingw32.
> +
>  2011-09-17  Gr=C3=A9goire Sutre <gregoire.sutre@gmail.com>
>
>         * Makefile.util.def (grub-mkrelpath): Add LIBUTIL for
> getrawpartition(3)
>
> =3D=3D=3D modified file 'include/grub/util/misc.h'
> --- include/grub/util/misc.h    2010-08-19 11:24:00 +0000
> +++ include/grub/util/misc.h    2011-09-21 20:36:50 +0000
> @@ -47,7 +47,6 @@
>
>  void sync (void);
>  int fsync (int fno);
> -void sleep(int s);
>
>  grub_int64_t grub_util_get_disk_size (char *name);
>
>
> =3D=3D=3D modified file 'util/misc.c'
> --- util/misc.c 2010-08-23 17:56:24 +0000
> +++ util/misc.c 2011-09-21 20:36:50 +0000
> @@ -316,11 +316,6 @@
>    return 0;
>  }
>
> -void sleep (int s)
> -{
> -  Sleep (s * 1000);
> -}
> -
>  grub_int64_t
>  grub_util_get_disk_size (char *name)
>  {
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



--------------enig951B67AA9709D65322C16ACB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk6ELWMACgkQNak7dOguQgnJEgD+P0r/f6kkhEdxTp1pQZl6KmlK
3KGn5TvpVJzE8HackOYA/0ULSzdLzt/KbsFu+l2zUmdu6vP2awU4kv5Ki/QRKt5F
=Bio2
-----END PGP SIGNATURE-----

--------------enig951B67AA9709D65322C16ACB--

