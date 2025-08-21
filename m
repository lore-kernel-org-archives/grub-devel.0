Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E7068CA0EFA
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 20:35:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upBzj-0003gX-Vw; Thu, 21 Aug 2025 16:34:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1upBzh-0003fn-VQ
 for grub-devel@gnu.org; Thu, 21 Aug 2025 16:34:46 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1upBzf-0007fE-9S
 for grub-devel@gnu.org; Thu, 21 Aug 2025 16:34:45 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-333f9160c21so10602251fa.2
 for <grub-devel@gnu.org>; Thu, 21 Aug 2025 13:34:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755808481; x=1756413281; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=caKR8SZpTpSL68eMH2kt3mvjQFUdwkmZIxzQ8QdBrFM=;
 b=MTlQ3OV2IuQKUfRrNP2KyjKteY1okh6xjWHnqbxGuB0FXj3+kVais3E2qLzx+EaUhS
 DuOhKbK+beMJwabR4i39P1q9ugAgEUVcMysrqGrHRwc9otaSutg0HcrZIMpkHYVCxTWv
 1l+yQaqXzK18CPmY4UVj02/Wj1k5yPyYR2drvMrgj9H4PauSSq1ledidaDiD1cZfgF4f
 7lIjwaGatVJ2u27uOD4JpMQGz2CPEnAe6AMnFehR32hNx/y+tE76Av29ZHig5dxFrRLf
 5nrVDu348XuA5br3PTAyTfDPZkJV6Szi4JjAKZEO0zPd3g87LZAx/DBwEUemvrQ6gGsT
 2lTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755808481; x=1756413281;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=caKR8SZpTpSL68eMH2kt3mvjQFUdwkmZIxzQ8QdBrFM=;
 b=h/nmLVEzpxWIDIdTDJhySo6+yau9tkmx+BXELzpqfDTp66ScIFi71JWr1y9TCLK8P7
 YpjCrrx0eZ7VBTXsS6WbyZeIO8iV96gWTgvBNy8PW2GeRLEVuYmiTFqniyoIfakF7/GX
 mZC4SWB7yzXyVvjwxmiBMfW487bwPKSljPXey6g6XuSrKda5HgGINTFXrtEGKb1ewS6P
 U0qa/XUOwkkGtOxPeZe3JUnepa1SaPS2OqYcaAW+0XYISbGes9VcPzy3XlaOQs39lRvW
 edD4QF7VAXZOBQs+paTDlUQKOndaJe+E82/6LowtliEaoTR2hVPHuDTsjW127ixasE43
 SGNw==
X-Gm-Message-State: AOJu0YzhIYVB629cZxWG1kiZENQB69lmthosve39IVlC/WYAa+c44cOU
 6ItFS0Apvmn/G9U03iUza+F27qkqiTbWnNMRTFqclJGaSmZjxNKFkZk4W4myPpzsyIjFZPYlcxP
 ZjZsPOA/Vk6WW1A7cxijAJ26UdiibOgOV7fImh1Q=
X-Gm-Gg: ASbGncs+uTFtrBGfiYEBilkpi3FjQ7osdWnCKkuL4Sz+phX8NEOvwFztV2O/tquInPn
 NEGtI5wIiDcTEpneEbgNtUYYnlIDt2cSuJsNRc2WVS9qEQHHNHIwzPa1qzSgNJtIneYb6WbK5g1
 X9I1p4K9OW2fKI4lw3/xfIeHoJtG0pfZEI0tnca3es9AVE9CdtzYDkOKc8RXDqhxDK/0kwYvu50
 uNakw==
X-Google-Smtp-Source: AGHT+IFyRhJWFj/Z4vuGwtrLJXgEEmZtp8P9Hq5TGEnOX6SJZTB2GfFCt7hJe51unasG9Xi7lCzRWl7jkFKq3b5H7VM=
X-Received: by 2002:a2e:9b8b:0:b0:32b:5a32:1849 with SMTP id
 38308e7fff4ca-33650f32ad6mr1134001fa.18.1755808481103; Thu, 21 Aug 2025
 13:34:41 -0700 (PDT)
MIME-Version: 1.0
References: <20250806071630.23984-1-glin@suse.com>
 <20250806071630.23984-7-glin@suse.com>
In-Reply-To: <20250806071630.23984-7-glin@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 21 Aug 2025 23:34:28 +0300
X-Gm-Features: Ac12FXzgPdQmIFsMe9vGYRXFRFLMdvoU1xdr_rp8agrYodqReeRgN9vcx64bdME
Message-ID: <CAEaD8JNHiSi5VXnjE-VLLb4OoANKDvkiGAuYxDUcd--FGF1bzA@mail.gmail.com>
Subject: Re: [PATCH v2 6/9] Integrate Argon2 tests into functional_test
To: Gary Lin <glin@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, 
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>, 
 Waldemar Brodkorb <wbx@openadk.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x233.google.com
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
Content-Type: multipart/mixed; boundary="===============9156258810352334452=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============9156258810352334452==
Content-Type: multipart/alternative; boundary="000000000000cf5444063ce60449"

--000000000000cf5444063ce60449
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Looks good. Reviewed-by: Vladimir Serbinenko<phcoder@gmail.com>

Regards
Vladimir 'phcoder' Serbinenko

Le mer. 6 ao=C3=BBt 2025, 10:16, Gary Lin <glin@suse.com> a =C3=A9crit :

> Refactor the Argon2 tests to enable the module build and integrate the
> tests into function_test.
>
> Signed-off-by: Gary Lin <glin@suse.com>
> Tested-By: Waldemar Brodkorb <wbx@openadk.org>
> ---
>  grub-core/Makefile.core.def           |   5 ++
>  grub-core/tests/argon2_test.c         | 104 +++++++++++++-------------
>  grub-core/tests/lib/functional_test.c |   1 +
>  3 files changed, 57 insertions(+), 53 deletions(-)
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 16166b1ed..fb96f92a5 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -2222,6 +2222,11 @@ module =3D {
>    common =3D tests/pbkdf2_test.c;
>  };
>
> +module =3D {
> +  name =3D argon2_test;
> +  common =3D tests/argon2_test.c;
> +};
> +
>  module =3D {
>    name =3D legacy_password_test;
>    common =3D tests/legacy_password_test.c;
> diff --git a/grub-core/tests/argon2_test.c b/grub-core/tests/argon2_test.=
c
> index d2f70166a..8318a0962 100644
> --- a/grub-core/tests/argon2_test.c
> +++ b/grub-core/tests/argon2_test.c
> @@ -1,23 +1,50 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2025 Free Software Foundation, Inc.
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
> +#include <grub/test.h>
> +#include <grub/dl.h>
> +#include <grub/misc.h>
> +#include <grub/crypto.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +#define DIM(v) (sizeof(v)/sizeof((v)[0]))
> +
>  static void
> -check_argon2 (void)
> +argon2_test (void)
>  {
>    gcry_error_t err;
>    static struct {
>      int subalgo;
>      unsigned long param[4];
> -    size_t passlen;
> +    grub_size_t passlen;
>      const char *pass;
> -    size_t saltlen;
> +    grub_size_t saltlen;
>      const char *salt;
> -    size_t keylen;
> +    grub_size_t keylen;
>      const char *key;
> -    size_t adlen;
> +    grub_size_t adlen;
>      const char *ad;
> -    size_t dklen;
> +    grub_size_t dklen;
>      const char *dk;
>    } tv[] =3D {
>      {
> -      GCRY_KDF_ARGON2D,
> +      GRUB_GCRY_KDF_ARGON2D,
>        { 32, 3, 32, 4 },
>        32,
>        "\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01"
> @@ -33,7 +60,7 @@ check_argon2 (void)
>        "\xf8\x68\xe3\xbe\x39\x84\xf3\xc1\xa1\x3a\x4d\xb9\xfa\xbe\x4a\xcb"
>      },
>      {
> -      GCRY_KDF_ARGON2I,
> +      GRUB_GCRY_KDF_ARGON2I,
>        { 32, 3, 32, 4 },
>        32,
>        "\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01"
> @@ -49,7 +76,7 @@ check_argon2 (void)
>        "\xc8\xde\x6b\x01\x6d\xd3\x88\xd2\x99\x52\xa4\xc4\x67\x2b\x6c\xe8"
>      },
>      {
> -      GCRY_KDF_ARGON2ID,
> +      GRUB_GCRY_KDF_ARGON2ID,
>        { 32, 3, 32, 4 },
>        32,
>        "\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01"
> @@ -66,7 +93,7 @@ check_argon2 (void)
>      },
>      {
>        /* empty password */
> -      GCRY_KDF_ARGON2I,
> +      GRUB_GCRY_KDF_ARGON2I,
>        { 32, 3, 128, 1 },
>        0, NULL,
>        16,
> @@ -79,7 +106,7 @@ check_argon2 (void)
>      },
>      {
>        /* empty password */
> -      GCRY_KDF_ARGON2ID,
> +      GRUB_GCRY_KDF_ARGON2ID,
>        { 32, 3, 128, 1 },
>        0, NULL,
>        16,
> @@ -92,50 +119,21 @@ check_argon2 (void)
>      },
>    };
>    unsigned char out[32];
> -  int i;
> -  int count;
> +  unsigned int count;
>
>    for (count =3D 0; count < DIM(tv); count++)
>      {
> -      if (verbose)
> -        fprintf (stderr, "checking ARGON2 test vector %d\n", count);
> -
> -      err =3D my_kdf_derive (0, GCRY_KDF_ARGON2,
> -                           tv[count].subalgo, tv[count].param, 4,
> -                           tv[count].pass, tv[count].passlen,
> -                           tv[count].salt, tv[count].saltlen,
> -                           tv[count].key, tv[count].keylen,
> -                           tv[count].ad, tv[count].adlen,
> -                           tv[count].dklen, out);
> -      if (err)
> -        fail ("argon2 test %d failed: %s\n", count*2+0, gpg_strerror
> (err));
> -      else if (memcmp (out, tv[count].dk, tv[count].dklen))
> -        {
> -          fail ("argon2 test %d failed: mismatch\n", count*2+0);
> -          fputs ("got:", stderr);
> -          for (i=3D0; i < tv[count].dklen; i++)
> -            fprintf (stderr, " %02x", out[i]);
> -          putc ('\n', stderr);
> -        }
> -
> -#ifdef HAVE_PTHREAD
> -      err =3D my_kdf_derive (1, GCRY_KDF_ARGON2,
> -                           tv[count].subalgo, tv[count].param, 4,
> -                           tv[count].pass, tv[count].passlen,
> -                           tv[count].salt, tv[count].saltlen,
> -                           tv[count].key, tv[count].keylen,
> -                           tv[count].ad, tv[count].adlen,
> -                           tv[count].dklen, out);
> -      if (err)
> -        fail ("argon2 test %d failed: %s\n", count*2+1, gpg_strerror
> (err));
> -      else if (memcmp (out, tv[count].dk, tv[count].dklen))
> -        {
> -          fail ("argon2 test %d failed: mismatch\n", count*2+1);
> -          fputs ("got:", stderr);
> -          for (i=3D0; i < tv[count].dklen; i++)
> -            fprintf (stderr, " %02x", out[i]);
> -          putc ('\n', stderr);
> -        }
> -#endif
> +      err =3D grub_crypto_argon2 (tv[count].subalgo,
> +                               tv[count].param, 4,
> +                               tv[count].pass, tv[count].passlen,
> +                               tv[count].salt, tv[count].saltlen,
> +                               tv[count].key, tv[count].keylen,
> +                               tv[count].ad, tv[count].adlen,
> +                               tv[count].dklen, out);
> +      grub_test_assert (err =3D=3D 0, "argon2 test %d failed: %d", count=
,
> err);
> +      grub_test_assert (grub_memcmp (out, tv[count].dk, tv[count].dklen)
> =3D=3D 0,
> +                       "argon2 test %d failed: mismatch", count);
>      }
>  }
> +
> +GRUB_FUNCTIONAL_TEST (argon2_test, argon2_test);
> diff --git a/grub-core/tests/lib/functional_test.c
> b/grub-core/tests/lib/functional_test.c
> index 38e981f2c..0289ff38f 100644
> --- a/grub-core/tests/lib/functional_test.c
> +++ b/grub-core/tests/lib/functional_test.c
> @@ -80,6 +80,7 @@ grub_functional_all_tests (grub_extcmd_context_t ctxt
> __attribute__ ((unused)),
>    grub_dl_load ("mul_test");
>    grub_dl_load ("shift_test");
>    grub_dl_load ("asn1_test");
> +  grub_dl_load ("argon2_test");
>
>    FOR_LIST_ELEMENTS (test, grub_test_list)
>      ok =3D !grub_test_run (test) && ok;
> --
> 2.43.0
>
>

--000000000000cf5444063ce60449
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Looks good. Reviewed-by: Vladimir Serbinenko&lt;<a h=
ref=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</div><div><br></=
div><div data-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcode=
r&#39; Serbinenko<br></div></div><br><div class=3D"gmail_quote gmail_quote_=
container"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 6 ao=C3=BBt 2025, =
10:16, Gary Lin &lt;<a href=3D"mailto:glin@suse.com">glin@suse.com</a>&gt; =
a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Refactor the Ar=
gon2 tests to enable the module build and integrate the<br>
tests into function_test.<br>
<br>
Signed-off-by: Gary Lin &lt;<a href=3D"mailto:glin@suse.com" target=3D"_bla=
nk" rel=3D"noreferrer">glin@suse.com</a>&gt;<br>
Tested-By: Waldemar Brodkorb &lt;<a href=3D"mailto:wbx@openadk.org" target=
=3D"_blank" rel=3D"noreferrer">wbx@openadk.org</a>&gt;<br>
---<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 =C2=A05 ++<br>
=C2=A0grub-core/tests/argon2_test.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 104 =
+++++++++++++-------------<br>
=C2=A0grub-core/tests/lib/functional_test.c |=C2=A0 =C2=A01 +<br>
=C2=A03 files changed, 57 insertions(+), 53 deletions(-)<br>
<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index 16166b1ed..fb96f92a5 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -2222,6 +2222,11 @@ module =3D {<br>
=C2=A0 =C2=A0common =3D tests/pbkdf2_test.c;<br>
=C2=A0};<br>
<br>
+module =3D {<br>
+=C2=A0 name =3D argon2_test;<br>
+=C2=A0 common =3D tests/argon2_test.c;<br>
+};<br>
+<br>
=C2=A0module =3D {<br>
=C2=A0 =C2=A0name =3D legacy_password_test;<br>
=C2=A0 =C2=A0common =3D tests/legacy_password_test.c;<br>
diff --git a/grub-core/tests/argon2_test.c b/grub-core/tests/argon2_test.c<=
br>
index d2f70166a..8318a0962 100644<br>
--- a/grub-core/tests/argon2_test.c<br>
+++ b/grub-core/tests/argon2_test.c<br>
@@ -1,23 +1,50 @@<br>
+/*<br>
+ *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
+ *=C2=A0 Copyright (C) 2025 Free Software Foundation, Inc.<br>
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
+#include &lt;grub/test.h&gt;<br>
+#include &lt;grub/dl.h&gt;<br>
+#include &lt;grub/misc.h&gt;<br>
+#include &lt;grub/crypto.h&gt;<br>
+<br>
+GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
+<br>
+#define DIM(v) (sizeof(v)/sizeof((v)[0]))<br>
+<br>
=C2=A0static void<br>
-check_argon2 (void)<br>
+argon2_test (void)<br>
=C2=A0{<br>
=C2=A0 =C2=A0gcry_error_t err;<br>
=C2=A0 =C2=A0static struct {<br>
=C2=A0 =C2=A0 =C2=A0int subalgo;<br>
=C2=A0 =C2=A0 =C2=A0unsigned long param[4];<br>
-=C2=A0 =C2=A0 size_t passlen;<br>
+=C2=A0 =C2=A0 grub_size_t passlen;<br>
=C2=A0 =C2=A0 =C2=A0const char *pass;<br>
-=C2=A0 =C2=A0 size_t saltlen;<br>
+=C2=A0 =C2=A0 grub_size_t saltlen;<br>
=C2=A0 =C2=A0 =C2=A0const char *salt;<br>
-=C2=A0 =C2=A0 size_t keylen;<br>
+=C2=A0 =C2=A0 grub_size_t keylen;<br>
=C2=A0 =C2=A0 =C2=A0const char *key;<br>
-=C2=A0 =C2=A0 size_t adlen;<br>
+=C2=A0 =C2=A0 grub_size_t adlen;<br>
=C2=A0 =C2=A0 =C2=A0const char *ad;<br>
-=C2=A0 =C2=A0 size_t dklen;<br>
+=C2=A0 =C2=A0 grub_size_t dklen;<br>
=C2=A0 =C2=A0 =C2=A0const char *dk;<br>
=C2=A0 =C2=A0} tv[] =3D {<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 GCRY_KDF_ARGON2D,<br>
+=C2=A0 =C2=A0 =C2=A0 GRUB_GCRY_KDF_ARGON2D,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0{ 32, 3, 32, 4 },<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A032,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x=
01\x01\x01\x01\x01\x01&quot;<br>
@@ -33,7 +60,7 @@ check_argon2 (void)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\xf8\x68\xe3\xbe\x39\x84\xf3\xc1\xa1\x3a\x=
4d\xb9\xfa\xbe\x4a\xcb&quot;<br>
=C2=A0 =C2=A0 =C2=A0},<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 GCRY_KDF_ARGON2I,<br>
+=C2=A0 =C2=A0 =C2=A0 GRUB_GCRY_KDF_ARGON2I,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0{ 32, 3, 32, 4 },<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A032,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x=
01\x01\x01\x01\x01\x01&quot;<br>
@@ -49,7 +76,7 @@ check_argon2 (void)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\xc8\xde\x6b\x01\x6d\xd3\x88\xd2\x99\x52\x=
a4\xc4\x67\x2b\x6c\xe8&quot;<br>
=C2=A0 =C2=A0 =C2=A0},<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 GCRY_KDF_ARGON2ID,<br>
+=C2=A0 =C2=A0 =C2=A0 GRUB_GCRY_KDF_ARGON2ID,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0{ 32, 3, 32, 4 },<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A032,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x=
01\x01\x01\x01\x01\x01&quot;<br>
@@ -66,7 +93,7 @@ check_argon2 (void)<br>
=C2=A0 =C2=A0 =C2=A0},<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* empty password */<br>
-=C2=A0 =C2=A0 =C2=A0 GCRY_KDF_ARGON2I,<br>
+=C2=A0 =C2=A0 =C2=A0 GRUB_GCRY_KDF_ARGON2I,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0{ 32, 3, 128, 1 },<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A00, NULL,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A016,<br>
@@ -79,7 +106,7 @@ check_argon2 (void)<br>
=C2=A0 =C2=A0 =C2=A0},<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* empty password */<br>
-=C2=A0 =C2=A0 =C2=A0 GCRY_KDF_ARGON2ID,<br>
+=C2=A0 =C2=A0 =C2=A0 GRUB_GCRY_KDF_ARGON2ID,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0{ 32, 3, 128, 1 },<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A00, NULL,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A016,<br>
@@ -92,50 +119,21 @@ check_argon2 (void)<br>
=C2=A0 =C2=A0 =C2=A0},<br>
=C2=A0 =C2=A0};<br>
=C2=A0 =C2=A0unsigned char out[32];<br>
-=C2=A0 int i;<br>
-=C2=A0 int count;<br>
+=C2=A0 unsigned int count;<br>
<br>
=C2=A0 =C2=A0for (count =3D 0; count &lt; DIM(tv); count++)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 if (verbose)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 fprintf (stderr, &quot;checking ARGON2 test ve=
ctor %d\n&quot;, count);<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 err =3D my_kdf_derive (0, GCRY_KDF_ARGON2,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].subalgo, tv[count].param, 4,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].pass, tv[count].passlen,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].salt, tv[count].saltlen,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].key, tv[count].keylen,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].ad, tv[count].adlen,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].dklen, out);<br>
-=C2=A0 =C2=A0 =C2=A0 if (err)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 fail (&quot;argon2 test %d failed: %s\n&quot;,=
 count*2+0, gpg_strerror (err));<br>
-=C2=A0 =C2=A0 =C2=A0 else if (memcmp (out, tv[count].dk, tv[count].dklen))=
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fail (&quot;argon2 test %d failed: mism=
atch\n&quot;, count*2+0);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fputs (&quot;got:&quot;, stderr);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 for (i=3D0; i &lt; tv[count].dklen; i++=
)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fprintf (stderr, &quot; %02x&quo=
t;, out[i]);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 putc (&#39;\n&#39;, stderr);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
-<br>
-#ifdef HAVE_PTHREAD<br>
-=C2=A0 =C2=A0 =C2=A0 err =3D my_kdf_derive (1, GCRY_KDF_ARGON2,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].subalgo, tv[count].param, 4,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].pass, tv[count].passlen,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].salt, tv[count].saltlen,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].key, tv[count].keylen,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].ad, tv[count].adlen,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].dklen, out);<br>
-=C2=A0 =C2=A0 =C2=A0 if (err)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 fail (&quot;argon2 test %d failed: %s\n&quot;,=
 count*2+1, gpg_strerror (err));<br>
-=C2=A0 =C2=A0 =C2=A0 else if (memcmp (out, tv[count].dk, tv[count].dklen))=
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fail (&quot;argon2 test %d failed: mism=
atch\n&quot;, count*2+1);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fputs (&quot;got:&quot;, stderr);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 for (i=3D0; i &lt; tv[count].dklen; i++=
)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fprintf (stderr, &quot; %02x&quo=
t;, out[i]);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 putc (&#39;\n&#39;, stderr);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
-#endif<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_crypto_argon2 (tv[count].subalgo,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tv[count].param, 4,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tv[count].pass, tv[count].passlen,<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tv[count].salt, tv[count].saltlen,<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tv[count].key, tv[count].keylen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tv[count].ad, tv[count].adlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tv[count].dklen, out);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_test_assert (err =3D=3D 0, &quot;argon2 test %d =
failed: %d&quot;, count, err);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_test_assert (grub_memcmp (out, tv[count].dk, tv[=
count].dklen) =3D=3D 0,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;argon2 test %d failed: mismatch&quot;, count);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0}<br>
+<br>
+GRUB_FUNCTIONAL_TEST (argon2_test, argon2_test);<br>
diff --git a/grub-core/tests/lib/functional_test.c b/grub-core/tests/lib/fu=
nctional_test.c<br>
index 38e981f2c..0289ff38f 100644<br>
--- a/grub-core/tests/lib/functional_test.c<br>
+++ b/grub-core/tests/lib/functional_test.c<br>
@@ -80,6 +80,7 @@ grub_functional_all_tests (grub_extcmd_context_t ctxt __a=
ttribute__ ((unused)),<br>
=C2=A0 =C2=A0grub_dl_load (&quot;mul_test&quot;);<br>
=C2=A0 =C2=A0grub_dl_load (&quot;shift_test&quot;);<br>
=C2=A0 =C2=A0grub_dl_load (&quot;asn1_test&quot;);<br>
+=C2=A0 grub_dl_load (&quot;argon2_test&quot;);<br>
<br>
=C2=A0 =C2=A0FOR_LIST_ELEMENTS (test, grub_test_list)<br>
=C2=A0 =C2=A0 =C2=A0ok =3D !grub_test_run (test) &amp;&amp; ok;<br>
-- <br>
2.43.0<br>
<br>
</blockquote></div>

--000000000000cf5444063ce60449--


--===============9156258810352334452==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============9156258810352334452==--

