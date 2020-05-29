Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jeVwR-0000Cq-7l
	for mharc-grub-devel@gnu.org; Thu, 28 May 2020 23:44:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43994)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <charles@dyfis.net>) id 1jeVwP-0000Bx-87
 for grub-devel@gnu.org; Thu, 28 May 2020 23:44:17 -0400
Received: from mail-qt1-x841.google.com ([2607:f8b0:4864:20::841]:40983)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <charles@dyfis.net>) id 1jeVwN-0003tY-Ei
 for grub-devel@gnu.org; Thu, 28 May 2020 23:44:16 -0400
Received: by mail-qt1-x841.google.com with SMTP id w90so891110qtd.8
 for <grub-devel@gnu.org>; Thu, 28 May 2020 20:44:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dyfis.net; s=google;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=A7oFXTmYjikDZIm+yuZZwGsNPLCL3gux4i2F2c0q1vk=;
 b=n7qSCOElApg7wRPMiFhGTXG7SkWhiFthHBXEC5H11y+CyVznG25c/0cn8WLs637mI5
 B6DQ2x/jyrol8RvKN4WljWaaA8AEEm0AHD0IktoMC0mJ/PLbAbcIA/VVcyd6Em3v4K36
 rsXqwYcofEx5QSTtIVMgggPczdWbGtVgORi2A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=A7oFXTmYjikDZIm+yuZZwGsNPLCL3gux4i2F2c0q1vk=;
 b=hxNb6C9wcTVcwrrN+JK8IMHDYgZyfy7hGbbWluoTpE4QMNi6JwmTroTpEdbl4XPs/r
 xRfkkbEjAQ9gC6nrkNpzzgnAntvUq0auouQwp1vGnj8fHZNFgKh0HB2TeSZct3c7Hm1I
 gTgfbsdC0SBtrsJdvgGBn6y1qxvIVem1+lA1WBT9JrA8u0+dKRFF8FdxsXbY2kTINx2L
 qnkJOCfoc2cJDbhaHRUUeAU6aWfbKdHZrE5nVT3wM0DDZSiRih1QSuIZcfufSN98Pqxy
 6bqjlUmj2VMXa7Pscmu/tC/AEezUUf8hp+nSfw8tWSArsAaJOMigCPE2SCtH8RBmYzly
 1tiQ==
X-Gm-Message-State: AOAM530SEJl+b4D0v6GXfVcj3Q1xNo1LY7/Oxd9AMePdoCEHzbdVrKEi
 S/bjlexAnzVJoLISsW1kuUUMi5ivxgI/VhXopSzGLA==
X-Google-Smtp-Source: ABdhPJyree6l9AT0pK3k8kstSlf5wk7NV6ObirR+GmNGHUidSbMNGWuPVrpMLWgxYw/q1mgzJO/fs3TcNDG9ICL6umY=
X-Received: by 2002:ac8:1288:: with SMTP id y8mr6719781qti.208.1590723853818; 
 Thu, 28 May 2020 20:44:13 -0700 (PDT)
MIME-Version: 1.0
References: <20200529030558.29851-1-dja@axtens.net>
In-Reply-To: <20200529030558.29851-1-dja@axtens.net>
From: Charles Duffy <charles@dyfis.net>
Date: Thu, 28 May 2020 22:44:02 -0500
Message-ID: <CAEHm_sjeQtOKVwV13Sf1c5f5MCeeAkOdZB3nz-fKYxL1gYF-sQ@mail.gmail.com>
Subject: Re: [PATCH REBASED] verify: search keyid in hashed signature
 subpackets
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org, Ignat Korchagin <ignat@cloudflare.com>
Content-Type: multipart/alternative; boundary="0000000000003e307505a6c142b6"
Received-SPF: pass client-ip=2607:f8b0:4864:20::841;
 envelope-from=charles@dyfis.net; helo=mail-qt1-x841.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 29 May 2020 03:44:17 -0000

--0000000000003e307505a6c142b6
Content-Type: text/plain; charset="UTF-8"

Amended the test repo to apply this patch; it applies and works-as-intended
on both 2.04 and current master.

As for the DCO assertions, my portion of the contribution was implemented
strictly on personal time/equipment, so I'm able to to make the relevant
assertions in my individual capacity; amended below thusly.

On Thu, May 28, 2020 at 10:06 PM Daniel Axtens <dja@axtens.net> wrote:

> Currently GRUB2 verify logic searches PGP keyid only in unhashed
> subpackets of
> PGP signature packet. As a result, signatures generated with GoLang openpgp
> package (https://godoc.org/golang.org/x/crypto/openpgp) could not be
> verified,
> because this package puts keyid in hashed subpackets and GRUB code never
> initializes the keyid variable, therefore is not able to find "verification
> key" with id 0x0.
>
> (Add further description per thread at
> https://lists.gnu.org/archive/html/grub-devel/2016-11/msg00073.html)
>
> Signed-off-by: Ignat Korchagin <ignat@cloudflare.com>
>
Signed-off-by: Charles Duffy <charles@dyfis.net>
[ modified by Charles Duffy: rebase from pre-2.02 release to 2.02 final ]

> [ modified by dja: rebase, split out 'readbuf' to both readbuf and
> subpacket_buf for clarity
>   signature_test still passes but I have not run any other tests ]
> [ Under DCO rules I cannot provied a signed-off-by until Charles certifies
> his work can be redistributed ]
> ---
>  grub-core/commands/pgp.c | 117 ++++++++++++++++++++++++++-------------
>  1 file changed, 77 insertions(+), 40 deletions(-)
>
> diff --git a/grub-core/commands/pgp.c b/grub-core/commands/pgp.c
> index bbf6871fe71f..ad91f462bb91 100644
> --- a/grub-core/commands/pgp.c
> +++ b/grub-core/commands/pgp.c
> @@ -448,6 +448,38 @@ struct grub_pubkey_context
>    void *hash_context;
>  };
>
> +static grub_uint64_t
> +grub_subpacket_keyid_search (const grub_uint8_t * sub, grub_ssize_t
> sub_len)
> +{
> +  const grub_uint8_t *ptr;
> +  grub_uint32_t l;
> +  grub_uint64_t keyid = 0;
> +
> +  for (ptr = sub; ptr < sub + sub_len; ptr += l)
> +    {
> +      if (*ptr < 192)
> +       l = *ptr++;
> +      else if (*ptr < 255)
> +       {
> +         if (ptr + 1 >= sub + sub_len)
> +           break;
> +         l = (((ptr[0] & ~192) << GRUB_CHAR_BIT) | ptr[1]) + 192;
> +         ptr += 2;
> +       }
> +      else
> +       {
> +         if (ptr + 5 >= sub + sub_len)
> +           break;
> +         l = grub_be_to_cpu32 (grub_get_unaligned32 (ptr + 1));
> +         ptr += 5;
> +       }
> +      if (*ptr == 0x10 && l >= 8)
> +       keyid = grub_get_unaligned64 (ptr + 1);
> +    }
> +
> +  return keyid;
> +}
> +
>  static grub_err_t
>  grub_verify_signature_init (struct grub_pubkey_context *ctxt, grub_file_t
> sig)
>  {
> @@ -520,7 +552,7 @@ grub_verify_signature_real (struct grub_pubkey_context
> *ctxt,
>    gcry_mpi_t mpis[10];
>    grub_uint8_t pk = ctxt->v4.pkeyalgo;
>    grub_size_t i;
> -  grub_uint8_t *readbuf = NULL;
> +  grub_uint8_t *readbuf = NULL, *subpacket_buf = NULL;
>    unsigned char *hval;
>    grub_ssize_t rem = grub_be_to_cpu16 (ctxt->v4.hashed_sub);
>    grub_uint32_t headlen = grub_cpu_to_be32 (rem + 6);
> @@ -538,17 +570,29 @@ grub_verify_signature_real (struct
> grub_pubkey_context *ctxt,
>
>    ctxt->hash->write (ctxt->hash_context, &ctxt->v, sizeof (ctxt->v));
>    ctxt->hash->write (ctxt->hash_context, &ctxt->v4, sizeof (ctxt->v4));
> -  while (rem)
> +
> +  subpacket_buf = grub_malloc (rem);
> +  if (!subpacket_buf)
> +    goto fail;
> +
> +  r = 0;
> +  while (r < rem)
>      {
> -      r = grub_file_read (ctxt->sig, readbuf,
> -                         rem < READBUF_SIZE ? rem : READBUF_SIZE);
> -      if (r < 0)
> -       goto fail;
> -      if (r == 0)
> +      grub_ssize_t rr = grub_file_read (ctxt->sig, subpacket_buf + r, rem
> - r);
> +      if (rr < 0)
> +        goto fail;
> +      if (rr == 0)
>         break;
> -      ctxt->hash->write (ctxt->hash_context, readbuf, r);
> -      rem -= r;
> +      r += rr;
>      }
> +  if (r != rem)
> +    goto fail;
> +  ctxt->hash->write (ctxt->hash_context, subpacket_buf, rem);
> +
> +  keyid = grub_subpacket_keyid_search (subpacket_buf, rem);
> +  grub_free (subpacket_buf);
> +  subpacket_buf = NULL;
> +
>    ctxt->hash->write (ctxt->hash_context, &ctxt->v, sizeof (ctxt->v));
>    s = 0xff;
>    ctxt->hash->write (ctxt->hash_context, &s, sizeof (s));
> @@ -556,37 +600,27 @@ grub_verify_signature_real (struct
> grub_pubkey_context *ctxt,
>    r = grub_file_read (ctxt->sig, &unhashed_sub, sizeof (unhashed_sub));
>    if (r != sizeof (unhashed_sub))
>      goto fail;
> -  {
> -    grub_uint8_t *ptr;
> -    grub_uint32_t l;
> -    rem = grub_be_to_cpu16 (unhashed_sub);
> -    if (rem > READBUF_SIZE)
> -      goto fail;
> -    r = grub_file_read (ctxt->sig, readbuf, rem);
> -    if (r != rem)
> -      goto fail;
> -    for (ptr = readbuf; ptr < readbuf + rem; ptr += l)
> -      {
> -       if (*ptr < 192)
> -         l = *ptr++;
> -       else if (*ptr < 255)
> -         {
> -           if (ptr + 1 >= readbuf + rem)
> -             break;
> -           l = (((ptr[0] & ~192) << GRUB_CHAR_BIT) | ptr[1]) + 192;
> -           ptr += 2;
> -         }
> -       else
> -         {
> -           if (ptr + 5 >= readbuf + rem)
> -             break;
> -           l = grub_be_to_cpu32 (grub_get_unaligned32 (ptr + 1));
> -           ptr += 5;
> -         }
> -       if (*ptr == 0x10 && l >= 8)
> -         keyid = grub_get_unaligned64 (ptr + 1);
> -      }
> -  }
> +
> +  rem = grub_be_to_cpu16 (unhashed_sub);
> +  subpacket_buf = grub_malloc (rem);
> +  if (!subpacket_buf)
> +    goto fail;
> +
> +  r = 0;
> +  while (r < rem)
> +    {
> +     grub_ssize_t rr = grub_file_read (ctxt->sig, subpacket_buf + r, rem
> - r);
> +     if (rr < 0)
> +       goto fail;
> +     if (rr == 0)
> +       break;
> +     r += rr;
> +    }
> +  if (r != rem)
> +    goto fail;
> +
> +  if (keyid == 0)
> +    keyid = grub_subpacket_keyid_search (subpacket_buf, rem);
>
>    ctxt->hash->final (ctxt->hash_context);
>
> @@ -656,10 +690,13 @@ grub_verify_signature_real (struct
> grub_pubkey_context *ctxt,
>      goto fail;
>
>    grub_free (readbuf);
> +  grub_free (subpacket_buf);
>
>    return GRUB_ERR_NONE;
>
>   fail:
> +  if (subpacket_buf)
> +    grub_free (subpacket_buf);
>    grub_free (readbuf);
>    if (!grub_errno)
>      return grub_error (GRUB_ERR_BAD_SIGNATURE, N_("bad signature"));
> --
> 2.20.1
>
>

--0000000000003e307505a6c142b6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Amended the test repo to apply this patch; it applies=
 and works-as-intended on both 2.04 and current master.</div><div><br></div=
><div>As for the DCO assertions, my portion of the contribution was impleme=
nted strictly on personal time/equipment, so I&#39;m able to to make the re=
levant assertions in my individual capacity; amended below thusly.<br></div=
><div><br></div><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_=
attr">On Thu, May 28, 2020 at 10:06 PM Daniel Axtens &lt;<a href=3D"mailto:=
dja@axtens.net" target=3D"_blank">dja@axtens.net</a>&gt; wrote:<br></div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex">Currently GRUB2 verify logi=
c searches PGP keyid only in unhashed subpackets of<br>
PGP signature packet. As a result, signatures generated with GoLang openpgp=
<br>
package (<a href=3D"https://godoc.org/golang.org/x/crypto/openpgp" rel=3D"n=
oreferrer" target=3D"_blank">https://godoc.org/golang.org/x/crypto/openpgp<=
/a>) could not be verified,<br>
because this package puts keyid in hashed subpackets and GRUB code never<br=
>
initializes the keyid variable, therefore is not able to find &quot;verific=
ation<br>
key&quot; with id 0x0.<br>
<br>
(Add further description per thread at <a href=3D"https://lists.gnu.org/arc=
hive/html/grub-devel/2016-11/msg00073.html" rel=3D"noreferrer" target=3D"_b=
lank">https://lists.gnu.org/archive/html/grub-devel/2016-11/msg00073.html</=
a>)<br>
<br>
Signed-off-by: Ignat Korchagin &lt;<a href=3D"mailto:ignat@cloudflare.com" =
target=3D"_blank">ignat@cloudflare.com</a>&gt;<br></blockquote><div>Signed-=
off-by: Charles Duffy &lt;<a href=3D"mailto:charles@dyfis.net" target=3D"_b=
lank">charles@dyfis.net</a>&gt;</div><div>[ modified by Charles Duffy: reba=
se from pre-2.02 release to 2.02 final ]=C2=A0</div><blockquote class=3D"gm=
ail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,=
204,204);padding-left:1ex">[ modified by dja: rebase, split out &#39;readbu=
f&#39; to both readbuf and subpacket_buf for clarity<br>
=C2=A0 signature_test still passes but I have not run any other tests ]<br>
[ Under DCO rules I cannot provied a signed-off-by until Charles certifies =
his work can be redistributed ]<br>
---<br>
=C2=A0grub-core/commands/pgp.c | 117 ++++++++++++++++++++++++++------------=
-<br>
=C2=A01 file changed, 77 insertions(+), 40 deletions(-)<br>
<br>
diff --git a/grub-core/commands/pgp.c b/grub-core/commands/pgp.c<br>
index bbf6871fe71f..ad91f462bb91 100644<br>
--- a/grub-core/commands/pgp.c<br>
+++ b/grub-core/commands/pgp.c<br>
@@ -448,6 +448,38 @@ struct grub_pubkey_context<br>
=C2=A0 =C2=A0void *hash_context;<br>
=C2=A0};<br>
<br>
+static grub_uint64_t<br>
+grub_subpacket_keyid_search (const grub_uint8_t * sub, grub_ssize_t sub_le=
n)<br>
+{<br>
+=C2=A0 const grub_uint8_t *ptr;<br>
+=C2=A0 grub_uint32_t l;<br>
+=C2=A0 grub_uint64_t keyid =3D 0;<br>
+<br>
+=C2=A0 for (ptr =3D sub; ptr &lt; sub + sub_len; ptr +=3D l)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (*ptr &lt; 192)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0l =3D *ptr++;<br>
+=C2=A0 =C2=A0 =C2=A0 else if (*ptr &lt; 255)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ptr + 1 &gt;=3D sub + sub_len)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0l =3D (((ptr[0] &amp; ~192) &lt;&lt; GRU=
B_CHAR_BIT) | ptr[1]) + 192;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ptr +=3D 2;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ptr + 5 &gt;=3D sub + sub_len)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0l =3D grub_be_to_cpu32 (grub_get_unalign=
ed32 (ptr + 1));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ptr +=3D 5;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 if (*ptr =3D=3D 0x10 &amp;&amp; l &gt;=3D 8)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0keyid =3D grub_get_unaligned64 (ptr + 1);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return keyid;<br>
+}<br>
+<br>
=C2=A0static grub_err_t<br>
=C2=A0grub_verify_signature_init (struct grub_pubkey_context *ctxt, grub_fi=
le_t sig)<br>
=C2=A0{<br>
@@ -520,7 +552,7 @@ grub_verify_signature_real (struct grub_pubkey_context =
*ctxt,<br>
=C2=A0 =C2=A0gcry_mpi_t mpis[10];<br>
=C2=A0 =C2=A0grub_uint8_t pk =3D ctxt-&gt;v4.pkeyalgo;<br>
=C2=A0 =C2=A0grub_size_t i;<br>
-=C2=A0 grub_uint8_t *readbuf =3D NULL;<br>
+=C2=A0 grub_uint8_t *readbuf =3D NULL, *subpacket_buf =3D NULL;<br>
=C2=A0 =C2=A0unsigned char *hval;<br>
=C2=A0 =C2=A0grub_ssize_t rem =3D grub_be_to_cpu16 (ctxt-&gt;v4.hashed_sub)=
;<br>
=C2=A0 =C2=A0grub_uint32_t headlen =3D grub_cpu_to_be32 (rem + 6);<br>
@@ -538,17 +570,29 @@ grub_verify_signature_real (struct grub_pubkey_contex=
t *ctxt,<br>
<br>
=C2=A0 =C2=A0ctxt-&gt;hash-&gt;write (ctxt-&gt;hash_context, &amp;ctxt-&gt;=
v, sizeof (ctxt-&gt;v));<br>
=C2=A0 =C2=A0ctxt-&gt;hash-&gt;write (ctxt-&gt;hash_context, &amp;ctxt-&gt;=
v4, sizeof (ctxt-&gt;v4));<br>
-=C2=A0 while (rem)<br>
+<br>
+=C2=A0 subpacket_buf =3D grub_malloc (rem);<br>
+=C2=A0 if (!subpacket_buf)<br>
+=C2=A0 =C2=A0 goto fail;<br>
+<br>
+=C2=A0 r =3D 0;<br>
+=C2=A0 while (r &lt; rem)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 r =3D grub_file_read (ctxt-&gt;sig, readbuf,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0rem &lt; READBUF_SIZE ? rem : READBUF_SIZE);<br>
-=C2=A0 =C2=A0 =C2=A0 if (r &lt; 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail;<br>
-=C2=A0 =C2=A0 =C2=A0 if (r =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 grub_ssize_t rr =3D grub_file_read (ctxt-&gt;sig, sub=
packet_buf + r, rem - r);<br>
+=C2=A0 =C2=A0 =C2=A0 if (rr &lt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 goto fail;<br>
+=C2=A0 =C2=A0 =C2=A0 if (rr =3D=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
-=C2=A0 =C2=A0 =C2=A0 ctxt-&gt;hash-&gt;write (ctxt-&gt;hash_context, readb=
uf, r);<br>
-=C2=A0 =C2=A0 =C2=A0 rem -=3D r;<br>
+=C2=A0 =C2=A0 =C2=A0 r +=3D rr;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 if (r !=3D rem)<br>
+=C2=A0 =C2=A0 goto fail;<br>
+=C2=A0 ctxt-&gt;hash-&gt;write (ctxt-&gt;hash_context, subpacket_buf, rem)=
;<br>
+<br>
+=C2=A0 keyid =3D grub_subpacket_keyid_search (subpacket_buf, rem);<br>
+=C2=A0 grub_free (subpacket_buf);<br>
+=C2=A0 subpacket_buf =3D NULL;<br>
+<br>
=C2=A0 =C2=A0ctxt-&gt;hash-&gt;write (ctxt-&gt;hash_context, &amp;ctxt-&gt;=
v, sizeof (ctxt-&gt;v));<br>
=C2=A0 =C2=A0s =3D 0xff;<br>
=C2=A0 =C2=A0ctxt-&gt;hash-&gt;write (ctxt-&gt;hash_context, &amp;s, sizeof=
 (s));<br>
@@ -556,37 +600,27 @@ grub_verify_signature_real (struct grub_pubkey_contex=
t *ctxt,<br>
=C2=A0 =C2=A0r =3D grub_file_read (ctxt-&gt;sig, &amp;unhashed_sub, sizeof =
(unhashed_sub));<br>
=C2=A0 =C2=A0if (r !=3D sizeof (unhashed_sub))<br>
=C2=A0 =C2=A0 =C2=A0goto fail;<br>
-=C2=A0 {<br>
-=C2=A0 =C2=A0 grub_uint8_t *ptr;<br>
-=C2=A0 =C2=A0 grub_uint32_t l;<br>
-=C2=A0 =C2=A0 rem =3D grub_be_to_cpu16 (unhashed_sub);<br>
-=C2=A0 =C2=A0 if (rem &gt; READBUF_SIZE)<br>
-=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
-=C2=A0 =C2=A0 r =3D grub_file_read (ctxt-&gt;sig, readbuf, rem);<br>
-=C2=A0 =C2=A0 if (r !=3D rem)<br>
-=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
-=C2=A0 =C2=A0 for (ptr =3D readbuf; ptr &lt; readbuf + rem; ptr +=3D l)<br=
>
-=C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (*ptr &lt; 192)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0l =3D *ptr++;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0else if (*ptr &lt; 255)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ptr + 1 &gt;=3D readbuf + rem=
)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0l =3D (((ptr[0] &amp; ~192) &lt;&=
lt; GRUB_CHAR_BIT) | ptr[1]) + 192;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ptr +=3D 2;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ptr + 5 &gt;=3D readbuf + rem=
)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0l =3D grub_be_to_cpu32 (grub_get_=
unaligned32 (ptr + 1));<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ptr +=3D 5;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (*ptr =3D=3D 0x10 &amp;&amp; l &gt;=3D 8)<br=
>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0keyid =3D grub_get_unaligned64 (ptr + 1)=
;<br>
-=C2=A0 =C2=A0 =C2=A0 }<br>
-=C2=A0 }<br>
+<br>
+=C2=A0 rem =3D grub_be_to_cpu16 (unhashed_sub);<br>
+=C2=A0 subpacket_buf =3D grub_malloc (rem);<br>
+=C2=A0 if (!subpacket_buf)<br>
+=C2=A0 =C2=A0 goto fail;<br>
+<br>
+=C2=A0 r =3D 0;<br>
+=C2=A0 while (r &lt; rem)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0grub_ssize_t rr =3D grub_file_read (ctxt-&gt;sig, subp=
acket_buf + r, rem - r);<br>
+=C2=A0 =C2=A0 =C2=A0if (rr &lt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail;<br>
+=C2=A0 =C2=A0 =C2=A0if (rr =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0r +=3D rr;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 if (r !=3D rem)<br>
+=C2=A0 =C2=A0 goto fail;<br>
+<br>
+=C2=A0 if (keyid =3D=3D 0)<br>
+=C2=A0 =C2=A0 keyid =3D grub_subpacket_keyid_search (subpacket_buf, rem);<=
br>
<br>
=C2=A0 =C2=A0ctxt-&gt;hash-&gt;final (ctxt-&gt;hash_context);<br>
<br>
@@ -656,10 +690,13 @@ grub_verify_signature_real (struct grub_pubkey_contex=
t *ctxt,<br>
=C2=A0 =C2=A0 =C2=A0goto fail;<br>
<br>
=C2=A0 =C2=A0grub_free (readbuf);<br>
+=C2=A0 grub_free (subpacket_buf);<br>
<br>
=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
<br>
=C2=A0 fail:<br>
+=C2=A0 if (subpacket_buf)<br>
+=C2=A0 =C2=A0 grub_free (subpacket_buf);<br>
=C2=A0 =C2=A0grub_free (readbuf);<br>
=C2=A0 =C2=A0if (!grub_errno)<br>
=C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_SIGNATURE, N_(&quot;bad=
 signature&quot;));<br>
-- <br>
2.20.1<br>
<br>
</blockquote></div></div>

--0000000000003e307505a6c142b6--

