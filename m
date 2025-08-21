Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71022CA0EFA
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 20:33:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upByW-000365-F6; Thu, 21 Aug 2025 16:33:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1upByU-00035v-TT
 for grub-devel@gnu.org; Thu, 21 Aug 2025 16:33:30 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1upByO-0007Mw-A2
 for grub-devel@gnu.org; Thu, 21 Aug 2025 16:33:30 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-333f8f02afaso12084611fa.1
 for <grub-devel@gnu.org>; Thu, 21 Aug 2025 13:33:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755808402; x=1756413202; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=voA8FkeQrQRX/OWFxshJy762Cr8PNqATl+vq6HFR4zE=;
 b=KQ7td8tOa8I41WPJGW62QjmIJI6KNN69+hzddrwc5C0VN42/MgYyDHqvBdAUV4Wr1o
 b/Hd1CPo8a+9IlwC0mgsXIgw9HspTfzMjeKz6NjMk1pLLHx2ksStOkF2Vkl+TbODgor0
 SXE1871AKz2tzDOZ2MmwckKJVv07bTklAYKmvTw2sayopDFmHEcKquqygFD363cS4zBg
 oFRwbYPoO3GZ90LFZr1eeGV5NYJ14zmYHHnwdbAi3b2Z/YiWoUdgyURIq0M71auTGlbw
 Z554FhXaW5Myf5xJi/ycrgIzPT7pDShxN1khBPZjQW9Rtl+2eHSCD0CBTzU/WFqNMDOy
 iC+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755808402; x=1756413202;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=voA8FkeQrQRX/OWFxshJy762Cr8PNqATl+vq6HFR4zE=;
 b=rIKb40rwhvvHPhVZWicHupczwuCE1lm+o0hZ6k9mvm3FUnjpcynRp45qIEya0oJqLO
 KilSm6ZecdImWS6wP5Fk3h4O6v5XpCvdRQz7W2rJW2RkZlnxK2ekU7I6Timp5HOL96Bw
 zLQJyRTkBxLUr3meMhaIrVIdemJwAh4RYg066dI3Ui3JloQT0ugCAdx/b2Qx5d2/ZrAq
 kAqybb1qUZFdGD55t1gSZAde8FUi3bDAM9mWaOFUrekQD9usdx5PqNsPfbVKbVQqzDjg
 j2YSPQwmaa1ljCSrAtcZwzi+AMtVRJ1QLJEreCKSYpB7z8luchDH8ildqtT1VKK/vQMR
 JxPw==
X-Gm-Message-State: AOJu0YySsEcCMwc2ZNnT8vEZsQC0HddfQz2HqQkMyLPkyAn3zguKCflc
 BtFXb+3C46eZU/d4Dx6h2JruUO8Zhbv0Fh774IboTbIfJR3WrUwbucyZZfCAwn2oE0T231uVsEZ
 q3BiFtM9va0RvOcl4Eu60b6DT5UIjRInfrk4AHoU=
X-Gm-Gg: ASbGncsmsOgdmP5y5gQtILMn315INuU6IeS6LA1q5N3RlcN55eHkxbefeU7lv9Gbi5S
 YcTmTWdt/p+awaAUarDHayREO99SpU3BFohXdNPDUGolKJ9uEmNTKqZlkNsDC7Um7RdEuEOjInW
 vhRdae/tQoIz6kRcH0Ya6TXRZFPdNQNdxOo4BbZZyBT3QHhrdnXKqGFZksnBjO98CY+M2ao/MFw
 dC4kg==
X-Google-Smtp-Source: AGHT+IGrpJqT/Okqn5P4rUIbdNjUfX3NwTvRyWHsyjYzm8d0WYob9keDtpn64YxU3I0gZgoUlBqmLxbbKXF/m8yBCzA=
X-Received: by 2002:a05:651c:3248:10b0:332:133b:1513 with SMTP id
 38308e7fff4ca-33650f687famr942321fa.30.1755808401623; Thu, 21 Aug 2025
 13:33:21 -0700 (PDT)
MIME-Version: 1.0
References: <20250806071630.23984-1-glin@suse.com>
 <20250806071630.23984-6-glin@suse.com>
In-Reply-To: <20250806071630.23984-6-glin@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 21 Aug 2025 23:33:07 +0300
X-Gm-Features: Ac12FXwQoylk81dQ3gd6OyDVXlv8LqaA0zb24apMRdSI2OTWBtI_xptV4b_9vas
Message-ID: <CAEaD8JMbdf3o-C9n2eL2c3L=8eknbuCS5t6JGGdoZHv2MBHoWQ@mail.gmail.com>
Subject: Re: [PATCH v2 5/9] Import Argon2 tests from libgcrypt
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
Content-Type: multipart/mixed; boundary="===============6237557795618047499=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6237557795618047499==
Content-Type: multipart/alternative; boundary="000000000000128ff3063ce6008d"

--000000000000128ff3063ce6008d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Can we make it a "functional" test? This would allow it to run on real
grub2 rather than in OS environment.

Regards
Vladimir 'phcoder' Serbinenko

Le mer. 6 ao=C3=BBt 2025, 10:16, Gary Lin <glin@suse.com> a =C3=A9crit :

> Copy the Argon2 test function, check_argon2(), from t-kdf.c in libgcrypt
> to grub-core/tests/argon2_test.c.
>
> Signed-off-by: Gary Lin <glin@suse.com>
> Tested-By: Waldemar Brodkorb <wbx@openadk.org>
> ---
>  grub-core/tests/argon2_test.c | 141 ++++++++++++++++++++++++++++++++++
>  1 file changed, 141 insertions(+)
>  create mode 100644 grub-core/tests/argon2_test.c
>
> diff --git a/grub-core/tests/argon2_test.c b/grub-core/tests/argon2_test.=
c
> new file mode 100644
> index 000000000..d2f70166a
> --- /dev/null
> +++ b/grub-core/tests/argon2_test.c
> @@ -0,0 +1,141 @@
> +static void
> +check_argon2 (void)
> +{
> +  gcry_error_t err;
> +  static struct {
> +    int subalgo;
> +    unsigned long param[4];
> +    size_t passlen;
> +    const char *pass;
> +    size_t saltlen;
> +    const char *salt;
> +    size_t keylen;
> +    const char *key;
> +    size_t adlen;
> +    const char *ad;
> +    size_t dklen;
> +    const char *dk;
> +  } tv[] =3D {
> +    {
> +      GCRY_KDF_ARGON2D,
> +      { 32, 3, 32, 4 },
> +      32,
> +      "\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01"
> +      "\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01"=
,
> +      16,
> +      "\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02"=
,
> +      8,
> +      "\x03\x03\x03\x03\x03\x03\x03\x03",
> +      12,
> +      "\x04\x04\x04\x04\x04\x04\x04\x04\x04\x04\x04\x04",
> +      32,
> +      "\x51\x2b\x39\x1b\x6f\x11\x62\x97\x53\x71\xd3\x09\x19\x73\x42\x94"
> +      "\xf8\x68\xe3\xbe\x39\x84\xf3\xc1\xa1\x3a\x4d\xb9\xfa\xbe\x4a\xcb"
> +    },
> +    {
> +      GCRY_KDF_ARGON2I,
> +      { 32, 3, 32, 4 },
> +      32,
> +      "\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01"
> +      "\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01"=
,
> +      16,
> +      "\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02"=
,
> +      8,
> +      "\x03\x03\x03\x03\x03\x03\x03\x03",
> +      12,
> +      "\x04\x04\x04\x04\x04\x04\x04\x04\x04\x04\x04\x04",
> +      32,
> +      "\xc8\x14\xd9\xd1\xdc\x7f\x37\xaa\x13\xf0\xd7\x7f\x24\x94\xbd\xa1"
> +      "\xc8\xde\x6b\x01\x6d\xd3\x88\xd2\x99\x52\xa4\xc4\x67\x2b\x6c\xe8"
> +    },
> +    {
> +      GCRY_KDF_ARGON2ID,
> +      { 32, 3, 32, 4 },
> +      32,
> +      "\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01"
> +      "\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01"=
,
> +      16,
> +      "\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02"=
,
> +      8,
> +      "\x03\x03\x03\x03\x03\x03\x03\x03",
> +      12,
> +      "\x04\x04\x04\x04\x04\x04\x04\x04\x04\x04\x04\x04",
> +      32,
> +      "\x0d\x64\x0d\xf5\x8d\x78\x76\x6c\x08\xc0\x37\xa3\x4a\x8b\x53\xc9"
> +      "\xd0\x1e\xf0\x45\x2d\x75\xb6\x5e\xb5\x25\x20\xe9\x6b\x01\xe6\x59"
> +    },
> +    {
> +      /* empty password */
> +      GCRY_KDF_ARGON2I,
> +      { 32, 3, 128, 1 },
> +      0, NULL,
> +      16,
> +      "\x00\x01\x02\x03\x04\x05\x06\x07\x08\x09\x0a\x0b\x0c\x0d\x0e\x0f"=
,
> +      0, NULL,
> +      0, NULL,
> +      32,
> +      "\xbb\x1f\xf2\xb9\x9f\xd4\x4a\xd9\xdf\x7f\xb9\x54\x55\x9e\xb8\xeb"
> +      "\xb5\x9d\xab\xce\x2e\x62\x9f\x9b\x89\x09\xfe\xde\x57\xcc\x63\x86"
> +    },
> +    {
> +      /* empty password */
> +      GCRY_KDF_ARGON2ID,
> +      { 32, 3, 128, 1 },
> +      0, NULL,
> +      16,
> +      "\x00\x01\x02\x03\x04\x05\x06\x07\x08\x09\x0a\x0b\x0c\x0d\x0e\x0f"=
,
> +      0, NULL,
> +      0, NULL,
> +      32,
> +      "\x09\x2f\x38\x35\xac\xb2\x43\x92\x93\xeb\xcd\xe8\x04\x16\x6a\x31"
> +      "\xce\x14\xd4\x55\xdb\xd8\xf7\xe6\xb4\xf5\x9d\x64\x8e\xd0\x3a\xdb"
> +    },
> +  };
> +  unsigned char out[32];
> +  int i;
> +  int count;
> +
> +  for (count =3D 0; count < DIM(tv); count++)
> +    {
> +      if (verbose)
> +        fprintf (stderr, "checking ARGON2 test vector %d\n", count);
> +
> +      err =3D my_kdf_derive (0, GCRY_KDF_ARGON2,
> +                           tv[count].subalgo, tv[count].param, 4,
> +                           tv[count].pass, tv[count].passlen,
> +                           tv[count].salt, tv[count].saltlen,
> +                           tv[count].key, tv[count].keylen,
> +                           tv[count].ad, tv[count].adlen,
> +                           tv[count].dklen, out);
> +      if (err)
> +        fail ("argon2 test %d failed: %s\n", count*2+0, gpg_strerror
> (err));
> +      else if (memcmp (out, tv[count].dk, tv[count].dklen))
> +        {
> +          fail ("argon2 test %d failed: mismatch\n", count*2+0);
> +          fputs ("got:", stderr);
> +          for (i=3D0; i < tv[count].dklen; i++)
> +            fprintf (stderr, " %02x", out[i]);
> +          putc ('\n', stderr);
> +        }
> +
> +#ifdef HAVE_PTHREAD
> +      err =3D my_kdf_derive (1, GCRY_KDF_ARGON2,
> +                           tv[count].subalgo, tv[count].param, 4,
> +                           tv[count].pass, tv[count].passlen,
> +                           tv[count].salt, tv[count].saltlen,
> +                           tv[count].key, tv[count].keylen,
> +                           tv[count].ad, tv[count].adlen,
> +                           tv[count].dklen, out);
> +      if (err)
> +        fail ("argon2 test %d failed: %s\n", count*2+1, gpg_strerror
> (err));
> +      else if (memcmp (out, tv[count].dk, tv[count].dklen))
> +        {
> +          fail ("argon2 test %d failed: mismatch\n", count*2+1);
> +          fputs ("got:", stderr);
> +          for (i=3D0; i < tv[count].dklen; i++)
> +            fprintf (stderr, " %02x", out[i]);
> +          putc ('\n', stderr);
> +        }
> +#endif
> +    }
> +}
> --
> 2.43.0
>
>

--000000000000128ff3063ce6008d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Can we make it a &quot;functional&quot; test? This w=
ould allow it to run on real grub2 rather than in OS environment.</div><div=
><br></div><div data-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39=
;phcoder&#39; Serbinenko<br></div></div><br><div class=3D"gmail_quote gmail=
_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 6 ao=C3=BBt=
 2025, 10:16, Gary Lin &lt;<a href=3D"mailto:glin@suse.com">glin@suse.com</=
a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Copy the=
 Argon2 test function, check_argon2(), from t-kdf.c in libgcrypt<br>
to grub-core/tests/argon2_test.c.<br>
<br>
Signed-off-by: Gary Lin &lt;<a href=3D"mailto:glin@suse.com" target=3D"_bla=
nk" rel=3D"noreferrer">glin@suse.com</a>&gt;<br>
Tested-By: Waldemar Brodkorb &lt;<a href=3D"mailto:wbx@openadk.org" target=
=3D"_blank" rel=3D"noreferrer">wbx@openadk.org</a>&gt;<br>
---<br>
=C2=A0grub-core/tests/argon2_test.c | 141 +++++++++++++++++++++++++++++++++=
+<br>
=C2=A01 file changed, 141 insertions(+)<br>
=C2=A0create mode 100644 grub-core/tests/argon2_test.c<br>
<br>
diff --git a/grub-core/tests/argon2_test.c b/grub-core/tests/argon2_test.c<=
br>
new file mode 100644<br>
index 000000000..d2f70166a<br>
--- /dev/null<br>
+++ b/grub-core/tests/argon2_test.c<br>
@@ -0,0 +1,141 @@<br>
+static void<br>
+check_argon2 (void)<br>
+{<br>
+=C2=A0 gcry_error_t err;<br>
+=C2=A0 static struct {<br>
+=C2=A0 =C2=A0 int subalgo;<br>
+=C2=A0 =C2=A0 unsigned long param[4];<br>
+=C2=A0 =C2=A0 size_t passlen;<br>
+=C2=A0 =C2=A0 const char *pass;<br>
+=C2=A0 =C2=A0 size_t saltlen;<br>
+=C2=A0 =C2=A0 const char *salt;<br>
+=C2=A0 =C2=A0 size_t keylen;<br>
+=C2=A0 =C2=A0 const char *key;<br>
+=C2=A0 =C2=A0 size_t adlen;<br>
+=C2=A0 =C2=A0 const char *ad;<br>
+=C2=A0 =C2=A0 size_t dklen;<br>
+=C2=A0 =C2=A0 const char *dk;<br>
+=C2=A0 } tv[] =3D {<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 GCRY_KDF_ARGON2D,<br>
+=C2=A0 =C2=A0 =C2=A0 { 32, 3, 32, 4 },<br>
+=C2=A0 =C2=A0 =C2=A0 32,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x0=
1\x01\x01\x01\x01&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x0=
1\x01\x01\x01\x01&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 16,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x0=
2\x02\x02\x02\x02&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 8,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x03\x03\x03\x03\x03\x03\x03\x03&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 12,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x04\x04\x04\x04\x04\x04\x04\x04\x04\x04\x04\x0=
4&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 32,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x51\x2b\x39\x1b\x6f\x11\x62\x97\x53\x71\xd3\x0=
9\x19\x73\x42\x94&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\xf8\x68\xe3\xbe\x39\x84\xf3\xc1\xa1\x3a\x4d\xb=
9\xfa\xbe\x4a\xcb&quot;<br>
+=C2=A0 =C2=A0 },<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 GCRY_KDF_ARGON2I,<br>
+=C2=A0 =C2=A0 =C2=A0 { 32, 3, 32, 4 },<br>
+=C2=A0 =C2=A0 =C2=A0 32,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x0=
1\x01\x01\x01\x01&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x0=
1\x01\x01\x01\x01&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 16,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x0=
2\x02\x02\x02\x02&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 8,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x03\x03\x03\x03\x03\x03\x03\x03&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 12,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x04\x04\x04\x04\x04\x04\x04\x04\x04\x04\x04\x0=
4&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 32,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\xc8\x14\xd9\xd1\xdc\x7f\x37\xaa\x13\xf0\xd7\x7=
f\x24\x94\xbd\xa1&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\xc8\xde\x6b\x01\x6d\xd3\x88\xd2\x99\x52\xa4\xc=
4\x67\x2b\x6c\xe8&quot;<br>
+=C2=A0 =C2=A0 },<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 GCRY_KDF_ARGON2ID,<br>
+=C2=A0 =C2=A0 =C2=A0 { 32, 3, 32, 4 },<br>
+=C2=A0 =C2=A0 =C2=A0 32,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x0=
1\x01\x01\x01\x01&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x0=
1\x01\x01\x01\x01&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 16,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x02\x0=
2\x02\x02\x02\x02&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 8,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x03\x03\x03\x03\x03\x03\x03\x03&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 12,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x04\x04\x04\x04\x04\x04\x04\x04\x04\x04\x04\x0=
4&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 32,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x0d\x64\x0d\xf5\x8d\x78\x76\x6c\x08\xc0\x37\xa=
3\x4a\x8b\x53\xc9&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\xd0\x1e\xf0\x45\x2d\x75\xb6\x5e\xb5\x25\x20\xe=
9\x6b\x01\xe6\x59&quot;<br>
+=C2=A0 =C2=A0 },<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* empty password */<br>
+=C2=A0 =C2=A0 =C2=A0 GCRY_KDF_ARGON2I,<br>
+=C2=A0 =C2=A0 =C2=A0 { 32, 3, 128, 1 },<br>
+=C2=A0 =C2=A0 =C2=A0 0, NULL,<br>
+=C2=A0 =C2=A0 =C2=A0 16,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x00\x01\x02\x03\x04\x05\x06\x07\x08\x09\x0a\x0=
b\x0c\x0d\x0e\x0f&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 0, NULL,<br>
+=C2=A0 =C2=A0 =C2=A0 0, NULL,<br>
+=C2=A0 =C2=A0 =C2=A0 32,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\xbb\x1f\xf2\xb9\x9f\xd4\x4a\xd9\xdf\x7f\xb9\x5=
4\x55\x9e\xb8\xeb&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\xb5\x9d\xab\xce\x2e\x62\x9f\x9b\x89\x09\xfe\xd=
e\x57\xcc\x63\x86&quot;<br>
+=C2=A0 =C2=A0 },<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* empty password */<br>
+=C2=A0 =C2=A0 =C2=A0 GCRY_KDF_ARGON2ID,<br>
+=C2=A0 =C2=A0 =C2=A0 { 32, 3, 128, 1 },<br>
+=C2=A0 =C2=A0 =C2=A0 0, NULL,<br>
+=C2=A0 =C2=A0 =C2=A0 16,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x00\x01\x02\x03\x04\x05\x06\x07\x08\x09\x0a\x0=
b\x0c\x0d\x0e\x0f&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 0, NULL,<br>
+=C2=A0 =C2=A0 =C2=A0 0, NULL,<br>
+=C2=A0 =C2=A0 =C2=A0 32,<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\x09\x2f\x38\x35\xac\xb2\x43\x92\x93\xeb\xcd\xe=
8\x04\x16\x6a\x31&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 &quot;\xce\x14\xd4\x55\xdb\xd8\xf7\xe6\xb4\xf5\x9d\x6=
4\x8e\xd0\x3a\xdb&quot;<br>
+=C2=A0 =C2=A0 },<br>
+=C2=A0 };<br>
+=C2=A0 unsigned char out[32];<br>
+=C2=A0 int i;<br>
+=C2=A0 int count;<br>
+<br>
+=C2=A0 for (count =3D 0; count &lt; DIM(tv); count++)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (verbose)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 fprintf (stderr, &quot;checking ARGON2 test ve=
ctor %d\n&quot;, count);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D my_kdf_derive (0, GCRY_KDF_ARGON2,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].subalgo, tv[count].param, 4,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].pass, tv[count].passlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].salt, tv[count].saltlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].key, tv[count].keylen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].ad, tv[count].adlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].dklen, out);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 fail (&quot;argon2 test %d failed: %s\n&quot;,=
 count*2+0, gpg_strerror (err));<br>
+=C2=A0 =C2=A0 =C2=A0 else if (memcmp (out, tv[count].dk, tv[count].dklen))=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fail (&quot;argon2 test %d failed: mism=
atch\n&quot;, count*2+0);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fputs (&quot;got:&quot;, stderr);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 for (i=3D0; i &lt; tv[count].dklen; i++=
)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fprintf (stderr, &quot; %02x&quo=
t;, out[i]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 putc (&#39;\n&#39;, stderr);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+#ifdef HAVE_PTHREAD<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D my_kdf_derive (1, GCRY_KDF_ARGON2,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].subalgo, tv[count].param, 4,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].pass, tv[count].passlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].salt, tv[count].saltlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].key, tv[count].keylen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].ad, tv[count].adlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0tv[count].dklen, out);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 fail (&quot;argon2 test %d failed: %s\n&quot;,=
 count*2+1, gpg_strerror (err));<br>
+=C2=A0 =C2=A0 =C2=A0 else if (memcmp (out, tv[count].dk, tv[count].dklen))=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fail (&quot;argon2 test %d failed: mism=
atch\n&quot;, count*2+1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fputs (&quot;got:&quot;, stderr);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 for (i=3D0; i &lt; tv[count].dklen; i++=
)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fprintf (stderr, &quot; %02x&quo=
t;, out[i]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 putc (&#39;\n&#39;, stderr);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+#endif<br>
+=C2=A0 =C2=A0 }<br>
+}<br>
-- <br>
2.43.0<br>
<br>
</blockquote></div>

--000000000000128ff3063ce6008d--


--===============6237557795618047499==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6237557795618047499==--

