Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VhfMG-0007dx-0d
	for mharc-grub-devel@gnu.org; Sat, 16 Nov 2013 07:52:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59134)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhfM5-0007dP-M4
	for grub-devel@gnu.org; Sat, 16 Nov 2013 07:52:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhfLx-0004QV-8b
	for grub-devel@gnu.org; Sat, 16 Nov 2013 07:52:05 -0500
Received: from mail-ee0-x22d.google.com ([2a00:1450:4013:c00::22d]:35526)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhfLx-0004QH-1b
	for grub-devel@gnu.org; Sat, 16 Nov 2013 07:51:57 -0500
Received: by mail-ee0-f45.google.com with SMTP id d49so1591237eek.32
	for <grub-devel@gnu.org>; Sat, 16 Nov 2013 04:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=W4YT+L4JoOKZfXZ1G+pFCXp4m+cVzNVf499ejMCNWI8=;
	b=g/0btb4A//k66Zt6iqaGh0t6eQI1qpka12zRNQBITyfMAtRplfX3jopgPrSR5B317f
	9BO8nSPpw1Jhx4n3r7g3l3icwd8IXE5iySjWOJBgn6wbZDkVILivaXhZjoMpYUETlSqU
	vWURxsKHoxIbvJ965uygqZH503oKJj7taMNjHBNwZzLNLvWdIeihu0rjDwWoJqTRMNHy
	W9mw1Fn4uN6SeU7Nsmy9s4QgoKL2fbfeF4hWJgCIwNkAtTxni3rBneR/hkzza2LRbmHG
	6rIbARIexCrwNnvFFZY3ekdjmypiQb/GsF7CoH4xDXgyS8+lUeHSlDw2Q0vLzGWyndFf
	mkqQ==
X-Received: by 10.14.172.133 with SMTP id t5mr7530068eel.35.1384606316142;
	Sat, 16 Nov 2013 04:51:56 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	j46sm16484235eew.18.2013.11.16.04.51.55 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 16 Nov 2013 04:51:55 -0800 (PST)
Message-ID: <52876A6A.7000604@gmail.com>
Date: Sat, 16 Nov 2013 13:51:54 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] MIPS grub_machine_get_bootlocation arguments are used
References: <1384579551-31536-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1384579551-31536-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2LEBBXBMJBDMOHXICNLIL"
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
X-List-Received-Date: Sat, 16 Nov 2013 12:52:14 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2LEBBXBMJBDMOHXICNLIL
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead
On 16.11.2013 06:25, Andrey Borzenkov wrote:
> ---
>  grub-core/kern/mips/arc/init.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>=20
> diff --git a/grub-core/kern/mips/arc/init.c b/grub-core/kern/mips/arc/i=
nit.c
> index f12026e..cb6c228 100644
> --- a/grub-core/kern/mips/arc/init.c
> +++ b/grub-core/kern/mips/arc/init.c
> @@ -355,8 +355,7 @@ get_device_name_iter (grub_disk_t disk __attribute_=
_ ((unused)),
>  }
> =20
>  void
> -grub_machine_get_bootlocation (char **device __attribute__ ((unused)),=

> -			       char **path __attribute__ ((unused)))
> +grub_machine_get_bootlocation (char **device, char **path)
>  {
>    char *loaddev =3D boot_location;
>    char *pptr, *partptr;
>=20



------enig2LEBBXBMJBDMOHXICNLIL
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKHamoACgkQmBXlbbo5nOvpywD/Q0i7S0nVo9ydxqIqMcsIQ+io
xEQOSv3FSNP2+Do2hsABAKTNLhFe+EG+eUWlGQ2v/3eZH1GXU274bwyjTMTGyx8g
=4pnE
-----END PGP SIGNATURE-----

------enig2LEBBXBMJBDMOHXICNLIL--

