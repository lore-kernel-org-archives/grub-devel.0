Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OYbgO-0006sZ-HW
	for mharc-grub-devel@gnu.org; Tue, 13 Jul 2010 05:21:45 -0400
Received: from [140.186.70.92] (port=52524 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OYbgL-0006ql-Gi
	for grub-devel@gnu.org; Tue, 13 Jul 2010 05:21:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OYbgK-00013B-0Q
	for grub-devel@gnu.org; Tue, 13 Jul 2010 05:21:41 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:41334)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OYbgJ-00012s-Pk
	for grub-devel@gnu.org; Tue, 13 Jul 2010 05:21:39 -0400
Received: by bwz9 with SMTP id 9so3763574bwz.0
	for <grub-devel@gnu.org>; Tue, 13 Jul 2010 02:21:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=qvEJ+f/JbDC4pyr2ltM4C6tXB1rUmHOtoc6jukPDEy4=;
	b=gA3b+fTqT6pHKjMthc09+EjQajY2fCDJFHmItnqQR1+ZVT4OFzlAiZDomy9SHqtpR4
	+uhJc6XH9t5DLfVkEC9l8rTNUz3eZQP7t2yAXJchOamG+AZRdmGnmp2JKT8uii58G8n1
	/mKVJBJtbr/kNDazv19mVZzlPR3y/OOyMMbm8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=qV6SG+itHbYmBpq9G6kivzSOW8OZoIe1VQ5/XgSG2nWdnDc9RF/g6ZG9ZhSsfRWLDK
	DfyLtzjg7z44K4VWRP3ozjskfSDzM3EaubevNMeBawNqrHzXuIx+VjE719NpGJvrqBeU
	bWtfArYVr3QJhaM5NmCNnSuoFMZcqhqHgcGyA=
Received: by 10.204.51.3 with SMTP id b3mr2456021bkg.44.1279012898247;
	Tue, 13 Jul 2010 02:21:38 -0700 (PDT)
Received: from debian.bg45.phnet (vpn-global-dhcp3-158.ethz.ch
	[129.132.210.158])
	by mx.google.com with ESMTPS id y2sm22831523bkx.20.2010.07.13.02.21.36
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 13 Jul 2010 02:21:37 -0700 (PDT)
Message-ID: <4C3C3018.3080508@gmail.com>
Date: Tue, 13 Jul 2010 11:21:28 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.10) Gecko/20100620 Icedove/3.0.5
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20100713054523.GC10155@kryten>
In-Reply-To: <20100713054523.GC10155@kryten>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig36EF15B636270CE21977E02E"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Fix for relocatable PowerPC kernels
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 13 Jul 2010 09:21:43 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig36EF15B636270CE21977E02E
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07/13/2010 07:45 AM, Anton Blanchard wrote:
> Hi,
>
> PowerPC Linux kernels can now be built relocatable so we need to check
> for that in the loader.
>
> Anton
>
>  =20
Is building as ET_DYN supported upstream? We previously had reports of
building system of some distros to be plainly borked and usualy the
distro fixed their building system pretty fast. If upstream supports
ET_DYN, then this patch is accepted with no further questions. But if
it's a borked building system it may have subtle bugs and allowing it
would probably just suppress an early symptom of other problems.
> --
>
> 2010-07-13  Anton Blanchard  <anton@samba.org>
>
> 	* loader/powerpc/ieee1275/linux.c (grub_cmd_linux): Do not reject
> 	ET_DYN files.
>
> Index: grub/loader/powerpc/ieee1275/linux.c
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- grub.orig/loader/powerpc/ieee1275/linux.c	2010-07-11 12:05:16.44324=
2734 +1000
> +++ grub/loader/powerpc/ieee1275/linux.c	2010-07-12 14:56:20.301991065 =
+1000
> @@ -220,7 +220,7 @@ grub_cmd_linux (grub_command_t cmd __att
>    if (! elf)
>      goto out;
> =20
> -  if (elf->ehdr.ehdr32.e_type !=3D ET_EXEC)
> +  if (elf->ehdr.ehdr32.e_type !=3D ET_EXEC && elf->ehdr.ehdr32.e_type =
!=3D ET_DYN)
>      {
>        grub_error (GRUB_ERR_UNKNOWN_OS,
>  		  "this ELF file is not of the right type");
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig36EF15B636270CE21977E02E
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkw8MBgACgkQNak7dOguQgmL7wD/Y3OJ6bfC/WqgQwivbumZnPDC
LOM0HXsT41f/tLbM/b4BAJSwc4PQ2AceqpqF9DSzv9dcftA67DJT4Ef3ROWG4LlF
=c0kb
-----END PGP SIGNATURE-----

--------------enig36EF15B636270CE21977E02E--

