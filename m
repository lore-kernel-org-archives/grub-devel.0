Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VaVzV-0007TO-V0
	for mharc-grub-devel@gnu.org; Sun, 27 Oct 2013 15:27:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59213)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VaVzL-0007S8-Q3
	for grub-devel@gnu.org; Sun, 27 Oct 2013 15:27:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VaVzD-00024e-Cr
	for grub-devel@gnu.org; Sun, 27 Oct 2013 15:27:03 -0400
Received: from mail-ee0-x22d.google.com ([2a00:1450:4013:c00::22d]:45678)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VaVzD-00024Z-5b
	for grub-devel@gnu.org; Sun, 27 Oct 2013 15:26:55 -0400
Received: by mail-ee0-f45.google.com with SMTP id c50so3892614eek.4
	for <grub-devel@gnu.org>; Sun, 27 Oct 2013 12:26:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=ESiR9+VsU64oJUBiJXJhV8szexKVPNN1Mc3b+NL0rCY=;
	b=h25o8go6sUVu3mOw43bFuH036pD1JwZsB1bEKCwTEiclOz1k4pLrFI6QFFAnrGDrrZ
	RHRxR+rDR+jWdkanv1pq4e0x5Ei0Tby/1gd+8Lp0wwxzFFVxsNne+ngIfhEs/hb3Oqhb
	uv9P7y9jjdHyHaIb36xrT3gAyVCeJePJg3k1lkU0MqdvZ/D/bPcqWEwqL1KNHRfGpbkU
	+52lth8gXYiCH2OXYxkW2BY7EJCRCbljsw6zVWOTeh9LwgxLPiFVNCMIeGihA2MAjSif
	JxWpkEnvmsnJRPE3QLOu9f0LbEuBvwGfdRqJ9Mjg5vD/dg3a8ZPQMNJws+sFdgqDv8Gj
	yjhw==
X-Received: by 10.14.32.196 with SMTP id o44mr18195154eea.43.1382902014131;
	Sun, 27 Oct 2013 12:26:54 -0700 (PDT)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id h45sm47634844eeg.5.2013.10.27.12.26.53
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 27 Oct 2013 12:26:53 -0700 (PDT)
Message-ID: <526D68FC.2090400@gmail.com>
Date: Sun, 27 Oct 2013 20:26:52 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Add grub-core/kern/disk_common.c to extra_dist
References: <1382900385-11976-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1382900385-11976-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2WTDXOJRHKKOBFIQGQKCP"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22d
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
X-List-Received-Date: Sun, 27 Oct 2013 19:27:12 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2WTDXOJRHKKOBFIQGQKCP
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead
On 27.10.2013 19:59, Andrey Borzenkov wrote:
>=20
> Signed-off-by: Andrey Borzenkov <arvidjaar@gmail.com>
> ---
>  ChangeLog                   | 7 +++++++
>  Makefile.util.def           | 1 +
>  grub-core/Makefile.core.def | 1 +
>  3 files changed, 9 insertions(+)
>=20
> diff --git a/ChangeLog b/ChangeLog
> index 39541ad..bfa503a 100644
> --- a/ChangeLog
> +++ b/ChangeLog
> @@ -1,3 +1,10 @@
> +2013-10-14  Andrey Borzenkov <arvidjaar@gmail.com>
> +
> +	*  Makefile.util.def: Add grub-core/kern/disk_common.c to library
> +	extra_dist.
> +	* grub-core/Makefile.core.def: Add kern/disk_common.c to disk module
> +	extra_dist.
> +
>  2013-10-27  Vladimir Serbinenko  <phcoder@gmail.com>
> =20
>  	* grub-core/loader/i386/bsd.c (grub_cmd_openbsd): Accept "sd", "cd",
> diff --git a/Makefile.util.def b/Makefile.util.def
> index 2c38b53..59e3e73 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
> @@ -15,6 +15,7 @@ library =3D {
>    common =3D grub-core/osdep/getroot.c;
>    common =3D grub-core/osdep/devmapper/getroot.c;
>    common =3D grub-core/osdep/relpath.c;
> +  extra_dist =3D grub-core/kern/disk_common.c;
>    extra_dist =3D grub-core/osdep/unix/relpath.c;
>    extra_dist =3D grub-core/osdep/aros/relpath.c;
>    extra_dist =3D grub-core/osdep/windows/relpath.c;
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 2fb1cc9..036113b 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -458,6 +458,7 @@ image =3D {
>  module =3D {
>    name =3D disk;
>    common =3D lib/disk.c;
> +  extra_dist =3D kern/disk_common.c;
>  };
> =20
>  module =3D {
>=20



------enig2WTDXOJRHKKOBFIQGQKCP
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJtaPwACgkQNak7dOguQglR+AD/ZjwJvG7vOH4V7puYA7G19UXx
0K1FQuDx3xQHIccNXtMBALY+sUIHqe0Ryio4JMTv9MZRR8dkay+KOX6Jl97blxjc
=iIrM
-----END PGP SIGNATURE-----

------enig2WTDXOJRHKKOBFIQGQKCP--

