Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 85251CA0EEB
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 20:30:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upBvX-0001du-PE; Thu, 21 Aug 2025 16:30:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1upBvW-0001d5-Fj
 for grub-devel@gnu.org; Thu, 21 Aug 2025 16:30:26 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1upBvS-00077q-Cp
 for grub-devel@gnu.org; Thu, 21 Aug 2025 16:30:26 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-33548abffdcso10145561fa.0
 for <grub-devel@gnu.org>; Thu, 21 Aug 2025 13:30:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755808218; x=1756413018; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=uKLNaGH4LCVRPRklD+doESBH5SqZA5iFOvls3RZGWWE=;
 b=RXwq0ib4ycY3fVfyEnkqv0+Q/NIus2GvHjp4XaYYqi7XAiy0OO8h35RdQP/O7QjAXb
 s1p+qbTWbah0hP/1X14eI1VWAOTcZwLq18yo7Uf6MT2zyTKSefAFOabrRZARpi8ZG90f
 zhJbs4B1GZSeYMYTd4olCChVCc+POte0lmT+7Aws4JVbfztYgzToucZChuIglAU/rQmO
 Czu35UssLSXQp9TCqvGEqdPDiX2zmiV5Ye1JElaYiW3NfInnAW1G05/yra6dcyr/HoIi
 XaoKHWqJGuH4CLdqQaatQqrzyg27VF27wv2/4JjRfcPa3OCfA0Fv94p3Cul7ANAIwtrF
 sS3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755808218; x=1756413018;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=uKLNaGH4LCVRPRklD+doESBH5SqZA5iFOvls3RZGWWE=;
 b=iuQhpRcmX6n0cpElTMHlwtZlwuqdaiD87DqedGewCPjvXeebvmnWCvjjRlepOs9a9w
 td+6AyYl0OvxClZZ/C4dZDiqifTyRGX04Kbngh4xQBfEticbeUjSmQbjzWXkcqA1uBMv
 7yZ9sGJz0Uml/D+tjjocZIZdOkein3PuQtGVoMhoqJU9I5ltqvMi/lXlnQPPHzPGGeaG
 zQds6YVM1tJ0xYQcqbY5QmA2hB1XpM6tIrGzQgTUO/iIURjS+D/8XAFJl+gqoPkIspaf
 1NRcF260vimaanUyOExNZ3IdTdmvJwBnEcG+x/pcuw8IBiWmPezA7RKLX3oL/IFL7GHz
 kW7A==
X-Gm-Message-State: AOJu0YzxLzKWyiMqOP98YkCbGSwj6F/Gt3ar1ouvIK4lgOrUQ6GphoTl
 7O5v3OBjjSuyb2CSjkzNqgsrwPd2dBEQjBXGFWx0kknOAufI/VCkS0kyKxm7eXeoJzmondNMo42
 JgI4lcvadzFKy6oaPGZS9I9fn2OTgTXI=
X-Gm-Gg: ASbGnctQNsmBdzChIpdYtgQSeHJeXfiZFmNr2rfoLQA5NZMM1oT5/Gqy9WuOlytKOjc
 05dwtKiw9K8Ipl8Em8b61qIN7FWC+H8lE6fnJb+5KVQIBIQA98ol2b/lR8bLHN0mXMxuo+eY+cf
 fEpySCksri4ppsRbpZjEw1KzvCiCRZ3vLJTc65/qAA2/hRswg5qh87DRdZphdMGIh3ZrRrFswBL
 w3dDA==
X-Google-Smtp-Source: AGHT+IG9MAjKG0hdiJyxN7CniapIQ5JLH364/V6unw/gWGtMiL/72TwzfKObxpmwrsVY0OxmW+IvazHWMMTDqnP5AXc=
X-Received: by 2002:a05:651c:41d5:b0:335:40e6:d051 with SMTP id
 38308e7fff4ca-33650fa9009mr1383991fa.44.1755808217268; Thu, 21 Aug 2025
 13:30:17 -0700 (PDT)
MIME-Version: 1.0
References: <20250806071630.23984-1-glin@suse.com>
 <20250806071630.23984-5-glin@suse.com>
In-Reply-To: <20250806071630.23984-5-glin@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 21 Aug 2025 23:30:04 +0300
X-Gm-Features: Ac12FXzkLOYZKIUcLbfVgeEZRuwk8zJgSIPcRgD_j4esbyjqA21WOqQXVLHxRlk
Message-ID: <CAEaD8JO3P35ZuwwB6y1x-yAanyD_RBaxj8ctof+1vw6y4rB7QA@mail.gmail.com>
Subject: Re: [PATCH v2 4/9] argon2: Introduce grub_crypto_argon2()
To: Gary Lin <glin@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, 
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>, 
 Waldemar Brodkorb <wbx@openadk.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x232.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============6687040183134613319=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6687040183134613319==
Content-Type: multipart/alternative; boundary="0000000000001584f4063ce5f548"

--0000000000001584f4063ce5f548
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Looks good. Reviewed-by: Vladimir Serbinenko <phcoder@gmail.com>

Regards
Vladimir 'phcoder' Serbinenko

Le mer. 6 ao=C3=BBt 2025, 10:16, Gary Lin <glin@suse.com> a =C3=A9crit :

> This commit introduces grub_crypto_argon2() which leverages the
> '_gcry_kdf_*' functions from libgcrypt to provide Argon2 support.
>
> Due to the dependency of the '_gcry_kdf_*' functions, the order of
> 'ldadd' entries have to be tweaked in Makefile.util.def so that the
> linker can discover those functions.
>
> Signed-off-by: Gary Lin <glin@suse.com>
> ---
>  Makefile.util.def           | 19 +++++++-------
>  grub-core/Makefile.core.def |  5 ++++
>  grub-core/lib/argon2.c      | 52 +++++++++++++++++++++++++++++++++++++
>  include/grub/crypto.h       |  9 +++++++
>  4 files changed, 76 insertions(+), 9 deletions(-)
>  create mode 100644 grub-core/lib/argon2.c
>
> diff --git a/Makefile.util.def b/Makefile.util.def
> index 038253b37..820897bff 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
> @@ -43,6 +43,7 @@ library =3D {
>    common =3D grub-core/disk/key_protector.c;
>    common =3D grub-core/disk/cryptodisk.c;
>    common =3D grub-core/disk/AFSplitter.c;
> +  common =3D grub-core/lib/argon2.c;
>    common =3D grub-core/lib/pbkdf2.c;
>    common =3D grub-core/commands/extcmd.c;
>    common =3D grub-core/lib/arg.c;
> @@ -225,8 +226,8 @@ program =3D {
>    cflags =3D '-I$(srcdir)/grub-core/lib/tss2
> -I$(srcdir)/grub-core/commands/tpm2_key_protector';
>
>    ldadd =3D libgrubmods.a;
> -  ldadd =3D libgrubgcry.a;
>    ldadd =3D libgrubkern.a;
> +  ldadd =3D libgrubgcry.a;
>    ldadd =3D grub-core/lib/gnulib/libgnu.a;
>    ldadd =3D '$(LIBTASN1)';
>    ldadd =3D '$(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR=
)
> $(LIBGEOM)';
> @@ -323,8 +324,8 @@ program =3D {
>    common =3D grub-core/osdep/init.c;
>
>    ldadd =3D libgrubmods.a;
> -  ldadd =3D libgrubgcry.a;
>    ldadd =3D libgrubkern.a;
> +  ldadd =3D libgrubgcry.a;
>    ldadd =3D grub-core/lib/gnulib/libgnu.a;
>    ldadd =3D '$(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR=
)
> $(LIBGEOM)';
>  };
> @@ -378,8 +379,8 @@ program =3D {
>    common =3D grub-core/osdep/init.c;
>
>    ldadd =3D libgrubmods.a;
> -  ldadd =3D libgrubgcry.a;
>    ldadd =3D libgrubkern.a;
> +  ldadd =3D libgrubgcry.a;
>    ldadd =3D grub-core/lib/gnulib/libgnu.a;
>    ldadd =3D '$(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR=
)
> $(LIBGEOM)';
>  };
> @@ -466,8 +467,8 @@ program =3D {
>    common =3D grub-core/kern/emu/argp_common.c;
>
>    ldadd =3D libgrubmods.a;
> -  ldadd =3D libgrubgcry.a;
>    ldadd =3D libgrubkern.a;
> +  ldadd =3D libgrubgcry.a;
>    ldadd =3D grub-core/lib/gnulib/libgnu.a;
>    ldadd =3D '$(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR=
)
> $(LIBGEOM)';
>  };
> @@ -605,8 +606,8 @@ program =3D {
>
>    ldadd =3D '$(LIBLZMA)';
>    ldadd =3D libgrubmods.a;
> -  ldadd =3D libgrubgcry.a;
>    ldadd =3D libgrubkern.a;
> +  ldadd =3D libgrubgcry.a;
>    ldadd =3D grub-core/lib/gnulib/libgnu.a;
>    ldadd =3D '$(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR=
)
> $(LIBGEOM)';
>
> @@ -691,8 +692,8 @@ program =3D {
>
>    ldadd =3D '$(LIBLZMA)';
>    ldadd =3D libgrubmods.a;
> -  ldadd =3D libgrubgcry.a;
>    ldadd =3D libgrubkern.a;
> +  ldadd =3D libgrubgcry.a;
>    ldadd =3D grub-core/lib/gnulib/libgnu.a;
>    ldadd =3D '$(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR=
)
> $(LIBGEOM)';
>  };
> @@ -1400,8 +1401,8 @@ program =3D {
>    common =3D grub-core/kern/emu/argp_common.c;
>
>    ldadd =3D libgrubmods.a;
> -  ldadd =3D libgrubgcry.a;
>    ldadd =3D libgrubkern.a;
> +  ldadd =3D libgrubgcry.a;
>    ldadd =3D grub-core/lib/gnulib/libgnu.a;
>    ldadd =3D '$(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM=
)';
>  };
> @@ -1434,8 +1435,8 @@ program =3D {
>    common =3D grub-core/osdep/init.c;
>
>    ldadd =3D libgrubmods.a;
> -  ldadd =3D libgrubgcry.a;
>    ldadd =3D libgrubkern.a;
> +  ldadd =3D libgrubgcry.a;
>    ldadd =3D grub-core/lib/gnulib/libgnu.a;
>    ldadd =3D '$(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM=
)';
>  };
> @@ -1463,8 +1464,8 @@ program =3D {
>    common =3D grub-core/osdep/init.c;
>
>    ldadd =3D libgrubmods.a;
> -  ldadd =3D libgrubgcry.a;
>    ldadd =3D libgrubkern.a;
> +  ldadd =3D libgrubgcry.a;
>    ldadd =3D grub-core/lib/gnulib/libgnu.a;
>    ldadd =3D '$(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM=
)';
>  };
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index b3f71196a..16166b1ed 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -1694,6 +1694,11 @@ module =3D {
>    common =3D lib/pbkdf2.c;
>  };
>
> +module =3D {
> +  name =3D argon2;
> +  common =3D lib/argon2.c;
> +};
> +
>  module =3D {
>    name =3D relocator;
>    common =3D lib/relocator.c;
> diff --git a/grub-core/lib/argon2.c b/grub-core/lib/argon2.c
> new file mode 100644
> index 000000000..12ad7ad1c
> --- /dev/null
> +++ b/grub-core/lib/argon2.c
> @@ -0,0 +1,52 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2025  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/crypto.h>
> +#include <grub/dl.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +gcry_err_code_t
> +grub_crypto_argon2 (int subalgo,
> +                   const unsigned long *param, unsigned int paramlen,
> +                   const void *password, grub_size_t passwordlen,
> +                   const void *salt, grub_size_t saltlen,
> +                   const void *key, grub_size_t keylen,
> +                   const void *ad, grub_size_t adlen,
> +                   grub_size_t resultlen, void *result)
> +{
> +  gcry_kdf_hd_t hd =3D {0};
> +  gpg_err_code_t err;
> +
> +  if (saltlen =3D=3D 0)
> +    return GPG_ERR_INV_VALUE;
> +
> +  err =3D _gcry_kdf_open (&hd, GRUB_GCRY_KDF_ARGON2, subalgo, param,
> paramlen,
> +                       password, passwordlen, salt, saltlen, key, keylen=
,
> +                       ad, adlen);
> +  if (err !=3D GPG_ERR_NO_ERROR)
> +    return err;
> +
> +  err =3D _gcry_kdf_compute (hd, NULL);
> +  if (err =3D=3D GPG_ERR_NO_ERROR)
> +    err =3D _gcry_kdf_final (hd, resultlen, result);
> +
> +  _gcry_kdf_close (hd);
> +
> +  return err;
> +}
> diff --git a/include/grub/crypto.h b/include/grub/crypto.h
> index d323f00ce..c6eb8b2d2 100644
> --- a/include/grub/crypto.h
> +++ b/include/grub/crypto.h
> @@ -573,6 +573,15 @@ grub_crypto_pbkdf2 (const struct gcry_md_spec *md,
>                     unsigned int c,
>                     grub_uint8_t *DK, grub_size_t dkLen);
>
> +gcry_err_code_t
> +grub_crypto_argon2 (int subalgo,
> +                   const unsigned long *param, unsigned int paramlen,
> +                   const void *password, grub_size_t passwordlen,
> +                   const void *salt, grub_size_t saltlen,
> +                   const void *key, grub_size_t keylen,
> +                   const void *ad, grub_size_t adlen,
> +                   grub_size_t resultlen, void *result);
> +
>  int
>  grub_crypto_memcmp (const void *a, const void *b, grub_size_t n);
>
> --
> 2.43.0
>
>

--0000000000001584f4063ce5f548
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Looks good. Reviewed-by: Vladimir Serbinenko &lt;<a =
href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</div><div><br><=
/div><div data-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcod=
er&#39; Serbinenko<br></div></div><br><div class=3D"gmail_quote gmail_quote=
_container"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 6 ao=C3=BBt 2025,=
 10:16, Gary Lin &lt;<a href=3D"mailto:glin@suse.com">glin@suse.com</a>&gt;=
 a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">This commit in=
troduces grub_crypto_argon2() which leverages the<br>
&#39;_gcry_kdf_*&#39; functions from libgcrypt to provide Argon2 support.<b=
r>
<br>
Due to the dependency of the &#39;_gcry_kdf_*&#39; functions, the order of<=
br>
&#39;ldadd&#39; entries have to be tweaked in Makefile.util.def so that the=
<br>
linker can discover those functions.<br>
<br>
Signed-off-by: Gary Lin &lt;<a href=3D"mailto:glin@suse.com" target=3D"_bla=
nk" rel=3D"noreferrer">glin@suse.com</a>&gt;<br>
---<br>
=C2=A0Makefile.util.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 19 ++++++=
+-------<br>
=C2=A0grub-core/Makefile.core.def |=C2=A0 5 ++++<br>
=C2=A0grub-core/lib/argon2.c=C2=A0 =C2=A0 =C2=A0 | 52 +++++++++++++++++++++=
++++++++++++++++<br>
=C2=A0include/grub/crypto.h=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 9 +++++++<br>
=C2=A04 files changed, 76 insertions(+), 9 deletions(-)<br>
=C2=A0create mode 100644 grub-core/lib/argon2.c<br>
<br>
diff --git a/Makefile.util.def b/Makefile.util.def<br>
index 038253b37..820897bff 100644<br>
--- a/Makefile.util.def<br>
+++ b/Makefile.util.def<br>
@@ -43,6 +43,7 @@ library =3D {<br>
=C2=A0 =C2=A0common =3D grub-core/disk/key_protector.c;<br>
=C2=A0 =C2=A0common =3D grub-core/disk/cryptodisk.c;<br>
=C2=A0 =C2=A0common =3D grub-core/disk/AFSplitter.c;<br>
+=C2=A0 common =3D grub-core/lib/argon2.c;<br>
=C2=A0 =C2=A0common =3D grub-core/lib/pbkdf2.c;<br>
=C2=A0 =C2=A0common =3D grub-core/commands/extcmd.c;<br>
=C2=A0 =C2=A0common =3D grub-core/lib/arg.c;<br>
@@ -225,8 +226,8 @@ program =3D {<br>
=C2=A0 =C2=A0cflags =3D &#39;-I$(srcdir)/grub-core/lib/tss2 -I$(srcdir)/gru=
b-core/commands/tpm2_key_protector&#39;;<br>
<br>
=C2=A0 =C2=A0ldadd =3D libgrubmods.a;<br>
-=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D libgrubkern.a;<br>
+=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D grub-core/lib/gnulib/libgnu.a;<br>
=C2=A0 =C2=A0ldadd =3D &#39;$(LIBTASN1)&#39;;<br>
=C2=A0 =C2=A0ldadd =3D &#39;$(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS)=
 $(LIBNVPAIR) $(LIBGEOM)&#39;;<br>
@@ -323,8 +324,8 @@ program =3D {<br>
=C2=A0 =C2=A0common =3D grub-core/osdep/init.c;<br>
<br>
=C2=A0 =C2=A0ldadd =3D libgrubmods.a;<br>
-=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D libgrubkern.a;<br>
+=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D grub-core/lib/gnulib/libgnu.a;<br>
=C2=A0 =C2=A0ldadd =3D &#39;$(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS)=
 $(LIBNVPAIR) $(LIBGEOM)&#39;;<br>
=C2=A0};<br>
@@ -378,8 +379,8 @@ program =3D {<br>
=C2=A0 =C2=A0common =3D grub-core/osdep/init.c;<br>
<br>
=C2=A0 =C2=A0ldadd =3D libgrubmods.a;<br>
-=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D libgrubkern.a;<br>
+=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D grub-core/lib/gnulib/libgnu.a;<br>
=C2=A0 =C2=A0ldadd =3D &#39;$(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS)=
 $(LIBNVPAIR) $(LIBGEOM)&#39;;<br>
=C2=A0};<br>
@@ -466,8 +467,8 @@ program =3D {<br>
=C2=A0 =C2=A0common =3D grub-core/kern/emu/argp_common.c;<br>
<br>
=C2=A0 =C2=A0ldadd =3D libgrubmods.a;<br>
-=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D libgrubkern.a;<br>
+=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D grub-core/lib/gnulib/libgnu.a;<br>
=C2=A0 =C2=A0ldadd =3D &#39;$(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS)=
 $(LIBNVPAIR) $(LIBGEOM)&#39;;<br>
=C2=A0};<br>
@@ -605,8 +606,8 @@ program =3D {<br>
<br>
=C2=A0 =C2=A0ldadd =3D &#39;$(LIBLZMA)&#39;;<br>
=C2=A0 =C2=A0ldadd =3D libgrubmods.a;<br>
-=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D libgrubkern.a;<br>
+=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D grub-core/lib/gnulib/libgnu.a;<br>
=C2=A0 =C2=A0ldadd =3D &#39;$(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS)=
 $(LIBNVPAIR) $(LIBGEOM)&#39;;<br>
<br>
@@ -691,8 +692,8 @@ program =3D {<br>
<br>
=C2=A0 =C2=A0ldadd =3D &#39;$(LIBLZMA)&#39;;<br>
=C2=A0 =C2=A0ldadd =3D libgrubmods.a;<br>
-=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D libgrubkern.a;<br>
+=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D grub-core/lib/gnulib/libgnu.a;<br>
=C2=A0 =C2=A0ldadd =3D &#39;$(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS)=
 $(LIBNVPAIR) $(LIBGEOM)&#39;;<br>
=C2=A0};<br>
@@ -1400,8 +1401,8 @@ program =3D {<br>
=C2=A0 =C2=A0common =3D grub-core/kern/emu/argp_common.c;<br>
<br>
=C2=A0 =C2=A0ldadd =3D libgrubmods.a;<br>
-=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D libgrubkern.a;<br>
+=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D grub-core/lib/gnulib/libgnu.a;<br>
=C2=A0 =C2=A0ldadd =3D &#39;$(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAI=
R) $(LIBGEOM)&#39;;<br>
=C2=A0};<br>
@@ -1434,8 +1435,8 @@ program =3D {<br>
=C2=A0 =C2=A0common =3D grub-core/osdep/init.c;<br>
<br>
=C2=A0 =C2=A0ldadd =3D libgrubmods.a;<br>
-=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D libgrubkern.a;<br>
+=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D grub-core/lib/gnulib/libgnu.a;<br>
=C2=A0 =C2=A0ldadd =3D &#39;$(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAI=
R) $(LIBGEOM)&#39;;<br>
=C2=A0};<br>
@@ -1463,8 +1464,8 @@ program =3D {<br>
=C2=A0 =C2=A0common =3D grub-core/osdep/init.c;<br>
<br>
=C2=A0 =C2=A0ldadd =3D libgrubmods.a;<br>
-=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D libgrubkern.a;<br>
+=C2=A0 ldadd =3D libgrubgcry.a;<br>
=C2=A0 =C2=A0ldadd =3D grub-core/lib/gnulib/libgnu.a;<br>
=C2=A0 =C2=A0ldadd =3D &#39;$(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAI=
R) $(LIBGEOM)&#39;;<br>
=C2=A0};<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index b3f71196a..16166b1ed 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -1694,6 +1694,11 @@ module =3D {<br>
=C2=A0 =C2=A0common =3D lib/pbkdf2.c;<br>
=C2=A0};<br>
<br>
+module =3D {<br>
+=C2=A0 name =3D argon2;<br>
+=C2=A0 common =3D lib/argon2.c;<br>
+};<br>
+<br>
=C2=A0module =3D {<br>
=C2=A0 =C2=A0name =3D relocator;<br>
=C2=A0 =C2=A0common =3D lib/relocator.c;<br>
diff --git a/grub-core/lib/argon2.c b/grub-core/lib/argon2.c<br>
new file mode 100644<br>
index 000000000..12ad7ad1c<br>
--- /dev/null<br>
+++ b/grub-core/lib/argon2.c<br>
@@ -0,0 +1,52 @@<br>
+/*<br>
+ *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
+ *=C2=A0 Copyright (C) 2025=C2=A0 Free Software Foundation, Inc.<br>
+ *<br>
+ *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
+ *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
+ *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
+ *=C2=A0 (at your option) any later version.<br>
+ *<br>
+ *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
+ *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
+ *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
+ *=C2=A0 GNU General Public License for more details.<br>
+ *<br>
+ *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
+ *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
+ */<br>
+<br>
+#include &lt;grub/crypto.h&gt;<br>
+#include &lt;grub/dl.h&gt;<br>
+<br>
+GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
+<br>
+gcry_err_code_t<br>
+grub_crypto_argon2 (int subalgo,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const=
 unsigned long *param, unsigned int paramlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const=
 void *password, grub_size_t passwordlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const=
 void *salt, grub_size_t saltlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const=
 void *key, grub_size_t keylen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const=
 void *ad, grub_size_t adlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_=
size_t resultlen, void *result)<br>
+{<br>
+=C2=A0 gcry_kdf_hd_t hd =3D {0};<br>
+=C2=A0 gpg_err_code_t err;<br>
+<br>
+=C2=A0 if (saltlen =3D=3D 0)<br>
+=C2=A0 =C2=A0 return GPG_ERR_INV_VALUE;<br>
+<br>
+=C2=A0 err =3D _gcry_kdf_open (&amp;hd, GRUB_GCRY_KDF_ARGON2, subalgo, par=
am, paramlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0password, passwordlen, salt, saltlen, key, keylen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0ad, adlen);<br>
+=C2=A0 if (err !=3D GPG_ERR_NO_ERROR)<br>
+=C2=A0 =C2=A0 return err;<br>
+<br>
+=C2=A0 err =3D _gcry_kdf_compute (hd, NULL);<br>
+=C2=A0 if (err =3D=3D GPG_ERR_NO_ERROR)<br>
+=C2=A0 =C2=A0 err =3D _gcry_kdf_final (hd, resultlen, result);<br>
+<br>
+=C2=A0 _gcry_kdf_close (hd);<br>
+<br>
+=C2=A0 return err;<br>
+}<br>
diff --git a/include/grub/crypto.h b/include/grub/crypto.h<br>
index d323f00ce..c6eb8b2d2 100644<br>
--- a/include/grub/crypto.h<br>
+++ b/include/grub/crypto.h<br>
@@ -573,6 +573,15 @@ grub_crypto_pbkdf2 (const struct gcry_md_spec *md,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 unsig=
ned int c,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_=
uint8_t *DK, grub_size_t dkLen);<br>
<br>
+gcry_err_code_t<br>
+grub_crypto_argon2 (int subalgo,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const=
 unsigned long *param, unsigned int paramlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const=
 void *password, grub_size_t passwordlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const=
 void *salt, grub_size_t saltlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const=
 void *key, grub_size_t keylen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const=
 void *ad, grub_size_t adlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_=
size_t resultlen, void *result);<br>
+<br>
=C2=A0int<br>
=C2=A0grub_crypto_memcmp (const void *a, const void *b, grub_size_t n);<br>
<br>
-- <br>
2.43.0<br>
<br>
</blockquote></div>

--0000000000001584f4063ce5f548--


--===============6687040183134613319==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6687040183134613319==--

