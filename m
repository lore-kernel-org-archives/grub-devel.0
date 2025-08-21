Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 59ED8CA0EEB
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 15:40:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1up7OW-0006Kp-GQ; Thu, 21 Aug 2025 11:40:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1up7OU-0006KW-PC
 for grub-devel@gnu.org; Thu, 21 Aug 2025 11:40:02 -0400
Received: from mail-lf1-x12e.google.com ([2a00:1450:4864:20::12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1up7OS-0006fW-Lm
 for grub-devel@gnu.org; Thu, 21 Aug 2025 11:40:02 -0400
Received: by mail-lf1-x12e.google.com with SMTP id
 2adb3069b0e04-55ce509127bso997175e87.0
 for <grub-devel@gnu.org>; Thu, 21 Aug 2025 08:39:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755790798; x=1756395598; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=0I3f1yq+1xATrmPVPdI2sbUxGFQsu94QK0fxDKQQ4N4=;
 b=L8gp/1lWXer7O23R7AibsI61W9jekiLI0BV0kwUKrcaBo0HjdVEso954Z+bB7VUnCg
 WYUAJwOR4Y/rSLsJQ9i4H99PV+Jb/ymF0J3O6EOjs/vRkgwIlL+KYo1IQ71I0RxTzFyo
 ZV407iaNVF5CWXZCu+jE1sbxs/I6E/CruOa8tlNSDAGRugGMph7aLivYHaOVjsjoxAbd
 r2qZyNOxyJtQMWRGdSojUcEoSF+IX8CNQPWpxpXEtuIefNcE2iWnRn/HQF2gGXoy8ipx
 Aqu6Afg+R26pMgamYSR7CoGP9KEYq2scQ+ARxYJdMEyqmGQDT7svodq5/hbHscSjb8ZP
 M6Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755790798; x=1756395598;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=0I3f1yq+1xATrmPVPdI2sbUxGFQsu94QK0fxDKQQ4N4=;
 b=m02naS94Id49t/RZeKl54lC5b5HXQczk/qmqGI11jK0Kz6zWkqhO473h4vt0ccHqPV
 ZnLSi7p4hMUKEPd5ZWptQyRB7MEVKAW4Rjj3oKPn/3j7LWsBrULxecbdz7LPZ3KEWmg0
 d3Z+4QJskbkrmCAAILQG+O0CLy+wmusRfkBwUtM2zaCIiQhUrsJ4hOG5H2iQDQaDuzVY
 wldi5uj84gY7A5Ni1Fe+GbZzb94ARzsebh9+Vu0RW5gDeqB3f03c3AwGnhIgWfz7mNcn
 y6jaouWCAc4OUmYpkXq2aRcLvEW7MVAHPhKnvkNXamZGUPH+97tvbwwwIoV0MX0FIb7/
 B+RQ==
X-Gm-Message-State: AOJu0YzORWBOR9TP/xBXnd/CRnwA2oqW0ThQLvjkZxyHLuGoMtusD7/A
 JTboNfInwaeyRWwGllFCuEUnEcVft/N5Dc/0PLzJNCWkzNVMx65EnZN05/CuAR9zw9dRjCzUc+0
 XP9sIEHEwix2XTvh8FiHJMlihGvawSfnU9urUvpg=
X-Gm-Gg: ASbGncvr+8vqVp00ZfXLQ0KgtsvWYrIaAlS7OGmKTUT1zf+hNbaSX26EFVnRcZSbX3q
 kvPzpCFF5OelsA/K50gr+p26UwOfvL8Wa5HAr/uLJcNC8Zpia4beC6gD0nH0Hi2c2K0o6A/l2vA
 RDLoZ7DI48ZNkeqKuMqUEfttLMjUTuwh30ftkRrB9JaIkCDkGPES3yBiFJ/JhkT6IwDCeBPIETp
 6LTzLk=
X-Google-Smtp-Source: AGHT+IFxImpIsH0JC57WjETnXDYIRn2J46/iPAfS3YvTMSNkO5YK5pI91j5NcYpWHAAiQ7b+SjH6/wEmsMLASoiYH7I=
X-Received: by 2002:a05:6512:651a:b0:553:35e6:393b with SMTP id
 2adb3069b0e04-55e0d5518afmr734532e87.45.1755790797430; Thu, 21 Aug 2025
 08:39:57 -0700 (PDT)
MIME-Version: 1.0
References: <20250806071630.23984-1-glin@suse.com>
 <20250806071630.23984-3-glin@suse.com>
In-Reply-To: <20250806071630.23984-3-glin@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 21 Aug 2025 18:39:46 +0300
X-Gm-Features: Ac12FXxngij9jO3ZJyXzIOC8cV5wFnAEUpI4VC0YSpktSeKNQTsuNwx9JYpRtdo
Message-ID: <CAEaD8JN7mObSYm4MAtNf+oSuAp42y5aRH+yTPT6Ux=Dqw8fVzg@mail.gmail.com>
Subject: Re: [PATCH v2 2/9] crypto: Update crypto.h for libgcrypt KDF functions
To: Gary Lin <glin@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, 
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>, 
 Waldemar Brodkorb <wbx@openadk.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::12e;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12e.google.com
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
Content-Type: multipart/mixed; boundary="===============5992547528739371772=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5992547528739371772==
Content-Type: multipart/alternative; boundary="000000000000c7e521063ce1e6be"

--000000000000c7e521063ce1e6be
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Looks good. Reviewed-by: Vladimir Serbinenko <phcoder@gmail.com>

Regards

Le mer. 6 ao=C3=BBt 2025, 10:16, Gary Lin <glin@suse.com> a =C3=A9crit :

> Add the following items to crypto.h
> - more GPG error types
> - _gcry_digest_spec_blake2b_512 for Argon2
> - KDF algorithm IDs for Argon2
> - prototypes of '_gcry_kdf_*' functions
>
> Signed-off-by: Gary Lin <glin@suse.com>
> ---
>  include/grub/crypto.h | 40 ++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 40 insertions(+)
>
> diff --git a/include/grub/crypto.h b/include/grub/crypto.h
> index b0d7add1d..d323f00ce 100644
> --- a/include/grub/crypto.h
> +++ b/include/grub/crypto.h
> @@ -34,6 +34,7 @@ typedef enum
>      GPG_ERR_BAD_MPI,
>      GPG_ERR_BAD_SECKEY,
>      GPG_ERR_BAD_SIGNATURE,
> +    GPG_ERR_CANCELED,
>      GPG_ERR_CIPHER_ALGO,
>      GPG_ERR_CONFLICT,
>      GPG_ERR_DECRYPT_FAILED,
> @@ -48,6 +49,7 @@ typedef enum
>      GPG_ERR_INV_OP,
>      GPG_ERR_INV_SEXP,
>      GPG_ERR_INV_VALUE,
> +    GPG_ERR_MAC_ALGO,
>      GPG_ERR_MISSING_VALUE,
>      GPG_ERR_NO_ENCRYPTION_SCHEME,
>      GPG_ERR_NO_OBJ,
> @@ -59,7 +61,9 @@ typedef enum
>      GPG_ERR_PUBKEY_ALGO,
>      GPG_ERR_SELFTEST_FAILED,
>      GPG_ERR_TOO_SHORT,
> +    GPG_ERR_UNKNOWN_ALGORITHM,
>      GPG_ERR_UNSUPPORTED,
> +    GPG_ERR_UNSUPPORTED_ALGORITHM,
>      GPG_ERR_WEAK_KEY,
>      GPG_ERR_WRONG_KEY_USAGE,
>      GPG_ERR_WRONG_PUBKEY_ALGO,
> @@ -512,6 +516,7 @@ extern gcry_md_spec_t _gcry_digest_spec_sha1;
>  extern gcry_md_spec_t _gcry_digest_spec_sha256;
>  extern gcry_md_spec_t _gcry_digest_spec_sha512;
>  extern gcry_md_spec_t _gcry_digest_spec_crc32;
> +extern gcry_md_spec_t _gcry_digest_spec_blake2b_512;
>  extern gcry_cipher_spec_t _gcry_cipher_spec_aes;
>  #define GRUB_MD_MD5 ((const gcry_md_spec_t *) &_gcry_digest_spec_md5)
>  #define GRUB_MD_SHA1 ((const gcry_md_spec_t *) &_gcry_digest_spec_sha1)
> @@ -520,6 +525,41 @@ extern gcry_cipher_spec_t _gcry_cipher_spec_aes;
>  #define GRUB_MD_CRC32 ((const gcry_md_spec_t *) &_gcry_digest_spec_crc32=
)
>  #define GRUB_CIPHER_AES ((const gcry_cipher_spec_t *)
> &_gcry_cipher_spec_aes)
>
> +/* Algorithm IDs for the KDFs.  */
> +enum grub_gcry_kdf_algos
> +  {
> +    GRUB_GCRY_KDF_NONE =3D 0,
> +    GRUB_GCRY_KDF_ARGON2 =3D 64,
> +  };
> +
> +enum grub_gcry_kdf_subalgo_argon2
> +  {
> +    GRUB_GCRY_KDF_ARGON2D  =3D 0,
> +    GRUB_GCRY_KDF_ARGON2I  =3D 1,
> +    GRUB_GCRY_KDF_ARGON2ID =3D 2
> +  };
> +
> +typedef struct gcry_kdf_handle *gcry_kdf_hd_t;
> +struct gcry_kdf_handle;
> +struct gcry_kdf_thread_ops;
> +
> +gpg_err_code_t
> +_gcry_kdf_open (gcry_kdf_hd_t *hd, int algo, int subalgo,
> +                const unsigned long *param, unsigned int paramlen,
> +                const void *input, grub_size_t inputlen,
> +                const void *salt, grub_size_t saltlen,
> +                const void *key, grub_size_t keylen,
> +                const void *ad, grub_size_t adlen);
> +
> +gpg_err_code_t
> +_gcry_kdf_compute (gcry_kdf_hd_t h, const struct gcry_kdf_thread_ops
> *ops);
> +
> +gpg_err_code_t
> +_gcry_kdf_final (gcry_kdf_hd_t h, grub_size_t resultlen, void *result);
> +
> +void
> +_gcry_kdf_close (gcry_kdf_hd_t h);
> +
>  /* Implement PKCS#5 PBKDF2 as per RFC 2898.  The PRF to use is HMAC
> variant
>     of digest supplied by MD.  Inputs are the password P of length PLEN,
>     the salt S of length SLEN, the iteration counter C (> 0), and the
> --
> 2.43.0
>
>

--000000000000c7e521063ce1e6be
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div dir=3D"auto"><div>Looks good. Reviewed-by: Vladimir =
Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank" rel=
=3D"noreferrer">phcoder@gmail.com</a>&gt;</div><div><br></div><div data-sma=
rtmail=3D"gmail_signature">Regards</div></div><br><div class=3D"gmail_quote=
"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 6 ao=C3=BBt 2025, 10:16, Ga=
ry Lin &lt;<a href=3D"mailto:glin@suse.com" target=3D"_blank" rel=3D"norefe=
rrer">glin@suse.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">Add the following items to crypto.h<br>
- more GPG error types<br>
- _gcry_digest_spec_blake2b_512 for Argon2<br>
- KDF algorithm IDs for Argon2<br>
- prototypes of &#39;_gcry_kdf_*&#39; functions<br>
<br>
Signed-off-by: Gary Lin &lt;<a href=3D"mailto:glin@suse.com" rel=3D"norefer=
rer noreferrer" target=3D"_blank">glin@suse.com</a>&gt;<br>
---<br>
=C2=A0include/grub/crypto.h | 40 ++++++++++++++++++++++++++++++++++++++++<b=
r>
=C2=A01 file changed, 40 insertions(+)<br>
<br>
diff --git a/include/grub/crypto.h b/include/grub/crypto.h<br>
index b0d7add1d..d323f00ce 100644<br>
--- a/include/grub/crypto.h<br>
+++ b/include/grub/crypto.h<br>
@@ -34,6 +34,7 @@ typedef enum<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_BAD_MPI,<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_BAD_SECKEY,<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_BAD_SIGNATURE,<br>
+=C2=A0 =C2=A0 GPG_ERR_CANCELED,<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_CIPHER_ALGO,<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_CONFLICT,<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_DECRYPT_FAILED,<br>
@@ -48,6 +49,7 @@ typedef enum<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_INV_OP,<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_INV_SEXP,<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_INV_VALUE,<br>
+=C2=A0 =C2=A0 GPG_ERR_MAC_ALGO,<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_MISSING_VALUE,<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_NO_ENCRYPTION_SCHEME,<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_NO_OBJ,<br>
@@ -59,7 +61,9 @@ typedef enum<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_PUBKEY_ALGO,<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_SELFTEST_FAILED,<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_TOO_SHORT,<br>
+=C2=A0 =C2=A0 GPG_ERR_UNKNOWN_ALGORITHM,<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_UNSUPPORTED,<br>
+=C2=A0 =C2=A0 GPG_ERR_UNSUPPORTED_ALGORITHM,<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_WEAK_KEY,<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_WRONG_KEY_USAGE,<br>
=C2=A0 =C2=A0 =C2=A0GPG_ERR_WRONG_PUBKEY_ALGO,<br>
@@ -512,6 +516,7 @@ extern gcry_md_spec_t _gcry_digest_spec_sha1;<br>
=C2=A0extern gcry_md_spec_t _gcry_digest_spec_sha256;<br>
=C2=A0extern gcry_md_spec_t _gcry_digest_spec_sha512;<br>
=C2=A0extern gcry_md_spec_t _gcry_digest_spec_crc32;<br>
+extern gcry_md_spec_t _gcry_digest_spec_blake2b_512;<br>
=C2=A0extern gcry_cipher_spec_t _gcry_cipher_spec_aes;<br>
=C2=A0#define GRUB_MD_MD5 ((const gcry_md_spec_t *) &amp;_gcry_digest_spec_=
md5)<br>
=C2=A0#define GRUB_MD_SHA1 ((const gcry_md_spec_t *) &amp;_gcry_digest_spec=
_sha1)<br>
@@ -520,6 +525,41 @@ extern gcry_cipher_spec_t _gcry_cipher_spec_aes;<br>
=C2=A0#define GRUB_MD_CRC32 ((const gcry_md_spec_t *) &amp;_gcry_digest_spe=
c_crc32)<br>
=C2=A0#define GRUB_CIPHER_AES ((const gcry_cipher_spec_t *) &amp;_gcry_ciph=
er_spec_aes)<br>
<br>
+/* Algorithm IDs for the KDFs.=C2=A0 */<br>
+enum grub_gcry_kdf_algos<br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 GRUB_GCRY_KDF_NONE =3D 0,<br>
+=C2=A0 =C2=A0 GRUB_GCRY_KDF_ARGON2 =3D 64,<br>
+=C2=A0 };<br>
+<br>
+enum grub_gcry_kdf_subalgo_argon2<br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 GRUB_GCRY_KDF_ARGON2D=C2=A0 =3D 0,<br>
+=C2=A0 =C2=A0 GRUB_GCRY_KDF_ARGON2I=C2=A0 =3D 1,<br>
+=C2=A0 =C2=A0 GRUB_GCRY_KDF_ARGON2ID =3D 2<br>
+=C2=A0 };<br>
+<br>
+typedef struct gcry_kdf_handle *gcry_kdf_hd_t;<br>
+struct gcry_kdf_handle;<br>
+struct gcry_kdf_thread_ops;<br>
+<br>
+gpg_err_code_t<br>
+_gcry_kdf_open (gcry_kdf_hd_t *hd, int algo, int subalgo,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const unsigned lon=
g *param, unsigned int paramlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const void *input,=
 grub_size_t inputlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const void *salt, =
grub_size_t saltlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const void *key, g=
rub_size_t keylen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const void *ad, gr=
ub_size_t adlen);<br>
+<br>
+gpg_err_code_t<br>
+_gcry_kdf_compute (gcry_kdf_hd_t h, const struct gcry_kdf_thread_ops *ops)=
;<br>
+<br>
+gpg_err_code_t<br>
+_gcry_kdf_final (gcry_kdf_hd_t h, grub_size_t resultlen, void *result);<br=
>
+<br>
+void<br>
+_gcry_kdf_close (gcry_kdf_hd_t h);<br>
+<br>
=C2=A0/* Implement PKCS#5 PBKDF2 as per RFC 2898.=C2=A0 The PRF to use is H=
MAC variant<br>
=C2=A0 =C2=A0 of digest supplied by MD.=C2=A0 Inputs are the password P of =
length PLEN,<br>
=C2=A0 =C2=A0 the salt S of length SLEN, the iteration counter C (&gt; 0), =
and the<br>
-- <br>
2.43.0<br>
<br>
</blockquote></div></div>

--000000000000c7e521063ce1e6be--


--===============5992547528739371772==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5992547528739371772==--

