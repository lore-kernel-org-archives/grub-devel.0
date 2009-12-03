Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NG9pN-000703-1A
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2009 06:26:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NG9pL-0006yH-3F
	for grub-devel@gnu.org; Thu, 03 Dec 2009 06:26:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NG9pD-0006rX-8S
	for grub-devel@gnu.org; Thu, 03 Dec 2009 06:26:25 -0500
Received: from [199.232.76.173] (port=44658 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NG9pC-0006qx-Ug
	for grub-devel@gnu.org; Thu, 03 Dec 2009 06:26:18 -0500
Received: from fg-out-1718.google.com ([72.14.220.154]:34817)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NG9pC-0003ht-6Z
	for grub-devel@gnu.org; Thu, 03 Dec 2009 06:26:18 -0500
Received: by fg-out-1718.google.com with SMTP id e21so1854780fga.12
	for <grub-devel@gnu.org>; Thu, 03 Dec 2009 03:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=ISt/bQmu5Vd9f51yugo1HanNiMAJw5zc2q7gwfl0rw8=;
	b=G1RlibG4uE3Iqb2xm+NrhoM68XjlzyUxZk24ufy6eCA5e33PjBl0FT98IIjc5PgePb
	QjBjqgCNl8AAyTJAJFogX38ztBVtVT5yUKD7cUqxMZ0qQhdm8rr/edQcip/feHFRT3xQ
	kJOqpvSxY18aSpGnvagoSJnPudOPBNRENu958=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=Zl70RtL4s3EMIoplD88chE2ssKNt91petmgDYqVZsNDt2yx/QB8A2YNlIoK4QN5HTq
	zjwxOcmo/RO5vyYlNp2/JVJrODCr9LeT8I5h/6asEtWotlVhqRXKcPreF+t1AHOf9ULa
	4gqbWWR1HD60nPvm7l3yi/dopBTz1OBnRQWOM=
Received: by 10.87.62.10 with SMTP id p10mr1268094fgk.24.1259839574717;
	Thu, 03 Dec 2009 03:26:14 -0800 (PST)
Received: from debian.bg45.phnet (hpx-public-dock-30-dhcp.ethz.ch
	[82.130.83.30])
	by mx.google.com with ESMTPS id e3sm18868961fga.21.2009.12.03.03.26.13
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 03 Dec 2009 03:26:13 -0800 (PST)
Message-ID: <4B17A04D.20505@gmail.com>
Date: Thu, 03 Dec 2009 12:26:05 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20091203.021729.127643119.davem@davemloft.net>
In-Reply-To: <20091203.021729.127643119.davem@davemloft.net>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig29903E5FC0D170413921E252"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH]: Fix sparc64 build...
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 03 Dec 2009 11:26:27 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig29903E5FC0D170413921E252
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, nice to see you again.
David Miller wrote:
> So I finally am about to have enough time to start looking into
> sparc64 support again.
>
>  =20

> And, surprise!  The trunk doesn't even build. :-)
>  =20
Committed. BTW in experimental we merged sparc64's and i386's
grub-install. Do you think it would make sense to merge some other tools
as well?
> 2009-12-03  David S. Miller  <davem@sunset.davemloft.net>
>
> 	* conf/sparc64-ieee1275.rmk (grub_mkimage_SOURCES,
> 	grub_setup_SOURCES, grub_ofpathname_SOURCES): Add gnulib/progname.c
> 	* util/sparc64/ieee1275/grub-mkimage.c: Include <grub/i18n.h> and
> 	"progname.h"
> 	* util/sparc64/ieee1275/grub-ofpathname.c: Likewise.
> 	* util/sparc64/ieee1275/grub-setup.c: Likewise.
> 	(usage): Add missing comma in printf.
>
> =3D=3D=3D modified file 'conf/sparc64-ieee1275.rmk'
> --- conf/sparc64-ieee1275.rmk	2009-11-26 00:45:53 +0000
> +++ conf/sparc64-ieee1275.rmk	2009-12-03 10:06:44 +0000
> @@ -63,7 +63,7 @@
> =20
>  # For grub-mkimage.
>  grub_mkimage_SOURCES =3D util/sparc64/ieee1275/grub-mkimage.c util/mis=
c.c \
> -        util/resolve.c
> +        util/resolve.c gnulib/progname.c
> =20
>  # For grub-setup.
>  util/sparc64/ieee1275/grub-setup.c_DEPENDENCIES =3D grub_setup_init.h
> @@ -82,12 +82,12 @@
>  	partmap/sun.c partmap/acorn.c				\
>  	\
>  	disk/raid.c disk/mdraid_linux.c disk/lvm.c		\
> -	util/raid.c util/lvm.c					\
> +	util/raid.c util/lvm.c gnulib/progname.c		\
>  	grub_setup_init.c
> =20
>  # For grub-ofpathname.
>  grub_ofpathname_SOURCES =3D util/sparc64/ieee1275/grub-ofpathname.c \
> -	util/ieee1275/ofpath.c util/misc.c
> +	util/ieee1275/ofpath.c util/misc.c gnulib/progname.c
> =20
>  # Scripts.
>  sbin_SCRIPTS =3D grub-install
>
> =3D=3D=3D modified file 'util/sparc64/ieee1275/grub-mkimage.c'
> --- util/sparc64/ieee1275/grub-mkimage.c	2009-11-25 23:10:02 +0000
> +++ util/sparc64/ieee1275/grub-mkimage.c	2009-12-03 09:59:51 +0000
> @@ -21,6 +21,7 @@
>  #include <grub/machine/boot.h>
>  #include <grub/machine/kernel.h>
>  #include <grub/kernel.h>
> +#include <grub/i18n.h>
>  #include <grub/disk.h>
>  #include <grub/util/misc.h>
>  #include <grub/util/resolve.h>
> @@ -34,6 +35,8 @@
>  #define _GNU_SOURCE	1
>  #include <getopt.h>
> =20
> +#include "progname.h"
> +
>  static void
>  compress_kernel (char *kernel_img, size_t kernel_size,
>  		 char **core_img, size_t *core_size)
>
> =3D=3D=3D modified file 'util/sparc64/ieee1275/grub-ofpathname.c'
> --- util/sparc64/ieee1275/grub-ofpathname.c	2009-11-25 23:10:02 +0000
> +++ util/sparc64/ieee1275/grub-ofpathname.c	2009-12-03 10:06:14 +0000
> @@ -20,6 +20,10 @@
>  #include <grub/util/misc.h>
>  #include <grub/util/ofpath.h>
> =20
> +#include <grub/i18n.h>
> +
> +#include "progname.h"
> +
>  int main(int argc, char **argv)
>  {
>    char *of_path;
>
> =3D=3D=3D modified file 'util/sparc64/ieee1275/grub-setup.c'
> --- util/sparc64/ieee1275/grub-setup.c	2009-11-25 23:10:02 +0000
> +++ util/sparc64/ieee1275/grub-setup.c	2009-12-03 10:04:44 +0000
> @@ -21,6 +21,7 @@
>  #include <grub/types.h>
>  #include <grub/util/misc.h>
>  #include <grub/device.h>
> +#include <grub/i18n.h>
>  #include <grub/disk.h>
>  #include <grub/file.h>
>  #include <grub/fs.h>
> @@ -49,6 +50,8 @@
>  #define _GNU_SOURCE	1
>  #include <getopt.h>
> =20
> +#include "progname.h"
> +
>  /* This program fills in various fields inside of the 'boot' and 'core=
'
>   * image files.
>   *
> @@ -419,7 +422,7 @@
>    -v, --verbose           print verbose messages\n\
>  \n\
>  Report bugs to <%s>.\n\
> -", program_name
> +", program_name,
>  	    DEFAULT_BOOT_FILE, DEFAULT_CORE_FILE, DEFAULT_DIRECTORY,
>  	    DEFAULT_DEVICE_MAP, PACKAGE_BUGREPORT);
> =20
>
>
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



--------------enig29903E5FC0D170413921E252
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksXoFQACgkQNak7dOguQgkfgQD+OfSjRmIc/ZhkVtMOqi3Ocpzn
yppSnHdsgQq0VdvjzzMA/Rij6TWq8eHZKIGyQCgiBSJZykx6DDC0GAbwMinScbUr
=wmzo
-----END PGP SIGNATURE-----

--------------enig29903E5FC0D170413921E252--


