Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1guffy-0000IT-Ln
	for mharc-grub-devel@gnu.org; Fri, 15 Feb 2019 10:45:18 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44378)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1guffv-0000GP-8F
	for grub-devel@gnu.org; Fri, 15 Feb 2019 10:45:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1guffs-0002Pr-Ud
	for grub-devel@gnu.org; Fri, 15 Feb 2019 10:45:15 -0500
Received: from mail-pg1-x544.google.com ([2607:f8b0:4864:20::544]:35179)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1guffo-00029e-TP
	for grub-devel@gnu.org; Fri, 15 Feb 2019 10:45:09 -0500
Received: by mail-pg1-x544.google.com with SMTP id s198so4990177pgs.2
	for <grub-devel@gnu.org>; Fri, 15 Feb 2019 07:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:references:from:openpgp:autocrypt:cc:to:message-id:date
	:user-agent:mime-version:in-reply-to;
	bh=oRaFXHttD2y9TD5CFnkyeeEDNqCDXgJudJ4RSw7UT4M=;
	b=P3mTcqmMd4Y8OyeJgu3nsxAcoKgouQkSgKqnjmnGcqbGCrePW85K8XZI0c1wRlI/Ti
	XtbLqkWa4oDUmOWLEEQdSzUSBreazyQyKnBW66ahoSyCgLL7MxgSqE4AgSEqWhma7log
	VaDQVeB/8Cb5qLykVAbA3q64+u7U9BrDrxgu8R3qS2IOGeabRdcqrh8VRjNS/vFN4djt
	2Vk0vNXshpnxFFF0q3WmpKUZ/xTLnwYjJ8ZjcWLsXskXXTofUuQuL0yqbIRDWl1uDC58
	R6aqTqW8pV928jOLuXZeuujfLxsZGhnaQYJ2LswLcy4TkeOdWywQ9VzVePJse3rvcSs4
	gqag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:references:from:openpgp:autocrypt:cc:to
	:message-id:date:user-agent:mime-version:in-reply-to;
	bh=oRaFXHttD2y9TD5CFnkyeeEDNqCDXgJudJ4RSw7UT4M=;
	b=Xi0hmL2cPnNiOI8RBAIcCKPg90LzzV8AsH1cz1VqJV8BBu7q+Ml1dhUYkSbWn0wsvs
	rGS/h3i61HZGdUkzGnfd1EbAK2nsbTxEzGis7HpJNHkglgTbLOEv05FPGQ4TqXrsMfW9
	hyZeJhFmMJscoKIK211FYDLk+zwDGog/hM3Yu4tJMOAl3BdrkyytT8vsmt6rzUhl2wVg
	8FlMch0OIMQ681pMQAasc5eMyjLR/1YHQizDMMx75rn4+KSFXzh9ebSfpDI2iDvPEFtH
	lYZirqDwNLTmKcX6FwwOgjbaqGSG4qTy30I5bw409EAqHOYKKvoMg6mfRPfq6VmVdrgG
	mung==
X-Gm-Message-State: AHQUAubIzdlIMKTmShhXyP8tgMHoWWW6pBR7icuiWTdUNaTd0NYiNKUK
	S52HrhzU0CXxGMuD6Mo/eZkaN81G
X-Google-Smtp-Source: AHgI3IaXrfcMsVU6/IDqRJ5jbtefLFHHbNE0uFu9Nzx8FP3017KiwwFGlOP63GjggdHZxxAe52JZ9A==
X-Received: by 2002:a62:76c9:: with SMTP id
	r192mr10622623pfc.251.1550245503601; 
	Fri, 15 Feb 2019 07:45:03 -0800 (PST)
Received: from ?IPv6:2601:602:9c00:d33e:c9b1:7b2e:9b4d:f60b?
	([2601:602:9c00:d33e:c9b1:7b2e:9b4d:f60b])
	by smtp.googlemail.com with ESMTPSA id
	e6sm10320006pfe.59.2019.02.15.07.45.01
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 15 Feb 2019 07:45:02 -0800 (PST)
Subject: Re: [PATCH] Add knobs to allow non-initrd boot config
References: <965deef9-d8fa-44ae-1217-3f547f8eafb7@molgen.mpg.de>
From: Nick Vinson <nvinson234@gmail.com>
Openpgp: preference=signencrypt
Autocrypt: addr=nvinson234@gmail.com; prefer-encrypt=mutual; keydata=
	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
Cc: grub-devel@gnu.org
To: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <586b8665-9cd7-e09a-1db9-95dd80b3c05b@gmail.com>
Date: Fri, 15 Feb 2019 07:44:55 -0800
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.5.0
MIME-Version: 1.0
In-Reply-To: <965deef9-d8fa-44ae-1217-3f547f8eafb7@molgen.mpg.de>
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="ukeCf7jlrdEDlseGiwl5azZGq5LQo9oC3"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::544
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 15 Feb 2019 15:45:16 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--ukeCf7jlrdEDlseGiwl5azZGq5LQo9oC3
Content-Type: multipart/mixed; boundary="wFTyAtHnEmzgGW1yhlC5QYUoPw7Vj1oZd";
 protected-headers="v1"
From: Nick Vinson <nvinson234@gmail.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: grub-devel@gnu.org
Message-ID: <586b8665-9cd7-e09a-1db9-95dd80b3c05b@gmail.com>
Subject: Re: [PATCH] Add knobs to allow non-initrd boot config
References: <965deef9-d8fa-44ae-1217-3f547f8eafb7@molgen.mpg.de>
In-Reply-To: <965deef9-d8fa-44ae-1217-3f547f8eafb7@molgen.mpg.de>

--wFTyAtHnEmzgGW1yhlC5QYUoPw7Vj1oZd
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

Paul,

Let me start of by saying that I am a contributor and do not have any
authority to approve or deny patches to GRUB.  That said I do have a few
comments below that I would like for you to consider.

On 2/15/19 3:07 AM, Paul Menzel wrote:
> Date: Thu, 10 Nov 2016 13:44:25 -0500
>=20
> Add GRUB_FORCE_PARTUUID and GRUB_DISABLE_INITRD configuration knobs to =
allow
> users to generate GRUB menu entries booting directly to the kernel, wit=
hout
> using an initramfs.
>=20
> Signed-off-by: Mathieu Trudel-Lapierre <mathieu.trudel-lapierre@canonic=
al.com>
> [1. Upstream patch from Ubuntu repository
>     https://code.launchpad.net/ubuntu/+source/grub2
>  2. Fix typo s/Then/When/]
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
> ---
>  docs/grub.texi          | 13 +++++++++++++
>  util/grub-mkconfig.in   |  4 +++-
>  util/grub.d/10_linux.in | 11 +++++++++--
>  3 files changed, 25 insertions(+), 3 deletions(-)
>=20
> diff --git a/docs/grub.texi b/docs/grub.texi
> index ecaba9d5c..6520d9f87 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -1522,6 +1522,19 @@ This option may be set to a list of GRUB module =
names separated by spaces.
>  Each module will be loaded as early as possible, at the start of
>  @file{grub.cfg}.
> =20
> +@item GRUB_FORCE_PARTUUID
> +This option forces the root disk entry to be the specified PARTUUID in=
stead
> +of whatever would be used instead. This is useful when you control the=

> +partitioning of the disk but cannot guarantee what the actual hardware=
 will
> +be, for example in virtual machine images.
> +Setting this option to @samp{12345678-01} will produce:
> +root=3DPARTUUID=3D12345678-01
>=20
> +@item GRUB_DISABLE_INITRD
> +When set to @samp{true}, this option prevents an initrd to be used at =
boot
> +time, regardless of whether one is detected or not. @command{grub-mkco=
nfig}
> +will therefore not generate any initrd lines.
> +
>  @end table
> =20
>  The following options are still accepted for compatibility with existi=
ng
> diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
> index 33332360e..265cf959b 100644
> --- a/util/grub-mkconfig.in
> +++ b/util/grub-mkconfig.in
> @@ -238,7 +238,9 @@ export GRUB_DEFAULT \
>    GRUB_ENABLE_CRYPTODISK \
>    GRUB_BADRAM \
>    GRUB_OS_PROBER_SKIP_LIST \
> -  GRUB_DISABLE_SUBMENU
> +  GRUB_DISABLE_SUBMENU \
> +  GRUB_FORCE_PARTUUID \
> +  GRUB_DISABLE_INITRD
> =20
>  if test "x${grub_cfg}" !=3D "x"; then
>    rm -f "${grub_cfg}.new"
> diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> index 4532266be..d4498f106 100644
> --- a/util/grub.d/10_linux.in
> +++ b/util/grub.d/10_linux.in
> @@ -139,11 +139,18 @@ linux_entry ()
>      printf '%s\n' "${prepare_boot_cache}" | sed "s/^/$submenu_indentat=
ion/"
>    fi
>    message=3D"$(gettext_printf "Loading Linux %s ..." ${version})"
> -  sed "s/^/$submenu_indentation/" << EOF
> +  if [ x"$GRUB_FORCE_PARTUUID" =3D x ]; then
> +    sed "s/^/$submenu_indentation/" << EOF

Since grub has the option GRUB_DISABLE_LINUX_PARTUUID which is expected
to control whether `root=3DPARTUUID=3D...` is used, perhaps it would be
better to add something like:

GRUB_DEVICE_PARTUUID=3D${GRUB_FORCE_PARTUUID:-${GRUB_DEVICE_PARTUUID}}

near the beginning of 10_linux.in?

>  	echo	'$(echo "$message" | grub_quote)'
>  	linux	${rel_dirname}/${basename} root=3D${linux_root_device_thisversi=
on} ro ${args}
>  EOF
> -  if test -n "${initrd}" ; then
> +  else
> +    sed "s/^/$submenu_indentation/" << EOF
> +	echo	'$(echo "$message" | grub_quote)'
> +	linux	${rel_dirname}/${basename} root=3D$PARTUUID=3D${GRUB_FORCE_PART=
UUID} ro ${args}
> +EOF
> +  fi
> +  if test -n "${initrd}" && [ x"$GRUB_DISABLE_INITRD" !=3D xtrue ]; th=
en

Perhaps instead of an all-or-nothing approach something similar to how
the GRUB_EARLY_INITRD_LINUX_STOCK and GRUB_EARLY_INITRD_LINUX_CUSTOM
variables are used could be adopted?

My thinking here is a user could set something like
GRUB_INITRD_LINUX_STOCK=3D"" and GRUB_EARLY_INITRD_LINUX_STOCK=3D"".  Tha=
t
would allow for the same effect while also giving distros and users
greater flexibility in how early initrd and regular initrd images are nam=
ed.

This also allows early initrds to still be used without normal initrds
to load CPU microcode updates at boot without having to recompile the
kernel on update.

However, for GRUB_EARLY_INITRD_LINUX_STOCK, this might require a small
code change as

`if [ "x${GRUB_EARLY_INITRD_LINUX_STOCK}" =3D "x" ]; then`

would probably need to be something like

`if ["x${GRUB_EARLY_INITRD_LINUX_STOCK+is_set} =3D "x"]; then`.

Thanks,
Nicholas Vinson

>      # TRANSLATORS: ramdisk isn't identifier. Should be translated.
>      message=3D"$(gettext_printf "Loading initial ramdisk ...")"
>      initrd_path=3D
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20


--wFTyAtHnEmzgGW1yhlC5QYUoPw7Vj1oZd--

--ukeCf7jlrdEDlseGiwl5azZGq5LQo9oC3
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE18QFYzlwGKI8bhHQAGpoeGzkaOIFAlxm3n0ACgkQAGpoeGzk
aOJ65g//fDnc9EvQmoPD/XL3UNprXj/5Dcp6Y84+h/K9cjLdVQTk4rDvq0fXcZkp
VW6c4X4eCX1BXMUb48f2oIkECkfiQlks0yQFaz1k88oe15EdNkIeXRACVNzJ6CFI
Kznczp9cd9rrUhU6VS8X6diWpDHgXtkBzVdLeTlmrUsuPSOPgkHcpjHdQOnyZ0nJ
0hiUCdGh/ewyCWwIPRbK4mNjap1y0PSYU5gOxYj0suiZ/FPi2noSf3Cb+7Ff3pPX
+ZzwLky4dGeDKUQNyLpKyYL58j3YqJYvRYlTXidzm11F37tzP2+qD3EDbMJTqCM1
Bpc68f8uR3ZzeFGEmPxSuz9awbLL1oG3JJvDtGJ1h9RLpbBXiPItTlkKeD7pzMQS
Msm31Kp3I5A+Zs8Vn0NpBv9Lx1OfbqPDEWqNF9YSy3vBANRN8N881coWSSbVM6r9
KFxdVuymehonTyYCNq29ah9ICE7euSO+6b9D4o31/jGyIGxNqBg3FQuBaTzI5BUo
VuboHnDtaccBFTgFBqHuFEL/5rKBU/VMB1um3q0j+oFoJ0fDE+AxUY4xZsqqY/zB
WDqYkAB3oj2lvCuXXgsXaG2JhmGwRV/MDMqpPgt0F/ODV8Yfo2U9VNGY8Wmb7a3q
87MsY4WBXA/kephHwI8ioA4sakSz0j0ZRr2bZcHI9E2t3hrXcco=
=qf1Q
-----END PGP SIGNATURE-----

--ukeCf7jlrdEDlseGiwl5azZGq5LQo9oC3--

