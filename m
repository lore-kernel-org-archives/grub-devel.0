Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qczpm-0005ML-52
	for mharc-grub-devel@gnu.org; Sat, 02 Jul 2011 09:02:06 -0400
Received: from eggs.gnu.org ([140.186.70.92]:34358)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qczpf-0005Kl-K9
	for grub-devel@gnu.org; Sat, 02 Jul 2011 09:02:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qczpe-0003Dv-6u
	for grub-devel@gnu.org; Sat, 02 Jul 2011 09:01:59 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:55275)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qczpd-0003Dk-OY
	for grub-devel@gnu.org; Sat, 02 Jul 2011 09:01:57 -0400
Received: by wwf22 with SMTP id 22so3170569wwf.30
	for <grub-devel@gnu.org>; Sat, 02 Jul 2011 06:01:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=A4T2N47nPrJyf4vt7X0GCerw52YMX2yo/81KGvH3JTI=;
	b=jCNfTzqcKtLS6yYLRkZzgoIuuQUzd6wlwBf6MseQhj4rpSGUzXPy7qCitVd/n5QAlP
	/tyC1qcbS6XhYvFIdSZNLN39b/LgVC59gx2VW2hGqEMFlIFjtDnq/VexwEL7tt4Yc9b3
	vmfFL0Zr0+UjG9lU7fpKht02qwZtzSMsBD2WM=
Received: by 10.227.55.130 with SMTP id u2mr3907449wbg.41.1309611715803;
	Sat, 02 Jul 2011 06:01:55 -0700 (PDT)
Received: from debian.x201.phnet (128-176.62-81.cust.bluewin.ch
	[81.62.176.128])
	by mx.google.com with ESMTPS id ge4sm2998873wbb.30.2011.07.02.06.01.53
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 02 Jul 2011 06:01:54 -0700 (PDT)
Message-ID: <4E0F16C0.1020303@gmail.com>
Date: Sat, 02 Jul 2011 15:01:52 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.18) Gecko/20110626 Iceowl/1.0b2 Icedove/3.1.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Source grub-mkconfig_lib in ${libdir}/@PACKAGE@
References: <4E0F0D34.4030500@gmail.com>
In-Reply-To: <4E0F0D34.4030500@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7C9392D270B9A1775DCB232B"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Sat, 02 Jul 2011 13:02:04 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7C9392D270B9A1775DCB232B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 02.07.2011 14:21, Gr=C3=A9goire Sutre wrote:
> Hi,
>
> The file grub-mkconfig_lib is installed in $(pkglibdir), which is
> defined (by automake) as:
>
> pkglibdir =3D $(libdir)/@PACKAGE@
>
go ahead
> The attached patch makes sure that users of this library look for it
> in the same place, without relying on PACKAGE=3Dgrub.
>
> Gr=C3=A9goire
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig7C9392D270B9A1775DCB232B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4PFsAACgkQNak7dOguQgm0VAD9H12IEV8o+OSn37KjXJy8Kmve
++W2zjWuCUO4AndpiZUA/iPdkSAtinaAqeUlXbO66MaRdQJ8PEoa8Wt5TcJvd2QE
=wjPu
-----END PGP SIGNATURE-----

--------------enig7C9392D270B9A1775DCB232B--

