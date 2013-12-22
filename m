Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VuoxR-0007uy-Hp
	for mharc-grub-devel@gnu.org; Sun, 22 Dec 2013 14:45:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44961)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VuoxJ-0007ua-Ub
	for grub-devel@gnu.org; Sun, 22 Dec 2013 14:45:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VuoxD-0001bo-Cc
	for grub-devel@gnu.org; Sun, 22 Dec 2013 14:44:53 -0500
Received: from mail-ea0-f172.google.com ([209.85.215.172]:47174)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VuoxD-0001bk-5Z
	for grub-devel@gnu.org; Sun, 22 Dec 2013 14:44:47 -0500
Received: by mail-ea0-f172.google.com with SMTP id q10so1706905ead.31
	for <grub-devel@gnu.org>; Sun, 22 Dec 2013 11:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=+lg1uUvrtUqXiB9JdKTRt2d4iQnSOMB2KoqW0T5HFH0=;
	b=dZn69PjTmFuXTxvbMiH642AGtQE5XBttuBaXaT9nBfVfZVMpsFdc6yFGKul012Cubw
	3V+OgsGAu+YKgI9b/jQ6L8HNHl0s+xwcXAht8r0+fdv6SlvgyFAcIcdF8BjUtarYtIdA
	gXh5EtRRk2GbUMsGS7R521G2zxnuzj6nOCu5W7vMYToLs69H75uVyS0ERw7v/XY4HAg3
	oSkXh+r1tACQV7qLtYUV1e68AOrNFG59kd8h/YjEKnPSUG7LZkzkGjeZe1d7DclBKC4O
	fmZLoI195gNKvmARobmRWb2+Mq8uNN1SRA19lpWxoxsMWKQIj3M63pkDWKIFDNLqnrA9
	HnKA==
X-Received: by 10.14.204.135 with SMTP id h7mr3993048eeo.104.1387741450543;
	Sun, 22 Dec 2013 11:44:10 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85]) by mx.google.com with ESMTPSA id
	o47sm39080573eem.21.2013.12.22.11.44.08 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 22 Dec 2013 11:44:08 -0800 (PST)
Message-ID: <52B74108.4020005@gmail.com>
Date: Sun, 22 Dec 2013 20:44:08 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] grub-mkconfig: fix Xen platform conditions
References: <1387740987-15647-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1387740987-15647-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="HFxdgan1Vg4KsS3Op8Js1dn7S2WucpUfI"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.215.172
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
X-List-Received-Date: Sun, 22 Dec 2013 19:45:00 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--HFxdgan1Vg4KsS3Op8Js1dn7S2WucpUfI
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 22.12.2013 20:36, Andrey Borzenkov wrote:
> ---
>  util/grub-mkconfig.in | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
> index fe33092..02a455e 100644
> --- a/util/grub-mkconfig.in
> +++ b/util/grub-mkconfig.in
> @@ -284,9 +284,9 @@ for i in "${grub_mkconfig_dir}"/* ; do
>  		      xx86)
>  			  echo "if [ x\"\$grub_platform\" !=3D xxen \\(  x\"\$grub_cpu\" =3D=
 xi386 -o x\"\$grub_cpu\" =3D xx86_64 -o x\"\$grub_platform\" =3D x \\) ]=
; then" ;;
>  		      xi386-xen-pae)
> -			  echo "if [ x\"\$grub_cpu-\$grub_platform\" =3D xi386-xen -o x\"\$=
grub_cpu-\$grub_platform\" =3D x ]; then" ;;
> +			  echo "if [ x\"\$grub_cpu-\$grub_platform\" =3D xi386-xen -o x\"\$=
grub_cpu-\$grub_platform\" =3D x- ]; then" ;;
>  		      xx86_64-xen)
> -			  echo "if [ x\"\$grub_cpu-\$grub_platform\" =3D xx86_64-xen -o x\"=
\$grub_cpu-\$grub_platform\" =3D x ]; then" ;;
> +			  echo "if [ x\"\$grub_cpu-\$grub_platform\" =3D xx86_64-xen -o x\"=
\$grub_cpu-\$grub_platform\" =3D x- ]; then" ;;
>  		      *)
>  			  echo "if [ x\"\$grub_cpu\" =3D x$platform -o x\"\$grub_platform\"=
 =3D x ]; then" ;;
>  		  esac
>=20
Nice catch. Go ahead.


--HFxdgan1Vg4KsS3Op8Js1dn7S2WucpUfI
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlK3QQgACgkQmBXlbbo5nOuVgAD/av7v/z7i48d8FxsZKjfotW4Q
MI/rSTCaoeXInO1W55oBAJsu34z8KOVeQSOfXqzS0Fh3fYjy/4+yNbTh65Sy2Zgp
=Dzpj
-----END PGP SIGNATURE-----

--HFxdgan1Vg4KsS3Op8Js1dn7S2WucpUfI--

