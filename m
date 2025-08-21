Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 26038CA0FE2
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 20:37:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upC2Q-00058u-16; Thu, 21 Aug 2025 16:37:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1upC2N-00057m-E8
 for grub-devel@gnu.org; Thu, 21 Aug 2025 16:37:31 -0400
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1upC2L-00085W-Fo
 for grub-devel@gnu.org; Thu, 21 Aug 2025 16:37:31 -0400
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-55ce52658a7so1266846e87.2
 for <grub-devel@gnu.org>; Thu, 21 Aug 2025 13:37:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755808647; x=1756413447; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=OoHBwkZ3m8guszBKHIX7QaK50bkyzUP5ufz9gBooz5s=;
 b=b+Lg26wwtG24DBtpYC2AGVTkoplhCuC5xdtW6gm9BhQNFtcLmTD13vun2MH2mYDjqQ
 PQMqUAtACf7N2nLYPW3SGUZki7i28CaTuQWnhph1Qppa/4LPS/X2CQ80/ZCLZ68EPtLh
 eRuPCNFOlV76t6wWu+nq1fo9SH1GLmk61LWFAyQw3H27oIq5hLijV8eT9iMdRrIbz1yy
 Hj83leDyUZz5GM4vUqKtKZq2rvwbfqtGj6JpyTZQ5GetQXgrz77Ocb2a/cLJIj9aCk+T
 v7kw1Nln4r3GMUOSd5COs4hfkMe63aXaWIBFCYQcP1PHt0Dz08mCBKWEMDsti/8Sd9h9
 69pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755808647; x=1756413447;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=OoHBwkZ3m8guszBKHIX7QaK50bkyzUP5ufz9gBooz5s=;
 b=C6+9Lrz1ppTb+CzFWfKdHF93eUM9qS5uA8H2vNW5kFCFhkBSxwRwtYznjuUiH3UTe5
 d44deb3J5zPZNkW3agCRBizrZTqYpIY6m4CqY1LNgAhCfvPEBC1THvm3WloFT++KG2I9
 fMF/o1/JZoBPVQDWnLcRkDtnWoGQWVfjjm0fLzED01C7KN9GeqJAq77JKN7eJ+F03cB2
 GjYi3atlRWPlngvZllaZb1GbNTB9lMAKHdLkHUmhaC5yjC0lby0UAO+f4gnFNOBDAMZz
 9rfh5O6TcYKI6abAs3kd1SObSecSS4tEAF0g0wTKBd0fBpQbk/gTybci+aZmDEmI624N
 h+6Q==
X-Gm-Message-State: AOJu0YwzCFSwfToJuIy0q8WUlV/oxKsGLEYby370AJ/So9b9ISaBVc4a
 ihWYMO/+v4pHu+HTigIr4csLWkO/EEmHExGZOYBRbwFh0tBPW2kRZuW1A8dEfh24M/XiXoIL1bP
 KFf4RFCJDZ/GhwJDr3RgV122mdTPO6SI=
X-Gm-Gg: ASbGncu89bnO/veiamYAtBnV3oU/wRReZ/SwGTfJCboYzwNAExZVX+x1tjBc2ezGCsU
 As+nxTRoGKTmCy2KJoD0tn+ZBJRB2o6Kvo3kH1kavwlPOaGFeINK+qtMsfPdk7ldFeeU/9OMUNV
 R4oroCRdAhJ+IKp0CQWlh1+5y1AH9UW806lGdrYxKMB/tFcw02LTMe27OSc7LCOdAruTBNVipyf
 ATBpA==
X-Google-Smtp-Source: AGHT+IFwhMKXzcQ9ModfMzugVwqp7MFCvT6XSzh1jlJBxXH6EgHxi46Tf6Y5HKoTc6SKtOqhAKQ2s25M1+Am+mBSoBE=
X-Received: by 2002:a05:6512:420e:b0:55b:732d:931 with SMTP id
 2adb3069b0e04-55f0cd47b3amr189191e87.12.1755808646565; Thu, 21 Aug 2025
 13:37:26 -0700 (PDT)
MIME-Version: 1.0
References: <20250806071630.23984-1-glin@suse.com>
 <20250806071630.23984-8-glin@suse.com>
In-Reply-To: <20250806071630.23984-8-glin@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 21 Aug 2025 23:37:13 +0300
X-Gm-Features: Ac12FXzGEZqdZhxrC_VId_JLA6zPu8iUqI_Ga6PhK2mI8OiAilb5NrfSeBFB4LQ
Message-ID: <CAEaD8JOEai5Xg2yTieb3SLQZjgJnA4Zxb12tozaj41Jjai_htg@mail.gmail.com>
Subject: Re: [PATCH v2 7/9] disk/luks2: Add Argon2 support
To: Gary Lin <glin@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, 
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>, 
 Waldemar Brodkorb <wbx@openadk.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::134;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x134.google.com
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
Content-Type: multipart/mixed; boundary="===============3681278669144467599=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3681278669144467599==
Content-Type: multipart/alternative; boundary="000000000000ac1334063ce60e91"

--000000000000ac1334063ce60e91
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Small comment, otherwise looks good

Le mer. 6 ao=C3=BBt 2025, 10:16, Gary Lin <glin@suse.com> a =C3=A9crit :

> Leverage the new grub_crypto_argon2() function to add support for the
> Argon2i and Argon2id KDFs in LUKS2
>
> Signed-off-by: Gary Lin <glin@suse.com>
> Tested-By: Waldemar Brodkorb <wbx@openadk.org>
> ---
>  grub-core/disk/luks2.c | 38 +++++++++++++++++++++++++++++++++++---
>  1 file changed, 35 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> index b17cd2115..1fa68c3a3 100644
> --- a/grub-core/disk/luks2.c
> +++ b/grub-core/disk/luks2.c
> @@ -39,6 +39,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
>  enum grub_luks2_kdf_type
>  {
>    LUKS2_KDF_TYPE_ARGON2I,
> +  LUKS2_KDF_TYPE_ARGON2ID,
>    LUKS2_KDF_TYPE_PBKDF2
>  };
>  typedef enum grub_luks2_kdf_type grub_luks2_kdf_type_t;
> @@ -159,7 +160,7 @@ luks2_parse_keyslot (grub_luks2_keyslot_t *out, const
> grub_json_t *keyslot)
>        grub_json_getstring (&type, &kdf, "type") ||
>        grub_json_getstring (&out->kdf.salt, &kdf, "salt"))
>      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Missing or invalid KDF");
> -  else if (!grub_strcmp (type, "argon2i") || !grub_strcmp (type,
> "argon2id"))
> +  else if (!grub_strcmp (type, "argon2i"))
>      {
>        out->kdf.type =3D LUKS2_KDF_TYPE_ARGON2I;
>        if (grub_json_getint64 (&out->kdf.u.argon2i.time, &kdf, "time") ||
> @@ -167,6 +168,14 @@ luks2_parse_keyslot (grub_luks2_keyslot_t *out, cons=
t
> grub_json_t *keyslot)
>           grub_json_getint64 (&out->kdf.u.argon2i.cpus, &kdf, "cpus"))
>         return grub_error (GRUB_ERR_BAD_ARGUMENT, "Missing Argon2i
> parameters");
>      }
> +  else if (!grub_strcmp (type, "argon2id"))
> +    {
> +      out->kdf.type =3D LUKS2_KDF_TYPE_ARGON2ID;
> +      if (grub_json_getint64 (&out->kdf.u.argon2i.time, &kdf, "time") ||
> +         grub_json_getint64 (&out->kdf.u.argon2i.memory, &kdf, "memory")
> ||
> +         grub_json_getint64 (&out->kdf.u.argon2i.cpus, &kdf, "cpus"))
> +       return grub_error (GRUB_ERR_BAD_ARGUMENT, "Missing Argon2id
> parameters");
>

I know that you copied from above but error messages should start with
lowercase.

+    }
>    else if (!grub_strcmp (type, "pbkdf2"))
>      {
>        out->kdf.type =3D LUKS2_KDF_TYPE_PBKDF2;
> @@ -444,6 +453,8 @@ luks2_decrypt_key (grub_uint8_t *out_key,
>    grub_uint8_t salt[GRUB_CRYPTODISK_MAX_KEYLEN];
>    grub_uint8_t *split_key =3D NULL;
>    idx_t saltlen =3D sizeof (salt);
> +  int subalgo;
> +  unsigned long param[4];
>    char cipher[32], *p;
>    const gcry_md_spec_t *hash;
>    gcry_err_code_t gcry_ret;
> @@ -460,8 +471,29 @@ luks2_decrypt_key (grub_uint8_t *out_key,
>    switch (k->kdf.type)
>      {
>        case LUKS2_KDF_TYPE_ARGON2I:
> -       ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "Argon2 not supported"=
);
> -       goto err;
> +      case LUKS2_KDF_TYPE_ARGON2ID:
> +       if (k->kdf.type =3D=3D LUKS2_KDF_TYPE_ARGON2I)
> +         subalgo =3D GRUB_GCRY_KDF_ARGON2I;
> +       else
> +         subalgo =3D GRUB_GCRY_KDF_ARGON2ID;
> +
> +       param[0] =3D k->area.key_size;
> +       param[1] =3D k->kdf.u.argon2i.time;
> +       param[2] =3D k->kdf.u.argon2i.memory;
> +       param[3] =3D k->kdf.u.argon2i.cpus;
> +
> +       gcry_ret =3D grub_crypto_argon2 (subalgo, param, 4,
> +                                      passphrase, passphraselen,
> +                                      salt, saltlen,
> +                                      NULL, 0, NULL, 0,
> +                                      k->area.key_size, area_key);
> +       if (gcry_ret)
> +         {
> +           ret =3D grub_crypto_gcry_error (gcry_ret);
> +           goto err;
> +         }
> +
> +       break;
>        case LUKS2_KDF_TYPE_PBKDF2:
>         hash =3D grub_crypto_lookup_md_by_name (k->kdf.u.pbkdf2.hash);
>         if (!hash)
> --
> 2.43.0
>
>

--000000000000ac1334063ce60e91
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div>Small comment, otherwise looks good</div><br><d=
iv class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gm=
ail_attr">Le mer. 6 ao=C3=BBt 2025, 10:16, Gary Lin &lt;<a href=3D"mailto:g=
lin@suse.com">glin@suse.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquot=
e class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex">Leverage the new grub_crypto_argon2() function to add =
support for the<br>
Argon2i and Argon2id KDFs in LUKS2<br>
<br>
Signed-off-by: Gary Lin &lt;<a href=3D"mailto:glin@suse.com" target=3D"_bla=
nk" rel=3D"noreferrer">glin@suse.com</a>&gt;<br>
Tested-By: Waldemar Brodkorb &lt;<a href=3D"mailto:wbx@openadk.org" target=
=3D"_blank" rel=3D"noreferrer">wbx@openadk.org</a>&gt;<br>
---<br>
=C2=A0grub-core/disk/luks2.c | 38 +++++++++++++++++++++++++++++++++++---<br=
>
=C2=A01 file changed, 35 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c<br>
index b17cd2115..1fa68c3a3 100644<br>
--- a/grub-core/disk/luks2.c<br>
+++ b/grub-core/disk/luks2.c<br>
@@ -39,6 +39,7 @@ GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
=C2=A0enum grub_luks2_kdf_type<br>
=C2=A0{<br>
=C2=A0 =C2=A0LUKS2_KDF_TYPE_ARGON2I,<br>
+=C2=A0 LUKS2_KDF_TYPE_ARGON2ID,<br>
=C2=A0 =C2=A0LUKS2_KDF_TYPE_PBKDF2<br>
=C2=A0};<br>
=C2=A0typedef enum grub_luks2_kdf_type grub_luks2_kdf_type_t;<br>
@@ -159,7 +160,7 @@ luks2_parse_keyslot (grub_luks2_keyslot_t *out, const g=
rub_json_t *keyslot)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_json_getstring (&amp;type, &amp;kdf, &quot;=
type&quot;) ||<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_json_getstring (&amp;out-&gt;kdf.salt, &amp=
;kdf, &quot;salt&quot;))<br>
=C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;Missing=
 or invalid KDF&quot;);<br>
-=C2=A0 else if (!grub_strcmp (type, &quot;argon2i&quot;) || !grub_strcmp (=
type, &quot;argon2id&quot;))<br>
+=C2=A0 else if (!grub_strcmp (type, &quot;argon2i&quot;))<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0out-&gt;kdf.type =3D LUKS2_KDF_TYPE_ARGON2I;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_json_getint64 (&amp;out-&gt;kdf.u.argon=
2i.time, &amp;kdf, &quot;time&quot;) ||<br>
@@ -167,6 +168,14 @@ luks2_parse_keyslot (grub_luks2_keyslot_t *out, const =
grub_json_t *keyslot)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_json_getint64 (&amp;out-&gt;kdf.u.a=
rgon2i.cpus, &amp;kdf, &quot;cpus&quot;))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot=
;Missing Argon2i parameters&quot;);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 else if (!grub_strcmp (type, &quot;argon2id&quot;))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 out-&gt;kdf.type =3D LUKS2_KDF_TYPE_ARGON2ID;<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_json_getint64 (&amp;out-&gt;kdf.u.argon2i.ti=
me, &amp;kdf, &quot;time&quot;) ||<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_json_getint64 (&amp;out-&gt;kdf.u.a=
rgon2i.memory, &amp;kdf, &quot;memory&quot;) ||<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_json_getint64 (&amp;out-&gt;kdf.u.a=
rgon2i.cpus, &amp;kdf, &quot;cpus&quot;))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot=
;Missing Argon2id parameters&quot;);<br></blockquote></div></div><div dir=
=3D"auto"><br></div><div dir=3D"auto">I know that you copied from above but=
 error messages should start with lowercase.</div><div dir=3D"auto"><br></d=
iv><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_container"><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #cc=
c solid;padding-left:1ex">
+=C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0else if (!grub_strcmp (type, &quot;pbkdf2&quot;))<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0out-&gt;kdf.type =3D LUKS2_KDF_TYPE_PBKDF2;<br>
@@ -444,6 +453,8 @@ luks2_decrypt_key (grub_uint8_t *out_key,<br>
=C2=A0 =C2=A0grub_uint8_t salt[GRUB_CRYPTODISK_MAX_KEYLEN];<br>
=C2=A0 =C2=A0grub_uint8_t *split_key =3D NULL;<br>
=C2=A0 =C2=A0idx_t saltlen =3D sizeof (salt);<br>
+=C2=A0 int subalgo;<br>
+=C2=A0 unsigned long param[4];<br>
=C2=A0 =C2=A0char cipher[32], *p;<br>
=C2=A0 =C2=A0const gcry_md_spec_t *hash;<br>
=C2=A0 =C2=A0gcry_err_code_t gcry_ret;<br>
@@ -460,8 +471,29 @@ luks2_decrypt_key (grub_uint8_t *out_key,<br>
=C2=A0 =C2=A0switch (k-&gt;kdf.type)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0case LUKS2_KDF_TYPE_ARGON2I:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, &quo=
t;Argon2 not supported&quot;);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
+=C2=A0 =C2=A0 =C2=A0 case LUKS2_KDF_TYPE_ARGON2ID:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (k-&gt;kdf.type =3D=3D LUKS2_KDF_TYPE_ARGON2=
I)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0subalgo =3D GRUB_GCRY_KDF_ARGON2I;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0subalgo =3D GRUB_GCRY_KDF_ARGON2ID;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0param[0] =3D k-&gt;area.key_size;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0param[1] =3D k-&gt;kdf.u.argon2i.time;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0param[2] =3D k-&gt;kdf.u.argon2i.memory;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0param[3] =3D k-&gt;kdf.u.argon2i.cpus;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0gcry_ret =3D grub_crypto_argon2 (subalgo, param=
, 4,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 passphrase, pas=
sphraselen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 salt, saltlen,<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 NULL, 0, NULL, =
0,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 k-&gt;area.key_=
size, area_key);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (gcry_ret)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D grub_crypto_gcry_error (g=
cry_ret);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0case LUKS2_KDF_TYPE_PBKDF2:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 hash =3D grub_crypto_lookup_md_by_name (k-&gt;k=
df.u.pbkdf2.hash);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!hash)<br>
-- <br>
2.43.0<br>
<br>
</blockquote></div></div></div>

--000000000000ac1334063ce60e91--


--===============3681278669144467599==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3681278669144467599==--

